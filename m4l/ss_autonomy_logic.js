/*
    ss_autonomy_logic.js — Second Self Autonomy State Machine

    Four-act envelope with musical-behavior offsets.
    autonomy = clamp(scene_baseline + density_offset + silence_offset + dynamics_offset, act_range)

    Lives inside ss.autonomy.maxpat as [js ss_autonomy_logic.js].

    Inlets:
        0 — messages:
            act <1-4>               set current act
            density <0.-1.>         vocal density (from amplitude follower)
            silence <ms>            silence duration in ms
            dynamics <0.-1.>        current dynamics level
            tick                    compute and output (called by metro)

    Outlets:
        0 — autonomy <0.-1.>       the computed autonomy value
        1 — act <1-4>              current act number
        2 — to OSC: /ss/autonomy, /ss/act
*/

autowatch = 1;
inlets  = 1;
outlets = 3;

// ── act definitions ────────────────────────────────────────────
//   [baseline, range_min, range_max]

var ACTS = {
    1: { name: "Mirror",    baseline: 0.10, min: 0.00, max: 0.20 },
    2: { name: "Trace",     baseline: 0.30, min: 0.15, max: 0.45 },
    3: { name: "Wall",      baseline: 0.60, min: 0.40, max: 0.80 },
    4: { name: "Departure", baseline: 0.85, min: 0.70, max: 1.00 }
};

var current_act = 1;
var autonomy    = 0.10;

// ── behavior inputs ────────────────────────────────────────────

var vocal_density   = 0.0;   // 0 = silence, 1 = continuous singing
var silence_ms      = 0;     // how long since last sound (tracked internally)
var dynamics_level  = 0.5;   // current loudness 0-1
var SILENCE_AMP     = 0.01;  // amplitude below this = silence
var density_history = [];    // ring buffer for smoothed density
var DENSITY_SMOOTH  = 20;    // smooth over 20 ticks = 2 seconds at 100ms metro

// ── offset weights (tunable) ───────────────────────────────────

var W_DENSITY  = -0.15;    // singing more → autonomy decreases (you're in control)
var W_SILENCE  =  0.20;    // silence → autonomy increases (yielding floor)
var W_DYNAMICS = -0.10;    // louder → autonomy decreases (asserting presence)

var SILENCE_THRESHOLD_MS = 2000;  // silence longer than this starts increasing autonomy

// ── act control ────────────────────────────────────────────────

function act(n) {
    n = Math.max(1, Math.min(4, Math.round(n)));
    if (n !== current_act) {
        var prev = current_act;
        current_act = n;
        var a = ACTS[current_act];
        outlet(1, current_act);
        outlet(2, "/ss/act", current_act, a.name);
        outlet(2, "/ss/log/act", prev, current_act, a.name, autonomy);
        post("ss.autonomy: act " + current_act + " — " + a.name + "\n");
    }
}

// ── behavior inputs ────────────────────────────────────────────

function density(v) {
    v = Math.max(0, Math.min(1, v));
    dynamics_level = v;
    // smoothed density: running average over DENSITY_SMOOTH ticks
    density_history.push(v);
    if (density_history.length > DENSITY_SMOOTH) density_history.shift();
    var sum = 0;
    for (var i = 0; i < density_history.length; i++) sum += density_history[i];
    vocal_density = sum / density_history.length;
    // silence tracking: count consecutive sub-threshold ticks
    if (v < SILENCE_AMP) {
        silence_ms += 100;  // metro period is 100ms
    } else {
        silence_ms = 0;
    }
}

// ── compute (called each tick from metro, e.g., every 100ms) ──

function tick() {
    var a = ACTS[current_act];

    // density offset: more singing → lower autonomy
    var d_offset = vocal_density * W_DENSITY;

    // silence offset: long silence → higher autonomy
    var s_factor = Math.min(1.0, Math.max(0, silence_ms - SILENCE_THRESHOLD_MS) / 5000);
    var s_offset = s_factor * W_SILENCE;

    // dynamics offset: louder → lower autonomy
    var dy_offset = (dynamics_level - 0.5) * W_DYNAMICS;

    var raw = a.baseline + d_offset + s_offset + dy_offset;
    autonomy = Math.max(a.min, Math.min(a.max, raw));

    // quantize to 0.01 to reduce message spam
    autonomy = Math.round(autonomy * 100) / 100;

    outlet(0, autonomy);
    outlet(2, "/ss/autonomy", autonomy);
    outlet(2, "/ss/log/autonomy", autonomy, current_act, vocal_density, silence_ms, dynamics_level);
}

// ── utilities ──────────────────────────────────────────────────

function get_state() {
    var a = ACTS[current_act];
    outlet(0, autonomy);
    outlet(1, current_act);
    post("ss.autonomy: act=" + current_act + " (" + a.name + ") autonomy=" + autonomy + "\n");
}

function set_weight(param, val) {
    if (param === "density")  W_DENSITY  = val;
    if (param === "silence")  W_SILENCE  = val;
    if (param === "dynamics") W_DYNAMICS = val;
    post("ss.autonomy: " + param + " weight → " + val + "\n");
}

function loadbang() {
    act(1);
    tick();
    post("ss.autonomy: ready\n");
}
