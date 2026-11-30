/*
    ss_autonomy_logic.js — Second Self Autonomy State Machine

    Four-act envelope with musical-behavior offsets.
    autonomy = clamp(scene_baseline + density_offset + silence_offset + dynamics_offset, act_range)

    Lives inside ss.autonomy.maxpat as [js ss_autonomy_logic.js].

    Inlets:
        0 — messages:
            act <1-4>               set current act
            density <0.-1.>         peak amplitude of the last 100ms (from
                                    peakamp~); only "is she singing right
                                    now" is taken from it, so vocal density
                                    is the share of recent time with voice
                                    and does not depend on mic gain
            dynamics <float>        raw RMS (from average~ rms → snapshot~);
                                    normalized internally against a slowly
                                    decaying running peak, so mic gain does
                                    not matter
            onset_notify <count>    new segment (from ss.listener via ss_segment)
            clear                   a new take starts (ss.listener start, via
                                    ss_segment): the arc restarts at act 1
            tick                    compute and output (called by metro)
            set_auto_act <0|1>      toggle semi-autonomous act transitions
            set_threshold <act_name> <param> <val>
            set_weight <density|silence|dynamics> <val>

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
// Silence is relative to tonight, like the gate in ss.listener: a peak is
// "voice" when it is 10 dB over the quietest level of the last 8s (the room,
// accompaniment leaking into the mic) and no more than 24 dB under her
// loudest moment. A fixed amplitude would depend on the mic and its gain.
var SILENCE_MIN     = 0.002;
var amp_floor       = 0.003;
var amp_peak        = 0.01;
var amp_hist        = [];     // last 8 s of peaks (80 ticks)
var density_history = [];    // ring buffer for smoothed density
var DENSITY_SMOOTH  = 20;    // smooth over 20 ticks = 2 seconds at 100ms metro

// ── offset weights (tunable) ───────────────────────────────────

var W_DENSITY  = -0.15;    // singing more → autonomy decreases (you're in control)
var W_SILENCE  =  0.20;    // silence → autonomy increases (yielding floor)
var W_DYNAMICS = -0.10;    // louder → autonomy decreases (asserting presence)

var SILENCE_THRESHOLD_MS = 2000;  // silence longer than this starts increasing autonomy

// ── semi-autonomous act transitions ───────────────────────────
// Track performance-level metrics to suggest or auto-trigger act
// changes, placing the system at the Vear Type 5-6 boundary.

var auto_act_enabled = true;
var elapsed_ms       = 0;
var total_silence_ms = 0;     // cumulative silence across performance
var onset_count      = 0;     // total segments detected
var onset_times      = [];    // timestamps of recent onsets (window)
var ONSET_WINDOW     = 20;    // track last N onsets for density trend
var last_act_change_ms = 0;   // prevent rapid-fire transitions
var ACT_COOLDOWN_MS  = 8000;  // minimum time between auto-transitions

// transition thresholds (tunable)
// The earliest times follow the form of the song (65 BPM, a bar is 3.69s):
// 4 bars of introduction, then four sung sections of 8, 8, 16 and 16 bars
// with 4 bars of rest between them. The first three end at 44.3s, 88.6s
// and 162.5s; each act may begin in the rest that follows, and what she
// then does decides when it does begin.
var ACT_THRESHOLDS = {
    // act 1→2: enough material accumulated (onset density establishes presence)
    to_2: { min_onsets: 6, min_elapsed_ms: 44000 },
    // act 2→3: performance intensifies (high density + dynamics)
    to_3: { density_above: 0.45, dynamics_above: 0.55, min_elapsed_ms: 89000 },
    // act 3→4: performer yields (sustained silence or density drop after peak)
    to_4: { silence_ratio_above: 0.35, density_below: 0.2, min_elapsed_ms: 162000 }
};

// ── act control ────────────────────────────────────────────────

function act(n) {
    n = Math.max(1, Math.min(4, Math.round(n)));
    if (n !== current_act) {
        var prev = current_act;
        current_act = n;
        last_act_change_ms = elapsed_ms;
        var a = ACTS[current_act];
        outlet(1, current_act);
        outlet(2, "/ss/act", current_act, a.name);
        outlet(2, "/ss/log/act", prev, current_act, a.name, autonomy);
        post("ss.autonomy: act " + current_act + " — " + a.name + "\n");
    }
}

function in_level() {}            // on the ss_segment bus, for ss.recall
function her_note() {}            // on the ss_segment bus, for ss.recall (her pitch)

function onset_notify() {
    onset_count++;
    onset_times.push(elapsed_ms);
    if (onset_times.length > ONSET_WINDOW) onset_times.shift();
}

function set_auto_act(v) {
    auto_act_enabled = v > 0;
    post("ss.autonomy: auto_act " + (auto_act_enabled ? "on" : "off") + "\n");
}

// ── behavior inputs ────────────────────────────────────────────

// v is a peak amplitude. Averaging it would make "density" a loudness
// that scales with mic gain (a quiet singer could never reach act 3, and
// "density < 0.2" would always hold), so each tick only counts as voiced
// or not: vocal_density = share of the last 2s with voice.
function silence_amp() {
    return Math.max(SILENCE_MIN, amp_floor * 3.16, amp_peak * 0.06);
}

function density(v) {
    v = Math.max(0, Math.min(1, v));
    amp_peak = Math.max(v, Math.max(0.01, amp_peak * 0.9985));    // ~1 min memory
    amp_hist.push(v);
    if (amp_hist.length > 80) amp_hist.shift();
    var lo = v;
    for (var k = 0; k < amp_hist.length; k++) if (amp_hist[k] < lo) lo = amp_hist[k];
    amp_floor += (lo - amp_floor) * (lo < amp_floor ? 0.3 : 0.05);
    amp_floor = Math.min(amp_floor, amp_peak * 0.1);
    var SILENCE_AMP = silence_amp();
    density_history.push(v >= SILENCE_AMP ? 1 : 0);
    if (density_history.length > DENSITY_SMOOTH) density_history.shift();
    var sum = 0;
    for (var i = 0; i < density_history.length; i++) sum += density_history[i];
    vocal_density = sum / density_history.length;
    if (v < SILENCE_AMP) {
        silence_ms += 100;
        total_silence_ms += 100;
    } else {
        silence_ms = 0;
    }
}

var dyn_peak = 0.0;
var DYN_PEAK_DECAY = 0.998;   // per snapshot (~100ms): ~1% drop/s, so "loud" is relative to this performance
var DYN_FLOOR = 0.0005;        // below this RMS treat as no signal → neutral 0.5

function dynamics(v) {
    v = Math.max(0, v);
    dyn_peak = Math.max(v, dyn_peak * DYN_PEAK_DECAY);
    if (dyn_peak < DYN_FLOOR) {
        dynamics_level = 0.5;
        return;
    }
    dynamics_level = Math.max(0, Math.min(1, v / dyn_peak));
}

// ── compute (called each tick from metro, e.g., every 100ms) ──

function tick() {
    elapsed_ms += 100;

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

    // semi-autonomous act transition evaluation
    if (auto_act_enabled) evaluate_act_transition();
}

// ── semi-autonomous act transition logic ──────────────────────
// The system suggests transitions based on performance-level metrics.
// Forward-only (1→2→3→4): the dramaturgical arc does not regress.
// The performer can always override with manual act() messages.

function evaluate_act_transition() {
    if (elapsed_ms - last_act_change_ms < ACT_COOLDOWN_MS) return;

    if (current_act === 1) {
        var t = ACT_THRESHOLDS.to_2;
        if (onset_count >= t.min_onsets && elapsed_ms >= t.min_elapsed_ms) {
            post("ss.autonomy: auto-transition 1→2 (onsets=" + onset_count + ")\n");
            act(2);
        }
    } else if (current_act === 2) {
        var t = ACT_THRESHOLDS.to_3;
        if (elapsed_ms >= t.min_elapsed_ms &&
            vocal_density > t.density_above &&
            dynamics_level > t.dynamics_above) {
            post("ss.autonomy: auto-transition 2→3 (density=" + vocal_density.toFixed(2) + " dynamics=" + dynamics_level.toFixed(2) + ")\n");
            act(3);
        }
    } else if (current_act === 3) {
        var t = ACT_THRESHOLDS.to_4;
        var silence_ratio = elapsed_ms > 0 ? total_silence_ms / elapsed_ms : 0;
        if (elapsed_ms >= t.min_elapsed_ms &&
            (silence_ratio > t.silence_ratio_above || vocal_density < t.density_below)) {
            post("ss.autonomy: auto-transition 3→4 (silence_ratio=" + silence_ratio.toFixed(2) + " density=" + vocal_density.toFixed(2) + ")\n");
            act(4);
        }
    }
}

// ── utilities ──────────────────────────────────────────────────

function get_state() {
    var a = ACTS[current_act];
    outlet(0, autonomy);
    outlet(1, current_act);
    var silence_ratio = elapsed_ms > 0 ? total_silence_ms / elapsed_ms : 0;
    post("ss.autonomy: act=" + current_act + " (" + a.name + ") autonomy=" + autonomy +
         " onsets=" + onset_count + " silence_ratio=" + silence_ratio.toFixed(2) +
         " auto=" + (auto_act_enabled ? "on" : "off") + "\n");
}

function set_weight(param, val) {
    if (param === "density")  W_DENSITY  = val;
    if (param === "silence")  W_SILENCE  = val;
    if (param === "dynamics") W_DYNAMICS = val;
    post("ss.autonomy: " + param + " weight → " + val + "\n");
}

function set_threshold(act_name, param, val) {
    if (ACT_THRESHOLDS[act_name] && ACT_THRESHOLDS[act_name].hasOwnProperty(param)) {
        ACT_THRESHOLDS[act_name][param] = val;
        post("ss.autonomy: threshold " + act_name + "." + param + " → " + val + "\n");
    }
}

// Every clock and counter the transitions read starts with the take, not
// with the device: otherwise the minutes between loading the Live Set and
// singing count as elapsed time and as silence, and the acts race through.
function reset_performance() {
    elapsed_ms = 0;
    total_silence_ms = 0;
    silence_ms = 0;
    onset_count = 0;
    onset_times = [];
    density_history = [];
    vocal_density = 0.0;
    last_act_change_ms = 0;
    dyn_peak = 0.0;
    dynamics_level = 0.5;
}

// ss.listener sends `clear` on ss_segment when a take starts. Going back
// to act 1 here is the one place the arc is allowed to move backwards.
function clear() {
    reset_performance();
    if (current_act !== 1) {
        act(1);
    } else {
        outlet(1, current_act);    // recall has just reset itself; say it again
    }
    last_act_change_ms = 0;
    post("ss.autonomy: new take — back to act 1\n");
}

function loadbang() {
    reset_performance();
    act(1);
    tick();
    post("ss.autonomy: ready (auto_act=" + (auto_act_enabled ? "on" : "off") + ")\n");
}
