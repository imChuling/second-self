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
            seg_desc <id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>
            onset_notify <count>      (on the ss_segment bus — ignored here)
            recall_result <id>        (from fluid.kdtree~ query result)
            beat                      (from metro 4n @quantize 4n — Live transport beat)
            set_beat_sync <0|1>       (default 1: playback waits for the next beat)
            set_beat_timeout <ms>     (play anyway if no beat arrives; default 1500)
            set_samplerate <sr>
            set_max_layers <1-4>      (how many compatible phrases one chord may
                                       bring back at once; default 3, 1 = off)
            set_fx_depth <0.-1.>      (scales all five processes; 0 = bypass,
                                       output identical to plain playback)

    Outlets:
        0 — to fluid.kdtree~: query messages
        1 — playback: mute <voice> <0|1> (poly~) · target / gainL / gainR /
            smear / shadow / send / erode / dissolve / jump / ramp (to poly~ ss_voice)
        2 — to OSC: /ss/recall/*, /ss/memory/*, /ss/log/*
        3 — status: strategy <name>, match <id> <n>,
                    layers <origin> <recent> <immediate> <old>, available <n>,
                    ring_delay/ring_fb/ring_gain <8 values> → ss_resonance
                    (the chord-tuned comb bank on the ring bus)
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
var last_proactive_ms = 0;
var PROACTIVE_SILENCE_MS = 3000;
var PROACTIVE_INTERVAL_MS = 2000;

function attempt_proactive() {
    if (elapsed_ms - last_proactive_ms < PROACTIVE_INTERVAL_MS) return;
    if (seg_count < 2) return;
    last_proactive_ms = elapsed_ms;

    // at high autonomy with a recent recall, try associative jump
    // to the harmonically most distant available segment — 物化
    if (autonomy_level > 0.6 && last_recalled_id !== null) {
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
    ring_pcs = chord_pcs(notes);   // the resonance follows the chord played, whatever the strategy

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
    last_query_chroma = chroma;

    var tiv = chroma_to_tiv(chroma);
    last_query_tiv = tiv;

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

function layers_for(a) {
    var n = 1;
    if (a >= 0.4) n = 2;
    if (a >= 0.6) n = 3;
    return Math.max(1, Math.min(MAX_LAYERS, n));
}

function set_max_layers(v) {
    if (typeof v !== "number") return;
    MAX_LAYERS = Math.max(1, Math.min(4, Math.round(v)));
    post("ss.recall: max layers " + MAX_LAYERS + "\n");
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
}

function set_beat_timeout(ms) {
    BEAT_TIMEOUT_MS = Math.max(0, ms);
}

// ── voice processing (the "sound family") ─────────────────────
// One continuous arc driven by autonomy, scaled by FX_DEPTH. Everything
// that sounds is the singer's own recording, or is tuned / driven by it
// (her pitch and loudness, her chord). Each act has its own protagonist,
// and what leads in one act gives way in the next:
//
//   Act 1 Mirror (a ~0.1)    mirror — a double of the voice on the opposite
//                            side, 12ms behind and drifting further behind
//                            (≈ −8 cents) over the phrase: the mirror is
//                            already a little late.
//   Act 2 Trace (a ~0.3)     the lag grows into an echo (≈120ms) with a
//                            second footprint (trail); smear — the body
//                            cloud frays the phrase; the ghost steps aside.
//   Act 3 Wall (a ~0.6)      ring — the voices excite a comb bank tuned to
//                            the chord being played (ss_resonance): the
//                            harmony that chose the phrase now also makes
//                            it ring; shadow (octave below), erode, layers
//                            spread across the field.
//   Act 4 Departure (a ~0.9) ghost — a pure-tone double that follows her
//                            pitch and loudness (fluid.pitch~/loudness~ on
//                            the recording): the words fall away, the
//                            melody stays (离形得似); freeze — each phrase's
//                            ending is held in ss_freeze and decays over
//                            seconds, so the endings pile up into a held
//                            chord of her voice; dissolve; air (distance
//                            low-pass); the ghost walks away to the side.
//
// v3 terms (smear, shadow, send, erode, dissolve) keep their meaning; the
// cloud and the shadow now give way in Act 4. Every term is 0 at depth 0,
// where ss_voice passes plain play~ through unchanged.

var FX_DEPTH      = 1.0;
var SMEAR_MAX_MS  = 140;
var SHADOW_MAX    = 0.55;
var SEND_MAX      = 0.5;
var ERODE_MAX     = 0.9;
var DISSOLVE_MAX  = 0.6;
var MIRROR_MAX    = 0.55;
var TRAIL_MAX     = 0.45;
var RING_MAX      = 0.8;
var GHOST_MAX     = 0.5;
var FREEZE_MAX    = 0.7;
var AIR_MAX       = 0.8;

function smoothstep(lo, hi, x) {
    if (x <= lo) return 0;
    if (x >= hi) return 1;
    var t = (x - lo) / (hi - lo);
    return t * t * (3 - 2 * t);
}

function fx_params(a, depth) {
    a = Math.max(0, Math.min(1, a));
    depth = Math.max(0, Math.min(1, depth));
    var leave  = smoothstep(0.85, 1.0, a);           // Act 4: earlier leads give way
    var unmirror = 1 - smoothstep(0.45, 0.65, a);     // the double belongs to Acts 1-2
    return {
        smear:  depth * SMEAR_MAX_MS * smoothstep(0.15, 0.9, a) * (1 - 0.5 * leave),
        shadow: depth * SHADOW_MAX   * smoothstep(0.45, 0.95, a) * (1 - 0.4 * leave),
        send:   depth * SEND_MAX     * smoothstep(0.1, 0.8, a),
        erode:  depth * ERODE_MAX    * smoothstep(0.35, 0.95, a),
        dissolve: depth * DISSOLVE_MAX * smoothstep(0.5, 1.0, a),
        mirror: depth * MIRROR_MAX * unmirror,
        lag:    12 + 110 * smoothstep(0.12, 0.42, a),
        trail:  depth * TRAIL_MAX * smoothstep(0.2, 0.45, a) * unmirror,
        ring:   depth * RING_MAX * smoothstep(0.35, 0.7, a) * (1 - 0.6 * leave),
        ghost:  depth * GHOST_MAX * smoothstep(0.7, 0.95, a),
        freeze: depth * FREEZE_MAX * smoothstep(0.65, 0.95, a),
        air:    depth * AIR_MAX * smoothstep(0.75, 1.0, a)
    };
}

function set_fx_depth(v) {
    if (typeof v !== "number") return;
    FX_DEPTH = Math.max(0, Math.min(1, v));
    outlet(3, "fx_depth", FX_DEPTH);
    post("ss.recall: fx depth " + FX_DEPTH + "\n");
}

// ── space: where the ghost stands ─────────────────────────────
// Act 1 at the singer's side (centre), Act 2 a step aside to SIDE, Act 3
// back around her as a wall — layers spread left and right of the main
// recall — and Act 4 away to the far SIDE, each phrase drifting further
// out and fading a little while it plays. At depth 0 placement is the v3
// random spread, so ablation runs see the same space in every condition.

var SIDE = 1;                          // +1 right, -1 left
var LAYER_OFFSETS = [0, 0.5, -0.5, 0.25];

function set_side(v) {
    if (typeof v !== "number" || v === 0) return;
    SIDE = v > 0 ? 1 : -1;
}

// The mirror double stands opposite the voice: reflected about the centre
// and at least MIRROR_SPREAD from it, so a voice in the middle (Act 1)
// gets its double at the side (no comb filtering against itself) and a
// voice stepped aside (Act 2) throws its echo across the stage.
var MIRROR_SPREAD = 0.4;

function mirror_pan(pan) {
    var d = 0.5 - pan;
    if (Math.abs(d) < MIRROR_SPREAD) d = (d < 0 ? -1 : (d > 0 ? 1 : SIDE)) * MIRROR_SPREAD;
    return Math.max(0.02, Math.min(0.98, 0.5 + d));
}

function placement(a, depth, layer, n) {
    if (depth <= 0) {
        var spread = a * 0.4;
        var p = 0.5 + (Math.random() * 2 - 1) * spread;
        return { pan: Math.max(0.05, Math.min(0.95, p)), drift: 0, fade: 0 };
    }
    var aside = smoothstep(0.15, 0.45, a) * (1 - smoothstep(0.5, 0.7, a));
    var away  = smoothstep(0.75, 1.0, a);
    var home  = 0.5 + SIDE * depth * (0.3 * aside + 0.4 * away);
    var width = depth * 0.8 * smoothstep(0.45, 0.75, a) * (1 - 0.7 * away);
    var off   = n > 1 ? LAYER_OFFSETS[Math.min(layer, LAYER_OFFSETS.length - 1)] * width : 0;
    var jitter = (Math.random() * 2 - 1) * 0.04 * depth;
    var pan = Math.max(0.05, Math.min(0.95, home + off + jitter));
    return { pan: pan, drift: SIDE * 0.15 * depth * away, fade: 0.3 * depth * away };
}

// ── resonance tuning (ss_resonance) ───────────────────────────
// The chord's pitch classes, up to four, each in two octaves (MIDI 48-59
// and 60-71) on eight comb filters. Odd channels go left, even right, and
// each pitch class sits on both sides in different octaves. Feedback is set
// per comb so every string rings for the same RT60; the input gain is
// (1 - fb), so a comb passes its harmonics at unity and the rest falls
// away. Without a chord (a proactive recall) the tuning comes from the
// recalled phrase's own chroma.

var ring_pcs = null;                   // pitch classes of the last chord played
var RING_T60_S = 1.6;
var RING_ORDER = [[0, 0], [1, 0], [2, 0], [3, 0], [1, 1], [0, 1], [3, 1], [2, 1]];  // [pc index, octave]
var last_ring_key = "";

function chord_pcs(notes) {
    var ps = [];
    for (var k in notes) { if (notes.hasOwnProperty(k)) ps.push(parseInt(k, 10)); }
    ps.sort(function(x, y) { return x - y; });
    var pcs = [];
    for (var i = 0; i < ps.length && pcs.length < 4; i++) {
        var pc = ((ps[i] % 12) + 12) % 12;
        if (pcs.indexOf(pc) < 0) pcs.push(pc);
    }
    return pcs;
}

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

function ring_pcs_for(seg_id) {
    if (recall_source === "chord" || recall_source === "layer" || recall_source === "fallback") {
        if (ring_pcs && ring_pcs.length) return ring_pcs;
    }
    return chroma_pcs(seg_chromas[seg_id]) || ring_pcs;
}

function ring_tuning(pcs, t60_s) {
    var delay = [], fb = [], gain = [];
    for (var c = 0; c < 8; c++) {
        var pi = RING_ORDER[c][0], oct = RING_ORDER[c][1];
        if (!pcs || pi >= pcs.length) { delay.push(5); fb.push(0); gain.push(0); continue; }
        var midi = 48 + 12 * oct + pcs[pi];
        var f = 440 * Math.pow(2, (midi - 69) / 12);
        var d = 1000 / f;
        var g = Math.pow(10, -3 * d / (1000 * t60_s));
        delay.push(d); fb.push(g); gain.push(1 - g);
    }
    return { delay: delay, fb: fb, gain: gain };
}

function send_ring(pcs, a) {
    if (!pcs || !pcs.length) return;
    var t60 = RING_T60_S + 2.0 * smoothstep(0.6, 1.0, a);   // longer strings as she leaves
    var key = pcs.join(",") + "/" + t60.toFixed(2);
    if (key === last_ring_key) return;
    last_ring_key = key;
    var t = ring_tuning(pcs, t60);
    outlet(3, ["ring_delay"].concat(t.delay));
    outlet(3, ["ring_fb"].concat(t.fb));
    outlet(3, ["ring_gain"].concat(t.gain));
}

// ── playback ───────────────────────────────────────────────────
//    outlet 1 → poly~ ss_voice:
//      "target <n>"        → address voice n
//      "gainL/gainR <f>"   → per-voice stereo gains
//      "jump <ms>"         → line~ jumps to start position
//      "ramp <ms> <ms>"    → line~ ramps to end position over duration

// A voice taken over while it still sounds would jump its playhead under
// full gain and click: it is first faded to 0 in STEAL_FADE_MS, and the
// new phrase starts STEAL_WAIT_MS later.
var STEAL_FADE_MS = 5;
var STEAL_WAIT_MS = 6;

function play_now(seg_id, waited_ms, source, strat, scale, place) {
    if (source === undefined) source = recall_source;
    if (strat === undefined)  strat  = STRATEGY;
    if (scale === undefined)  scale  = 1;
    if (place === undefined)  place  = { layer: 0, n: 1, pcs: ring_pcs };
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

    var base_gain = 0.3 + autonomy_level * 0.5;
    var gain = base_gain + (Math.random() * 0.1 - 0.05);
    gain = Math.max(0.1, Math.min(1.0, gain)) * scale;

    var where = placement(autonomy_level, FX_DEPTH, place.layer, place.n);
    var pan = where.pan;

    var angle = pan * Math.PI * 0.5;
    var gainL = gain * Math.cos(angle);
    var gainR = gain * Math.sin(angle);

    var fx = fx_params(autonomy_level, FX_DEPTH);
    if (fx.ring > 0 && source !== "layer") send_ring(place.pcs, autonomy_level);

    // outlet 1 → poly~ ss_voice: target voice, then send commands.
    // gains are line~ lists (target, ms [, target, ms]): 30ms in, then in
    // Act 4 a slow drift outward and a little fade over the phrase
    outlet(1, "target", voice_idx + 1);
    var mp = mirror_pan(pan);
    outlet(1, "mgainL", gain * Math.cos(mp * Math.PI * 0.5), 30);
    outlet(1, "mgainR", gain * Math.sin(mp * Math.PI * 0.5), 30);
    var glide_ms = Math.max(0, dur_ms - 60);
    if (where.drift !== 0 && glide_ms > 0) {
        var pan2 = Math.max(0.02, Math.min(0.98, pan + where.drift));
        var g2 = gain * (1 - where.fade);
        outlet(1, "gainL", gainL, 30, g2 * Math.cos(pan2 * Math.PI * 0.5), glide_ms);
        outlet(1, "gainR", gainR, 30, g2 * Math.sin(pan2 * Math.PI * 0.5), glide_ms);
    } else {
        outlet(1, "gainL", gainL, 30);
        outlet(1, "gainR", gainR, 30);
    }
    outlet(1, "smear", fx.smear);
    outlet(1, "shadow", fx.shadow);
    outlet(1, "send", fx.send);
    outlet(1, "erode", fx.erode);
    outlet(1, "dissolve", fx.dissolve);
    outlet(1, "mirror", fx.mirror);
    outlet(1, "lag", fx.lag);
    outlet(1, "trail", fx.trail);
    outlet(1, "ring", fx.ring);
    outlet(1, "ghost", fx.ghost);
    outlet(1, "freeze", fx.freeze);
    outlet(1, "air", fx.air);
    outlet(1, "jump", start_ms);
    outlet(1, "ramp", end_ms, dur_ms);

    record_recall(seg_id, source === "layer");
    if (source !== "layer") last_recalled_desc = seg_descs[seg_id] || null;

    var tension = compute_tension(seg_id);
    outlet(2, "/ss/recall", seg_id, seg.timestamp_ms, autonomy_level, pan);
    outlet(2, "/ss/recall/tension", tension);
    outlet(2, "/ss/recall/quantize", waited_ms);
    outlet(2, "/ss/log/recall", seg_id, strat, voice_idx + 1, autonomy_level, pan, dur_ms, tension, source);
    outlet(2, "/ss/log/fx", seg_id, voice_idx + 1, FX_DEPTH, fx.smear, fx.shadow, fx.send, fx.erode, fx.dissolve,
           fx.mirror, fx.lag, fx.trail, fx.ring, fx.ghost, fx.freeze, fx.air);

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
        timestamp_ms: ts_ms - first_seg_ts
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
        return;
    }
    if (s === "m" || s === "r" || s === "a" || s === "h") {
        strategy_pinned = true;
        STRATEGY = s;
        outlet(3, "strategy", STRATEGY_NAMES[s]);
        post("ss.recall: strategy → " + STRATEGY_NAMES[s] + "\n");
    }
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

    if (current_act >= 3 && seg_count >= 2 && last_chord_ms > 0) {
        var silence = elapsed_ms - last_chord_ms;
        if (silence > PROACTIVE_SILENCE_MS) {
            attempt_proactive();
        }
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
    if (!seg) return false;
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
    last_proactive_ms = 0;
    recall_source = "chord";
    ring_pcs = null;
    last_ring_key = "";
    pending = [];
    if (beat_timeout !== null) { beat_timeout.cancel(); beat_timeout = null; }
    post("ss.recall: cleared\n");
}

function loadbang() {
    // sample rate arrives via set_samplerate from [adstatus sr] in the patch
    init_voices();
    query_buf = new Buffer("_query_chroma");
    query_buf.send("sizeinsamps", 12);
    post("ss.recall: ready (strategy=" + STRATEGY + ", voices=" + MAX_VOICES + ")\n");
}
