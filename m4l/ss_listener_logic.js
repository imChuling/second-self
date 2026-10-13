/*
    ss_listener_logic.js — Second Self Listener/Analyzer

    Handles segment tracking and chroma analysis coordination.
    Lives inside ss.listener.maxpat as [js ss_listener_logic.js].

    Inlets:
        0 — messages: onset <sync_pos>, analysis_done, start, stop, set_samplerate <sr>

    Outlets:
        0 — to fluid.buf.chroma~: startframe, numframes, bang
        1 — segment info: segment <id> <start> <length> <timestamp_ms>,
                          seg_chroma <id> <c0..c11>
        2 — to fluid.dataset~: addpoint <id> (after writing mean to _mean_temp buffer)
        3 — to send/OSC: various status messages
*/

autowatch = 1;
inlets  = 1;
outlets = 4;

var BUFFER_MS     = 300000;   // 5 minutes
var MIN_SEG_SAMPS = 0;        // set in loadbang from samplerate
var MAX_SEG_SAMPS = 0;
var sr            = 44100;
var buf_samps     = 0;

var prev_onset    = 0;
var seg_count     = 0;
var recording     = false;
var current_id    = "";

// Buffer objects for reading chroma analysis results
var chroma_buf, mean_buf;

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

function loadbang() {
    sr = samplerate || 44100;
    recalc();
    // resize temp buffers to exactly 12 frames (12-dim chroma vector)
    mean_buf = new Buffer("_mean_temp");
    mean_buf.send("sizeinsamps", 12);
    post("ss.listener: ready (sr=" + sr + ", buf=" + BUFFER_MS + "ms)\n");
}

function recalc() {
    buf_samps     = Math.round((BUFFER_MS / 1000) * sr);
    MIN_SEG_SAMPS = Math.round(sr * 0.4);   // 400 ms minimum
    MAX_SEG_SAMPS = Math.round(sr * 4.0);   // 4 s maximum
}

function set_samplerate(v) {
    sr = v;
    recalc();
}

// ── recording control ──────────────────────────────────────────

function start() {
    recording   = true;
    prev_onset  = 0;
    seg_count   = 0;
    current_id  = "";
    outlet(3, "/ss/recording", 1);
    outlet(3, "count", 0);
    post("ss.listener: recording started\n");
}

function stop() {
    recording = false;
    outlet(3, "/ss/recording", 0);
    post("ss.listener: stopped — " + seg_count + " segments\n");
}

// ── onset handling ─────────────────────────────────────────────

function onset(sync_pos) {
    if (!recording) return;
    if (typeof sync_pos !== "number" || sync_pos < 0) return;

    var cur = Math.round(sync_pos * buf_samps);
    var seg_start  = prev_onset;
    var seg_length = cur - seg_start;

    if (seg_length < MIN_SEG_SAMPS) return;
    if (seg_length > MAX_SEG_SAMPS) seg_length = MAX_SEG_SAMPS;

    seg_count++;
    current_id = "seg_" + seg_count;
    var ts_ms = Math.round((seg_start / sr) * 1000);

    // trigger chroma analysis on the segment (outlet 0 → fluid.buf.chroma~)
    outlet(0, "startframe",  seg_start);
    outlet(0, "numframes",   seg_length);
    outlet(0, "bang");

    // notify other devices (outlet 1)
    outlet(1, "segment", current_id, seg_start, seg_length, ts_ms);

    outlet(3, "/ss/onset", current_id, seg_count, ts_ms);
    outlet(3, "/ss/log/onset", current_id, seg_start, seg_length, ts_ms, seg_count);
    outlet(3, "count", seg_count);

    prev_onset = cur;
}

// ── called when fluid.buf.chroma~ finishes ─────────────────────

function analysis_done() {
    if (!current_id) return;

    // read the chroma temp buffer, compute mean, write to _mean_temp
    if (!chroma_buf) chroma_buf = new Buffer("_chroma_temp");
    if (!mean_buf)   mean_buf   = new Buffer("_mean_temp");

    var nframes = chroma_buf.framecount();
    var nchans  = chroma_buf.channelcount();
    if (nframes < 1 || nchans < 1) {
        post("ss.listener: chroma buffer empty, skipping " + current_id + "\n");
        return;
    }

    // compute mean chroma per channel
    var num_bins = Math.min(nchans, 12);
    var mean_chroma = [];
    for (var c = 0; c < num_bins; c++) {
        var sum = 0.0;
        for (var f = 0; f < nframes; f++) {
            sum += chroma_buf.peek(c + 1, f);
        }
        mean_chroma.push(sum / nframes);
    }
    while (mean_chroma.length < 12) mean_chroma.push(0);

    // send raw chroma to recall for conflict scoring (via send ss_segment)
    outlet(1, "seg_chroma", current_id,
        mean_chroma[0], mean_chroma[1], mean_chroma[2], mean_chroma[3],
        mean_chroma[4], mean_chroma[5], mean_chroma[6], mean_chroma[7],
        mean_chroma[8], mean_chroma[9], mean_chroma[10], mean_chroma[11]);

    // convert to TIV for perceptually-weighted kdtree search
    var tiv = chroma_to_tiv(mean_chroma);
    for (var i = 0; i < 12; i++) {
        mean_buf.poke(1, i, tiv[i]);
    }

    outlet(2, "addpoint", current_id, "_mean_temp");

    outlet(3, "rebuild", 1);
    outlet(3, "/ss/log/analysis", current_id, nframes, num_bins);
}

// ── utilities ──────────────────────────────────────────────────

function get_count() {
    outlet(1, "count", seg_count);
    outlet(3, "count", seg_count);
}

function clear() {
    seg_count  = 0;
    prev_onset = 0;
    current_id = "";
    outlet(2, "clear");               // clear dataset
    outlet(3, "count", 0);
    post("ss.listener: cleared\n");
}
