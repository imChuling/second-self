/*
    ss_listener_logic.js — Second Self Listener/Analyzer

    Handles segment tracking and chroma analysis coordination.
    Lives inside ss.listener.maxpat as [js ss_listener_logic.js].

    Inlets:
        0 — messages: onset <sync_pos>, analysis_done, start, stop [<sync_pos>],
                      set_samplerate <sr>

    Outlets:
        0 — to fluid.buf.chroma~: startframe, numframes, bang
        1 — segment info (→ send ss_segment, shared bus):
                          segment <id> <start> <length> <timestamp_ms>
                          onset_notify <count>
                          seg_chroma <id> <c0..c11>
                          seg_desc <id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>
                          clear   (on start: record~ rewrites the buffer from 0)
        2 — to fluid.dataset~: addpoint <id> (after writing mean to _mean_temp buffer)
        3 — to send/OSC: various status messages
        4 — transient split (route hpss comp): per segment, fluid.bufhpss~
            separates the segment and fluid.bufcompose~ writes its
            percussive part into ss_corpus_p at the same frames, so
            ss.recall can fade consonants out as dry - k * P with no latency
*/

autowatch = 1;
inlets  = 1;
outlets = 5;

var BUFFER_MS     = 300000;   // 5 minutes
var MIN_SEG_SAMPS = 0;        // set in loadbang from samplerate
var MAX_SEG_SAMPS = 0;
var sr            = 44100;
var buf_samps     = 0;

var prev_onset    = 0;
var seg_count     = 0;
var recording     = false;
var current_id    = "";
var current_start  = 0;
var current_length = 0;

// Buffer objects for reading chroma analysis results
var chroma_buf, mean_buf, corpus_buf;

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
    // Max js has no sample-rate global; the patch sends set_samplerate
    // from [adstatus sr] right after this.
    recalc();
    mean_buf = new Buffer("_mean_temp");
    mean_buf.send("sizeinsamps", 12);
    corpus_buf = new Buffer("ss_corpus");
    post("ss.listener: ready (sr=" + sr + ", buf=" + BUFFER_MS + "ms)\n");
}

function recalc() {
    buf_samps     = Math.round((BUFFER_MS / 1000) * sr);
    MIN_SEG_SAMPS = Math.round(sr * 0.4);   // 400 ms minimum
    MAX_SEG_SAMPS = Math.round(sr * 4.0);   // 4 s maximum
}

// [adstatus sr] sends menu messages (clear / append ...) out its left
// outlet and the number out its right; only a positive number is a rate.
function set_samplerate(v) {
    if (typeof v !== "number" || !(v > 0)) return;
    sr = v;
    recalc();
}

// ── recording control ──────────────────────────────────────────

function start() {
    // record~ starts again at frame 0, so every segment of a previous
    // take now points at audio that is being overwritten, and seg_N ids
    // restart — the dataset would reject them as duplicates. Drop the old
    // take everywhere: our dataset and every device on the ss_segment bus.
    outlet(2, "clear");
    outlet(1, "clear");
    recording   = true;
    prev_onset  = 0;
    seg_count   = 0;
    current_id  = "";
    outlet(3, "/ss/recording", 1);
    outlet(3, "count", 0);
    post("ss.listener: recording started\n");
}

// The patch snapshots record~'s sync position as it stops and passes it
// here, so the phrase sung since the last onset becomes a segment too
// (otherwise the last line of the song is never remembered).
function stop(sync_pos) {
    if (recording && typeof sync_pos === "number") onset(sync_pos);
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
    current_start = seg_start;
    current_length = seg_length;
    var ts_ms = Math.round((seg_start / sr) * 1000);

    prev_onset = cur;

    // notify other devices (outlet 1) before analysis: fluid.bufchroma~
    // @blocking 1 can call analysis_done back before outlet() returns,
    // and seg_chroma/seg_desc should follow the segment they describe
    outlet(1, "segment", current_id, seg_start, seg_length, ts_ms);
    outlet(1, "onset_notify", seg_count);

    outlet(3, "/ss/onset", current_id, seg_count, ts_ms);
    outlet(3, "/ss/log/onset", current_id, seg_start, seg_length, ts_ms, seg_count);
    outlet(3, "count", seg_count);

    // trigger chroma analysis on the segment (outlet 0 → fluid.bufchroma~)
    outlet(0, "startframe",  seg_start);
    outlet(0, "numframes",   seg_length);
    outlet(0, "bang");

    // transient split (outlet 4): compose target first, then run the split
    outlet(4, "comp", "deststartframe", seg_start);
    outlet(4, "hpss", "startframe", seg_start);
    outlet(4, "hpss", "numframes", seg_length);
    outlet(4, "hpss", "bang");
}

// ── time-domain feature extraction (from audio buffer) ────────

function compute_time_features(start, length) {
    if (!corpus_buf) corpus_buf = new Buffer("ss_corpus");
    var hop = Math.max(1, Math.floor(length / 8192));
    var sum_sq = 0.0;
    var peak = 0.0;
    var sign_changes = 0;
    var prev_sign = 0;
    var count = 0;

    for (var i = 0; i < length; i += hop) {
        var s = corpus_buf.peek(1, start + i);
        sum_sq += s * s;
        var abs_s = s < 0 ? -s : s;
        if (abs_s > peak) peak = abs_s;
        var sign = s >= 0 ? 1 : -1;
        if (count > 0 && sign !== prev_sign) sign_changes++;
        prev_sign = sign;
        count++;
    }

    var rms = count > 0 ? Math.sqrt(sum_sq / count) : 0;
    var zcr = count > 1 ? sign_changes / (count - 1) : 0;
    var crest = rms > 0.0001 ? peak / rms : 1;
    return { rms: rms, zcr: zcr, crest: crest };
}

// ── chroma-derived features (from analysis buffer) ────────────

function compute_chroma_entropy(nframes, nchans) {
    var num_bins = Math.min(nchans, 12);
    var total_entropy = 0;
    var valid_frames = 0;

    for (var f = 0; f < nframes; f++) {
        var sum = 0;
        var bins = [];
        for (var c = 0; c < num_bins; c++) {
            var v = chroma_buf.peek(c + 1, f);
            if (v < 0) v = 0;
            bins.push(v);
            sum += v;
        }
        if (sum < 0.0001) continue;
        var entropy = 0;
        for (var c = 0; c < num_bins; c++) {
            var p = bins[c] / sum;
            if (p > 0.0001) entropy -= p * Math.log(p);
        }
        total_entropy += entropy;
        valid_frames++;
    }
    return valid_frames > 0 ? total_entropy / valid_frames : 0;
}

function compute_chroma_flux(nframes, nchans) {
    var num_bins = Math.min(nchans, 12);
    if (nframes < 2) return 0;

    var total_flux = 0;
    var prev = [];
    for (var c = 0; c < num_bins; c++) {
        prev.push(chroma_buf.peek(c + 1, 0));
    }
    for (var f = 1; f < nframes; f++) {
        var dist = 0;
        for (var c = 0; c < num_bins; c++) {
            var cur = chroma_buf.peek(c + 1, f);
            var d = cur - prev[c];
            dist += d * d;
            prev[c] = cur;
        }
        total_flux += Math.sqrt(dist);
    }
    return total_flux / (nframes - 1);
}

// ── called when fluid.buf.chroma~ finishes ─────────────────────

function analysis_done() {
    if (!current_id) return;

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

    // multi-dimensional descriptors: time-domain + chroma-derived
    var tf = compute_time_features(current_start, current_length);
    var entropy = compute_chroma_entropy(nframes, nchans);
    var flux = compute_chroma_flux(nframes, nchans);
    var dur_ms = Math.round((current_length / sr) * 1000);

    // broadcast descriptors to recall + memory
    outlet(1, "seg_desc", current_id,
        tf.rms, tf.zcr, tf.crest, entropy, flux, dur_ms);

    // convert to TIV for perceptually-weighted kdtree search
    var tiv = chroma_to_tiv(mean_chroma);
    for (var i = 0; i < 12; i++) {
        mean_buf.poke(1, i, tiv[i]);
    }

    outlet(2, "addpoint", current_id, "_mean_temp");

    outlet(3, "rebuild", 1);
    outlet(3, "/ss/log/analysis", current_id, nframes, num_bins);
    outlet(3, "/ss/log/descriptors", current_id,
        tf.rms, tf.zcr, tf.crest, entropy, flux, dur_ms);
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
