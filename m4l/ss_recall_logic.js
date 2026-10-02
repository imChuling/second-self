/*
    ss_recall_logic.js — Second Self Harmony-Aware Recall

    Core innovation: MIDI chord → chroma query → kdtree retrieval
    with R/A/H strategy switching.

    Lives inside ss.recall.maxpat as [js ss_recall_logic.js].

    Inlets:
        0 — messages:
            note <pitch> <velocity>   (from midiparse, note-on/off)
            strategy <r|a|h>          (switch recall strategy)
            autonomy <0.-1.>          (from ss.autonomy, also drives elapsed clock)
            act <1-4>                 (from ss.autonomy, for availability filtering)
            segment <id> <start> <len> <ts>  (from ss.listener)
            recall_result <id>        (from fluid.kdtree~ query result)
            set_samplerate <sr>

    Outlets:
        0 — to fluid.kdtree~: query messages
        1 — playback: play <buffer_start> <length> <gain> <pan>
        2 — to OSC/TD: /ss/recall events
        3 — status: strategy name, match info
*/

autowatch = 1;
inlets  = 1;
outlets = 4;

var sr = 44100;

// ── chord state ────────────────────────────────────────────────

var NOTE_HOLD   = {};          // { midi_pitch: true }
var chord_timer = null;
var CHORD_WINDOW_MS = 60;      // collect notes within this window

// ── strategy ───────────────────────────────────────────────────

var STRATEGY = "h";            // "r" = random, "a" = age+energy, "h" = harmony
var autonomy_level = 0.0;
var current_act = 1;
var elapsed_ms  = 0;

var ORIGIN_DURATION_MS   = 30000;
var IMMEDIATE_WINDOW_MS  = 5000;
var RECENT_MAX_AGE_MS    = 60000;

// ── segment registry (mirrors ss.listener) ─────────────────────

var segments = {};             // { id: { start, length, timestamp_ms } }
var seg_ids  = [];             // ordered list of segment IDs
var seg_count = 0;

// ── playback voice management (poly~ 8 voices) ────────────────

var MAX_VOICES   = 8;
var voice_active = [];
var voice_counter = 0;

function init_voices() {
    voice_active = [];
    for (var i = 0; i < MAX_VOICES; i++) {
        voice_active.push(false);
    }
    voice_counter = 0;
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

function make_releaser(idx) {
    return function() { voice_active[idx] = false; };
}

// ── chroma utilities ───────────────────────────────────────────

function midi_to_chroma(notes) {
    // Convert a set of MIDI note numbers to a 12-dim chroma vector.
    // Each active pitch class gets weight 1.0 (binary chroma).
    var chroma = [0,0,0,0,0,0,0,0,0,0,0,0];
    for (var pitch in notes) {
        if (notes.hasOwnProperty(pitch) && notes[pitch]) {
            var pc = parseInt(pitch) % 12;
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
        delete NOTE_HOLD[pitch];
    }

    // reset chord collection timer
    if (chord_timer !== null) {
        chord_timer.cancel();
    }

    // only trigger query on note-on (with collection window)
    if (velocity > 0) {
        chord_timer = new Task(function() {
            on_chord_ready();
        });
        chord_timer.schedule(CHORD_WINDOW_MS);
    }
}

function on_chord_ready() {
    var count = 0;
    for (var k in NOTE_HOLD) { if (NOTE_HOLD.hasOwnProperty(k)) count++; }
    if (count === 0) return;
    if (seg_count < 2) return;   // need at least 2 segments to query

    if (STRATEGY === "r") {
        do_random_recall();
    } else if (STRATEGY === "a") {
        do_age_recall();
    } else {
        do_harmony_recall();
    }
}

// ── H strategy: harmony-aware kdtree query ─────────────────────

function do_harmony_recall() {
    var chroma = midi_to_chroma(NOTE_HOLD);

    // Write query chroma to _query_chroma buffer
    var qbuf = new Buffer("_query_chroma");
    for (var i = 0; i < 12; i++) {
        qbuf.poke(1, i, chroma[i]);
    }

    // FluCoMa fluid.kdtree~ query: knearest <buffer> <k>
    outlet(0, "knearest", "_query_chroma", 5);
}

// ── R strategy: random ─────────────────────────────────────────

function do_random_recall() {
    var pool = get_available_ids();
    if (pool.length === 0) return;
    var idx = Math.floor(Math.random() * pool.length);
    trigger_playback(pool[idx]);
}

// ── A strategy: prefer recent + energy-matched ─────────────────

function do_age_recall() {
    var pool = get_available_ids();
    if (pool.length === 0) return;
    var pool_start = Math.floor(pool.length * 0.4);
    var idx = pool_start + Math.floor(Math.random() * (pool.length - pool_start));
    trigger_playback(pool[idx]);
}

// ── kdtree result handling ─────────────────────────────────────

function recall_result() {
    var args = arrayfromargs(arguments);
    if (args.length < 1) return;

    var best_id = null;
    for (var i = 0; i < args.length; i++) {
        if (is_available(args[i])) {
            best_id = args[i];
            break;
        }
    }
    if (best_id === null) best_id = args[0];

    outlet(3, "match", best_id, args.length);
    trigger_playback(best_id);
}

// ── playback trigger ───────────────────────────────────────────
//    outlet 1 sends messages directly to Max routing:
//      "jump <ms>"         → line~ jumps to start position
//      "ramp <ms> <ms>"    → line~ ramps to end position over duration
//      "gain <0.-1.>"      → *~ right inlet sets gain

function trigger_playback(seg_id) {
    var seg = segments[seg_id];
    if (!seg) {
        post("ss.recall: segment not found: " + seg_id + "\n");
        return;
    }

    var voice_idx = allocate_voice();
    voice_active[voice_idx] = true;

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
    outlet(1, "jump", start_ms);
    outlet(1, "ramp", end_ms, dur_ms);

    outlet(2, "/ss/recall", seg_id, seg.timestamp_ms, autonomy_level, pan);
    outlet(2, "/ss/log/recall", seg_id, STRATEGY, voice_idx + 1, autonomy_level, pan, dur_ms);

    var t = new Task(make_releaser(voice_idx));
    t.schedule(dur_ms + 50);
}

// ── segment registry ───────────────────────────────────────────

function segment(id, start, length, ts_ms) {
    segments[id] = {
        start: start,
        length: length,
        timestamp_ms: ts_ms
    };
    seg_ids.push(id);
    seg_count = seg_ids.length;
}

// ── strategy switch ────────────────────────────────────────────

function strategy(s) {
    s = s.toString().toLowerCase();
    if (s === "r" || s === "a" || s === "h") {
        STRATEGY = s;
        var names = { r: "Random", a: "Age+Energy", h: "Harmony" };
        outlet(3, "strategy", names[s]);
        post("ss.recall: strategy → " + names[s] + "\n");
    }
}

// ── autonomy / act input ───────────────────────────────────────

function autonomy(val) {
    autonomy_level = Math.max(0, Math.min(1, val));
    elapsed_ms += 100;
}

function act(n) {
    current_act = Math.max(1, Math.min(4, Math.round(n)));
}

// ── segment availability (mirrors ss.memory classification) ────

function is_available(seg_id) {
    var seg = segments[seg_id];
    if (!seg) return false;
    var age = elapsed_ms - seg.timestamp_ms;

    if (seg.timestamp_ms <= ORIGIN_DURATION_MS) {
        return current_act >= 2;
    } else if (age < IMMEDIATE_WINDOW_MS) {
        return current_act <= 2;
    } else if (age < RECENT_MAX_AGE_MS) {
        return true;
    } else {
        return autonomy_level > 0.4;
    }
}

function get_available_ids() {
    var available = [];
    for (var i = 0; i < seg_ids.length; i++) {
        if (is_available(seg_ids[i])) available.push(seg_ids[i]);
    }
    return available;
}

// ── utilities ──────────────────────────────────────────────────

function set_samplerate(v) { sr = v; }

function clear() {
    segments = {};
    seg_ids  = [];
    seg_count = 0;
    elapsed_ms = 0;
    current_act = 1;
    init_voices();
    NOTE_HOLD = {};
    post("ss.recall: cleared\n");
}

function loadbang() {
    sr = samplerate || 44100;
    init_voices();
    var qbuf = new Buffer("_query_chroma");
    qbuf.send("sizeinsamps", 12);
    post("ss.recall: ready (strategy=" + STRATEGY + ", voices=" + MAX_VOICES + ")\n");
}
