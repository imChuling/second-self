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
            strategy <r|a|h>          (switch recall strategy)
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
            set_fx_depth <0.-1.>      (scales all five processes; 0 = bypass,
                                       output identical to plain playback)

    Outlets:
        0 — to fluid.kdtree~: query messages
        1 — playback: mute <voice> <0|1> (poly~) · target / gainL / gainR /
            smear / shadow / send / erode / dissolve / jump / ramp (to poly~ ss_voice)
        2 — to OSC: /ss/recall/*, /ss/memory/*, /ss/log/*
        3 — status: strategy <name>, match <id> <n>,
                    layers <origin> <recent> <immediate> <old>, available <n>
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

var STRATEGY = "h";            // "r" = random, "a" = age+energy, "h" = harmony
var autonomy_level = 0.0;
var current_act = 1;
var elapsed_ms  = 0;

// ── memory layers ──────────────────────────────────────────────
// No eviction: ss.listener's record~ is non-looping, so after
// BUFFER_MS (5 min) recording simply stops and no segment ever
// points at overwritten audio.
var ORIGIN_DURATION_MS   = 30000;   // segments recorded in the first 30s
var IMMEDIATE_WINDOW_MS  = 5000;    // age < 5s
var RECENT_MAX_AGE_MS    = 60000;   // age < 60s
var LAYER_REPORT_TICKS   = 5;       // 5 × 100ms autonomy ticks = 500ms
var layer_tick = 0;

// ── anti-repetition (inspired by Concatenator's r-cutoff) ─────
var RECENT_RECALL_SIZE = 4;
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

function compute_conflict(query_chroma, candidate_chroma) {
    var conflict = 0;
    for (var i = 0; i < 12; i++) {
        if (query_chroma[i] > 0.01) {
            var above = (i + 1) % 12;
            var below = (i + 11) % 12;
            conflict += query_chroma[i] * candidate_chroma[above];
            conflict += query_chroma[i] * candidate_chroma[below];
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
var recall_source = "chord";   // chord | proactive | assoc — for /ss/log/recall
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
var ACT_STRATEGIES = { 1: "r", 2: "a", 3: "h", 4: "h" };
var STRATEGY_NAMES = { r: "Random", a: "Age+Energy", h: "Harmony" };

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
    voice_active = [];
    voice_tasks  = [];
    for (var i = 0; i < MAX_VOICES; i++) {
        voice_active.push(false);
        voice_tasks.push(null);
    }
    voice_counter = 0;
    outlet(1, "mute", 0, 1);       // 0 = every voice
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
        outlet(1, "gainL", 0);
        outlet(1, "gainR", 0);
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

    if (STRATEGY === "r") {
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

function record_recall(seg_id) {
    recent_recalls.push(seg_id);
    if (recent_recalls.length > RECENT_RECALL_SIZE) {
        recent_recalls.shift();
    }
    last_recalled_id = seg_id;
}

// ── R strategy: random ─────────────────────────────────────────

function do_random_recall() {
    var pool = filter_recent(get_available_ids());
    if (pool.length === 0) return;
    var idx = Math.floor(Math.random() * pool.length);
    trigger_playback(pool[idx]);
}

// ── A strategy: prefer recent + energy-matched ─────────────────

function do_age_recall() {
    var pool = filter_recent(get_available_ids());
    if (pool.length === 0) return;
    var pool_start = Math.floor(pool.length * 0.4);
    var idx = pool_start + Math.floor(Math.random() * (pool.length - pool_start));
    trigger_playback(pool[idx]);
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
    trigger_playback(best_id);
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

function trigger_playback(seg_id) {
    if (!beat_sync) {
        play_now(seg_id, 0);
        return;
    }
    pending.push({ id: seg_id, requested_ms: elapsed_ms });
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
        play_now(q[i].id, elapsed_ms - q[i].requested_ms);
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
// One continuous arc driven by autonomy, scaled by FX_DEPTH:
//   smear  — grain scatter (ms) around the playhead: the memory frays
//   shadow — mix of an octave-down double; pitch classes are kept, so
//            the harmony the kdtree matched is not changed
//   send   — send into ss_reverb: the ghost moves away
//   erode  — dry - k * P, P = the segment's percussive part (fluid.bufhpss~
//            in ss.listener): consonants and breath fall away, the speaker
//            becomes a timbre
//   dissolve — send into ss_dissolve (pfft~: magnitudes slide, phases are
//            re-drawn): the memory melts into its own spectrum
// Mirror (low autonomy) is dry, close and unprocessed; transformation
// (high autonomy) adds scatter, then the shadow. The curves are spread
// so that 0.3-0.7, where a performance spends most of its time, moves
// in graded steps. In ss_voice the grain cloud is mixed in at
// wet = 0.8 * smear / 140 and fades in after each onset; the shadow
// fades in over 350ms. Every term is 0 at depth 0, where ss_voice
// passes plain play~ through unchanged.

var FX_DEPTH      = 1.0;
var SMEAR_MAX_MS  = 140;
var SHADOW_MAX    = 0.55;
var SEND_MAX      = 0.5;
var ERODE_MAX     = 0.9;
var DISSOLVE_MAX  = 0.6;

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
        smear:  depth * SMEAR_MAX_MS * smoothstep(0.15, 0.9, a),
        shadow: depth * SHADOW_MAX   * smoothstep(0.45, 0.95, a),
        send:   depth * SEND_MAX     * smoothstep(0.1, 0.8, a),
        erode:  depth * ERODE_MAX    * smoothstep(0.35, 0.95, a),
        dissolve: depth * DISSOLVE_MAX * smoothstep(0.5, 1.0, a)
    };
}

function set_fx_depth(v) {
    if (typeof v !== "number") return;
    FX_DEPTH = Math.max(0, Math.min(1, v));
    outlet(3, "fx_depth", FX_DEPTH);
    post("ss.recall: fx depth " + FX_DEPTH + "\n");
}

// ── playback ───────────────────────────────────────────────────
//    outlet 1 → poly~ ss_voice:
//      "target <n>"        → address voice n
//      "gainL/gainR <f>"   → per-voice stereo gains
//      "jump <ms>"         → line~ jumps to start position
//      "ramp <ms> <ms>"    → line~ ramps to end position over duration

function play_now(seg_id, waited_ms) {
    var seg = segments[seg_id];
    if (!seg) {
        post("ss.recall: segment not found: " + seg_id + "\n");
        return;
    }

    var voice_idx = allocate_voice();

    // cancel pending release if this voice was stolen
    if (voice_tasks[voice_idx] !== null) {
        voice_tasks[voice_idx].cancel();
        voice_tasks[voice_idx] = null;
    }
    voice_active[voice_idx] = true;
    outlet(1, "mute", voice_idx + 1, 0);

    var start_ms = (seg.start / sr) * 1000;
    var dur_ms   = (seg.length / sr) * 1000;
    var end_ms   = start_ms + dur_ms;

    var base_gain = 0.3 + autonomy_level * 0.5;
    var gain = base_gain + (Math.random() * 0.1 - 0.05);
    gain = Math.max(0.1, Math.min(1.0, gain));

    var spread = autonomy_level * 0.4;
    var pan = 0.5 + (Math.random() * 2 - 1) * spread;
    pan = Math.max(0.05, Math.min(0.95, pan));

    var angle = pan * Math.PI * 0.5;
    var gainL = gain * Math.cos(angle);
    var gainR = gain * Math.sin(angle);

    // outlet 1 → poly~ ss_voice: target voice, then send commands
    outlet(1, "target", voice_idx + 1);
    outlet(1, "gainL", gainL);
    outlet(1, "gainR", gainR);
    var fx = fx_params(autonomy_level, FX_DEPTH);
    outlet(1, "smear", fx.smear);
    outlet(1, "shadow", fx.shadow);
    outlet(1, "send", fx.send);
    outlet(1, "erode", fx.erode);
    outlet(1, "dissolve", fx.dissolve);
    outlet(1, "jump", start_ms);
    outlet(1, "ramp", end_ms, dur_ms);

    record_recall(seg_id);
    last_recalled_desc = seg_descs[seg_id] || null;

    var tension = compute_tension(seg_id);
    outlet(2, "/ss/recall", seg_id, seg.timestamp_ms, autonomy_level, pan);
    outlet(2, "/ss/recall/tension", tension);
    outlet(2, "/ss/recall/quantize", waited_ms);
    outlet(2, "/ss/log/recall", seg_id, STRATEGY, voice_idx + 1, autonomy_level, pan, dur_ms, tension, recall_source);
    outlet(2, "/ss/log/fx", seg_id, voice_idx + 1, FX_DEPTH, fx.smear, fx.shadow, fx.send, fx.erode, fx.dissolve);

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
    if (s === "r" || s === "a" || s === "h") {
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
    var s = ACT_STRATEGIES[current_act];
    if (s && s !== STRATEGY) {
        STRATEGY = s;
        outlet(3, "strategy", STRATEGY_NAMES[s]);
        post("ss.recall: act " + current_act + " → strategy " + STRATEGY_NAMES[s] + "\n");
    }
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
