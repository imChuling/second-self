/*
    ss_recall_logic.js — Second Self Harmony-Aware Recall + Memory Layers

    Core innovation: MIDI chord → chroma query → kdtree retrieval
    with R/A/H strategy switching.

    Also owns the memory model: every segment is classified by age into
    Immediate / Origin / Recent / Old, and availability for recall is
    gated by act and autonomy (classify() / layer_available()). Layer
    counts are reported every LAYER_REPORT_TICKS autonomy ticks.

    Lives inside ss.recall.maxpat as [js ss_recall_logic.js].

    Inlets:
        0 — messages:
            note <pitch> <velocity>   (from midiparse, note-on/off)
            strategy <m|r|a|h|auto>   (pin a strategy — it then survives act
                                       changes, as an ablation run needs —
                                       or `auto` to follow the acts again)
            autonomy <0.-1.>          (from ss.autonomy, also drives elapsed clock)
            act <1-4>                 (from ss.autonomy, for availability filtering)
            segment <id> <start> <len> <ts>  (from ss.listener)
            seg_chroma <id> <c0..c11>         (from ss.listener, raw chroma)
            seg_ready <id> <p_ok>     (from ss.listener: analysed, may be played)
            seg_desc <id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>
            onset_notify <count>      (on the ss_segment bus — ignored here)
            recall_result <id>        (from fluid.kdtree~ query result)
            beat                      (from metro 4n @quantize 4n — Live transport beat)
            set_beat_sync <0|1>       (default 1: playback waits for the next beat)
            set_beat_timeout <ms>     (play anyway if no beat arrives; default 1500)
            set_samplerate <sr>
            set_max_layers <1-4>      (how many compatible phrases one chord may
                                       bring back at once; default 3, 1 = off)
            set_fx_depth <0.-1.>      (scales every process of the arc; 0 = bypass,
                                       output identical to plain playback)
            set_side <-1|1>           (the side the ghost stands on; otherwise
                                       drawn once per take)
            set_proactive <0|1>       (proactive recall and the ghost's own
                                       progression; default 1)
            ablation <r|a|h|off>      (one switch per condition: strategy pinned,
                                       processing 0, one layer, no proactive,
                                       centred, no random gain; off restores)

    Outlets:
        0 — to fluid.kdtree~: query messages
        1 — playback: mute <voice> <0|1> (poly~) · target / gainL / gainR /
            mgainL / mgainR / mirror / erode / ring / ghost / smear / send /
            jump / ramp (to poly~ ss_voice)
        2 — to OSC: /ss/recall/*, /ss/memory/*, /ss/log/*
        3 — status: strategy <name>, match <id> <n>,
                    layers <origin> <recent> <immediate> <old>, available <n>,
                    sieve <pc bitmask> (the chroma sieve was rewritten; the mask
                    itself goes straight into buffer~ ss_chroma_sieve)
*/

autowatch = 1;
inlets  = 1;
outlets = 4;

var sr = 44100;

// ── chord state ────────────────────────────────────────────────

var NOTE_HOLD   = {};          // { midi_pitch: true } — what is physically held now
var pending_chord = null;      // snapshot of NOTE_HOLD at the last note-on
var chord_timer = null;
var CHORD_WINDOW_MS = 60;      // collect notes within this window

// ── strategy ───────────────────────────────────────────────────

var STRATEGY = "m";            // "m" = mirror, "r" = random, "a" = recency, "h" = harmony
var strategy_pinned = false;   // true after a manual `strategy <x>`: acts no longer change it
var autonomy_level = 0.0;
var current_act = 1;
var elapsed_ms  = 0;

// ── memory layers ──────────────────────────────────────────────
// No eviction: ss.listener's record~ is non-looping, so after
// BUFFER_MS (8 min) recording simply stops and no segment ever
// points at overwritten audio.
var ORIGIN_DURATION_MS   = 30000;   // segments recorded in the first 30s
var IMMEDIATE_WINDOW_MS  = 5000;    // age < 5s
var RECENT_MAX_AGE_MS    = 60000;   // age < 60s
var LAYER_REPORT_TICKS   = 5;       // 5 × 100ms autonomy ticks = 500ms
var layer_tick = 0;

// ── anti-repetition (inspired by Concatenator's r-cutoff) ─────
var RECENT_RECALL_SIZE = 6;     // two chords' worth at three layers each
var recent_recalls = [];       // ring buffer of last N recalled segment IDs
var last_recalled_id = null;   // for continuity bias

// ── TIV transformation (Bernardes et al. 2016) ────────────────
var TIV_WEIGHTS = [3, 8, 11.5, 15, 14.5, 7.5];
var TWO_PI_OVER_12 = 2 * Math.PI / 12;

function chroma_to_tiv(chroma) {
    var total = 0;
    var i, k, n;
    for (i = 0; i < 12; i++) total += chroma[i];
    if (total <= 0) {
        var zeros = [];
        for (i = 0; i < 12; i++) zeros.push(0);
        return zeros;
    }
    var norm = [];
    for (i = 0; i < 12; i++) norm.push(chroma[i] / total);
    var tiv = [];
    for (k = 1; k <= 6; k++) {
        var re = 0;
        var im = 0;
        for (n = 0; n < 12; n++) {
            var angle = TWO_PI_OVER_12 * k * n;
            re += norm[n] * Math.cos(angle);
            im -= norm[n] * Math.sin(angle);
        }
        var w = TIV_WEIGHTS[k - 1];
        tiv.push(re * w);
        tiv.push(im * w);
    }
    return tiv;
}

// ── segment chroma storage (for conflict scoring) ─────────────
var seg_chromas = {};           // { id: [12 chroma values] }
var last_query_chroma = null;   // raw chroma of last query
var last_query_tiv = null;      // TIV of last query

// ── multi-dimensional descriptor storage ──────────────────────
var seg_descs = {};             // { id: { rms, zcr, crest, entropy, flux, dur_ms } }
var last_recalled_desc = null;  // descriptors of last recalled segment

function seg_chroma() {
    var args = arrayfromargs(arguments);
    if (args.length < 13) return;
    var id = args[0];
    var chroma = [];
    for (var i = 1; i <= 12; i++) chroma.push(args[i]);
    seg_chromas[id] = chroma;
}

function onset_notify() {}

// ss.listener: both analyses of this segment are in. Until then it is not
// played — its percussive part (erode) may not be written yet. p_ok 0:
// the split timed out, so this segment is played without erode.
function seg_ready(id, p_ok) {
    var seg = segments[id];
    if (!seg) return;
    seg.ready = true;
    seg.p_ok = p_ok !== 0;
}

function seg_desc() {
    var args = arrayfromargs(arguments);
    if (args.length < 7) return;
    seg_descs[args[0]] = {
        rms:     args[1],
        zcr:     args[2],
        crest:   args[3],
        entropy: args[4],
        flux:    args[5],
        dur_ms:  args[6]
    };
}

function desc_distance(a, b) {
    if (!a || !b) return 0;
    var dr = (a.rms - b.rms) * 10;
    var dz = (a.zcr - b.zcr) * 15;
    var dc = (a.crest - b.crest) / 3;
    var de = (a.entropy - b.entropy) * 4;
    var df = (a.flux - b.flux) * 15;
    return Math.sqrt(dr*dr + dz*dz + dc*dc + de*de + df*df);
}

// ── conflict penalty (Plomp & Levelt 1965) ────────────────────

// The candidate chroma arrives as raw mean magnitudes from
// fluid.bufchroma~, so its scale follows how loud the phrase was sung.
// It is normalized to sum 1 here (the query already is): the penalty
// then lies in 0..1 whatever the level, on the same scale as the
// kdtree rank score it is subtracted from.
function compute_conflict(query_chroma, candidate_chroma) {
    var conflict = 0;
    var total = 0;
    var i;
    for (i = 0; i < 12; i++) total += Math.max(0, candidate_chroma[i]);
    if (total <= 0) return 0;
    for (i = 0; i < 12; i++) {
        if (query_chroma[i] > 0.01) {
            var above = (i + 1) % 12;
            var below = (i + 11) % 12;
            conflict += query_chroma[i] * Math.max(0, candidate_chroma[above]) / total;
            conflict += query_chroma[i] * Math.max(0, candidate_chroma[below]) / total;
        }
    }
    return conflict;
}

// ── harmonic tension tracking ─────────────────────────────────

function compute_tension(seg_id) {
    if (!last_query_tiv || !seg_chromas[seg_id]) return -1;
    var seg_tiv = chroma_to_tiv(seg_chromas[seg_id]);
    var dist = 0;
    for (var i = 0; i < 12; i++) {
        var d = last_query_tiv[i] - seg_tiv[i];
        dist += d * d;
    }
    return Math.sqrt(dist);
}

// ── proactive recall state ────────────────────────────────────
// chord | proactive | assoc | fallback — for /ss/log/recall. `fallback`
// = the harmony query returned nothing that may be played now, so a
// random available segment was used instead: such a recall must not be
// counted as a harmony-aware one.
var recall_source = "chord";
var last_chord_ms = 0;
var PROACTIVE_SILENCE_MS = 3000;
var proactive_on = true;           // set_proactive 0/1 (ablation turns it off)

// ── the chord progression, and the ghost carrying it on ─────────
// Every chord she plays is remembered (repeats of the same chord are
// not). When her hands rest, the ghost has a chord of its own: it walks
// on through the last few chords she played, in her order, looping, at
// the pace she was changing them. Its recalls then follow that chord,
// and so does the chroma sieve (ss_sieve) — one source of harmony,
// hers while she plays, the ghost's when she stops. When she plays
// again it follows her at once, and later continues from her new chord.

var progression = [];              // [{ pcs: [..], chroma: [12], ms }]
var PROG_MAX = 16;
var PROG_WINDOW = 8;               // the ghost loops through the last 8 chords
var PROG_STEP_MIN_MS = 1000;
var PROG_STEP_MAX_MS = 8000;
var ghost_pos = -1;                // index into the window, -1 = following her
var ghost_next_ms = 0;
var current_pcs = null;            // the chord in force: hers, or the ghost's

function pcs_key(pcs) { return pcs ? pcs.slice().sort(function(x, y) { return x - y; }).join(",") : ""; }
function pcs_bits(pcs) {
    var b = 0;
    for (var i = 0; i < pcs.length; i++) b |= (1 << pcs[i]);
    return b;
}

function remember_chord(pcs, chroma) {
    current_pcs = pcs;
    ghost_pos = -1;
    var last = progression.length ? progression[progression.length - 1] : null;
    if (last && pcs_key(last.pcs) === pcs_key(pcs)) return;
    progression.push({ pcs: pcs, chroma: chroma, ms: elapsed_ms });
    if (progression.length > PROG_MAX) progression.shift();
    outlet(2, "/ss/log/progression", elapsed_ms, progression.length, pcs_bits(pcs), "performer");
}

function prog_window() {
    return progression.slice(Math.max(0, progression.length - PROG_WINDOW));
}

// her pace: the median gap between the chords of the window
function prog_step_ms() {
    var w = prog_window();
    var gaps = [];
    for (var i = 1; i < w.length; i++) gaps.push(w[i].ms - w[i - 1].ms);
    if (!gaps.length) return 4000;
    gaps.sort(function(x, y) { return x - y; });
    var m = gaps.length % 2 ? gaps[(gaps.length - 1) / 2] : 0.5 * (gaps[gaps.length / 2 - 1] + gaps[gaps.length / 2]);
    return Math.max(PROG_STEP_MIN_MS, Math.min(PROG_STEP_MAX_MS, m));
}

function set_query_chroma(chroma) {
    last_query_chroma = chroma;
    last_query_tiv = chroma_to_tiv(chroma);
}

// one step of the ghost's own progression
function ghost_step() {
    var w = prog_window();
    if (!w.length) return;
    ghost_pos = (ghost_pos < 0 ? w.length : ghost_pos + 1) % w.length;
    var c = w[ghost_pos];
    current_pcs = c.pcs;
    set_query_chroma(c.chroma);
    outlet(2, "/ss/log/progression", elapsed_ms, ghost_pos + 1, pcs_bits(c.pcs), "ghost");
    var fx = fx_params(autonomy_level, FX_DEPTH);
    if (fx.ring > 0) send_ring(current_pcs, autonomy_level);
}

// ── proactive recall: irregular, and more forthcoming the longer she rests
// Not a fixed clock: after each proactive recall the next gap is drawn
// again — shorter at higher autonomy, shorter the longer the silence
// ("留白越久，它越主动"), scattered by ×0.6–1.5, and now and then a
// turn is left empty so it breathes. Recalls still wait for the beat.

var PROACTIVE_BASE_MS  = 4000;
var PROACTIVE_RANGE_MS = 2500;
var PROACTIVE_REST_P   = 0.15;
var ASSOC_P            = 0.15;     // the occasional far leap (物化), autonomy > 0.6
var next_proactive_ms  = 0;
var LINE_FROM          = 0.85;
var LINE_OVERLAP_MS    = 300;
var line_end_ms        = 0;    // end of the last phrase the ghost sang on its own

function proactive_gap_ms(a, silence_ms) {
    var base = PROACTIVE_BASE_MS - PROACTIVE_RANGE_MS * a;
    var longer = Math.min(1, Math.max(0, (silence_ms - PROACTIVE_SILENCE_MS) / 20000));
    return base * (1 - 0.4 * longer) * (0.6 + 0.9 * Math.random());
}

function set_proactive(v) {
    proactive_on = v > 0;
    post("ss.recall: proactive " + (proactive_on ? "on" : "off") + "\n");
}

function proactive_tick() {
    var silence = elapsed_ms - last_chord_ms;
    if (silence <= PROACTIVE_SILENCE_MS) return;
    // the ghost's progression moves at her pace, whether or not it sings
    if (ghost_pos < 0) ghost_next_ms = last_chord_ms + prog_step_ms();
    while (elapsed_ms >= ghost_next_ms) {
        ghost_step();
        ghost_next_ms += prog_step_ms();
    }
    if (elapsed_ms < next_proactive_ms) return;
    next_proactive_ms = elapsed_ms + proactive_gap_ms(autonomy_level, silence);
    // Act 4 is one line: the next phrase waits until this one is nearly over
    if (autonomy_level >= LINE_FROM) next_proactive_ms = Math.max(next_proactive_ms, line_end_ms - LINE_OVERLAP_MS);
    if (Math.random() < PROACTIVE_REST_P) return;          // a rest
    attempt_proactive();
}

function attempt_proactive() {
    if (seg_count < 2) return;

    if (autonomy_level > 0.6 && last_recalled_id !== null && Math.random() < ASSOC_P) {
        var jump_target = find_associative_target(last_recalled_id);
        if (jump_target !== null) {
            recall_source = "assoc";
            outlet(3, "strategy", "Associative");
            outlet(2, "/ss/recall/assoc", last_recalled_id, jump_target, last_assoc_dist);
            trigger_playback(jump_target);
            return;
        }
    }

    recall_source = "proactive";
    if (last_query_tiv !== null) {
        if (!query_buf) query_buf = new Buffer("_query_chroma");
        for (var i = 0; i < 12; i++) {
            query_buf.poke(1, i, last_query_tiv[i]);
        }
        outlet(0, "knearest", "_query_chroma", 5);
    } else {
        do_random_recall();
    }
}

// ── associative recall ────────────────────────────────────────
// Exhaustive TIV-distance scan over the available pool. At the
// corpus sizes of a 3–5 minute piece (a few hundred segments) this
// runs well under a millisecond, so no precomputed graph is kept.

var last_assoc_dist = -1;

function find_associative_target(from_id) {
    var from_chroma = seg_chromas[from_id];
    if (!from_chroma) return null;
    var from_tiv = chroma_to_tiv(from_chroma);

    var best_id = null;
    var best_dist = -1;
    var pool = get_available_ids();
    pool = filter_recent(pool);

    for (var i = 0; i < pool.length; i++) {
        var cand_chroma = seg_chromas[pool[i]];
        if (!cand_chroma) continue;
        var cand_tiv = chroma_to_tiv(cand_chroma);
        var dist = 0;
        for (var k = 0; k < 12; k++) {
            var d = from_tiv[k] - cand_tiv[k];
            dist += d * d;
        }
        dist = Math.sqrt(dist);
        if (dist > best_dist) {
            best_dist = dist;
            best_id = pool[i];
        }
    }
    last_assoc_dist = best_dist;
    return best_id;
}

// ── act-to-strategy mapping ───────────────────────────────────
// Act 1 is the mirror (景随形动): the ghost answers with what was just
// sung. Random is the control condition of the ablation, not a stage of
// the piece, so no act maps to it — pin it with `strategy r`.
var ACT_STRATEGIES = { 1: "m", 2: "a", 3: "h", 4: "h" };
var STRATEGY_NAMES = { m: "Mirror", r: "Random", a: "Recency", h: "Harmony" };

function apply_act_strategy() {
    if (strategy_pinned) return;
    var s = ACT_STRATEGIES[current_act];
    if (s && s !== STRATEGY) {
        STRATEGY = s;
        outlet(3, "strategy", STRATEGY_NAMES[s]);
        post("ss.recall: act " + current_act + " → strategy " + STRATEGY_NAMES[s] + "\n");
    }
}

// ── segment registry (mirrors ss.listener) ─────────────────────

var query_buf = null;          // cached Buffer reference for _query_chroma

var segments = {};             // { id: { start, length, timestamp_ms } }
var seg_ids  = [];             // ordered list of segment IDs
var seg_count = 0;
var first_seg_ts = -1;         // timestamp of first segment (for clock sync)

// ── playback voice management (poly~ 8 voices) ────────────────

var MAX_VOICES   = 8;
var voice_active = [];
var voice_tasks  = [];
var voice_counter = 0;

function init_voices() {
    // a release still scheduled from before must not fire into a voice
    // that has been handed to a new recall since
    for (var t = 0; t < voice_tasks.length; t++) {
        if (voice_tasks[t] !== null) voice_tasks[t].cancel();
    }
    voice_active = [];
    voice_tasks  = [];
    for (var i = 0; i < MAX_VOICES; i++) {
        voice_active.push(false);
        voice_tasks.push(null);
    }
    voice_counter = 0;
    // one by one, never "mute 0 1": after a global mute poly~ ignores
    // "mute <n> 0" for single instances until "mute 0 0" (poly~ reference;
    // verified in Max 9.0.9 — every voice stayed silent)
    for (var v = 1; v <= MAX_VOICES; v++) outlet(1, "mute", v, 1);
}

function allocate_voice() {
    for (var i = 0; i < MAX_VOICES; i++) {
        var idx = (voice_counter + i) % MAX_VOICES;
        if (!voice_active[idx]) {
            voice_counter = (idx + 1) % MAX_VOICES;
            return idx;
        }
    }
    var idx = voice_counter;
    voice_counter = (idx + 1) % MAX_VOICES;
    return idx;
}

// Fades the voice out just before the segment ends (the voice patch
// ramps gains over 30ms at signal rate) and frees it. Without this the voice would
// sit at the last sample value at full gain until it is reused.
var VOICE_FADE_LEAD_MS = 30;

// Once the 30ms fade is over the voice is muted (poly~ mute), so idle
// voices cost no DSP; play_now unmutes it again.
var VOICE_MUTE_AFTER_MS = 60;

function make_muter(idx) {
    return function() {
        outlet(1, "mute", idx + 1, 1);
        voice_tasks[idx] = null;
    };
}

function make_releaser(idx) {
    return function() {
        outlet(1, "target", idx + 1);
        outlet(1, "gainL", 0, 30);
        outlet(1, "gainR", 0, 30);
        outlet(1, "mgainL", 0, 30);
        outlet(1, "mgainR", 0, 30);
        voice_active[idx] = false;
        var m = new Task(make_muter(idx));
        m.schedule(VOICE_MUTE_AFTER_MS);
        voice_tasks[idx] = m;
    };
}

// ── chroma utilities ───────────────────────────────────────────

function midi_to_chroma(notes) {
    // Convert a set of MIDI note numbers to a 12-dim chroma vector.
    // Each active pitch class gets weight 1.0 (binary chroma).
    var chroma = [0,0,0,0,0,0,0,0,0,0,0,0];
    for (var pitch in notes) {
        if (notes.hasOwnProperty(pitch) && notes[pitch]) {
            var pc = parseInt(pitch, 10) % 12;
            chroma[pc] = 1.0;
        }
    }
    // normalize so it sums to 1 (if any notes active)
    var total = 0;
    for (var i = 0; i < 12; i++) total += chroma[i];
    if (total > 0) {
        for (var i = 0; i < 12; i++) chroma[i] /= total;
    }
    return chroma;
}

// ── MIDI note input ────────────────────────────────────────────

function note(pitch, velocity) {
    if (velocity > 0) {
        NOTE_HOLD[pitch] = true;
    } else {
        // a note-off neither cancels the pending query nor edits the
        // snapshot: a staccato chord released inside the 60ms window
        // must still be heard as the chord that was played
        delete NOTE_HOLD[pitch];
        return;
    }

    pending_chord = {};
    for (var k in NOTE_HOLD) {
        if (NOTE_HOLD.hasOwnProperty(k)) pending_chord[k] = true;
    }

    // each note-on restarts the collection window
    if (chord_timer !== null) {
        chord_timer.cancel();
    }
    chord_timer = new Task(function() {
        on_chord_ready();
    });
    chord_timer.schedule(CHORD_WINDOW_MS);
}

function on_chord_ready() {
    var notes = pending_chord || NOTE_HOLD;
    pending_chord = null;
    var count = 0;
    for (var k in notes) { if (notes.hasOwnProperty(k)) count++; }
    if (count === 0) return;
    if (seg_count < 2) return;
    last_chord_ms = elapsed_ms;
    recall_source = "chord";
    next_proactive_ms = 0;
    remember_chord(chord_pcs(notes), midi_to_chroma(notes));   // whatever the strategy

    if (STRATEGY === "m") {
        do_mirror_recall();
    } else if (STRATEGY === "r") {
        do_random_recall();
    } else if (STRATEGY === "a") {
        do_age_recall();
    } else {
        do_harmony_recall(notes);
    }
}

// ── H strategy: harmony-aware kdtree query ─────────────────────

function do_harmony_recall(notes) {
    var chroma = midi_to_chroma(notes || NOTE_HOLD);
    set_query_chroma(chroma);
    var tiv = last_query_tiv;

    if (!query_buf) query_buf = new Buffer("_query_chroma");
    for (var i = 0; i < 12; i++) {
        query_buf.poke(1, i, tiv[i]);
    }

    outlet(0, "knearest", "_query_chroma", 5);
}

// ── anti-repetition filter ─────────────────────────────────────

function filter_recent(pool) {
    if (recent_recalls.length === 0) return pool;
    var filtered = [];
    for (var i = 0; i < pool.length; i++) {
        var dominated = false;
        for (var j = 0; j < recent_recalls.length; j++) {
            if (pool[i] === recent_recalls[j]) { dominated = true; break; }
        }
        if (!dominated) filtered.push(pool[i]);
    }
    return filtered.length > 0 ? filtered : pool;
}

// An extra layer counts for anti-repetition, but the "last recalled"
// phrase — what continuity, timbral re-ranking and the associative jump
// start from — stays the one the query actually chose.
function record_recall(seg_id, is_layer) {
    recent_recalls.push(seg_id);
    if (recent_recalls.length > RECENT_RECALL_SIZE) {
        recent_recalls.shift();
    }
    if (!is_layer) last_recalled_id = seg_id;
}

// ── R strategy: random ─────────────────────────────────────────

function do_random_recall() {
    var pool = filter_recent(get_available_ids());
    if (pool.length === 0) return;
    var idx = Math.floor(Math.random() * pool.length);
    trigger_playback(pool[idx]);
}

// ── M strategy: mirror — the newest phrase that may be played ──
// Act 1: what comes back is what was just sung. Only the phrase answered
// last time is skipped, so the same one is not returned twice in a row
// while the mirror still stays on the newest material.

function do_mirror_recall() {
    var pool = get_available_ids();
    if (pool.length === 0) return;
    var pick = pool[pool.length - 1];
    if (pick === last_recalled_id && pool.length > 1) pick = pool[pool.length - 2];
    trigger_playback(pick);
}

// ── A strategy: random among the newer 60% of what is available ─

function do_age_recall() {
    var pool = filter_recent(get_available_ids());
    if (pool.length === 0) return;
    var pool_start = Math.floor(pool.length * 0.4);
    var idx = pool_start + Math.floor(Math.random() * (pool.length - pool_start));
    trigger_playback(pool[idx]);
}

// ── layering: the wall is built from several memories at once ──
// Act 3 is "a wall of sound made only of your past voice" and "several
// shadows at once" (罔两问景). One phrase per chord cannot fill up: with
// segments of at most 4s there would rarely be more than two voices.
// From autonomy 0.4 a chord brings back the best two, from 0.6 the best
// three of the harmony query — each of them compatible with the chord,
// so the stack is a chord of memories, not a pile. Extra layers are
// logged with source `layer`.

var MAX_LAYERS = 3;

// In Act 4 the wall thins out again: two layers from 0.85, and from 0.88
// one — the departure ends as a single line.
function layers_for(a) {
    var n = 1;
    if (a >= 0.4) n = 2;
    if (a >= 0.6) n = 3;
    if (a >= 0.85) n = 2;
    if (a >= 0.88) n = 1;
    return Math.max(1, Math.min(MAX_LAYERS, n));
}

function set_max_layers(v) {
    if (typeof v !== "number") return;
    MAX_LAYERS = Math.max(1, Math.min(4, Math.round(v)));
    post("ss.recall: max layers " + MAX_LAYERS + "\n");
    log_config();
}

// ── kdtree result handling ─────────────────────────────────────

function recall_result() {
    var args = arrayfromargs(arguments);
    if (args.length < 1) return;

    // filter: available + not recently recalled, score with conflict + timbral
    var scored = [];
    var alpha = 1.0 - autonomy_level * 0.8;
    for (var i = 0; i < args.length; i++) {
        if (!is_available(args[i])) continue;
        var dominated = false;
        for (var j = 0; j < recent_recalls.length; j++) {
            if (args[i] === recent_recalls[j]) { dominated = true; break; }
        }
        if (dominated) continue;

        var conflict = 0;
        if (last_query_chroma && seg_chromas[args[i]]) {
            conflict = compute_conflict(last_query_chroma, seg_chromas[args[i]]);
        }
        var rank_score = (args.length - i) / args.length;

        // timbral re-ranking: at low autonomy prefer similar timbre
        // to last recalled segment; at high autonomy prefer different
        var timbral_score = 0;
        if (last_recalled_desc && seg_descs[args[i]]) {
            var tdist = desc_distance(last_recalled_desc, seg_descs[args[i]]);
            var timbral_weight = 0.15;
            // autonomy > 0.5: reward distance (transformation / 物化)
            // autonomy < 0.5: reward proximity (mirror / 罔两)
            timbral_score = (autonomy_level > 0.5 ? 1 : -1) * tdist * timbral_weight;
        }

        scored.push({ id: args[i], score: rank_score - alpha * conflict + timbral_score });
    }

    // fallback: an available candidate even if recently recalled;
    // if none of the kdtree hits is available, pick from the available
    // pool at random rather than break the availability rules
    if (scored.length === 0) {
        for (var i = 0; i < args.length; i++) {
            if (is_available(args[i])) { scored.push({ id: args[i], score: 0 }); break; }
        }
    }
    if (scored.length === 0) {
        recall_source = "fallback";
        do_random_recall();
        return;
    }

    // sort by score descending
    scored.sort(function(a, b) { return b.score - a.score; });

    var best_id = scored[0].id;

    // continuity bias: prefer temporally adjacent to last recalled
    if (last_recalled_id !== null && scored.length > 1 && autonomy_level < 0.6) {
        var last_idx = -1;
        for (var i = 0; i < seg_ids.length; i++) {
            if (seg_ids[i] === last_recalled_id) { last_idx = i; break; }
        }
        if (last_idx >= 0) {
            var next_id = (last_idx + 1 < seg_ids.length) ? seg_ids[last_idx + 1] : null;
            if (next_id) {
                for (var c = 0; c < scored.length; c++) {
                    if (scored[c].id === next_id) { best_id = next_id; break; }
                }
            }
        }
    }

    outlet(3, "match", best_id, args.length);

    var n = Math.min(layers_for(autonomy_level), scored.length);
    var scale = 1 / Math.sqrt(n);          // equal power: more voices, not more level
    trigger_playback(best_id, scale, 0, n);
    if (n > 1) {
        var first_source = recall_source;
        recall_source = "layer";
        var added = 1;
        for (var k = 0; k < scored.length && added < n; k++) {
            if (scored[k].id === best_id) continue;
            trigger_playback(scored[k].id, scale, added, n);
            added++;
        }
        recall_source = first_source;
    }
}

// ── beat synchronization ──────────────────────────────────────
// Recalls are queued and released on the next `beat` from Live's
// transport. If the transport is stopped no beat ever comes, so a
// timeout releases the queue anyway — the ghost must never go silent
// because the performer did not press play.

var beat_sync        = true;
var BEAT_TIMEOUT_MS  = 1500;
var pending          = [];      // [{ id, requested_ms }]
var beat_timeout     = null;    // Task

function trigger_playback(seg_id, scale, layer, n_layers) {
    if (scale === undefined) scale = 1;
    if (layer === undefined) layer = 0;
    if (n_layers === undefined) n_layers = 1;
    var place = { layer: layer, n: n_layers, pcs: ring_pcs_for(seg_id) };
    if (!beat_sync) {
        play_now(seg_id, 0, recall_source, STRATEGY, scale, place);
        return;
    }
    // source and strategy are fixed now: by the time the beat comes a new
    // chord or an act change may have overwritten the globals
    pending.push({ id: seg_id, requested_ms: elapsed_ms,
                   source: recall_source, strategy: STRATEGY, scale: scale, place: place });
    if (beat_timeout === null) {
        beat_timeout = new Task(flush_pending);
        beat_timeout.schedule(BEAT_TIMEOUT_MS);
    }
}

function beat() {
    flush_pending();
}

function flush_pending() {
    if (beat_timeout !== null) {
        beat_timeout.cancel();
        beat_timeout = null;
    }
    var q = pending;
    pending = [];
    for (var i = 0; i < q.length; i++) {
        play_now(q[i].id, elapsed_ms - q[i].requested_ms, q[i].source, q[i].strategy, q[i].scale, q[i].place);
    }
}

function set_beat_sync(v) {
    beat_sync = v > 0;
    if (!beat_sync) flush_pending();
    post("ss.recall: beat sync " + (beat_sync ? "on" : "off") + "\n");
    log_config();
}

function set_beat_timeout(ms) {
    BEAT_TIMEOUT_MS = Math.max(0, ms);
}

// ── voice processing: 逐层离形 ─────────────────────────────────
// One rule for the whole arc: each act takes one thing away from the
// ghost's voice, and what is left is still recognisably hers.
//
//   Act 1 Mirror (a ~0.1)    nothing taken. The recording as it was, with
//                            a faint, darker double (mirror) 22ms behind on the
//                            other side, drifting ~8 cents flat.
//   Act 2 Trace (a ~0.3)     the words are taken. erode subtracts the
//                            phrase's percussive part (consonants, breath
//                            noise): a voice without its words.
//   Act 3 Wall (a ~0.6)      the body is taken. ring sends the voice into
//                            comb filters tuned to the chord being played
//                            and withdraws its direct sound by
//                            sqrt(1 - ring^2): only what of her voice lies
//                            on the chord's harmonics is left, with her
//                            formants still on it.
//   Act 4 Departure (a ~0.9) the voice itself is taken. ghost replaces it
//                            by a pure tone that sings her pitch, at her
//                            loudness, breathing where she breathed
//                            (fluid.pitch~ / fluid.loudness~ on the
//                            recording): the melody's outline remains.
//
// Each step stays when the next one comes (the words do not return), and
// each lead fades in over a span of autonomy, so the acts blend. At the
// top of the arc the ghost replaces the voice entirely, the chord's ring
// has gone and the room has shrunk to a third: what is left is one line.
// Background only, kept small: smear (a light fray, Act 2) and send (the
// room). The v3 dissolve (random-phase spectral smear) is gone: in Act 4 it
// put noise exactly where the line should be clean. Every term is 0 at
// depth 0, where ss_voice passes plain play~ through unchanged.

var FX_DEPTH      = 1.0;
var MIRROR_MAX    = 0.35;
var ERODE_MAX     = 0.9;
var RING_MAX      = 0.85;
var GHOST_MAX     = 1.0;
var SMEAR_MAX_MS  = 45;
var SEND_MAX      = 0.35;

function smoothstep(lo, hi, x) {
    if (x <= lo) return 0;
    if (x >= hi) return 1;
    var t = (x - lo) / (hi - lo);
    return t * t * (3 - 2 * t);
}

function fx_params(a, depth) {
    a = Math.max(0, Math.min(1, a));
    depth = Math.max(0, Math.min(1, depth));
    return {
        mirror:   depth * MIRROR_MAX * (1 - smoothstep(0.15, 0.45, a)),
        erode:    depth * ERODE_MAX  * smoothstep(0.15, 0.45, a),
        ring:     depth * RING_MAX   * smoothstep(0.4, 0.7, a) * (1 - smoothstep(0.75, 1.0, a)),
        ghost:    depth * GHOST_MAX  * smoothstep(0.7, 0.95, a),
        smear:    depth * SMEAR_MAX_MS * smoothstep(0.2, 0.4, a) * (1 - smoothstep(0.5, 0.65, a)),
        send:     depth * SEND_MAX   * smoothstep(0.1, 0.8, a) * (1 - 0.7 * smoothstep(0.82, 1.0, a))
    };
}

function set_fx_depth(v) {
    if (typeof v !== "number") return;
    FX_DEPTH = Math.max(0, Math.min(1, v));
    outlet(3, "fx_depth", FX_DEPTH);
    post("ss.recall: fx depth " + FX_DEPTH + "\n");
    log_config();
}

// ── where the ghost stands ─────────────────────────────────────
// Another person standing elsewhere: one place, not a scatter. Close to
// the singer at low autonomy, then steadily off to one side (SIDE, drawn
// once per take, or set with set_side). Each recall only moves ±0.04
// around it. In Act 3 the extra layers stand either side of it, a choir
// around the one voice; in Act 4 they gather on its side.

var SIDE = 1;                          // +1 right, -1 left
var side_pinned = false;
var POS_SPREAD = 0.35;
var POS_JITTER = 0.04;
var WALL_WIDTH = 0.3;
var LAYER_SIGNS = [0, 1, -1, 0.5];

function set_side(v) {
    if (typeof v !== "number" || v === 0) return;
    SIDE = v > 0 ? 1 : -1;
    side_pinned = true;
}

function ghost_position(a) {
    return 0.5 + SIDE * POS_SPREAD * smoothstep(0.1, 0.8, a);
}

function placement(a, layer, n) {
    if (ablation_mode !== "off") return { pan: 0.5 };
    var home = ghost_position(a);
    var leave = smoothstep(0.8, 0.95, a);
    var wall = WALL_WIDTH * smoothstep(0.45, 0.6, a) * (1 - leave);
    var off = 0;
    if (n > 1 && layer > 0) {
        var k = Math.min(layer, LAYER_SIGNS.length - 1);
        off = LAYER_SIGNS[k] * wall + SIDE * 0.05 * layer * leave;
    }
    var jitter = (Math.random() * 2 - 1) * POS_JITTER;
    return { pan: Math.max(0.05, Math.min(0.95, home + off + jitter)) };
}

// The mirror double stands opposite the voice: reflected about the centre
// and at least MIRROR_SPREAD from it, so a voice in the middle gets its
// double to one side instead of comb-filtering against itself.
var MIRROR_SPREAD = 0.4;

function mirror_pan(pan) {
    var d = 0.5 - pan;
    if (Math.abs(d) < MIRROR_SPREAD) d = (d < 0 ? -1 : (d > 0 ? 1 : SIDE)) * MIRROR_SPREAD;
    return Math.max(0.02, Math.min(0.98, 0.5 + d));
}

// ── III: the chroma sieve (ss_sieve) ──────────────────────────
// The phrase was chosen by its chroma; in Act 3 only the chord's chroma
// of it sounds. ss_sieve (pfft~ 4096) multiplies the spectrum of the ring
// bus by a mask from buffer~ ss_chroma_sieve: 1 where a bin's pitch class
// is a tone of the chord in force, falling off by a gaussian of 0.35
// semitone (wider at low frequencies, where one bin spans more than a
// semitone), 0 elsewhere. It is a mask on her own spectrum, so her
// formants, vibrato and breath shape stay on what passes. The chord in
// force is hers while she plays and the ghost's own progression when she
// rests (current_pcs); before any chord, the recalled phrase's chroma.
// A comb bank was tried first: with the narrow teeth a ringing comb needs,
// a sung voice with vibrato hardly excites it — what came out was a faint
// hum, not her voice on the chord.

var SIEVE_BUFFER = "ss_chroma_sieve";
var SIEVE_FFT = 4096;
var SIEVE_SIGMA = 0.35;        // semitones
var SIEVE_LO_HZ = 70;
var SIEVE_HI_HZ = 7000;
var sieve_buf = null;
var last_sieve_key = "";

function chroma_pcs(chroma) {
    if (!chroma) return null;
    var mx = 0;
    for (var i = 0; i < 12; i++) mx = Math.max(mx, chroma[i]);
    if (!(mx > 0)) return null;
    var idx = [];
    for (var i = 0; i < 12; i++) if (chroma[i] >= 0.6 * mx) idx.push(i);
    idx.sort(function(x, y) { return chroma[y] - chroma[x]; });
    return idx.slice(0, 3);
}

function chord_pcs(notes) {
    var ps = [];
    for (var k in notes) { if (notes.hasOwnProperty(k)) ps.push(parseInt(k, 10)); }
    ps.sort(function(x, y) { return x - y; });
    var pcs = [];
    for (var i = 0; i < ps.length; i++) {
        var pc = ((ps[i] % 12) + 12) % 12;
        if (pcs.indexOf(pc) < 0) pcs.push(pc);
    }
    return pcs;
}

function ring_pcs_for(seg_id) {
    if (current_pcs && current_pcs.length) return current_pcs;
    return chroma_pcs(seg_chromas[seg_id]);
}

// one value per bin (0 .. SIEVE_FFT/2 - 1)
function sieve_mask(pcs, rate) {
    var n = SIEVE_FFT / 2;
    var mask = [];
    for (var k = 0; k < n; k++) {
        var f = k * rate / SIEVE_FFT;
        if (f < SIEVE_LO_HZ || f > SIEVE_HI_HZ || !pcs || !pcs.length) { mask.push(0); continue; }
        var midi = 69 + 12 * Math.log(f / 440) / Math.LN2;
        var bin_st = 12 * Math.log((f + rate / SIEVE_FFT) / f) / Math.LN2;
        var sigma = Math.max(SIEVE_SIGMA, bin_st);
        var pc = ((midi % 12) + 12) % 12;
        var best = 12;
        for (var i = 0; i < pcs.length; i++) {
            var d = Math.abs(pc - pcs[i]);
            d = Math.min(d, 12 - d);
            if (d < best) best = d;
        }
        mask.push(Math.exp(-(best / sigma) * (best / sigma)));
    }
    return mask;
}

function send_ring(pcs, a) {
    if (!pcs || !pcs.length) return;
    var key = pcs_key(pcs) + "/" + sr;
    if (key === last_sieve_key) return;
    last_sieve_key = key;
    if (!sieve_buf) sieve_buf = new Buffer(SIEVE_BUFFER);
    var m = sieve_mask(pcs, sr);
    for (var k = 0; k < m.length; k++) sieve_buf.poke(1, k, m[k]);
    outlet(3, "sieve", pcs_bits(pcs));
}

// A voice taken over while it still sounds would jump its playhead under
// full gain and click: it is first faded to 0 in STEAL_FADE_MS, and the
// new phrase starts STEAL_WAIT_MS later.
var STEAL_FADE_MS = 5;
var STEAL_WAIT_MS = 6;

function play_now(seg_id, waited_ms, source, strat, scale, place) {
    if (source === undefined) source = recall_source;
    if (strat === undefined)  strat  = STRATEGY;
    if (scale === undefined)  scale  = 1;
    if (place === undefined)  place  = { layer: 0, n: 1, pcs: ring_pcs_for(seg_id) };
    var seg = segments[seg_id];
    if (!seg) {
        post("ss.recall: segment not found: " + seg_id + "\n");
        return;
    }

    var voice_idx = allocate_voice();
    var stolen = voice_active[voice_idx];

    // cancel pending release if this voice was stolen
    if (voice_tasks[voice_idx] !== null) {
        voice_tasks[voice_idx].cancel();
        voice_tasks[voice_idx] = null;
    }
    voice_active[voice_idx] = true;

    if (stolen) {
        outlet(1, "target", voice_idx + 1);
        outlet(1, "gainL", 0, STEAL_FADE_MS);
        outlet(1, "gainR", 0, STEAL_FADE_MS);
        outlet(1, "mgainL", 0, STEAL_FADE_MS);
        outlet(1, "mgainR", 0, STEAL_FADE_MS);
        var st = new Task(function() {
            voice_tasks[voice_idx] = null;
            start_voice(voice_idx, seg_id, seg, waited_ms, source, strat, scale, place);
        });
        st.schedule(STEAL_WAIT_MS);
        voice_tasks[voice_idx] = st;
        return;
    }
    start_voice(voice_idx, seg_id, seg, waited_ms, source, strat, scale, place);
}

function start_voice(voice_idx, seg_id, seg, waited_ms, source, strat, scale, place) {
    outlet(1, "mute", voice_idx + 1, 0);

    var start_ms = (seg.start / sr) * 1000;
    var dur_ms   = (seg.length / sr) * 1000;
    var end_ms   = start_ms + dur_ms;

    var gain = 0.3 + autonomy_level * 0.5;
    if (ablation_mode === "off") gain += Math.random() * 0.1 - 0.05;
    gain = Math.max(0.1, Math.min(1.0, gain)) * scale;

    var pan = placement(autonomy_level, place.layer, place.n).pan;
    var gainL = gain * Math.cos(pan * Math.PI * 0.5);
    var gainR = gain * Math.sin(pan * Math.PI * 0.5);
    var mp = mirror_pan(pan);

    var fx = fx_params(autonomy_level, FX_DEPTH);
    if (fx.ring > 0 && source !== "layer") send_ring(place.pcs, autonomy_level);

    // outlet 1 → poly~ ss_voice: target voice, then its settings, then
    // jump/ramp. Gains are line~ lists (target, ms).
    outlet(1, "target", voice_idx + 1);
    outlet(1, "gainL", gainL, 30);
    outlet(1, "gainR", gainR, 30);
    outlet(1, "mgainL", gain * Math.cos(mp * Math.PI * 0.5), 30);
    outlet(1, "mgainR", gain * Math.sin(mp * Math.PI * 0.5), 30);
    outlet(1, "mirror", fx.mirror);
    outlet(1, "erode", seg.p_ok ? fx.erode : 0);
    outlet(1, "ring", fx.ring);
    outlet(1, "ghost", fx.ghost);
    outlet(1, "smear", fx.smear);
    outlet(1, "send", fx.send);
    outlet(1, "jump", start_ms);
    outlet(1, "ramp", end_ms, dur_ms);

    if (source === "proactive" || source === "assoc") {
        line_end_ms = elapsed_ms + dur_ms;
        // the request was scheduled before this phrase's length was known
        // (kdtree, beat): in Act 4 the next one waits for it here
        if (autonomy_level >= LINE_FROM) next_proactive_ms = Math.max(next_proactive_ms, line_end_ms - LINE_OVERLAP_MS);
    }
    record_recall(seg_id, source === "layer");
    if (source !== "layer") last_recalled_desc = seg_descs[seg_id] || null;

    var tension = compute_tension(seg_id);
    outlet(2, "/ss/recall", seg_id, seg.timestamp_ms, autonomy_level, pan);
    outlet(2, "/ss/recall/tension", tension);
    outlet(2, "/ss/recall/quantize", waited_ms);
    outlet(2, "/ss/log/recall", seg_id, strat, voice_idx + 1, autonomy_level, pan, dur_ms, tension, source);
    // v3 columns kept in place (shadow and dissolve are no longer used: 0)
    outlet(2, "/ss/log/fx", seg_id, voice_idx + 1, FX_DEPTH, fx.smear, 0, fx.send, fx.erode, 0,
           fx.mirror, fx.ring, fx.ghost);

    var t = new Task(make_releaser(voice_idx));
    t.schedule(Math.max(0, dur_ms - VOICE_FADE_LEAD_MS));
    voice_tasks[voice_idx] = t;
}

// ── segment registry ───────────────────────────────────────────

function segment(id, start, length, ts_ms) {
    if (first_seg_ts < 0) {
        first_seg_ts = ts_ms;
        elapsed_ms = 0;
    }
    segments[id] = {
        start: start,
        length: length,
        timestamp_ms: ts_ms - first_seg_ts,
        ready: false,             // set by seg_ready from ss.listener
        p_ok: false
    };
    seg_ids.push(id);
    seg_count = seg_ids.length;
}

// ── strategy switch ────────────────────────────────────────────

function strategy(s) {
    s = s.toString().toLowerCase();
    if (s === "auto") {
        strategy_pinned = false;
        apply_act_strategy();
        post("ss.recall: strategy follows the acts\n");
        log_config();
        return;
    }
    if (s === "m" || s === "r" || s === "a" || s === "h") {
        strategy_pinned = true;
        STRATEGY = s;
        outlet(3, "strategy", STRATEGY_NAMES[s]);
        post("ss.recall: strategy → " + STRATEGY_NAMES[s] + "\n");
        log_config();
    }
}

// ── ablation: one message per condition ────────────────────────
// `ablation r|a|h` makes every recall identical except for which phrase
// is chosen: that strategy pinned, processing 0, one layer, no proactive
// recall (so no progression continuation, no associative leap), the voice
// in the centre, no random gain. Beat sync is left as it is (the same in
// every condition). `ablation off` restores what was set before and lets
// the acts choose the strategy again. /ss/log/config records the state at
// every change, so the log says under which condition each recall ran.

var ablation_mode = "off";
var ablation_saved = null;

function ablation(m) {
    m = m.toString().toLowerCase();
    if (m === "r" || m === "a" || m === "h") {
        if (ablation_mode === "off") {
            ablation_saved = { fx: FX_DEPTH, layers: MAX_LAYERS, proactive: proactive_on };
        }
        ablation_mode = m;
        FX_DEPTH = 0;
        MAX_LAYERS = 1;
        proactive_on = false;
        strategy_pinned = true;
        STRATEGY = m;
        outlet(3, "strategy", STRATEGY_NAMES[m]);
        outlet(3, "fx_depth", 0);
        post("ss.recall: ablation " + m + "\n");
        log_config();
    } else if (m === "off") {
        if (ablation_saved) {
            FX_DEPTH = ablation_saved.fx;
            MAX_LAYERS = ablation_saved.layers;
            proactive_on = ablation_saved.proactive;
            ablation_saved = null;
        }
        ablation_mode = "off";
        outlet(3, "fx_depth", FX_DEPTH);
        post("ss.recall: ablation off\n");
        strategy("auto");               // logs the config
    }
}

function log_config() {
    outlet(2, "/ss/log/config", elapsed_ms, ablation_mode, STRATEGY, strategy_pinned ? 1 : 0,
           FX_DEPTH, MAX_LAYERS, beat_sync ? 1 : 0);
}

// ── autonomy / act input ───────────────────────────────────────

function autonomy(val) {
    autonomy_level = Math.max(0, Math.min(1, val));
    elapsed_ms += 100;

    layer_tick++;
    if (layer_tick >= LAYER_REPORT_TICKS) {
        layer_tick = 0;
        report_layers();
    }

    if (proactive_on && current_act >= 3 && seg_count >= 2 && progression.length > 0) {
        proactive_tick();
    }
}

function act(n) {
    current_act = Math.max(1, Math.min(4, Math.round(n)));
    apply_act_strategy();
}

// ── memory layers: classification + availability ──────────────
// Order matters: a segment from the first 30s is "immediate" while it
// is fresh and only becomes "origin" after that — otherwise Act 1
// (which needs immediate, forbids origin) would have nothing to play.

function classify(seg) {
    var age = elapsed_ms - seg.timestamp_ms;
    if (age < IMMEDIATE_WINDOW_MS)                 return "immediate";
    if (seg.timestamp_ms <= ORIGIN_DURATION_MS)    return "origin";
    if (age < RECENT_MAX_AGE_MS)                   return "recent";
    return "old";
}

function layer_available(layer) {
    if (layer === "immediate") return current_act <= 2;
    if (layer === "origin")    return current_act >= 2;
    if (layer === "recent")    return true;
    return autonomy_level > 0.4;   // old
}

function is_available(seg_id) {
    var seg = segments[seg_id];
    if (!seg || !seg.ready) return false;
    return layer_available(classify(seg));
}

function report_layers() {
    var counts = { immediate: 0, origin: 0, recent: 0, old: 0 };
    var available = 0;
    for (var i = 0; i < seg_ids.length; i++) {
        var layer = classify(segments[seg_ids[i]]);
        counts[layer]++;
        if (layer_available(layer)) available++;
    }
    outlet(3, "layers", counts.origin, counts.recent, counts.immediate, counts.old);
    outlet(3, "available", available);
    outlet(2, "/ss/memory/layers", counts.origin, counts.recent, counts.immediate);
    outlet(2, "/ss/memory/total", seg_ids.length);
    outlet(2, "/ss/memory/available", available);
    outlet(2, "/ss/log/memory", elapsed_ms, current_act, autonomy_level,
           counts.origin, counts.recent, counts.immediate, available);
}

function get_available_ids() {
    var available = [];
    for (var i = 0; i < seg_ids.length; i++) {
        if (is_available(seg_ids[i])) available.push(seg_ids[i]);
    }
    return available;
}

// ── utilities ──────────────────────────────────────────────────

// only a positive number is a rate (see ss_listener_logic.js)
function set_samplerate(v) {
    if (typeof v !== "number" || !(v > 0)) return;
    sr = v;
}

function clear() {
    segments = {};
    seg_ids  = [];
    seg_count = 0;
    elapsed_ms = 0;
    layer_tick = 0;
    first_seg_ts = -1;
    current_act = 1;
    apply_act_strategy();
    init_voices();
    NOTE_HOLD = {};
    pending_chord = null;
    if (chord_timer !== null) { chord_timer.cancel(); chord_timer = null; }
    recent_recalls = [];
    last_recalled_id = null;
    last_recalled_desc = null;
    seg_chromas = {};
    seg_descs = {};
    last_query_chroma = null;
    last_query_tiv = null;
    last_chord_ms = 0;
    next_proactive_ms = 0;
    recall_source = "chord";
    progression = [];
    ghost_pos = -1;
    line_end_ms = 0;
    current_pcs = null;
    last_sieve_key = "";
    if (!side_pinned) SIDE = Math.random() < 0.5 ? -1 : 1;   // a new take: the ghost picks its side
    pending = [];
    if (beat_timeout !== null) { beat_timeout.cancel(); beat_timeout = null; }
    post("ss.recall: cleared\n");
    log_config();
}

function loadbang() {
    // sample rate arrives via set_samplerate from [adstatus sr] in the patch
    init_voices();
    query_buf = new Buffer("_query_chroma");
    query_buf.send("sizeinsamps", 12);
    sieve_buf = new Buffer(SIEVE_BUFFER);
    sieve_buf.send("sizeinsamps", SIEVE_FFT / 2);
    post("ss.recall: ready (strategy=" + STRATEGY + ", voices=" + MAX_VOICES + ")\n");
    log_config();
}
