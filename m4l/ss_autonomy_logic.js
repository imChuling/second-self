// ss_autonomy_logic.js - Second Self autonomy state machine, in [js] of ss.autonomy
// - autonomy = clamp(act baseline + density, silence and dynamics offsets, act range)
// - in: act <1-4>, density <peak 0-1>, dynamics <rms>, onset_notify <count>,
//   clear (new take: back to act 1), tick (every 100ms), set_auto_act <0|1>,
//   set_threshold <act_name> <param> <val>, set_weight <density|silence|dynamics> <val>
// - out 0: autonomy 0-1; out 1: act 1-4; out 2: OSC

autowatch = 1;
inlets  = 1;
outlets = 3;

// -- Acts --

var ACTS = {
    1: { name: "Mirror",    baseline: 0.10, min: 0.00, max: 0.20 },
    2: { name: "Trace",     baseline: 0.30, min: 0.15, max: 0.45 },
    3: { name: "Wall",      baseline: 0.60, min: 0.40, max: 0.80 },
    4: { name: "Departure", baseline: 0.85, min: 0.70, max: 1.00 }
};

var current_act = 1;
var autonomy    = 0.10;

// -- Behaviour inputs --

var vocal_density   = 0.0;   // share of the last 2s with voice
var silence_ms      = 0;
var dynamics_level  = 0.5;   // 0-1
// - voice = 10 dB over the quietest peak of the last 8s, at most 24 dB under her loudest
// - relative, so it does not depend on mic gain
var SILENCE_MIN     = 0.002;
var amp_floor       = 0.003;
var amp_peak        = 0.01;
var amp_hist        = [];     // last 8s of peaks (80 ticks)
var density_history = [];
var DENSITY_SMOOTH  = 20;    // ticks: 2s

// -- Offset weights (set_weight) --

var W_DENSITY  = -0.15;
var W_SILENCE  =  0.20;
var W_DYNAMICS = -0.10;

var SILENCE_THRESHOLD_MS = 2000;  // silence counts from here

// -- Act transitions: state --

var auto_act_enabled = true;
var elapsed_ms       = 0;
var total_silence_ms = 0;
var onset_count      = 0;
var last_act_change_ms = 0;
var ACT_COOLDOWN_MS  = 8000;

// - tunable with set_threshold
// - earliest times: sung sections end at 44.3s, 88.6s, 162.5s (65 BPM); each act begins in a rest
var ACT_THRESHOLDS = {
    to_2: { min_onsets: 6, min_elapsed_ms: 44000 },
    to_3: { density_above: 0.45, dynamics_above: 0.55, min_elapsed_ms: 89000 },
    to_4: { silence_ratio_above: 0.35, density_below: 0.2, min_elapsed_ms: 162000 }
};

// -- Act control --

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

function in_level() {}            // ss_segment bus, for ss.recall
function her_note() {}            // ss_segment bus, for ss.recall

function onset_notify() {
    onset_count++;
}

function set_auto_act(v) {
    auto_act_enabled = v > 0;
    post("ss.autonomy: auto_act " + (auto_act_enabled ? "on" : "off") + "\n");
}

// -- Density and dynamics --

// - each tick counts as voiced or not; an averaged peak would scale with mic gain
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
var DYN_PEAK_DECAY = 0.998;   // per 100ms: ~1%/s, "loud" is relative to this take
var DYN_FLOOR = 0.0005;        // below: no signal, dynamics 0.5

function dynamics(v) {
    v = Math.max(0, v);
    dyn_peak = Math.max(v, dyn_peak * DYN_PEAK_DECAY);
    if (dyn_peak < DYN_FLOOR) {
        dynamics_level = 0.5;
        return;
    }
    dynamics_level = Math.max(0, Math.min(1, v / dyn_peak));
}

// -- Tick (every 100ms) --

function tick() {
    elapsed_ms += 100;

    var a = ACTS[current_act];

    var d_offset = vocal_density * W_DENSITY;

    var s_factor = Math.min(1.0, Math.max(0, silence_ms - SILENCE_THRESHOLD_MS) / 5000);
    var s_offset = s_factor * W_SILENCE;

    var dy_offset = (dynamics_level - 0.5) * W_DYNAMICS;

    var raw = a.baseline + d_offset + s_offset + dy_offset;
    autonomy = Math.max(a.min, Math.min(a.max, raw));

    // 0.01 steps: fewer messages
    autonomy = Math.round(autonomy * 100) / 100;

    outlet(0, autonomy);
    outlet(2, "/ss/autonomy", autonomy);
    outlet(2, "/ss/log/autonomy", autonomy, current_act, vocal_density, silence_ms, dynamics_level);

    if (auto_act_enabled) evaluate_act_transition();
}

// -- Act transitions --
// - forward only; an act message overrides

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

// -- Utilities --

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

// - clocks start with the take, not the device: time before singing is not silence
function reset_performance() {
    elapsed_ms = 0;
    total_silence_ms = 0;
    silence_ms = 0;
    onset_count = 0;
    density_history = [];
    vocal_density = 0.0;
    last_act_change_ms = 0;
    dyn_peak = 0.0;
    dynamics_level = 0.5;
}

// - from ss.listener start, on ss_segment; the one move back to act 1
function clear() {
    reset_performance();
    if (current_act !== 1) {
        act(1);
    } else {
        outlet(1, current_act);    // recall has just reset; resend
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
