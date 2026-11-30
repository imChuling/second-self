// ss_listener_logic.js - Second Self listener, in [js] of ss.listener: segments and their analysis
// - in: onset <sync_pos>, level <rms> <sync_pos> (every 20ms), pitch <hz> <conf>, rest <0|1>,
//   analysis_done, hpss_done, start, stop [<sync_pos>], set_samplerate <sr>, set_phrase_gap <ms>
// - out 0: fluid.bufchroma~ (startframe, numframes, bang)
// - out 1: ss_segment bus: segment, onset_notify, seg_chroma, seg_desc,
//   seg_ready <id> <p_ok> <phrase>, phrase_end, phrase_begin, phrase_stop, in_level, her_note, clear
// - out 2: fluid.dataset~ (addpoint, clear); out 3: status and OSC
// - out 4: transient split (route hpss comp): fluid.bufhpss~ @blocking 0 -> fluid.bufcompose~
//   writes the percussive part into ss_corpus_p at the segment's frames -> hpss_done

autowatch = 1;
inlets  = 1;
outlets = 5;

var BUFFER_MS     = 480000;   // 8 min
var MIN_SEG_SAMPS = 0;        // set in recalc()
var MAX_SEG_SAMPS = 0;
var sr            = 44100;
var buf_samps     = 0;

var prev_onset    = 0;
var seg_count     = 0;
var recording     = false;
var current_id    = "";
var current_start  = 0;
var current_length = 0;

// -- Analysis queue --
// - one segment at a time: _chroma_temp, _p_temp and current_id are shared
var queue = [];               // [{ id, start, length, phrase }]
var busy  = false;
var QUEUE_MAX = 16;
// - the head is done when chroma (analysis_done) and the split (hpss_done) are back
// - a split that never answers releases the queue after HPSS_TIMEOUT_MS
var chroma_ok = false;
var p_ok      = false;
var p_valid   = false;        // false when p_ok came from the timeout
var hpss_timer = null;
var HPSS_TIMEOUT_MS = 3000;
var SPLIT_PAD_MS = 85;        // context on each side of the segment for the split
var SPLIT_MARGIN_MS = 20;
var split_task = null;
var rec_pos = 0;             // latest record position (samples)

var SILENCE_RMS_MIN = 0.0005;  // a long-stretch piece under this (or the gate) is a pause

// -- Which pieces are her voice --
// - reference: her loudest segment tonight
// - within SEG_KEEP_DB: kept; to SEG_NEAR_DB: kept only within SEG_NEAR_MS of a kept piece
// - lower: dropped, never counted or sent
var SEG_GATE = 1;              // set_seg_gate 0: every piece counts
var SEG_REF_MIN = 0.003;       // -50 dBFS: reference before she has sung
var SEG_KEEP_DB = -26;
var SEG_NEAR_DB = -42;
var SEG_NEAR_MS = 1000;
var seg_ref = SEG_REF_MIN;
var held = [];                 // quiet pieces waiting for a neighbour
var last_voice_end = -1;       // sample where her last kept piece ended

// -- Her pitch, for the shadow --
// - fluid.pitch~ on the input, ~25 readings/s; her_note once per note, while the gate is open
var PITCH_CONF = 0.5;
var pitch_last = -1;
var pitch_sent = -1;
var pitch_run = 0;
var PITCH_HOLD = 3;             // same reading in a row (~120ms): not a slide or vibrato edge

function pitch(hz, conf) {
    if (typeof hz !== "number" || !(hz > 0) || !(conf >= PITCH_CONF) || !gate_open || form_rest) {
        pitch_last = -1;
        return;
    }
    var m = Math.round(69 + 12 * Math.log(hz / 440) / Math.LN2);
    pitch_run = m === pitch_last ? pitch_run + 1 : 1;
    if (pitch_run >= PITCH_HOLD && m !== pitch_sent) {
        pitch_sent = m;
        outlet(1, "her_note", m);
    }
    pitch_last = m;
}

// -- Rests of the song are not remembered --
// - rest 1 / rest 0 from ss.recall (ss_form); a piece that begins in a rest is dropped
// - no phrase_begin in a rest, so no shadow of a hum
var form_rest = false;
var form_rest_from = 0;
var form_rests = [];           // [from, to] in samples

function rest(v) {
    var on = v > 0;
    if (on === form_rest) return;
    form_rest = on;
    if (on) form_rest_from = rec_pos;
    else {
        form_rests.push([form_rest_from, rec_pos]);
        if (form_rests.length > 64) form_rests.shift();
    }
}

function in_form_rest(at) {
    if (form_rest && at >= form_rest_from) return true;
    for (var i = form_rests.length - 1; i >= 0; i--)
        if (at >= form_rests[i][0] && at < form_rests[i][1]) return true;
    return false;
}

// -- Phrase ends: a gate that follows this take --
// - threshold: 10 dB over the floor, at most 24 dB under the peak; also sent to the onset gate
// - floor = quietest level of the last 8s, kept 20 dB under the peak (a held line cannot lift it)
// - closed for PHRASE_GAP_MS: phrase ended, last segment cut with a 100ms tail
var LEVEL_MS       = 20;
var PHRASE_GAP_MS  = 400;
var PHRASE_TAIL_MS = 100;
var PREROLL_MS     = 40;
var FLOOR_OVER     = 3.16;     // +10 dB
var PEAK_UNDER     = 0.06;     // -24 dB
var GATE_MIN       = 0.0005;   // -66 dBFS
var PEAK_MIN       = 0.003;
var PEAK_DECAY     = 0.9997;   // per 20ms: ~1 min
var FLOOR_WINDOW = 400;       // ticks: 8s
var floor_hist = [];
var floor_rms = 0.001;
var peak_rms  = PEAK_MIN;
var gate_open = false;
var closed_ms = 0;
// - for recall's feedback guard: in_level every 100ms, phrase_stop after PHRASE_LONG_MS
// - feedback holds the gate open, so without it the shadow never lets go
var IN_LEVEL_EVERY = 5;            // x LEVEL_MS = 100ms
var PHRASE_LONG_MS = 8000;
var level_n = 0;
var open_ms = 0;
var long_sent = false;
var in_rest   = false;         // true between a phrase end and the next phrase
var rest_from = 0;
var sent_thr  = -1;
var last_item = null;          // last segment emitted (for a phrase end with no new piece)

var chroma_buf, mean_buf, corpus_buf;

// -- TIV (Bernardes et al. 2016); must match ss_recall_logic.js --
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
    // - no sample-rate global in Max js: the patch sends set_samplerate after this
    recalc();
    mean_buf = new Buffer("_mean_temp");
    mean_buf.send("sizeinsamps", 12);
    corpus_buf = new Buffer("ss_corpus");
    post("ss.listener: ready (sr=" + sr + ", buf=" + BUFFER_MS + "ms)\n");
}

function recalc() {
    buf_samps     = Math.round((BUFFER_MS / 1000) * sr);
    MIN_SEG_SAMPS = Math.round(sr * 0.4);   // 400ms
    MAX_SEG_SAMPS = Math.round(sr * 4.0);   // 4s
}

// - [adstatus sr] also sends menu messages (clear / append ...): only a positive number counts
function set_samplerate(v) {
    if (typeof v !== "number" || !(v > 0)) return;
    sr = v;
    recalc();
}

// -- Recording control --

function start() {
    form_rests = [];
    form_rest_from = 0;             // recall answers the clear below with the rest in force
    // - record~ restarts at frame 0 and seg_N ids restart: drop the old take everywhere
    outlet(2, "clear");
    outlet(1, "clear");
    recording   = true;
    prev_onset  = 0;
    rec_pos     = 0;
    seg_count   = 0;
    current_id  = "";
    reset_queue();
    last_item = null;
    in_rest = false;
    closed_ms = 0;
    rest_from = 0;
    held = [];
    seg_ref = SEG_REF_MIN;
    last_voice_end = -1;
    outlet(3, "/ss/recording", 1);
    outlet(3, "count", 0);
    post("ss.listener: recording started\n");
}

// - sync_pos: record~ position at stop, so the last phrase is stored too
function stop(sync_pos) {
    if (typeof sync_pos === "number" && sync_pos >= 0) rec_pos = Math.round(sync_pos * buf_samps);
    var was = recording;
    recording = false;
    outlet(1, "phrase_stop");
    if (was && typeof sync_pos === "number" && !in_rest) cut(Math.round(sync_pos * buf_samps), true);
    settle_held(-1);                                     // nothing can follow them now
    outlet(3, "/ss/recording", 0);
    post("ss.listener: stopped — " + seg_count + " segments\n");
}

// -- Onsets --

function onset(sync_pos) {
    if (!recording) return;
    if (typeof sync_pos !== "number" || sync_pos < 0) return;
    var cur = Math.round(sync_pos * buf_samps);
    rec_pos = cur;
    if (in_rest) {
        begin_phrase(cur);
        return;
    }
    cut(cur, false);
}

function begin_phrase(cur) {
    in_rest = false;
    closed_ms = 0;
    open_ms = 0;
    long_sent = false;
    prev_onset = Math.max(rest_from, cur - Math.round(sr * PREROLL_MS / 1000));
    if (!form_rest) outlet(1, "phrase_begin", prev_onset);
}

// - ends the segment running since prev_onset at cur; is_phrase: it ends a sung phrase
function cut(cur, is_phrase) {
    var span = cur - prev_onset;
    if (span < MIN_SEG_SAMPS) return false;

    var start = prev_onset;
    prev_onset = cur;

    if (span <= MAX_SEG_SAMPS) {
        consider(start, span, is_phrase);
        return true;
    }

    // - over 4s with no onset: cut into consecutive pieces, never truncated; silent ones skipped
    var last = null;
    while (span >= MIN_SEG_SAMPS) {
        var len = span;
        if (len > MAX_SEG_SAMPS) {
            len = MAX_SEG_SAMPS;
            // - no tail too short to be a segment
            if (span - len < MIN_SEG_SAMPS) len = Math.floor(span / 2);
        }
        var last_piece = span - len < MIN_SEG_SAMPS;
        if (compute_time_features(start, len).rms >= Math.max(SILENCE_RMS_MIN, 0.7 * gate_threshold())) {
            last = consider(start, len, is_phrase && last_piece);
        }
        start += len;
        span  -= len;
    }
    // - the phrase flag goes to the last kept piece
    if (is_phrase && last && !last.phrase) last.phrase = true;
    return true;
}

function near_samps() { return Math.round(sr * SEG_NEAR_MS / 1000); }

// - a dropped piece that ended a phrase passes the mark to the piece before it
function pass_phrase(phrase) {
    if (!phrase) return;
    if (held.length) held[held.length - 1].phrase = true;
    else if (last_item) mark_phrase_end(last_item);
}

// - held quiet pieces: kept if her voice begins at `at` within reach, else dropped
function settle_held(at) {
    var keep = [], i;
    for (i = 0; i < held.length; i++) {
        var h = held[i];
        h.db = 20 * Math.log(Math.max(h.rms, 1e-9) / seg_ref) / Math.LN10;     // against the reference as it is now
        if (at >= 0 && at - (h.start + h.length) <= near_samps() && h.db >= SEG_NEAR_DB) keep.push(h);
        else drop_piece(h);
    }
    held = [];
    for (i = 0; i < keep.length; i++) emit_segment(keep[i].start, keep[i].length, keep[i].phrase);
}

function drop_piece(h) {
    outlet(3, "/ss/log/drop", h.start, h.length, h.db, h.why || "level");
    pass_phrase(h.phrase);
}

function set_seg_gate(v) {
    SEG_GATE = v > 0 ? 1 : 0;
    if (!SEG_GATE) settle_held(rec_pos);
    post("ss.listener: segment gate " + (SEG_GATE ? "on" : "off") + "\n");
}

// - returns the emitted item, or null if the piece waits or is dropped
function consider(start, length, is_phrase) {
    if (in_form_rest(start)) {
        drop_piece({ start: start, length: length, phrase: !!is_phrase, db: 0, why: "rest" });
        return null;
    }
    if (!SEG_GATE) return emit_segment(start, length, is_phrase);
    var rms = compute_time_features(start, length).rms;
    var db = 20 * Math.log(Math.max(rms, 1e-9) / seg_ref) / Math.LN10;
    if (db >= SEG_KEEP_DB) {
        if (rms > seg_ref) seg_ref = rms;
        settle_held(start);
        last_voice_end = start + length;
        return emit_segment(start, length, is_phrase);
    }
    var h = { start: start, length: length, phrase: !!is_phrase, rms: rms, db: db };
    if (db >= SEG_NEAR_DB) {
        if (held.length === 0 && last_voice_end >= 0 && start - last_voice_end <= near_samps())
            return emit_segment(start, length, is_phrase);           // right after her voice
        held.push(h);
        return null;
    }
    drop_piece(h);
    return null;
}

// - drops held pieces whose time has run out
function expire_held(cur) {
    while (held.length && cur - (held[0].start + held[0].length) > near_samps()) {
        var h = held.shift();
        drop_piece(h);
    }
}

// -- Level: the gate and phrase ends --

function gate_threshold() {
    return Math.max(GATE_MIN, floor_rms * FLOOR_OVER, peak_rms * PEAK_UNDER);
}

function level(rms, sync_pos) {
    if (typeof rms !== "number" || !(rms >= 0)) return;
    var thr = gate_threshold();
    if (gate_open) {
        if (rms < thr * 0.7) { gate_open = false; pitch_sent = -1; }
    } else if (rms > thr) {
        gate_open = true;
    }
    floor_hist.push(rms);
    if (floor_hist.length > FLOOR_WINDOW) floor_hist.shift();
    var lo = rms;
    for (var i = 0; i < floor_hist.length; i++) if (floor_hist[i] < lo) lo = floor_hist[i];
    floor_rms += (lo - floor_rms) * (lo < floor_rms ? 0.3 : 0.02);
    floor_rms = Math.min(floor_rms, peak_rms * 0.1);
    peak_rms = rms > peak_rms ? rms : Math.max(PEAK_MIN, peak_rms * PEAK_DECAY);
    thr = gate_threshold();
    if (sent_thr < 0 || Math.abs(thr - sent_thr) > 0.1 * sent_thr) {
        sent_thr = thr;
        outlet(3, "gate", thr);
    }

    if (++level_n >= IN_LEVEL_EVERY) { level_n = 0; outlet(1, "in_level", rms); }

    seg_ref = Math.max(SEG_REF_MIN, seg_ref * PEAK_DECAY);
    if (!recording || typeof sync_pos !== "number" || sync_pos < 0) return;
    var cur = Math.round(sync_pos * buf_samps);
    rec_pos = cur;
    expire_held(cur);
    if (gate_open) {
        closed_ms = 0;
        if (in_rest) begin_phrase(cur);
        open_ms += LEVEL_MS;
        if (open_ms >= PHRASE_LONG_MS && !long_sent) {
            long_sent = true;
            outlet(1, "phrase_stop");               // phrase goes on; the shadow lets go
            outlet(3, "/ss/phrase_long", seg_count);
        }
        return;
    }
    if (in_rest) return;
    closed_ms += LEVEL_MS;
    if (closed_ms >= PHRASE_GAP_MS) {
        var end = cur - Math.round(sr * Math.max(0, closed_ms - PHRASE_TAIL_MS) / 1000);
        // - too short for a segment: the phrase ended with the last one, mark it
        if (!cut(end, true) && last_item) mark_phrase_end(last_item);
        in_rest = true;
        rest_from = end;
        prev_onset = end;
        outlet(1, "phrase_stop");
        outlet(3, "/ss/phrase_end", seg_count);
    }
}

function mark_phrase_end(item) {
    if (item.phrase) return;
    item.phrase = true;
    for (var i = 0; i < queue.length; i++) if (queue[i] === item) return;
    outlet(1, "phrase_end", item.id);
}

function set_phrase_gap(ms) {
    if (typeof ms !== "number" || !(ms > 0)) return;
    PHRASE_GAP_MS = ms;
}

function emit_segment(seg_start, seg_length, is_phrase) {
    seg_count++;
    var id = "seg_" + seg_count;
    var ts_ms = Math.round((seg_start / sr) * 1000);

    // - before analysis: seg_chroma and seg_desc must follow their segment
    outlet(1, "segment", id, seg_start, seg_length, ts_ms);
    outlet(1, "onset_notify", seg_count);

    outlet(3, "/ss/onset", id, seg_count, ts_ms);
    outlet(3, "/ss/log/onset", id, seg_start, seg_length, ts_ms, seg_count);
    outlet(3, "count", seg_count);

    // - a lost analysis_done must not stall every later segment
    if (queue.length >= QUEUE_MAX) {
        post("ss.listener: analysis stalled, dropping " + queue[0].id + "\n");
        queue.shift();
        busy = false;
    }
    var item = { id: id, start: seg_start, length: seg_length, phrase: !!is_phrase };
    last_item = item;
    queue.push(item);
    pump();
    return item;
}

// -- Transient split --
// - split on the segment plus SPLIT_PAD_MS each side; only the segment is written
// - alone, its hard edges read as transients and a returning phrase clicks at every joint
function split_pad() { return Math.round(sr * SPLIT_PAD_MS / 1000); }

function run_split() {
    split_task = null;
    if (!busy || queue.length === 0) return;
    var seg = queue[0];
    var pad = split_pad();
    var end = seg.start + seg.length;
    var pre = Math.min(pad, seg.start);
    var post = recording ? pad : Math.max(0, Math.min(pad, rec_pos - end));
    if (end + post > buf_samps) post = Math.max(0, buf_samps - end);
    outlet(4, "comp", "startframe", pre);
    outlet(4, "comp", "numframes", seg.length);
    outlet(4, "comp", "deststartframe", seg.start);
    outlet(4, "hpss", "startframe", seg.start - pre);
    outlet(4, "hpss", "numframes", pre + seg.length + post);
    outlet(4, "hpss", "bang");
}

function cancel_split() {
    if (split_task !== null) { split_task.cancel(); split_task = null; }
}

function pump() {
    if (busy || queue.length === 0) return;
    busy = true;
    chroma_ok = false;
    p_ok = false;
    p_valid = false;
    var seg = queue[0];
    current_id     = seg.id;
    current_start  = seg.start;
    current_length = seg.length;

    // - the split needs the audio just after the segment, so it may start later
    if (hpss_timer !== null) hpss_timer.cancel();
    hpss_timer = new Task(hpss_timeout);
    hpss_timer.schedule(HPSS_TIMEOUT_MS);
    var pad = split_pad();
    var missing = seg.start + seg.length + pad - rec_pos;
    if (!recording || missing <= 0) {
        run_split();
    } else {
        split_task = new Task(run_split);
        split_task.schedule(Math.ceil(missing * 1000 / sr) + SPLIT_MARGIN_MS);
    }

    // - chroma last: with @blocking 1 analysis_done returns before this outlet() does
    outlet(0, "startframe",  seg.start);
    outlet(0, "numframes",   seg.length);
    outlet(0, "bang");
}

// -- Time-domain features (ss_corpus) --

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

// -- Chroma features (_chroma_temp) --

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

// -- Analysis results --

function analysis_done() {
    if (!busy || queue.length === 0 || chroma_ok) return;
    chroma_ok = true;
    read_analysis();
    advance();
}

// - fluid.bufcompose~ has written the head's percussive part
function hpss_done() {
    if (!busy || queue.length === 0 || p_ok) return;
    cancel_split();
    p_ok = true;
    p_valid = true;
    advance();
}

function hpss_timeout() {
    hpss_timer = null;
    if (!busy || p_ok) return;
    cancel_split();
    post("ss.listener: transient split did not answer for " + current_id + ", moving on\n");
    p_ok = true;
    advance();
}

function advance() {
    if (!chroma_ok || !p_ok) return;
    cancel_split();
    if (hpss_timer !== null) { hpss_timer.cancel(); hpss_timer = null; }
    // - playable only now: before, ss_corpus_p here holds old audio and erode would add it
    outlet(1, "seg_ready", queue[0].id, p_valid ? 1 : 0, queue[0].phrase ? 1 : 0);
    queue.shift();
    busy = false;
    pump();
}

function reset_queue() {
    queue = [];
    busy  = false;
    chroma_ok = false;
    p_ok = false;
    cancel_split();
    if (hpss_timer !== null) { hpss_timer.cancel(); hpss_timer = null; }
}

function read_analysis() {
    if (!current_id) return;

    if (!chroma_buf) chroma_buf = new Buffer("_chroma_temp");
    if (!mean_buf)   mean_buf   = new Buffer("_mean_temp");

    var nframes = chroma_buf.framecount();
    var nchans  = chroma_buf.channelcount();
    if (nframes < 1 || nchans < 1) {
        post("ss.listener: chroma buffer empty, skipping " + current_id + "\n");
        return;
    }

    // - mean chroma per bin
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

    // - raw chroma for recall's conflict score
    outlet(1, "seg_chroma", current_id,
        mean_chroma[0], mean_chroma[1], mean_chroma[2], mean_chroma[3],
        mean_chroma[4], mean_chroma[5], mean_chroma[6], mean_chroma[7],
        mean_chroma[8], mean_chroma[9], mean_chroma[10], mean_chroma[11]);

    var tf = compute_time_features(current_start, current_length);
    var entropy = compute_chroma_entropy(nframes, nchans);
    var flux = compute_chroma_flux(nframes, nchans);
    var dur_ms = Math.round((current_length / sr) * 1000);

    outlet(1, "seg_desc", current_id,
        tf.rms, tf.zcr, tf.crest, entropy, flux, dur_ms);

    // - the kdtree point is the TIV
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

// -- Utilities --

function get_count() {
    outlet(1, "count", seg_count);
    outlet(3, "count", seg_count);
}

function clear() {
    seg_count  = 0;
    prev_onset = 0;
    current_id = "";
    reset_queue();
    outlet(2, "clear");
    outlet(3, "count", 0);
    post("ss.listener: cleared\n");
}
