// ss_recall_logic.js - the ghost: memory layers, harmony-aware recall, voice processing
// - runs in ss.recall.maxpat as [js ss_recall_logic.js]
// - inlet 0: midiparse notes, ss.autonomy (autonomy is also the clock), the ss_segment bus,
//   fluid.kdtree~ results, beat / songpos from Live's transport, set_* and panel messages
// - outlet 0: fluid.kdtree~ queries
// - outlet 1: poly~ ss_voice (mute <voice> <0|1>, then target <voice> + per-voice messages)
// - outlet 2: OSC (/ss/recall/*, /ss/memory/*, /ss/log/*)
// - outlet 3: p form (status, strategy, match, layers, available, sieve, rest, form, leak, voices, fx_depth)

autowatch = 1;
inlets  = 1;
outlets = 4;

var sr = 44100;

// -- chord state --
var NOTE_HOLD   = {};          // { midi_pitch: true }: notes held now
var pending_chord = null;      // snapshot of NOTE_HOLD at the last note-on
var chord_timer = null;
var CHORD_WINDOW_MS = 60;      // collect notes within this window

// -- strategy --
var STRATEGY = "m";            // "m" = mirror, "r" = random, "a" = recency, "h" = harmony
var strategy_pinned = false;   // true after a manual `strategy <x>`: acts no longer change it
var autonomy_level = 0.0;
var current_act = 1;
var elapsed_ms  = 0;

// -- memory layers --
// - no eviction: record~ is non-looping and stops at 8 min, so no segment points at overwritten audio
var ORIGIN_DURATION_MS   = 30000;   // segments recorded in the first 30s
var IMMEDIATE_WINDOW_MS  = 5000;    // age < 5s
var RECENT_MAX_AGE_MS    = 60000;   // age < 60s
var LAYER_REPORT_TICKS   = 5;       // 5 x 100ms autonomy ticks = 500ms
var layer_tick = 0;

// -- anti-repetition (inspired by Concatenator's r-cutoff) --
var RECENT_RECALL_SIZE = 6;     // two chords' worth at three layers each
var recent_recalls = [];       // ring buffer of last N recalled segment IDs
var last_recalled_id = null;   // for continuity bias

// -- TIV transformation (Bernardes et al. 2016) --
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

// -- segment chroma storage (for conflict scoring) --
var seg_chromas = {};           // { id: [12 chroma values] }
var last_query_chroma = null;   // raw chroma of last query
var last_query_tiv = null;      // TIV of last query

// -- multi-dimensional descriptor storage --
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

// -- Guards: its own sound coming back through the microphone --
// - with loudspeakers the shadow re-records itself (a third lower each time)
// - leak_test: newest phrase at the shadow's level; mic level / its sung level = loop gain
// - loop gain <= LEAK_SAFE: shadow at full level; up to LEAK_OFF: scaled to LEAK_SAFE; above: off
// - runaway: input > RUNAWAY_X x her act-1 peak for RUNAWAY_TICKS while the ghost sounds -> hush
// - measured in Max 9: loop gain 0.7 dies in 1 s, 1.4 rings 3-5 s, 2.8 runs away
var LEAK_OFF  = 0.5;
var LEAK_SAFE = 0.25;
var RUNAWAY_X = 4;                 // 12 dB over her loudest of act 1
var RUNAWAY_TICKS = 3;             // x 100 ms
var leak_gain = -1;                // loop gain measured by leak_test, -1 = not measured
var leak_run = null;               // the measurement in progress
var base_peak = 0;                 // her loudest while the ghost was silent, this take
var runaway_n = 0;
var shadow_blocked = false;        // this take

function ghost_sounding() {
    for (var i = 0; i < MAX_VOICES; i++) if (voice_active[i]) return true;
    return false;
}

// shadow gain factor from the measured loop gain
function shadow_scale() {
    if (shadow_blocked) return 0;
    if (leak_gain < 0 || leak_gain <= LEAK_SAFE) return 1;
    if (leak_gain >= LEAK_OFF) return 0;
    return LEAK_SAFE / leak_gain;
}

function in_level(rms) {
    if (typeof rms !== "number" || !(rms >= 0)) return;
    last_in_wall = wall_ms();
    quiet_n = rms > 1e-6 ? 0 : quiet_n + 1;
    status_tick();
    if (leak_run) { leak_run.sum += rms * rms; leak_run.n++; return; }
    var sounding = ghost_sounding();
    if (!sounding && current_act === 1) { if (rms > base_peak) base_peak = rms; return; }
    if (sounding && base_peak > 0 && rms > RUNAWAY_X * base_peak) {
        if (++runaway_n >= RUNAWAY_TICKS && !shadow_blocked) {
            shadow_blocked = true;
            hush();
            outlet(2, "/ss/log/guard", "runaway", rms, base_peak);
            outlet(3, "leak", "runaway: faded, shadow off for this take");
            post("ss.recall: the input ran away while the ghost was sounding: faded, and the sing-along voice is off for this take\n");
        }
    } else {
        runaway_n = 0;
    }
}

function leak_test() {
    var id = null;
    for (var i = seg_ids.length - 1; i >= 0 && id === null; i--) {
        var sg = segments[seg_ids[i]], d = seg_descs[seg_ids[i]];
        if (sg && sg.ready && d && d.rms > 0 && (sg.length / sr) * 1000 >= 600) id = seg_ids[i];
    }
    if (id === null) {
        outlet(3, "leak", "leak: sing one line first, then press again");
        post("ss.recall: leak test: record a phrase first (REC on, sing one line, then stay silent)\n");
        return;
    }
    if (leak_run) return;
    var dur = (segments[id].length / sr) * 1000;
    leak_run = { id: id, sum: 0, n: 0 };
    outlet(3, "leak", "leak: stay silent " + Math.round(dur / 100) / 10 + " s");
    post("ss.recall: leak test: stay silent for " + Math.round(dur / 100) / 10 + " s\n");
    play_now(id, 0, "test", "h", 1, { layer: 0, n: 1, pcs: [], gain: SHADOW_GAIN * GHOST_GAIN, harm: 0, shadow: true, seg: segments[id] });
    var t = new Task(function() {
        var run = leak_run; leak_run = null;
        if (!run || run.n < 3) {
            outlet(3, "leak", "leak: no input level (is ss.listener loaded?)");
            post("ss.recall: leak test: no input level arrived (is ss.listener loaded?)\n");
            return;
        }
        leak_gain = Math.sqrt(run.sum / run.n) / seg_descs[run.id].rms;
        var db = Math.round(200 * Math.log(Math.max(1e-6, leak_gain)) / Math.LN10) / 10;
        var sc = shadow_scale();
        outlet(2, "/ss/log/leak", run.id, leak_gain, sc);
        outlet(3, "leak", "leak " + db + " dB: shadow " + (sc === 0 ? "OFF" : (sc < 1 ? "at " + Math.round(sc * 100) + "%" : "on")));
        post("ss.recall: leak " + db + " dB (loop gain " + Math.round(leak_gain * 100) / 100 + "): the sing-along voice is " +
             (sc === 0 ? "OFF, the loudspeakers are too loud at the microphone" : (sc < 1 ? "turned down to " + Math.round(sc * 100) + "%" : "at its own level")) + "\n");
    });
    t.schedule(dur + 150);
}

// -- On stage: status line and mute --
// - status names the first thing missing, in the order it has to be fixed; sent only on change
// - mute fades the ghost and lets nothing new start
var MUTED = false;
var STATUS_STALE_MS = 1500;
var QUIET_REPORTS = 30;            // 3 s of exactly nothing at the input
var last_in_wall = -1;
var quiet_n = 0;
var last_aut_wall = -1;
var status_text = "";

function set_mute(v) {
    MUTED = v > 0;
    if (MUTED) hush();
    outlet(2, "/ss/log/guard", MUTED ? "mute" : "unmute", 0, 0);
    status_tick();
}

function status_now() {
    var w = wall_ms();
    if (MUTED) return "GHOST MUTED";
    if (last_in_wall < 0 || w - last_in_wall > STATUS_STALE_MS) return "no input: load ss.listener on the vocal track";
    if (quiet_n >= QUIET_REPORTS) return "silent input: vocal track Monitor In?";
    if (last_aut_wall < 0 || w - last_aut_wall > STATUS_STALE_MS) return "no clock: load ss.autonomy after ss.listener";
    if (!harm_reported) return "waiting for the audio engine";
    var playing = last_beat_wall >= 0 && w - last_beat_wall <= Math.max(STATUS_STALE_MS, 2.5 * beat_iv_ms);
    if (!playing) return "ready: press play";
    if (!midi_fresh()) return "no chords: start the chord clip on this track";
    return "running: act " + current_act;
}

function status_tick() {
    var t = status_now();
    if (t === status_text) return;
    status_text = t;
    outlet(3, "status", t);
}

function leak_reset() { leak_gain = -1; outlet(3, "leak", "leak: not measured"); post("ss.recall: leak not measured\n"); }

// ss.listener: segment analysed and playable
// - p_ok 0: the HPSS split timed out, play without erode
// - phrase 1: she has just stopped singing, the ghost may answer
function seg_ready(id, p_ok, phrase) {
    var seg = segments[id];
    if (!seg) return;
    seg.ready = true;
    seg.p_ok = p_ok !== 0;
    if (phrase === 1) seg.phrase_end = true;
    on_voice(id, phrase === 1, true);
}

// ss.listener: her phrase ended with this segment, which was already ready
function phrase_end(id) {
    var seg = segments[id];
    if (!seg || !seg.ready) return;
    seg.phrase_end = true;
    on_voice(id, true, false);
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

// -- conflict penalty (Plomp & Levelt 1965) --
// candidate chroma is raw bufchroma~ magnitude (scales with loudness): normalized to sum 1 -> penalty 0..1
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

// -- harmonic tension tracking --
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

// -- proactive recall state --
// recall_source for /ss/log/recall
// - fallback: the harmony query had nothing playable, a random segment was used (not harmony-aware)
var recall_source = "chord";
var last_chord_ms = 0;
var PROACTIVE_SILENCE_MS = 3000;
var proactive_on = true;           // set_proactive 0/1 (ablation turns it off)

// -- the chord progression, and the ghost carrying it on --
// - every chord she plays is remembered (repeats are not)
// - when her chords stop, the ghost loops through her last chords at her pace; recalls and sieve follow
// - when she plays again it follows her at once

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

// source: performer (MIDI chord) or voice (pitch classes of her last phrase, without MIDI)
function remember_chord(pcs, chroma, source) {
    if (!pcs || !pcs.length) return;
    current_pcs = pcs;
    set_query_chroma(chroma);
    ghost_pos = -1;
    var fx = fx_params(autonomy_level, FX_DEPTH);
    if (fx.ring > 0) send_ring(current_pcs, autonomy_level);
    var last = progression.length ? progression[progression.length - 1] : null;
    if (last && pcs_key(last.pcs) === pcs_key(pcs)) return;
    progression.push({ pcs: pcs, chroma: chroma, ms: elapsed_ms });
    if (progression.length > PROG_MAX) progression.shift();
    outlet(2, "/ss/log/progression", elapsed_ms, progression.length, pcs_bits(pcs), source || "performer");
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

// -- when the ghost answers: her voice --
// - ss.listener marks the segment that ends a phrase (voice away for PHRASE_GAP_MS)
// - act 1 never; act 2 every phrase end; act 3 any segment, one per VOICE_GAP3_MS; act 4 every phrase end
// - harmony in force: the MIDI chord if fresh, else the pitch classes of her last phrase
// - set_trigger chord|both: MIDI chords trigger recalls too

var TRIGGER = "voice";          // voice | chord | both
var VOICE_P2 = 1.0;             // act 2: share of phrase ends answered
var VOICE_GAP3_MS = 3500;       // act 3: at most one answer per bar (3.7s at 65 BPM)
var MIDI_FRESH_MS = 4000;
var last_midi_ms = -1e9;
var last_voice_ms = 0;          // when she last closed a segment (was singing)
var last_voice_recall_ms = -1e9;
var phrase_chroma = null;       // summed chroma of the phrase being sung

function set_trigger(m) {
    m = m.toString().toLowerCase();
    if (m !== "voice" && m !== "chord" && m !== "both") return;
    TRIGGER = m;
    post("ss.recall: trigger " + TRIGGER + "\n");
    log_config();
}

// fresh for max(MIDI_FRESH_MS, 1.5 x chord spacing): a slow clip is not gone between chords
function midi_fresh() {
    return elapsed_ms - last_midi_ms <= Math.max(MIDI_FRESH_MS, 1.5 * prog_step_ms());
}

function on_voice(id, is_phrase, is_new) {
    var c = seg_chromas[id];
    if (c && is_new !== false) {
        if (!phrase_chroma) phrase_chroma = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
        for (var i = 0; i < 12; i++) phrase_chroma[i] += c[i];
    }
    if (is_phrase) {
        // without MIDI, what she has just sung is the harmony in force
        if (phrase_chroma && !midi_fresh()) remember_chord(chroma_pcs(phrase_chroma), phrase_chroma.slice(), "voice");
        phrase_chroma = null;
    }
    if (TRIGGER === "chord") return;
    if (seg_count < 2) return;
    if (!voice_answers(is_phrase)) return;
    last_voice_recall_ms = elapsed_ms;
    recall_source = "phrase";
    if (aligned_mode()) { owe(1, "phrase", false); return; }
    if (clip_take()) return;                 // the clip has stopped: so has the ghost
    if (!last_query_chroma && c) set_query_chroma(c);
    recall_now(null);
}

function voice_answers(is_phrase) {
    // ablation: the same trigger in every condition, each phrase end
    if (ablation_mode !== "off") return is_phrase;
    if (current_act === 1) return false;          // act 1: it only listens
    if (current_act === 2) return is_phrase && Math.random() < VOICE_P2;
    if (current_act === 3) return elapsed_ms - last_voice_recall_ms >= VOICE_GAP3_MS;
    return is_phrase;
}

// the last time she gave the ghost a cue: her voice, or a chord when chords trigger
function last_cue_ms() {
    var t = last_voice_ms;
    if (TRIGGER !== "voice" && last_chord_ms > t) t = last_chord_ms;
    return t;
}

// -- aligned recall: the ghost sings where she sang --
// - with a chord clip, a phrase returns only over the chord it was sung on, at the same offset into it
// - owe(): an answer is owed at her phrase end or when the ghost sings alone; paid when a place comes round
// - thin while she sings (one phrase); thick (THICK_VOICES) only after THICK_AFTER_MS of silence in act 4
// - times are wall-clock ms since clear, the origin of segment timestamps (elapsed_ms has 100 ms steps)

var ALIGN = true;
var ALIGN_TOL_MS  = 80;        // a phrase begun this much before a chord belongs to that chord
var THICK_AFTER_MS = 8000;
var THICK_VOICES   = 3;
var THIN_GAIN  = 0.7;
var THICK_GAIN = 0.55;
var HARM_GAIN  = 1.4;          // a recorded phrase moved to an interval
var GHOST_GAIN = 2;          // set_ghost_gain
var take_t0 = 0;
var chord_onsets = [];         // [{ t, key, loop }] every chord of the clip, in take time
var chord_onset_t = -1;        // the first note of the chord being collected
var seg_chord = {};            // id -> { key, off, loop, unit, section }: chord sung over, ms into it
var owed = 0;
var owed_source = "phrase";
var owed_thick = false;
var aligned_free_ms = 0;       // when the thin line is free again
var aligned_tasks = [];
var aligned_ends = [];         // end times of the phrases sounding (thick)
var aligned_layer = 0;
var TAKE_START_TOL_MS = 500;
var OPEN_LATE_MS = 1000;        // a first chord later than this did not open the loop

// Live's song position at every beat (p inputs: metro 4n -> transport): songpos <bars> <beats>
// - loops are counted from it, not from the first chord heard (a take may start mid-song)
var song_beat = -1;             // beats from the start of bar 1, at song_wall
var song_wall = -1;

function songpos(bars, beats) {
    if (typeof bars !== "number" || typeof beats !== "number" || bars < 1) return;
    song_beat = (bars - 1) * 4 + (beats - 1);
    song_wall = wall_ms();
}

// the loop of the song at this wall-clock time, or -1 when the song position is not known
function song_loop_at(w) {
    if (song_beat < 0 || !(beat_iv_ms > 0) || w - song_wall > 4 * beat_iv_ms) return -1;
    var b = Math.round(song_beat + (w - song_wall) / beat_iv_ms);
    return Math.floor(b / (4 * LOOP_BARS));
}
var ALIGN_SHIFT_MS = 0;        // set_align_shift: + later, - earlier

// -- the song's form: how far from her the ghost sings --
// - a loop is LOOP_BARS bars; each loop pass of a strophe is one unit of the melody (16 bars: units 0-3)
// - the act picks a unit relative to hers: act 2 the same, act 3 one loop away, act 4 half a strophe away
// - after the last strophe: ENDING_LOOPS loops in a drawn order, then one held note
// - FORM_BARS alternates rest and sung, from the introduction; set_form 0 = off (any unit may return)

var FORM_ON = true;
var LOOP_BARS = 4;
var FORM_BARS = [4, 8, 4, 8, 4, 16, 4, 16];
var form_loops = [];           // per loop pass: { section, unit, prev }
var form_units = 4;            // units in the longest strophe
var loop_key = null;           // the chord that opens the loop
var loop_index = 0;

function build_form() {
    form_loops = [];
    form_units = 1;
    var prev = -1;
    for (var i = 0; i < FORM_BARS.length; i++) {
        var n = Math.max(0, Math.round(FORM_BARS[i] / LOOP_BARS));
        for (var j = 0; j < n; j++) {
            if (i % 2 === 1) form_loops.push({ section: (i - 1) / 2, unit: j, prev: -1 });
            else form_loops.push({ section: -1, unit: -1, prev: prev });
        }
        if (i % 2 === 1 && n > 0) { prev = n - 1; if (n > form_units) form_units = n; }
    }
}
build_form();

function set_form() {
    var a = arrayfromargs(arguments);
    if (a.length === 1 && !(a[0] > 0)) {
        FORM_ON = false;
        post("ss.recall: form off\n");
        return;
    }
    var bars = [];
    for (var i = 0; i < a.length; i++) {
        if (typeof a[i] !== "number" || a[i] < 0) return;
        bars.push(a[i]);
    }
    if (bars.length < 2) return;
    FORM_BARS = bars;
    FORM_ON = true;
    build_form();
    post("ss.recall: form " + FORM_BARS.join(" ") + " (" + form_loops.length + " loops)\n");
}

function set_loop_bars(v) {
    if (!(v > 0)) return;
    LOOP_BARS = v;
    build_form();
}

function set_align_shift(ms) {
    if (typeof ms !== "number") return;
    ALIGN_SHIFT_MS = Math.max(-500, Math.min(500, ms));
    post("ss.recall: align shift " + ALIGN_SHIFT_MS + " ms\n");
}

function form_at(loop) {
    if (loop < form_loops.length) return form_loops[loop];
    return { section: -1, unit: -1, prev: -1, after: loop - form_loops.length };
}

function form_now() {
    if (chord_onsets.length === 0) return form_at(0);
    return form_at(chord_onsets[chord_onsets.length - 1].loop);
}

function form_ended() {
    return form_now().after !== undefined;
}

// -- Space: far in the memory is far in the room --
// - she is in the middle, close and dry; each other self stands as far as it is from her in the song
// - pan 0 left .. 1 right; depth 0 beside her .. 1 far (quieter, more room, darker via far)
// - width 0 a point .. 1 wide: the late dark double on the opposite side
// - an older take stands a little deeper than a newer one in the same role

var SPACE = 1;
var canon_side = 1;
var DEPTH_GAIN = 0.2;          // at depth 1 the direct voice is this much quieter
var DEPTH_SEND = 0.3;          // and this much more of it goes to the room
var SEND_CAP   = 0.6;
var TONAL_OUT   = 0.5;         // pan offset x (1 + TONAL_OUT x conflict)
var TONAL_DEPTH = 0.3;
var TONAL_WIDTH = 0.3;

function set_space(v) {
    SPACE = v > 0 ? 1 : 0;
    post("ss.recall: space " + (SPACE ? "on" : "off") + "\n");
}

function clamp01(x) { return Math.max(0, Math.min(1, x)); }

// role: shadow | words | inner | thin | thick. age_loops: how many loops ago the take was sung
function spatial_place(role, layer, age_loops) {
    if (!SPACE || ablation_mode !== "off" || FX_DEPTH <= 0) return null;
    var age = 0.1 * clamp01((age_loops || 0) / 12);
    var f = form_now();
    if (role === "shadow") return { pan: 0.5 + SIDE * 0.1, depth: 0, width: 0 };
    if (role === "words")  return { pan: 0.5 - SIDE * 0.3, depth: 0.3, width: 0 };
    if (role === "inner")  return { pan: 0.5 - SIDE * 0.12, depth: 0.4, width: 0.6 };
    if (role === "thick") {
        if (f.after !== undefined && f.after >= ENDING_LOOPS - 1)
            return { pan: 0.5 + [0, 0.06, -0.06][layer % 3], depth: 0.15, width: 0.2 };
        return { pan: [0.5, 0.86, 0.14][layer % 3], depth: 0.55 + age, width: 0.5 };
    }
    if (current_act <= 2) return SHADOW_UNISON ? { pan: 0.5 - SIDE * 0.46, depth: 0.95 + age, width: 0.8 }  // the far side of the room
                                               : { pan: 0.5 - SIDE * 0.28, depth: 0.3 + age, width: 0.25 };
    if (current_act === 3) {
        canon_side = -canon_side;
        return { pan: 0.5 + canon_side * 0.36, depth: 0.45 + age, width: 0.6 };
    }
    return { pan: 0.5 + SIDE * 0.42, depth: 0.75 + age, width: 0.5 };
}

// -- Chance, held on a lead --
// - where the ghost chooses by a score, it sometimes takes the second best: 10% near her, 30% at full autonomy
// - only if nearly as good (STRAY_FIT, STRAY_COST), so chance never buys a clash
// - never in ablation or at fx_depth 0

var CHANCE = 1;
var STRAY_MIN = 0.1;
var STRAY_MAX = 0.3;
var STRAY_FIT  = 0.15;         // an interval may stand in only if it fits the chord nearly as well
var STRAY_COST = 0.8;          // inner voice: second best within this cost of the best

function set_chance(v) {
    if (typeof v !== "number") return;
    CHANCE = clamp01(v);
    post("ss.recall: chance " + CHANCE + "\n");
}

function stray_p() {
    if (ablation_mode !== "off" || FX_DEPTH <= 0) return 0;
    return CHANCE * (STRAY_MIN + (STRAY_MAX - STRAY_MIN) * smoothstep(0.3, 0.8, autonomy_level));
}

function stray() {
    var p = stray_p();
    return p > 0 && Math.random() < p;
}

// -- Movement: a phrase does not stand still --
// - a return starts at its spatial_place and moves over its length
// - reversed rest line approaches the middle and swells; act 3 canon crosses; act 4 lead recedes
// - shadow, inner voice and ending stay put
// - pan and level move via a second breakpoint on the gain line~s; depth is latched at the onset

var MOTION = 1;
var MOVE_MIN_MS = 600;
var APPROACH_FROM = 0.45;      // of its gain, at the start
var APPROACH_PAN  = 0.6;       // of the way to the middle
var CROSS_PAN     = 0.25;
var RECEDE_PAN    = 0.12;
var RECEDE_GAIN   = 0.6;

function set_motion(v) {
    if (typeof v !== "number") return;
    MOTION = clamp01(v);
    post("ss.recall: motion " + MOTION + "\n");
}

// { pan0, gain0, pan1, gain1 } as factors of the placed gain, or null
function movement(kind, pan) {
    if (!MOTION || !kind) return null;
    var out = pan >= 0.5 ? 1 : -1;
    if (kind === "approach")
        return { pan0: pan, gain0: 1 - (1 - APPROACH_FROM) * MOTION,
                 pan1: 0.5 + (pan - 0.5) * (1 - APPROACH_PAN * MOTION), gain1: 1 };
    if (kind === "cross")
        return { pan0: pan, gain0: 1, pan1: pan - out * CROSS_PAN * MOTION, gain1: 1 };
    if (kind === "recede")
        return { pan0: pan, gain0: 1, pan1: Math.max(0.05, Math.min(0.95, pan + out * RECEDE_PAN * MOTION)),
                 gain1: 1 - (1 - RECEDE_GAIN) * MOTION };
    return null;
}

// -- The shadow: the nearest self --
// - act 2: one voice reads what is being recorded now, a moment behind the record head
// - the interval is chosen from what she sang over this chord before (this phrase is not analysed yet)
// - uses pitchshift~ (p harm): groove~ cannot read a buffer record~ is writing (it stalls Max)
// - so the shadow has the shifter's timbre and its 85 ms latency

var SHADOW = 1;
var SHADOW_UNISON = 1;          // set_shadow_unison 0: an interval under her instead of her pitch
var SHADOW_GAIN = 1.0;
var SHADOW_MAX_MS = 8000;       // longer is feedback holding the gate open, not a phrase
var shadow_harm = 0;

function set_shadow_unison(v) {
    SHADOW_UNISON = v > 0 ? 1 : 0;
    post("ss.recall: the shadow sings " + (SHADOW_UNISON ? "at her pitch" : "under her") + "\n");
}

function set_shadow(v) {
    SHADOW = v > 0 ? 1 : 0;
    if (!SHADOW) phrase_stop();
    post("ss.recall: shadow " + (SHADOW ? "on" : "off") + "\n");
}

function shadow_sounding() {
    for (var i = 0; i < MAX_VOICES; i++) if (voice_shadow[i] && voice_active[i]) return true;
    return false;
}

// the summed chroma of what she sang before over the chord now sounding (same unit, if the form is known)
function expected_chroma() {
    if (chord_onsets.length === 0) return null;
    var now = chord_onsets[chord_onsets.length - 1];
    var unit = FORM_ON ? form_at(now.loop).unit : -1;
    var sum = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], n = 0;
    for (var id in seg_chord) {
        var c = seg_chord[id], ch = seg_chromas[id];
        if (!ch || c.key !== now.key || c.loop === now.loop) continue;
        if (unit >= 0 && c.unit !== unit) continue;
        var tot = 0, k;
        for (k = 0; k < 12; k++) tot += Math.max(0, ch[k]);
        if (tot <= 0) continue;
        for (k = 0; k < 12; k++) sum[k] += Math.max(0, ch[k]) / tot;
        n++;
    }
    return n > 0 ? sum : null;
}

function shadow_interval() {
    var c = expected_chroma();
    if (!c || !current_pcs || !current_pcs.length) return HARM_BELOW[0];
    var best = HARM_BELOW[0], best_fit = -1e9, second = null, second_fit = -1e9;
    for (var i = 0; i < HARM_BELOW.length; i++) {
        var f = chord_fit(shifted_chroma(c, HARM_BELOW[i]), current_pcs);
        if (f > best_fit + 1e-9) { second = best_fit > -1e9 ? best : null; second_fit = best_fit; best_fit = f; best = HARM_BELOW[i]; }
        else if (f > second_fit + 1e-9) { second = HARM_BELOW[i]; second_fit = f; }
    }
    return second !== null && second_fit >= best_fit - STRAY_FIT && stray() ? second : best;
}

// -- The shadow follows her notes (set_follow, only with set_shadow_unison 0) --
// - at each settled her_note the shadow takes a chord tone 3-9 semitones under her, near the one it held
// - a third costs THIRD_COST more: a line of its own, not a copy a third down
// - applied SHADOW_NOTE_DELAY_MS later: the note arrives ~60 ms late, the shadow sounds ~125 ms after her
var FOLLOW = 1;
var SHADOW_NOTE_DELAY_MS = 60;
var FOLLOW_MIN = 3, FOLLOW_MAX = 9;   // semitones under her
var THIRD_COST = 1.5;                 // a third under her costs this much more
var shadow_pitch = -1;                // the midi note the shadow sang last
var note_task = null;

function set_follow(v) {
    FOLLOW = v > 0 ? 1 : 0;
    post("ss.recall: the shadow " + (FOLLOW ? "follows her notes" : "keeps one interval") + "\n");
}

// the interval (negative semitones) under her note `midi`, or 0 if no chord tone fits
function follow_interval(midi, pcs, prev) {
    if (!pcs || !pcs.length) return 0;
    var best = 0, best_cost = 1e9;
    for (var d = FOLLOW_MIN; d <= FOLLOW_MAX; d++) {
        var t = midi - d;
        if (pcs.indexOf(((t % 12) + 12) % 12) < 0) continue;
        var cost = (d <= 4 ? THIRD_COST : 0) + (prev >= 0 ? 0.25 * Math.abs(t - prev) : 0);
        if (cost < best_cost) { best_cost = cost; best = -d; }
    }
    return best;
}

function her_note(midi) {
    if (typeof midi !== "number" || !FOLLOW || SHADOW_UNISON || !shadow_sounding()) return;
    midi = Math.round(midi);
    var pc = ((midi % 12) + 12) % 12;
    var scale = false;
    for (var q in loop_pcs) if (loop_pcs.hasOwnProperty(q)) { scale = true; break; }
    if (scale && !loop_pcs[pc]) return;               // a slide or vibrato outside the loop's scale: not a note
    var cur = (((midi + shadow_harm) % 12) + 12) % 12;
    if (shadow_harm <= -FOLLOW_MIN && shadow_harm >= -FOLLOW_MAX && current_pcs && current_pcs.indexOf(cur) >= 0) {
        shadow_pitch = midi + shadow_harm;            // the interval it holds still lands on the chord: keep it
        return;
    }
    var h = follow_interval(midi, current_pcs, shadow_pitch);
    if (h === 0) return;                              // a passing note: the shadow holds its interval
    shadow_pitch = midi + h;
    if (h === shadow_harm) return;
    if (note_task !== null) note_task.cancel();
    note_task = new Task(function() {
        note_task = null;
        if (!shadow_sounding()) return;
        shadow_harm = h;
        for (var v = 0; v < MAX_VOICES; v++) {
            if (!voice_shadow[v] || !voice_active[v]) continue;
            outlet(1, "target", v + 1);
            outlet(1, "harm", h);
        }
        outlet(2, "/ss/log/shadow", midi, h);
    });
    note_task.schedule(SHADOW_NOTE_DELAY_MS);
}

// ss.listener: she has begun a phrase at this sample of the recording
function phrase_begin(start) {
    if (typeof start !== "number" || start < 0) return;
    if (music_stopped()) return;
    if (!SHADOW || !HARMONY || current_act !== 2 || FX_DEPTH <= 0 || ablation_mode !== "off" || TRIGGER !== "voice") return;
    phrase_stop();
    var sc = shadow_scale();
    if (sc <= 0) return;                          // too much of it would come back through the microphone
    shadow_harm = SHADOW_UNISON ? 0 : shadow_interval();
    shadow_pitch = -1;
    var seg = { start: start, length: Math.round(sr * SHADOW_MAX_MS / 1000), timestamp_ms: (start / sr) * 1000 };
    play_now("now", 0, "shadow", "h", 1,
             { layer: 0, n: 1, pcs: current_pcs || [], gain: SHADOW_GAIN * GHOST_GAIN * sc,
               harm: shadow_harm, late: shadow_harm !== 0 ? HARM_LATENCY_MS : 0, seg: seg, shadow: true,
               space: spatial_place("shadow", 0, 0) });
}

// ss.listener: her phrase (or the take) is over, the shadow lets go
function phrase_stop() {
    for (var i = 0; i < MAX_VOICES; i++) {
        if (!voice_shadow[i] || !voice_active[i]) continue;
        if (voice_tasks[i] !== null) voice_tasks[i].cancel();
        voice_shadow[i] = false;
        make_releaser(i, RELEASE_MS)();
    }
}

// -- the words that left (set_words, off by default) --
// - in the rests of acts 2 and 3, only the percussive part of the strophe just sung returns (src 1)
var WORDS = 0;
var WORDS_GAIN = 0.7;          // the percussive part alone is quiet

function set_words(v) {
    WORDS = v > 0 ? 1 : 0;
    post("ss.recall: words " + (WORDS ? "on" : "off") + "\n");
}

// -- The inner voice: her notes, its line --
// - in acts 3 and 4, at each chord, one held note of hers that is a tone of this chord, until the next
// - chosen by voice leading (inner_choice): a line she never sang, made of notes she did; not transposed
// - held note: >= NOTE_PURITY of the chroma on one pitch class, >= NOTE_MIN_MS; attack skipped
// - octaves are unknown from chroma, so distances are by pitch class

var INNER = 1;
var INNER_GAIN = 0.6;
var NOTE_PURITY = 0.3;
var NOTE_MIN_MS = 1000;
var INNER_ATTACK_MS = 150;
var INNER_SKIP = 0.2;          // of the segment, at its start
var inner_last_pc = -1;
var inner_used = {};           // seg id -> take_ms it was last used
var loop_pcs = {};             // every pitch class of the loop's chords: its scale

function set_inner(v) {
    INNER = v > 0 ? 1 : 0;
    post("ss.recall: inner voice " + (INNER ? "on" : "off") + "\n");
}

// { pc, purity } of a segment that is one held note, or null
function held_note(id) {
    var c = seg_chromas[id], seg = segments[id];
    if (!c || !seg || !seg.ready) return null;
    if ((seg.length / sr) * 1000 < NOTE_MIN_MS) return null;
    var tot = 0, best = 0, k;
    for (k = 0; k < 12; k++) { var v = Math.max(0, c[k]); tot += v; if (v > Math.max(0, c[best])) best = k; }
    if (!(tot > 0)) return null;
    var p = Math.max(0, c[best]) / tot;
    return p >= NOTE_PURITY ? { pc: best, purity: p } : null;
}

// { root, third, fifth, seventh } pitch classes of a triad, or null
// - seventh: the one in the loop's own scale
function chord_tones(pcs) {
    if (!pcs || pcs.length < 3) return null;
    for (var i = 0; i < pcs.length; i++) {
        var r = pcs[i];
        var has = function(d) { return pcs.indexOf((r + d) % 12) >= 0; };
        if (has(7) && (has(3) || has(4))) {
            var sev = loop_pcs[(r + 10) % 12] ? (r + 10) % 12 : (loop_pcs[(r + 11) % 12] ? (r + 11) % 12 : -1);
            return { root: r, third: (r + (has(4) ? 4 : 3)) % 12, fifth: (r + 7) % 12, seventh: sev };
        }
    }
    return null;
}

function pc_dist(a, b) { var d = Math.abs(a - b) % 12; return Math.min(d, 12 - d); }

// a step is best, a held common tone next, a leap costs more the wider it is
function lead_cost(d) { return d === 0 ? 1 : (d <= 2 ? 0 : (d <= 4 ? 0.8 : 0.4 * d)); }

// which of her held notes sings under this chord
function inner_choice(pcs) {
    var t = chord_tones(pcs);
    if (!t) return null;
    var pref = [[t.third, 0], [t.seventh, 0.5], [t.fifth, 1], [t.root, 1.5]];
    var pool = get_available_ids(), now = take_ms();
    var best = null, best_cost = 1e9, second = null, second_cost = 1e9;
    for (var i = 0; i < pool.length; i++) {
        var id = pool[i], n = held_note(id);
        if (!n || segments[id].busy_until > now) continue;
        var role = -1;
        for (var j = 0; j < pref.length; j++) if (pref[j][0] === n.pc) { role = pref[j][1]; break; }
        if (role < 0) continue;
        var lead = inner_last_pc < 0 ? 0 : lead_cost(pc_dist(n.pc, inner_last_pc));
        var again = inner_used[id] !== undefined ? Math.max(0, 3 - (now - inner_used[id]) / 15000) : 0;
        var cost = lead + role + again - n.purity;
        if (cost < best_cost) { second = best; second_cost = best_cost; best_cost = cost; best = { id: id, pc: n.pc }; }
        else if (cost < second_cost) { second_cost = cost; second = { id: id, pc: n.pc }; }
    }
    return second !== null && second_cost <= best_cost + STRAY_COST && stray() ? second : best;
}

// how long this chord lasted a loop ago
function chord_length_ms(key) {
    for (var i = chord_onsets.length - 2; i >= 0; i--) {
        if (chord_onsets[i].key === key && chord_onsets[i + 1].key !== key && i + 1 < chord_onsets.length - 1)
            return chord_onsets[i + 1].t - chord_onsets[i].t;
    }
    return prog_step_ms();
}

function set_note_purity(v) {
    if (typeof v !== "number") return;
    NOTE_PURITY = Math.max(0.2, Math.min(0.9, v));
    post("ss.recall: a held note has " + NOTE_PURITY + " of its energy on one pitch class\n");
}

var inner_task = null;

// one note of the line
// - a chord that lasts takes two notes, the second from its middle: her held notes are shorter than a bar
function inner_note(pcs, key, room_ms) {
    if (!INNER || current_act < 3 || music_stopped()) return 0;
    if (chord_onsets.length === 0 || chord_onsets[chord_onsets.length - 1].key !== key) return 0;   // the chord has moved on
    var pick = inner_choice(pcs);
    if (!pick) return 0;
    var src = segments[pick.id];
    var skip = Math.round(src.length * INNER_SKIP);
    var len = Math.min(src.length - skip, Math.round(sr * room_ms / 1000));
    if ((len / sr) * 1000 < 800) return 0;
    inner_last_pc = pick.pc;
    inner_used[pick.id] = take_ms();
    var note = { start: src.start + skip, length: len, timestamp_ms: src.timestamp_ms, p_ok: src.p_ok };
    outlet(2, "/ss/log/inner", pick.id, pick.pc, held_note(pick.id).purity);
    play_now(pick.id, 0, "inner", "h", 1,
             { layer: 0, n: 1, pcs: pcs, gain: INNER_GAIN * GHOST_GAIN, harm: 0, seg: note, attack: INNER_ATTACK_MS,
               space: spatial_place("inner", 0, 0) });
    return (len / sr) * 1000;
}

function inner_voice(pcs) {
    for (var i = 0; i < pcs.length; i++) loop_pcs[pcs[i]] = true;
    if (inner_task !== null) { inner_task.cancel(); inner_task = null; }
    if (!INNER || current_act < 3 || !clip_take() || music_stopped() || FX_DEPTH <= 0) return;
    if (FORM_ON && form_now().unit < 0) return;              // strophes only: the rests have their own material
    var key = pcs_key(pcs);
    var hold = Math.max(800, Math.min(4000, chord_length_ms(key))) - 150;
    var sounded = inner_note(pcs, key, hold);
    var half = hold / 2;
    if (sounded > 0 && hold >= 2400 && sounded < hold - 600) {
        inner_task = new Task(function() { inner_task = null; inner_note(pcs, key, hold - Math.max(half, sounded - 100)); });
        inner_task.schedule(Math.max(half, sounded - 100));
    }
}

// -- The ending: free, then one note --
// - after the last strophe: ENDING_LOOPS loops, units in an order drawn once per loop
// - on its last bar one held note of hers (root, else fifth, else third), fading over CLOSE_FADE of it
// - stopping the transport does not fade the closing note; mute and runaway do

var ENDING_LOOPS = 2;
var ENDING_PARTS = 0;          // set_ending_parts 1: three parts (at pitch, above, below)
var ENDING_GHOST = 0.5;        // pure tones at most half of the voice

function set_ending_parts(v) { ENDING_PARTS = v > 0 ? 1 : 0; }
var CLOSE_GAIN = 0.7;
var CLOSE_FADE = 0.75;         // of the note, fading
var ending_order = {};         // loop after the form -> the units in its order
var closed = false;
var voice_closing = [];

function set_ending_loops(n) {
    if (!(n >= 0)) return;
    ENDING_LOOPS = Math.round(Math.min(8, n));
    post("ss.recall: ending " + ENDING_LOOPS + " loops, then the closing note\n");
}

function ending_units(after) {
    if (!ending_order[after]) {
        var u = [];
        for (var i = 0; i < form_units; i++) u.push(i);
        for (var j = u.length - 1; j > 0; j--) {
            var k = Math.floor(Math.random() * (j + 1)), x = u[j];
            u[j] = u[k]; u[k] = x;
        }
        ending_order[after] = u;
    }
    return ending_order[after];
}

// which held note of hers ends the piece over this chord
function closing_choice(pcs) {
    var t = chord_tones(pcs);
    if (!t) return null;
    var pref = [[t.root, 0], [t.fifth, 0.6], [t.third, 0.9]];
    var pool = get_available_ids(), now = take_ms();
    var best = null, best_cost = 1e9;
    for (var i = 0; i < pool.length; i++) {
        var id = pool[i], n = held_note(id);
        if (!n || segments[id].busy_until > now) continue;
        var role = -1;
        for (var j = 0; j < pref.length; j++) if (pref[j][0] === n.pc) { role = pref[j][1]; break; }
        if (role < 0) continue;
        var cost = role - n.purity;
        if (cost < best_cost) { best_cost = cost; best = { id: id, pc: n.pc }; }
    }
    if (best !== null) return best;
    // no held note clear enough: the longest phrase whose strongest pitch class is a chord tone
    var best_len = 0;
    for (i = 0; i < pool.length; i++) {
        var sid = pool[i], c = seg_chromas[sid], sg = segments[sid];
        if (!c || !sg || !sg.ready || sg.busy_until > now || (sg.length / sr) * 1000 < NOTE_MIN_MS) continue;
        var top = 0;
        for (var k = 1; k < 12; k++) if (c[k] > c[top]) top = k;
        if ([t.root, t.fifth, t.third].indexOf(top) < 0) continue;
        if (sg.length > best_len) { best_len = sg.length; best = { id: sid, pc: top }; }
    }
    return best;
}

// the chord now sounding is the n-th of its loop (0-based), of how many
function chord_in_loop() {
    var n = 0, prev = 0;
    for (var i = 0; i < chord_onsets.length; i++) {
        if (chord_onsets[i].loop === loop_index) n++;
        else if (chord_onsets[i].loop === loop_index - 1) prev++;
    }
    return { idx: n - 1, of: prev > 0 ? prev : LOOP_BARS };
}

// the last bar of the ending (bar 72): only the closing note begins there, bar 73 is for tails
// - by time, not chord count: the loop's last bar may hold two chords
function ending_last_bar() {
    if (!FORM_ON) return false;
    var f = form_now();
    if (f.after === undefined) return false;
    if (f.after >= ENDING_LOOPS) return true;
    if (f.after !== ENDING_LOOPS - 1) return false;
    var ends = ending_ends_ms(), lm = loop_ms_est();
    if (ends < 0 || lm <= 0) {                               // no clock yet: the loop's last chord
        var c = chord_in_loop();
        return c.idx >= c.of - 1;
    }
    return ends - take_ms() <= lm / LOOP_BARS + 50;
}

function loop_ms_est() {
    var t0 = loop_start_t(loop_index), tp = loop_start_t(loop_index - 1);
    if (tp >= 0 && t0 > tp) return t0 - tp;
    return beat_iv_ms > 0 ? beat_iv_ms * 4 * LOOP_BARS : -1;
}

// when the ending's last loop is over (ms on the take clock), or -1 if not known
function ending_ends_ms() {
    var f = form_now();
    if (!FORM_ON || f.after === undefined || f.after >= ENDING_LOOPS) return -1;
    var t0 = loop_start_t(loop_index), loop_ms = loop_ms_est();
    if (t0 < 0 || loop_ms <= 0) return -1;
    return t0 + loop_ms * (ENDING_LOOPS - f.after);
}

function closing_note(pcs) {
    if (closed || !FORM_ON || !clip_take() || music_stopped() || FX_DEPTH <= 0 || MUTED) return;
    if (!ending_last_bar()) return;
    closed = true;
    var pick = closing_choice(pcs);
    if (!pick) { outlet(2, "/ss/log/close", "none", -1, 0); return; }
    var src = segments[pick.id];
    var skip = Math.round(src.length * INNER_SKIP);
    var len = Math.min(src.length - skip, Math.round(sr * 8));
    var room = ending_ends_ms();                             // the last bar, and bar 73 to die away in
    if (room > 0) len = Math.min(len, Math.round(sr * 2 * (room - take_ms()) / 1000));
    var len_ms = (len / sr) * 1000;
    var note = { start: src.start + skip, length: len, timestamp_ms: src.timestamp_ms, p_ok: src.p_ok };
    var hn = held_note(pick.id);
    outlet(2, "/ss/log/close", pick.id, pick.pc, hn ? hn.purity : 0);
    play_now(pick.id, 0, "close", "h", 1,
             { layer: 0, n: 1, pcs: pcs, gain: CLOSE_GAIN * GHOST_GAIN, harm: 0, seg: note, attack: INNER_ATTACK_MS,
               release: CLOSE_FADE * len_ms, space: { pan: 0.5, depth: 0.15, width: 0.2 } });
}

// -- Material: the rest's line (set_rest_backwards 1: reversed) --
// - in the rests of acts 2 and 3 the strophe just sung returns, each phrase in its own window of the loop
// - reversed, each line swells into the attack it began with

var REVERSE = 1;
var REST_BACKWARDS = 0;        // set_rest_backwards 1: the rest's line runs backwards

function set_rest_backwards(v) {
    REST_BACKWARDS = v > 0 ? 1 : 0;
    post("ss.recall: the rest's line runs " + (REST_BACKWARDS ? "backwards" : "forwards") + "\n");
}

function set_reverse(v) {
    REVERSE = v > 0 ? 1 : 0;
    post("ss.recall: reverse " + (REVERSE ? "on" : "off") + "\n");
}

function reverse_rest(f) {
    return REVERSE === 1 && !words_rest(f) && FORM_ON && f.unit < 0 && f.after === undefined && f.prev >= 0 &&
           (current_act === 2 || current_act === 3) && FX_DEPTH > 0;
}

// -- Density: the wall (set_wall, off by default) --
// - act 3: a returning phrase brings a second one from another unit at the same place, quieter, other side

var WALL = 0;
var WALL_GAIN = 0.7;

function set_wall(v) {
    WALL = v > 0 ? 1 : 0;
    post("ss.recall: wall " + (WALL ? "on" : "off") + "\n");
}

function words_rest(f) {
    return WORDS === 1 && FORM_ON && f.unit < 0 && f.after === undefined && f.prev >= 0 &&
           (current_act === 2 || current_act === 3) && FX_DEPTH > 0;
}

// the units the ghost may draw from now, by preference; null = any (form off), [] = silent here
function ghost_units(f) {
    if (!FORM_ON) return null;
    // after the last strophe: ENDING_LOOPS loops, then only the closing note
    if (f.after !== undefined) return f.after < ENDING_LOOPS ? ending_units(f.after) : [];
    if (f.unit < 0) {
        if (words_rest(f) || reverse_rest(f)) return [f.prev];
        if (current_act === 3 && f.prev >= 0) return [f.prev];
        if (current_act >= 4) return [0];
        return [];
    }
    var u = f.unit;
    if (current_act >= 4) return [u ^ 2, u ^ 3, u ^ 1, u];
    if (current_act === 3) return [u ^ 1, u ^ 2, u];
    return [u];
}

function wall_ms() { return new Date().getTime(); }
function take_ms() { return wall_ms() - take_t0; }

function set_align(v) {
    ALIGN = v > 0;
    post("ss.recall: align " + (ALIGN ? "on" : "off") + "\n");
}

// -- Bound to the music --
// - with a chord clip, the ghost sings only while the clip and Live's transport run
// - when chords or beats stop: everything is faded and nothing new starts, the free paths included

var HUSH_FADE_MS = 250;
var last_beat_wall = -1;
var beat_iv_ms = 0;
var hushed = false;

function clip_take() {
    return ALIGN && TRIGGER === "voice" && ablation_mode === "off" && chord_onsets.length > 0;
}

function music_stopped() {
    if (!clip_take()) return false;
    if (!midi_fresh()) return true;
    return beat_iv_ms > 0 && wall_ms() - last_beat_wall > 2.5 * beat_iv_ms;
}

// keep_close: the music has stopped, the closing note rings out (mute and runaway fade it too)
function hush(keep_close) {
    owed = 0;
    if (inner_task !== null) { inner_task.cancel(); inner_task = null; }
    for (var i = 0; i < aligned_tasks.length; i++) aligned_tasks[i].cancel();
    aligned_tasks = [];
    pending = [];
    for (var v = 0; v < MAX_VOICES; v++) {
        if (!voice_active[v]) continue;
        if (keep_close && voice_closing[v]) continue;
        if (voice_tasks[v] !== null) voice_tasks[v].cancel();
        voice_shadow[v] = false;
        make_releaser(v, HUSH_FADE_MS)();
    }
}

function music_tick() {
    var stopped = music_stopped();
    if (stopped && !hushed) { hush(true); rest_gate(); }
    hushed = stopped;
    return stopped;
}

// -- Rests are not remembered --
// - in the introduction, the rests and after the last strophe she is not recorded (rest 1 / rest 0 -> ss_form)
// - a rest closes one beat before its strophe, so a pickup note is kept
// - only with the chord clip and the form; the ghost still sings in the rests

var REST_GATE = 1;
var rest_sent = -1;
var rest_task = null;

function set_rest_gate(v) {
    REST_GATE = v > 0 ? 1 : 0;
    rest_gate();
    post("ss.recall: rests " + (REST_GATE ? "not recorded" : "recorded") + "\n");
}

function send_rest(v) {
    if (v === rest_sent) return;
    rest_sent = v;
    outlet(3, "rest", v);
}

function loop_start_t(loop) {
    for (var i = 0; i < chord_onsets.length; i++) if (chord_onsets[i].loop === loop) return chord_onsets[i].t;
    return -1;
}

// at every chord: is this a rest, and when does the strophe after it begin
function rest_gate() {
    if (rest_task !== null) { rest_task.cancel(); rest_task = null; }
    if (!REST_GATE || !FORM_ON || !ALIGN || TRIGGER !== "voice" || ablation_mode !== "off" ||
        chord_onsets.length === 0 || music_stopped()) { send_rest(0); return; }
    if (form_now().unit >= 0) { send_rest(0); return; }
    var t0 = loop_start_t(loop_index);
    if (form_at(loop_index + 1).unit < 0 || !(beat_iv_ms > 0) || t0 < 0) { send_rest(1); return; }
    var due = t0 + (LOOP_BARS * 4 - 1) * beat_iv_ms - take_ms();   // one beat before the strophe
    if (due <= 0) { send_rest(0); return; }
    send_rest(1);
    rest_task = new Task(function() { rest_task = null; send_rest(0); });
    rest_task.schedule(due);
}

function aligned_mode() {
    return ALIGN && TRIGGER === "voice" && ablation_mode === "off" && chord_onsets.length > 0 && midi_fresh();
}

function reset_aligned() {
    // the clip's first chord may arrive just before the take is cleared: it still opens the loop
    var now = wall_ms();
    var last = chord_onsets.length ? chord_onsets[chord_onsets.length - 1] : null;
    var opening = last && now - (take_t0 + last.t) < TAKE_START_TOL_MS ? last.key : null;
    take_t0 = now;
    chord_onsets = [];
    chord_onset_t = -1;
    seg_chord = {};
    loop_key = opening;
    loop_index = 0;
    act4_loop = -1;
    if (opening !== null) chord_onsets.push({ t: 0, key: opening, loop: 0 });
    rest_gate();
    owed = 0;
    inner_last_pc = -1;
    if (inner_task !== null) { inner_task.cancel(); inner_task = null; }
    inner_used = {};
    loop_pcs = {};
    ending_order = {};
    closed = false;
    hushed = false;
    last_beat_wall = -1;
    beat_iv_ms = 0;
    aligned_free_ms = 0;
    aligned_ends = [];
    for (var i = 0; i < aligned_tasks.length; i++) aligned_tasks[i].cancel();
    aligned_tasks = [];
}

function tag_segment(id, ts_ms) {
    for (var i = chord_onsets.length - 1; i >= 0; i--) {
        var c = chord_onsets[i];
        if (c.t <= ts_ms + ALIGN_TOL_MS) {
            var f = form_at(c.loop);
            seg_chord[id] = { key: c.key, off: Math.max(0, ts_ms - c.t), loop: c.loop, unit: f.unit, section: f.section };
            return;
        }
    }
}

function owe(n, source, thick) {
    owed = n;
    owed_source = source;
    owed_thick = thick;
    aligned_tick();
}

function aligned_tick() {
    if (!aligned_mode()) return;
    // in a rest that belongs to the words or the reversed line, one is always owed
    var words = words_rest(form_now());
    var rev = reverse_rest(form_now());
    var rest_src = words ? "words" : (rev ? "reverse" : null);
    if (rest_src && owed <= 0) { owed = 1; owed_source = rest_src; owed_thick = false; }
    if (!rest_src && (owed_source === "words" || owed_source === "reverse")) { owed = 0; owed_source = "phrase"; }   // the rest is over
    if (rest_src) owed_source = rest_src;
    if (owed <= 0) return;
    var now = take_ms();
    var k;
    if (owed_thick) {
        var live = [];
        for (k = 0; k < aligned_ends.length; k++) if (aligned_ends[k] > now) live.push(aligned_ends[k]);
        aligned_ends = live;
        if (live.length >= THICK_VOICES) return;
    } else if (now < aligned_free_ms - LINE_OVERLAP_MS) {
        return;
    }
    var cur = chord_onsets[chord_onsets.length - 1];
    var since = now - cur.t;
    var want = ghost_units(form_at(cur.loop));
    if (want && want.length === 0) { owed = 0; return; }     // a rest it keeps
    if (closed || ending_last_bar()) { owed = 0; return; }   // bar 72: only the closing note
    var pool = filter_recent(get_available_ids());
    // a phrase whose place still lies ahead under this chord, in a unit ghost_units allows
    // - nearest unit preference first, then which_self
    var best = null, best_off = 0, best_score = 0, best_rank = 0;
    var skip_unit = null;
    var pick = function() {
        best = null; best_off = 0; best_score = 0; best_rank = 0;
        for (k = 0; k < pool.length; k++) {
            var sc = seg_chord[pool[k]];
            var seg = segments[pool[k]];
            if (!sc || !seg || !seg.ready || seg.due || sc.key !== cur.key) continue;
            if (seg.busy_until > now) continue;                  // sounding inside a phrase that has returned
            if (words && !seg.p_ok) continue;                    // its percussive part was never written
            if (!words && phrase_span(pool[k]).length < MIN_RETURN_MS * sr / 1000) continue;   // too short: a chop
            var off = sc.off + ALIGN_SHIFT_MS;
            if (off < since - 20) continue;
            var rank = want ? want.indexOf(sc.unit) : 0;
            if (rank < 0) continue;
            if (skip_unit !== null && sc.unit === skip_unit) continue;
            var score = which_self(pool[k]);
            if (best === null || rank < best_rank ||
                (rank === best_rank && (score > best_score || (score === best_score && off < best_off)))) {
                best = pool[k]; best_off = off; best_score = score; best_rank = rank;
            }
        }
    };
    pick();
    if (best === null) return;
    owed--;
    outlet(2, "/ss/log/form", best, cur.loop, form_at(cur.loop).unit, seg_chord[best].unit, seg_chord[best].section, Math.round(best_off));
    var src_now = words ? "words" : owed_source;
    launch_aligned(best, Math.max(0, best_off - since), src_now, owed_thick, words);
    // set_wall: act 3, a second line from another unit at the same place
    if (WALL && want && !owed_thick && !rest_src && current_act === 3 && form_at(cur.loop).unit >= 0 && FX_DEPTH > 0) {
        skip_unit = seg_chord[best].unit;
        var first_off = best_off;
        pick();
        if (best !== null && Math.abs(best_off - first_off) < 600) {
            outlet(2, "/ss/log/form", best, cur.loop, form_at(cur.loop).unit, seg_chord[best].unit, seg_chord[best].section, Math.round(best_off));
            launch_aligned(best, Math.max(0, best_off - since), "layer", false, false);
        }
    }
    aligned_tick();          // thick: more than one may begin here (thin stops at the taken line)
}

// which of her earlier selves returns: higher score wins, ties go to the earlier place
// - act 2 the newest pass, act 4 the oldest
// - act 3 the least like what she sings now (the most like it below autonomy 0.5)
function which_self(id) {
    // by loop pass, not by place within a bar
    var pass = seg_chord[id] ? seg_chord[id].loop : 0;
    if (current_act <= 2) return pass;
    if (current_act >= 4) return -pass;
    var mine = seg_descs[seg_ids[seg_ids.length - 1]];
    var d = desc_distance(seg_descs[id], mine);
    return autonomy_level >= 0.5 ? d : -d;
}

// a phrase returns whole: from the chosen segment on through contiguous segments to the phrase end
// - PHRASE_MAX_MS at most; one voice plays the span
var PHRASE_MAX_MS = 8000;
var PHRASE_JOIN_MS = 60;
var MIN_RETURN_MS = 1200;      // shorter returns read as chops: left out

function phrase_span(id) {
    var seg = segments[id];
    var ids = [id];
    var len = seg.length;
    var i = seg_ids.lastIndexOf(id);
    var cur = seg;
    while (i >= 0 && !cur.phrase_end && i + 1 < seg_ids.length) {
        var nx = segments[seg_ids[i + 1]];
        if (!nx || !nx.ready || nx.due) break;
        if (Math.abs(nx.start - (cur.start + cur.length)) > PHRASE_JOIN_MS * sr / 1000) break;
        if ((nx.start + nx.length - seg.start) / sr * 1000 > PHRASE_MAX_MS) break;
        len = nx.start + nx.length - seg.start;
        ids.push(seg_ids[i + 1]);
        cur = nx;
        i++;
    }
    return { ids: ids, length: len };
}

// -- Time: in act 4 the line wears down (set_shorten) --
// - in the last strophe the lead keeps less of each phrase per loop pass (SHORT_KEEP)
// - the cut snaps to a note end within SHORT_SNAP, else falls inside a note
// - never a hard cut: plays on past the kept part and fades over that margin (SHORT_TAIL_MS at most)
// - the cut notes stay busy; the ending after the form is whole

var SHORTEN = 1;
var SHORT_KEEP = [1, 0.6, 0.35, 0];     // by loop pass since its first return in act 4; 0 = one note
var SHORT_NOTE = 0.25;                  // of a one-segment phrase, when it is down to a note
var SHORT_MIN_MS = 1200;
var SHORT_SNAP = 0.12;                  // of the phrase: a note ending this near the cut takes it
var SHORT_TAIL_MS = 900;
var act4_loop = -1;

function set_shorten(v) {
    SHORTEN = v > 0 ? 1 : 0;
    post("ss.recall: act 4 shortening " + (SHORTEN ? "on" : "off") + "\n");
}

// { length, tail } in samples for this return, or null when it stays whole
function shortened(span) {
    if (!SHORTEN || current_act < 4 || FX_DEPTH <= 0 || ablation_mode !== "off") return null;
    var f = form_now();
    if (!FORM_ON || f.after !== undefined || f.unit < 0) return null;      // passes are counted inside the strophe
    if (act4_loop < 0) act4_loop = loop_index;
    var keep = SHORT_KEEP[Math.min(SHORT_KEEP.length - 1, loop_index - act4_loop)];
    if (keep >= 1) return null;
    var first = segments[span.ids[0]], len, k;
    if (keep <= 0) {
        // one note: its first segment, and never more than a quarter of the phrase
        len = Math.min(first.length, Math.round(span.length * SHORT_NOTE));
    } else {
        // so much of its length, at the end of a note if one ends near there
        len = Math.round(span.length * keep);
        var near = Math.round(span.length * SHORT_SNAP);
        for (k = 0; k < span.ids.length - 1; k++) {
            var sg = segments[span.ids[k]], edge = sg.start + sg.length - first.start;
            if (Math.abs(edge - len) <= near) { len = edge; break; }
        }
    }
    len = Math.max(Math.round(sr * SHORT_MIN_MS / 1000), len);
    var tail = Math.min(Math.round(sr * SHORT_TAIL_MS / 1000), span.length - len);
    if (tail < Math.round(sr * 0.1)) return null;          // nothing left to fade into: it is whole
    return { length: len, tail: tail };
}

function launch_aligned(id, delay_ms, source, thick, words) {
    var seg = segments[id];
    var span = phrase_span(id);
    var whole_end = take_ms() + delay_ms + (span.length / sr) * 1000;
    var cut = !thick && !words && source !== "reverse" && source !== "layer" ? shortened(span) : null;
    if (cut) span = { ids: span.ids, length: cut.length + cut.tail };
    // in the ending, everything has died away when bar 73 begins
    var ends = ending_ends_ms(), ending_fade = -1;
    if (ends > 0) {
        var room = ends - (take_ms() + delay_ms);
        if (room < MIN_RETURN_MS) return;
        if ((span.length / sr) * 1000 > room) {
            span = { ids: span.ids, length: Math.round(sr * room / 1000) };
            ending_fade = Math.min(SHORT_TAIL_MS, 0.4 * room);
        }
    }
    var end = take_ms() + delay_ms + (span.length / sr) * 1000;
    if (thick) aligned_ends.push(end); else aligned_free_ms = end;
    seg.due = true;
    for (var j = 0; j < span.ids.length; j++) segments[span.ids[j]].busy_until = whole_end;
    var layer = thick ? (aligned_layer++ % THICK_VOICES) : 0;
    var place = { layer: layer, n: thick ? THICK_VOICES : 1,
                  pcs: ring_pcs_for(id), gain: (thick ? THICK_GAIN : THIN_GAIN) * GHOST_GAIN, length: span.length,
                  harm: words ? 0 : harmony_shift(id, harmony_role(thick, layer), shadow_sounding() ? shadow_harm : undefined) };
    if (!thick && !words && place.harm !== 0) place.gain *= HARM_GAIN;
    if (words) { place.src = 1; place.gain = WORDS_GAIN * GHOST_GAIN; place.opposite = true; }
    if (source === "layer") place.gain *= WALL_GAIN;
    if (source === "reverse") {
        // the rest answers with her last line, at her pitch, unsieved; forwards unless set_rest_backwards 1
        place.rev = REST_BACKWARDS === 1;
        place.harm = 0;
        place.noring = true;
    }
    if (cut) place.release = (cut.tail / sr) * 1000;        // the fade is the margin, not the usual release
    if (ending_fade > 0) place.release = ending_fade;
    var sc_ = seg_chord[id];
    place.space = spatial_place(words ? "words" : (thick ? "thick" : "thin"), layer, sc_ ? loop_index - sc_.loop : 0);
    if (place.space) place.opposite = false;
    if (source === "reverse") place.move = "approach";
    else if (!thick && !words && current_act === 3) place.move = "cross";
    else if (!thick && !words && current_act >= 4) place.move = "recede";
    place.late = 0;                 // a returning phrase is moved by groove~ on its own copy: no shifter delay
    delay_ms = Math.max(0, delay_ms - place.late);
    var go = function() {
        seg.due = false;
        if (!segments[id]) return;
        play_now(id, Math.round(delay_ms), source, "h", 1, place);
    };
    if (delay_ms < 15) { go(); return; }
    var t = new Task(go);
    t.schedule(delay_ms);
    aligned_tasks.push(t);
    if (aligned_tasks.length > 32) aligned_tasks.shift();
}

// -- proactive recall: irregular, more forthcoming the longer she rests --
// - the gap is drawn again after each recall: shorter with autonomy and with her silence, x 0.6-1.5
// - PROACTIVE_REST_P of turns are left empty; recalls still wait for the beat

var PROACTIVE_BASE_MS  = 4000;
var PROACTIVE_RANGE_MS = 2500;
var PROACTIVE_REST_P   = 0.15;
var ASSOC_P            = 0.15;     // the occasional far leap, autonomy > 0.6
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
    var cue = last_cue_ms();
    var silence = elapsed_ms - cue;
    if (silence <= PROACTIVE_SILENCE_MS) return;
    // the ghost's progression moves at her pace, unless MIDI is still coming in
    if (!midi_fresh()) {
        if (ghost_pos < 0) ghost_next_ms = Math.max(elapsed_ms, Math.max(cue, last_midi_ms) + prog_step_ms());
        while (elapsed_ms >= ghost_next_ms) {
            ghost_step();
            ghost_next_ms += prog_step_ms();
        }
    }
    if (elapsed_ms < next_proactive_ms) return;
    next_proactive_ms = elapsed_ms + proactive_gap_ms(autonomy_level, silence);
    // act 4 is one line: the next phrase waits until this one is nearly over
    if (autonomy_level >= LINE_FROM) next_proactive_ms = Math.max(next_proactive_ms, line_end_ms - LINE_OVERLAP_MS);
    if (Math.random() < PROACTIVE_REST_P) return;          // a rest
    attempt_proactive();
}

function attempt_proactive() {
    if (seg_count < 2) return;
    if (clip_take() && !aligned_mode()) return;

    // never while aligned: a jump lands off its place in the loop
    if (!aligned_mode() && autonomy_level > 0.6 && last_recalled_id !== null && Math.random() < ASSOC_P) {
        var jump_target = find_associative_target(last_recalled_id);
        if (jump_target !== null) {
            recall_source = "assoc";
            outlet(3, "strategy", "Associative");
            outlet(2, "/ss/recall/assoc", last_recalled_id, jump_target, last_assoc_dist);
            trigger_playback(jump_target);
            return;
        }
    }

    if (aligned_mode()) {
        // thick only when she has finished: silent for a while and, with a form, past its last strophe
        var thick = current_act === 4 && elapsed_ms - last_cue_ms() >= THICK_AFTER_MS && (!FORM_ON || form_ended());
        owe(thick ? THICK_VOICES : 1, "proactive", thick);
        return;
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

// -- associative recall --
// exhaustive TIV-distance scan: a few hundred segments take well under 1 ms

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

// -- act-to-strategy mapping --
// random is the ablation control only: no act maps to it (pin it with `strategy r`)
var ACT_STRATEGIES = { 1: "m", 2: "a", 3: "h", 4: "h" };
var STRATEGY_NAMES = { m: "Mirror", r: "Random", a: "Recency", h: "Harmony" };

function apply_act_strategy() {
    if (strategy_pinned) return;
    var s = ACT_STRATEGIES[current_act];
    if (s && s !== STRATEGY) {
        STRATEGY = s;
        outlet(3, "strategy", STRATEGY_NAMES[s]);
        post("ss.recall: act " + current_act + " -> strategy " + STRATEGY_NAMES[s] + "\n");
    }
}

// -- segment registry (mirrors ss.listener) --
var query_buf = null;          // cached Buffer reference for _query_chroma

var segments = {};             // { id: { start, length, timestamp_ms, ready, p_ok, ... } }
var seg_ids  = [];             // ordered list of segment IDs
var seg_count = 0;
var first_seg_ts = -1;         // timestamp of first segment (for clock sync)

// -- playback voice management (poly~ 8 voices) --
var MAX_VOICES   = 8;
var voice_active = [];
var voice_tasks  = [];
var voice_shadow = [];          // this voice is the shadow
var voice_counter = 0;

// sounding voices for the panel: bitmask (voice 1 = bit 0), sent as `voices <mask>` on change
var voices_sent = -1;

function voices_report() {
    var m = 0;
    for (var i = 0; i < voice_active.length; i++) if (voice_active[i]) m |= (1 << i);
    if (m === voices_sent) return;
    voices_sent = m;
    outlet(3, "voices", m);
}

function init_voices() {
    // a release still scheduled must not fire into a voice handed to a new recall
    for (var t = 0; t < voice_tasks.length; t++) {
        if (voice_tasks[t] !== null) voice_tasks[t].cancel();
    }
    voice_active = [];
    voice_tasks  = [];
    voice_shadow = [];
    for (var i = 0; i < MAX_VOICES; i++) {
        voice_shadow.push(false);
        voice_active.push(false);
        voice_tasks.push(null);
    }
    voice_counter = 0;
    // one by one, never "mute 0 1": after a global mute poly~ ignores "mute <n> 0" (verified in Max 9.0.9)
    for (var v = 1; v <= MAX_VOICES; v++) outlet(1, "mute", v, 1);
    voices_sent = -1;
    voices_report();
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

// fades the voice out and frees it
// - a segment ends at the next onset, often mid-note: a short cut sounds like a chop
var RELEASE_SHARE = 0.4;        // of a short phrase
var ATTACK_MS = 80;
var RELEASE_MS = 400;

function release_ms(dur_ms) {
    return Math.max(30, Math.min(RELEASE_MS, RELEASE_SHARE * dur_ms));
}

// once the fade is over the voice is muted so idle voices cost no DSP; play_now unmutes it
var VOICE_MUTE_AFTER_MS = 30;      // after the end of the fade

function make_muter(idx) {
    return function() {
        outlet(1, "mute", idx + 1, 1);
        voice_tasks[idx] = null;
    };
}

function make_releaser(idx, fade_ms) {
    if (fade_ms === undefined) fade_ms = 30;
    return function() {
        outlet(1, "target", idx + 1);
        outlet(1, "gainL", 0, fade_ms);
        outlet(1, "gainR", 0, fade_ms);
        outlet(1, "mgainL", 0, fade_ms);
        outlet(1, "mgainR", 0, fade_ms);
        voice_active[idx] = false;
        voices_report();
        var m = new Task(make_muter(idx));
        m.schedule(fade_ms + VOICE_MUTE_AFTER_MS);
        voice_tasks[idx] = m;
    };
}

// -- chroma utilities --
function midi_to_chroma(notes) {
    // binary chroma of the MIDI notes, normalized to sum 1
    var chroma = [0,0,0,0,0,0,0,0,0,0,0,0];
    for (var pitch in notes) {
        if (notes.hasOwnProperty(pitch) && notes[pitch]) {
            var pc = parseInt(pitch, 10) % 12;
            chroma[pc] = 1.0;
        }
    }
    var total = 0;
    for (var i = 0; i < 12; i++) total += chroma[i];
    if (total > 0) {
        for (var i = 0; i < 12; i++) chroma[i] /= total;
    }
    return chroma;
}

// -- MIDI note input --
function note(pitch, velocity) {
    if (velocity > 0) {
        NOTE_HOLD[pitch] = true;
        if (chord_timer === null) chord_onset_t = take_ms();
    } else {
        // a note-off keeps the snapshot: a staccato chord released inside the window still counts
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
        chord_timer = null;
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
    // a chord always sets the harmony in force; it triggers a recall only with set_trigger chord|both
    last_midi_ms = elapsed_ms;
    remember_chord(chord_pcs(notes), midi_to_chroma(notes), "performer");
    var ckey = pcs_key(chord_pcs(notes));
    var ct = chord_onset_t >= 0 ? chord_onset_t : take_ms();
    var sl = song_loop_at(take_t0 + ct);
    if (sl >= 0) {
        // Live's song position counts the loops: bars 1-4 are loop 0
        if (sl !== loop_index || loop_key === null) { loop_index = sl; loop_key = ckey; }
    }
    else if (loop_key === null) {
        // no song position: the clip and the take start together, so the first chord opens the loop
        // - a first chord later than OPEN_LATE_MS (note-on missed) does not: the loop opens on
        //   the chord within half a beat of a loop boundary of the beat clock
        var lm = beat_iv_ms > 0 ? beat_iv_ms * 4 * LOOP_BARS : 0;
        if (ct <= OPEN_LATE_MS) loop_key = ckey;
        else if (lm > 0) {
            var k = Math.round(ct / lm);
            if (k >= 1 && Math.abs(ct - k * lm) <= lm / (LOOP_BARS * 4) / 2) { loop_key = ckey; loop_index = k; }   // within half a beat
        }
    }
    else if (ckey === loop_key && chord_onsets.length > 0 && chord_onsets[chord_onsets.length - 1].key !== loop_key) loop_index++;
    chord_onsets.push({ t: ct, key: ckey, loop: loop_index });
    if (ckey === loop_key) {
        // for the panel: loop, strophe (-1 = rest), unit, ended
        var fnow = form_at(loop_index);
        outlet(3, "form", loop_index, fnow.section, fnow.unit, fnow.after !== undefined ? 1 : 0);
    }
    if (chord_onsets.length > 600) chord_onsets.shift();
    chord_onset_t = -1;
    rest_gate();
    aligned_tick();
    inner_voice(chord_pcs(notes));
    closing_note(chord_pcs(notes));
    if (TRIGGER === "voice") return;
    if (seg_count < 2) return;
    last_chord_ms = elapsed_ms;
    recall_source = "chord";
    next_proactive_ms = 0;
    recall_now(notes);
}

function recall_now(notes) {
    if (STRATEGY === "m") {
        do_mirror_recall();
    } else if (STRATEGY === "r") {
        do_random_recall();
    } else if (STRATEGY === "a") {
        do_age_recall();
    } else if (notes) {
        do_harmony_recall(notes);
    } else {
        harmony_query(last_query_chroma);
    }
}

// -- H strategy: harmony-aware kdtree query --
function do_harmony_recall(notes) {
    harmony_query(midi_to_chroma(notes || NOTE_HOLD));
}

function harmony_query(chroma) {
    if (!chroma) { do_random_recall(); return; }
    set_query_chroma(chroma);
    var tiv = last_query_tiv;

    if (!query_buf) query_buf = new Buffer("_query_chroma");
    for (var i = 0; i < 12; i++) {
        query_buf.poke(1, i, tiv[i]);
    }

    outlet(0, "knearest", "_query_chroma", 5);
}

// -- anti-repetition filter --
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

// a layer counts for anti-repetition but does not become last_recalled_id
function record_recall(seg_id, is_layer) {
    recent_recalls.push(seg_id);
    if (recent_recalls.length > RECENT_RECALL_SIZE) {
        recent_recalls.shift();
    }
    if (!is_layer) last_recalled_id = seg_id;
}

// -- R strategy: random --
function do_random_recall() {
    var pool = filter_recent(get_available_ids());
    if (pool.length === 0) return;
    var idx = Math.floor(Math.random() * pool.length);
    trigger_playback(pool[idx]);
}

// -- M strategy: mirror, the newest phrase that may be played --
// - skips the phrase answered last time, so the same one is not returned twice in a row

function do_mirror_recall() {
    var pool = get_available_ids();
    if (pool.length === 0) return;
    var pick = pool[pool.length - 1];
    if (pick === last_recalled_id && pool.length > 1) pick = pool[pool.length - 2];
    trigger_playback(pick);
}

// -- A strategy: random among the newer 60% of what is available --
function do_age_recall() {
    var pool = filter_recent(get_available_ids());
    if (pool.length === 0) return;
    var pool_start = Math.floor(pool.length * 0.4);
    var idx = pool_start + Math.floor(Math.random() * (pool.length - pool_start));
    trigger_playback(pool[idx]);
}

// -- layering: several memories at once --
// - harmony query: the best 2 from autonomy 0.4, the best 3 from 0.6; extra layers logged as `layer`

var MAX_LAYERS = 3;

// act 4 thins again: 2 layers from 0.85, 1 from 0.88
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

// -- kdtree result handling --
function recall_result() {
    var args = arrayfromargs(arguments);
    if (args.length < 1) return;

    // available and not recently recalled; score = rank - conflict + timbral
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

        // timbral re-ranking against the last recalled segment
        var timbral_score = 0;
        if (last_recalled_desc && seg_descs[args[i]]) {
            var tdist = desc_distance(last_recalled_desc, seg_descs[args[i]]);
            var timbral_weight = 0.15;
            // autonomy > 0.5 rewards distance, < 0.5 proximity
            timbral_score = (autonomy_level > 0.5 ? 1 : -1) * tdist * timbral_weight;
        }

        scored.push({ id: args[i], score: rank_score - alpha * conflict + timbral_score });
    }

    // fallback: an available hit even if recently recalled; none -> random available segment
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

    scored.sort(function(a, b) { return b.score - a.score; });

    var best_id = scored[0].id;

    // continuity bias: prefer the segment after the last recalled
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

// -- beat synchronization --
// - recalls wait for the next `beat` from Live's transport
// - BEAT_TIMEOUT_MS releases them anyway when the transport is stopped

var beat_sync        = true;
var BEAT_TIMEOUT_MS  = 1500;
var pending          = [];      // [{ id, requested_ms, source, strategy, scale, place }]
var beat_timeout     = null;

function trigger_playback(seg_id, scale, layer, n_layers) {
    if (scale === undefined) scale = 1;
    if (layer === undefined) layer = 0;
    if (n_layers === undefined) n_layers = 1;
    var place = { layer: layer, n: n_layers, pcs: ring_pcs_for(seg_id) };
    if (!beat_sync) {
        play_now(seg_id, 0, recall_source, STRATEGY, scale, place);
        return;
    }
    // fix source and strategy now: a chord or act change may overwrite the globals before the beat
    pending.push({ id: seg_id, requested_ms: elapsed_ms,
                   source: recall_source, strategy: STRATEGY, scale: scale, place: place });
    if (beat_timeout === null) {
        beat_timeout = new Task(flush_pending);
        beat_timeout.schedule(BEAT_TIMEOUT_MS);
    }
}

function beat() {
    var w = wall_ms();
    if (last_beat_wall >= 0) {
        var iv = w - last_beat_wall;
        if (iv >= 200 && iv <= 2000) beat_iv_ms = iv;
    }
    last_beat_wall = w;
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

// -- voice processing: leaving the form --
// - one arc over autonomy a; each act takes one thing away and what is left is still her
// - act 1 mirror: a faint dark double 22 ms late on the other side, ~8 cents flat
// - act 2 erode: the percussive part is subtracted (the words)
// - act 3 ring: the chroma sieve, direct voice yields as sqrt(1 - ring^2) (the body)
// - act 4 ghost: a pure tone on her pitch and loudness replaces the voice
// - smear (act 2 grains) and send (room) support; every term is 0 at depth 0 (plain play~)

var FX_DEPTH      = 1.0;
var MIRROR_MAX    = 0.35;
var ERODE_MAX     = 0.9;
var RING_MAX      = 0.8;
var GHOST_MAX     = 1.0;
var SMEAR_MAX_MS  = 45;
var SEND_MAX      = 0.32;
var SEND_PULL     = 0.3;      // share of the send pulled back in act 4

function smoothstep(lo, hi, x) {
    if (x <= lo) return 0;
    if (x >= hi) return 1;
    var t = (x - lo) / (hi - lo);
    return t * t * (3 - 2 * t);
}

// conflict 0..1 (harmony_conflict) deepens the sieve, see subtractive harmonization
function fx_params(a, depth, conflict) {
    a = Math.max(0, Math.min(1, a));
    depth = Math.max(0, Math.min(1, depth));
    conflict = Math.max(0, Math.min(1, conflict || 0));
    var ring_base = RING_MAX * smoothstep(0.4, 0.7, a) * (1 - smoothstep(0.75, 1.0, a));
    var sub = SUBTRACT * smoothstep(0.15, 0.35, a) * smoothstep(SUB_FROM, SUB_FULL, conflict);
    return {
        mirror:   depth * MIRROR_MAX * (1 - smoothstep(0.15, 0.45, a)),
        erode:    depth * ERODE_MAX  * smoothstep(0.15, 0.45, a),
        ring:     depth * (ring_base + Math.max(0, SUB_TOP - ring_base) * sub),
        ghost:    depth * GHOST_MAX  * smoothstep(0.7, 0.95, a),
        smear:    depth * SMEAR_MAX_MS * smoothstep(0.2, 0.4, a) * (1 - smoothstep(0.5, 0.65, a)),
        send:     depth * SEND_MAX   * smoothstep(0.1, 0.8, a) * (1 - SEND_PULL * smoothstep(0.82, 1.0, a))
    };
}

// -- subtractive harmonization --
// - what of a phrase lies off the chord is attenuated by the sieve, the more the less it fits
// - ring = base(a) + (SUB_TOP - base(a)) x SUBTRACT x s(0.15, 0.35, a) x s(SUB_FROM, SUB_FULL, conflict)
// - conflict = 0.5 x min(1, compute_conflict) + 0.5 x clamp((off - OFF_FIT) / OFF_SPAN, 0, 1)
// - off: share of the phrase's chroma outside the chord; no harmony in force -> 0
// - in an aligned take conflict reads ~0.6-0.75 (her own non-chord notes), so the sieve sits at SUB_TOP

var SUBTRACT = 1.0;
var SUB_TOP  = 0.55;            // deepest sieve: direct voice stays at sqrt(1 - 0.55^2) ~ 0.83 (alone the sieve whistles)
var SUB_FROM = 0.15;          // below this a phrase counts as fitting
var SUB_FULL = 0.6;           // from here on it is sieved all the way
var OFF_FIT  = 0.35;
var OFF_SPAN = 0.45;

function set_subtract(v) {
    if (typeof v !== "number") return;
    SUBTRACT = Math.max(0, Math.min(1, v));
    post("ss.recall: subtract " + SUBTRACT + "\n");
    log_config();
}

// -- a part of its own: the phrase moved to an interval that fits the chord --
// - harmony_shift picks the role's interval with the best chord_fit; the sieve then works on the moved phrase
// - the voice patch shifts pitch without changing length, so the phrase keeps its place
// - set_harmony 0 or fx_depth 0: every phrase at pitch

var HARMONY = 1;
var HARM_BELOW = [-3, -4, -5];
var HARM_ABOVE = [3, 4, 5];
var HARM_WIDE  = [-5, -7, -8, -9];
var CANON_PART = 0;             // set_canon_part 1: act 3's canon a fourth to a sixth below

function set_canon_part(v) { CANON_PART = v > 0 ? 1 : 0; }
var WIDE_MARGIN = 0.05;
var HARM_LATENCY_MS = 0;       // set_harm_latency: the shadow shifter's delay, reported by the patch
var harm_reported = false;     // reported once DSP runs: the audio engine is on

function set_harmony(v) {
    HARMONY = v > 0 ? 1 : 0;
    post("ss.recall: harmony " + (HARMONY ? "on" : "off") + "\n");
}

function set_harm_latency(ms) {
    if (typeof ms !== "number" || !(ms >= 0)) return;
    HARM_LATENCY_MS = Math.min(500, ms);
    harm_reported = true;
}

function set_ghost_gain(v) {
    if (typeof v !== "number") return;
    GHOST_GAIN = Math.max(0, Math.min(4, v));
    post("ss.recall: ghost gain " + GHOST_GAIN + "\n");
}

function shifted_chroma(c, k) {
    if (!k) return c;
    var out = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    for (var i = 0; i < 12; i++) out[((i + k) % 12 + 12) % 12] = c[i];
    return out;
}

// share of the chroma on chord tones minus its semitone clashes with them
function chord_fit(c, pcs) {
    var chord = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    var i, total = 0, on = 0;
    for (i = 0; i < pcs.length; i++) chord[pcs[i]] = 1;
    for (i = 0; i < 12; i++) {
        var v = Math.max(0, c[i]);
        total += v;
        if (chord[i]) on += v;
    }
    if (total <= 0) return 0;
    return on / total - compute_conflict(chord, c);
}

// semitones for this phrase in this role (below | above | wide), 0 when there is nothing to judge by
// - ties keep the smaller interval
function harmony_shift(seg_id, role, avoid) {
    if (!HARMONY || FX_DEPTH <= 0 || ablation_mode !== "off") return 0;
    if (role !== "below" && role !== "above" && role !== "wide") return 0;
    var c = seg_chromas[seg_id];
    if (!c || !current_pcs || !current_pcs.length) return 0;
    var cand = role === "below" ? HARM_BELOW : (role === "wide" ? HARM_WIDE : HARM_ABOVE);
    var best = 0, best_fit = -1e9, second = null, second_fit = -1e9;
    if (role === "wide") { best_fit = chord_fit(c, current_pcs) + WIDE_MARGIN; }   // it moves only if that fits clearly better
    for (var i = 0; i < cand.length; i++) {
        if (cand[i] === avoid) continue;      // that part is already being sung
        var f = chord_fit(shifted_chroma(c, cand[i]), current_pcs);
        if (f > best_fit + 1e-9) { second = best_fit > -1e9 ? best : null; second_fit = best_fit; best_fit = f; best = cand[i]; }
        else if (f > second_fit + 1e-9) { second = cand[i]; second_fit = f; }
    }
    return second !== null && second_fit >= best_fit - STRAY_FIT && stray() ? second : best;
}

function harmony_role(thick, layer) {
    // the ending's last line: all parts at one pitch
    var f = form_now();
    if (thick && f.after !== undefined && f.after >= ENDING_LOOPS - 1) return "none";
    if (thick && f.after !== undefined && !ENDING_PARTS) return "none";   // set_ending_parts 1: three parts
    if (thick) return ["none", "above", "below"][layer % 3];
    // her recorded voice is only moved down: moved up it reads as a smaller person
    if (current_act === 2) return SHADOW_UNISON ? "none" : "below";
    if (current_act === 3 && layer === 0 && CANON_PART) return "wide";
    return "none";
}

function harmony_conflict(seg_id, shift) {
    var c = seg_chromas[seg_id];
    if (!c || !current_pcs || !current_pcs.length) return 0;
    c = shifted_chroma(c, shift || 0);
    var chord = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    for (var i = 0; i < current_pcs.length; i++) chord[current_pcs[i]] = 1;
    var total = 0, off = 0;
    for (var k = 0; k < 12; k++) {
        var v = Math.max(0, c[k]);
        total += v;
        if (!chord[k]) off += v;
    }
    if (total <= 0) return 0;
    var clash = Math.min(1, compute_conflict(chord, c));
    var spread = Math.max(0, Math.min(1, (off / total - OFF_FIT) / OFF_SPAN));
    return 0.5 * clash + 0.5 * spread;
}

function set_fx_depth(v) {
    if (typeof v !== "number") return;
    FX_DEPTH = Math.max(0, Math.min(1, v));
    outlet(3, "fx_depth", FX_DEPTH);
    post("ss.recall: fx depth " + FX_DEPTH + "\n");
    log_config();
}

// -- where the ghost stands --
// - older placement, used when spatial_place() returns null (set_space 0, ablation, fx_depth 0)
// - one place that moves to SIDE with autonomy; each recall jitters +-POS_JITTER
// - act 3 layers stand either side of it, act 4 layers gather on its side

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

// the mirror double: reflected about the centre, at least MIRROR_SPREAD from it
// - so a centred voice does not comb-filter against its own double
var MIRROR_SPREAD = 0.4;

function mirror_pan(pan) {
    var d = 0.5 - pan;
    if (Math.abs(d) < MIRROR_SPREAD) d = (d < 0 ? -1 : (d > 0 ? 1 : SIDE)) * MIRROR_SPREAD;
    return Math.max(0.02, Math.min(0.98, 0.5 + d));
}

// -- III: the chroma sieve (ss_sieve) --
// - ss_sieve (pfft~ 8192) multiplies the ring bus by buffer~ ss_chroma_sieve
// - mask: 1 on the chord's pitch classes in every octave, gaussian SIEVE_SIGMA semitones, 0 elsewhere
// - wider at low frequencies, where one bin spans more than a semitone
// - chord: current_pcs, else the recalled phrase's chroma

var SIEVE_BUFFER = "ss_chroma_sieve";
var SIEVE_FFT = 8192;
var SIEVE_SIGMA = 0.5;         // semitones
var SIEVE_LO_HZ = 70;
// the mask fades out from SIEVE_SOFT_HZ to SIEVE_HI_HZ (raised cosine, log frequency)
// - single thin partials up there read as whistling
var SIEVE_SOFT_HZ = 1500;
var SIEVE_HI_HZ = 4000;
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
        var top = 1;
        if (f > SIEVE_SOFT_HZ) {
            var x = Math.log(f / SIEVE_SOFT_HZ) / Math.log(SIEVE_HI_HZ / SIEVE_SOFT_HZ);
            top = 0.5 + 0.5 * Math.cos(Math.PI * x);
        }
        mask.push(top * Math.exp(-(best / sigma) * (best / sigma)));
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

// a stolen voice is faded in STEAL_FADE_MS and restarted STEAL_WAIT_MS later, or its jump clicks
var STEAL_FADE_MS = 5;
var STEAL_WAIT_MS = 6;

function play_now(seg_id, waited_ms, source, strat, scale, place) {
    if (source === undefined) source = recall_source;
    if (MUTED && source !== "test") return;      // the mute holds everything back except the leak test
    if (strat === undefined)  strat  = STRATEGY;
    if (scale === undefined)  scale  = 1;
    if (place === undefined)  place  = { layer: 0, n: 1, pcs: ring_pcs_for(seg_id) };
    var seg = place.seg || segments[seg_id];
    if (!seg) {
        post("ss.recall: segment not found: " + seg_id + "\n");
        return;
    }

    var voice_idx = allocate_voice();
    var stolen = voice_active[voice_idx];

    if (voice_tasks[voice_idx] !== null) {
        voice_tasks[voice_idx].cancel();
        voice_tasks[voice_idx] = null;
    }
    voice_active[voice_idx] = true;
    voices_report();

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
    var dur_ms   = ((place.length !== undefined ? place.length : seg.length) / sr) * 1000;   // a whole phrase, or this segment
    var end_ms   = start_ms + dur_ms;

    var gain;
    if (place.gain !== undefined) {
        gain = place.gain;                     // no random gain
    } else {
        gain = 0.3 + autonomy_level * 0.5;
        if (ablation_mode === "off") gain += Math.random() * 0.1 - 0.05;
        gain = Math.max(0.1, Math.min(1.0, gain)) * scale;
    }

    var pan = placement(autonomy_level, place.layer, place.n).pan;
    if (place.opposite) pan = mirror_pan(pan);
    var harm = place.harm || 0;
    var conflict = harmony_conflict(seg_id, harm);
    var sp = place.space || null;
    if (sp) {
        // the conflict with the chord pushes the phrase out, back and wide
        sp = { pan: 0.5 + (sp.pan - 0.5) * (1 + TONAL_OUT * conflict),
               depth: clamp01(sp.depth + TONAL_DEPTH * conflict),
               width: clamp01(sp.width + TONAL_WIDTH * conflict) };
        pan = Math.max(0.05, Math.min(0.95, sp.pan + (Math.random() * 2 - 1) * 0.02));
        gain *= 1 - DEPTH_GAIN * sp.depth;
    }
    var gainL = gain * Math.cos(pan * Math.PI * 0.5);
    var gainR = gain * Math.sin(pan * Math.PI * 0.5);
    var mp = mirror_pan(pan);

    var fx = fx_params(autonomy_level, FX_DEPTH, conflict);
    var src = place.src ? 1 : 0;
    var hcopy = harm !== 0 && !src && !place.shadow;   // p harm copies the phrase and moves it (groove~)
    if (hcopy) fx.smear = 0;        // the grain cloud reads the memory at her pitch
    if (src) {
        // the words alone: only a little room
        fx.mirror = 0; fx.erode = 0; fx.ring = 0; fx.ghost = 0; fx.smear = 0;
    }
    if (sp && !src) {
        fx.send = Math.min(SEND_CAP, fx.send + DEPTH_SEND * sp.depth);
        fx.mirror = Math.max(fx.mirror, 0.5 * sp.width);
    }
    if (place.shadow) {
        // shadow: nothing may read ahead of the recording, and no percussive part exists yet
        fx.mirror = 0; fx.erode = 0; fx.smear = 0; fx.ghost = 0;
    }
    voice_shadow[voice_idx] = !!place.shadow;
    voice_closing[voice_idx] = source === "close";
    if (place.noring) fx.ring = 0;
    if (FORM_ON && form_now().after !== undefined) fx.ghost = Math.min(fx.ghost, ENDING_GHOST);
    if (fx.ring > 0) send_ring(place.pcs, autonomy_level);

    // outlet 1 -> poly~ ss_voice: target, settings, jump/ramp, gains. Gains are line~ lists (target, ms)
    outlet(1, "target", voice_idx + 1);
    outlet(1, "mirror", fx.mirror);
    outlet(1, "erode", seg.p_ok ? fx.erode : 0);
    outlet(1, "ring", fx.ring);
    outlet(1, "ghost", fx.ghost);
    outlet(1, "smear", fx.smear);
    outlet(1, "send", fx.send);
    outlet(1, "harm", harm);
    outlet(1, "src", src);
    outlet(1, "far", sp ? clamp01(sp.depth) : 0);
    if (place.rev) {
        outlet(1, "jump", end_ms);             // reversed: the same window, the other way
        outlet(1, "ramp", start_ms, dur_ms);
    } else {
        outlet(1, "jump", start_ms);
        outlet(1, "ramp", end_ms, dur_ms);
    }
    // after the jump, so the onset closes the shifted path before the copy opens it
    if (hcopy) {
        var nfr = Math.round(dur_ms * sr / 1000);
        outlet(1, "hseg", seg.start, nfr, place.rev ? -1 : 1, place.rev ? dur_ms : 0,
               seg.p_ok ? -fx.erode : 0);
    }
    // gains last: messages reach the audio thread one by one
    // - a gain opened before the jump has landed plays a few ms of the old position (a tick)
    var atk = place.attack || ATTACK_MS;
    var mv = sp && dur_ms >= MOVE_MIN_MS ? movement(place.move, pan) : null;
    if (mv) {
        // two breakpoints per line~: in over the attack, then on to where the release begins
        var glide = Math.max(1, dur_ms - atk - (place.release !== undefined ? place.release : release_ms(dur_ms)));
        var hp = Math.PI * 0.5, g0 = gain * mv.gain0, g1 = gain * mv.gain1;
        var m0 = mirror_pan(mv.pan0), m1 = mirror_pan(mv.pan1);
        outlet(1, "gainL", g0 * Math.cos(mv.pan0 * hp), atk, g1 * Math.cos(mv.pan1 * hp), glide);
        outlet(1, "gainR", g0 * Math.sin(mv.pan0 * hp), atk, g1 * Math.sin(mv.pan1 * hp), glide);
        outlet(1, "mgainL", g0 * Math.cos(m0 * hp), atk, g1 * Math.cos(m1 * hp), glide);
        outlet(1, "mgainR", g0 * Math.sin(m0 * hp), atk, g1 * Math.sin(m1 * hp), glide);
    } else {
        outlet(1, "gainL", gainL, atk);
        outlet(1, "gainR", gainR, atk);
        outlet(1, "mgainL", gain * Math.cos(mp * Math.PI * 0.5), atk);
        outlet(1, "mgainR", gain * Math.sin(mp * Math.PI * 0.5), atk);
    }

    if (source === "proactive" || source === "assoc") {
        line_end_ms = elapsed_ms + dur_ms;
        // act 4: the next proactive recall waits for this phrase (its length was not known when queued)
        if (autonomy_level >= LINE_FROM) next_proactive_ms = Math.max(next_proactive_ms, line_end_ms - LINE_OVERLAP_MS);
    }
    if (!place.shadow) {
        record_recall(seg_id, source === "layer");
        if (source !== "layer") last_recalled_desc = seg_descs[seg_id] || null;
    }

    var tension = compute_tension(seg_id);
    outlet(2, "/ss/recall", seg_id, seg.timestamp_ms, autonomy_level, pan);
    outlet(2, "/ss/recall/tension", tension);
    outlet(2, "/ss/recall/quantize", waited_ms);
    outlet(2, "/ss/log/recall", seg_id, strat, voice_idx + 1, autonomy_level, pan, dur_ms, tension, source);
    // columns 5 and 8 are always 0, so older logs line up
    outlet(2, "/ss/log/fx", seg_id, voice_idx + 1, FX_DEPTH, fx.smear, 0, fx.send, fx.erode, 0,
           fx.mirror, fx.ring, fx.ghost, conflict, harm);

    // place.late: a shifted voice comes out late, its release waits for it
    var rel = place.release !== undefined ? place.release : release_ms(dur_ms);
    var t = new Task(make_releaser(voice_idx, rel));
    t.schedule(Math.max(0, dur_ms + (place.late || 0) - rel));
    voice_tasks[voice_idx] = t;
}

// -- segment registry --
function segment(id, start, length, ts_ms) {
    if (first_seg_ts < 0) {
        first_seg_ts = ts_ms;
        elapsed_ms = 0;
    }
    segments[id] = {
        start: start,
        length: length,
        timestamp_ms: ts_ms - first_seg_ts,
        ready: false,             // set by seg_ready
        p_ok: false
    };
    seg_ids.push(id);
    seg_count = seg_ids.length;
    last_voice_ms = elapsed_ms;
    tag_segment(id, ts_ms);
}

// -- strategy switch --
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
        post("ss.recall: strategy -> " + STRATEGY_NAMES[s] + "\n");
        log_config();
    }
}

// -- ablation: one message per condition --
// - one message per condition: strategy pinned, fx_depth 0, one layer, no proactive, centred, no random gain
// - beat sync is left as it is; `ablation off` restores the previous settings and `strategy auto`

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
           FX_DEPTH, MAX_LAYERS, beat_sync ? 1 : 0, TRIGGER, SUBTRACT);
}

// -- autonomy / act input --
function autonomy(val) {
    autonomy_level = Math.max(0, Math.min(1, val));
    elapsed_ms += 100;
    last_aut_wall = wall_ms();
    status_tick();

    layer_tick++;
    if (layer_tick >= LAYER_REPORT_TICKS) {
        layer_tick = 0;
        report_layers();
    }

    if (music_tick()) return;
    aligned_tick();

    if (proactive_on && current_act >= 3 && seg_count >= 2 && progression.length > 0) {
        proactive_tick();
    }
}

function act(n) {
    current_act = Math.max(1, Math.min(4, Math.round(n)));
    apply_act_strategy();
}

// -- memory layers: classification + availability --
// immediate is checked before origin, or act 1 (immediate only) has nothing to play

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

// -- utilities --
// only a positive number is a rate (see ss_listener_logic.js)
function set_samplerate(v) {
    if (typeof v !== "number" || !(v > 0)) return;
    sr = v;
}

function clear() {
    base_peak = 0; runaway_n = 0; shadow_blocked = false; leak_run = null;      // the measured leak stays: it belongs to the room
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
    last_midi_ms = -1e9;
    last_voice_ms = 0;
    last_voice_recall_ms = -1e9;
    phrase_chroma = null;
    current_pcs = null;
    last_sieve_key = "";
    reset_aligned();
    if (!side_pinned) SIDE = Math.random() < 0.5 ? -1 : 1;   // the ghost picks its side per take
    pending = [];
    if (beat_timeout !== null) { beat_timeout.cancel(); beat_timeout = null; }
    post("ss.recall: cleared\n");
    log_config();
}

function loadbang() {
    // the sample rate arrives via set_samplerate from [adstatus sr]
    init_voices();
    query_buf = new Buffer("_query_chroma");
    query_buf.send("sizeinsamps", 12);
    sieve_buf = new Buffer(SIEVE_BUFFER);
    sieve_buf.send("sizeinsamps", SIEVE_FFT / 2);
    post("ss.recall: ready (strategy=" + STRATEGY + ", voices=" + MAX_VOICES + ")\n");
    log_config();
    status_text = "";              // a reloaded device shows its status again
    status_tick();
}
