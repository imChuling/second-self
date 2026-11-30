/*
    ss_listener_logic.js — Second Self Listener/Analyzer

    Handles segment tracking and chroma analysis coordination.
    Lives inside ss.listener.maxpat as [js ss_listener_logic.js].

    Inlets:
        0 — messages: onset <sync_pos>, level <rms> <sync_pos> (every 20ms),
                      analysis_done, hpss_done, start, stop [<sync_pos>],
                      set_samplerate <sr>, set_phrase_gap <ms>

    Outlets:
        0 — to fluid.buf.chroma~: startframe, numframes, bang
        1 — segment info (→ send ss_segment, shared bus):
                          segment <id> <start> <length> <timestamp_ms>
                          onset_notify <count>
                          seg_chroma <id> <c0..c11>
                          seg_desc <id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>
                          seg_ready <id> <p_ok> <phrase>  (both analyses are in; p_ok 0 =
                                    the transient split timed out, ss_corpus_p is not valid
                                    there; phrase 1 = this segment ends a sung phrase)
                          phrase_end <id>  (the phrase ended with this segment, which was
                                    already announced ready)
                          clear   (on start: record~ rewrites the buffer from 0)
        2 — to fluid.dataset~: addpoint <id> (after writing mean to _mean_temp buffer)
        3 — to send/OSC: various status messages
        4 — transient split (route hpss comp): per segment, fluid.bufhpss~
            separates the segment and fluid.bufcompose~ writes its
            percussive part into ss_corpus_p at the same frames, so
            ss.recall can fade consonants out as dry - k * P with no latency.
            fluid.bufhpss~ runs @blocking 0 (a 4s segment takes ~60ms, too
            long to hold Max's main thread); bufcompose~ answers hpss_done.
*/

autowatch = 1;
inlets  = 1;
outlets = 5;

var BUFFER_MS     = 480000;   // 8 minutes: the song is 3-5, with room to spare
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

// Segments wait here for analysis, one at a time: _chroma_temp, _p_temp
// and current_id are shared, so a second segment must not start before
// analysis_done has read the first one's result.
var queue = [];               // [{ id, start, length }]
var busy  = false;
var QUEUE_MAX = 16;
// The head is finished when both of its analyses are back: chroma
// (blocking, answers analysis_done at once) and the transient split
// (fluid.bufhpss~ @blocking 0 in a worker thread → bufcompose~ →
// hpss_done). A split that never answers releases the queue after
// HPSS_TIMEOUT_MS, so one lost message cannot stall every later phrase.
var chroma_ok = false;
var p_ok      = false;
var p_valid   = false;        // false when p_ok came from the timeout
var hpss_timer = null;
var HPSS_TIMEOUT_MS = 3000;
var SPLIT_PAD_MS = 85;        // context on each side of a segment for the split
var SPLIT_MARGIN_MS = 20;
var split_task = null;
var rec_pos = 0;             // latest record position seen (samples)

// A stretch with no onset for more than 4s is cut into pieces instead
// of being truncated; pieces that stay under the gate are a pause, not a
// phrase.
var SILENCE_RMS_MIN = 0.0005;  // a piece is a pause when it stays under the gate (see level)

// ── which pieces are her voice: level and neighbours ──────────
// A piece that is cut is only counted as a segment if it sounds like her
// singing. The reference is her loudest segment tonight (not a fixed dB
// value, which would depend on the mic gain):
//   within SEG_KEEP_DB of it          her voice: kept
//   down to SEG_NEAR_DB               kept only next to her voice — within
//                                     SEG_NEAR_MS before or after a kept
//                                     piece (a soft onset, a breath, a tail)
//   lower                             noise: dropped
// A quiet piece waits up to SEG_NEAR_MS for her voice to follow; what is
// dropped is not counted, not analysed, and never sent to the other devices.
var SEG_GATE = 1;              // set_seg_gate 0: every piece counts (the earlier behaviour)
var SEG_REF_MIN = 0.003;       // -50 dBFS: the reference before she has sung
var SEG_KEEP_DB = -26;
var SEG_NEAR_DB = -42;
var SEG_NEAR_MS = 1000;
var seg_ref = SEG_REF_MIN;
var held = [];                 // quiet pieces waiting for a neighbour: { start, length, phrase }
var last_voice_end = -1;       // sample where the last piece of her voice ended

// ── her pitch, for the shadow ─────────────────────────────────
// fluid.pitch~ on the input (p onsets, about 25 readings a second): while
// her voice is above the gate, a note that reads the same three times running is
// sent as `her_note <midi>` on ss_segment — once per note, not per reading.
var PITCH_CONF = 0.5;
var pitch_last = -1;
var pitch_sent = -1;
var pitch_run = 0;
var PITCH_HOLD = 3;             // readings in a row (about 120 ms)

function pitch(hz, conf) {
    if (typeof hz !== "number" || !(hz > 0) || !(conf >= PITCH_CONF) || !gate_open || form_rest) {
        pitch_last = -1;
        return;
    }
    var m = Math.round(69 + 12 * Math.log(hz / 440) / Math.LN2);
    pitch_run = m === pitch_last ? pitch_run + 1 : 1;
    if (pitch_run >= PITCH_HOLD && m !== pitch_sent) {   // held, not a slide or the edge of a vibrato
        pitch_sent = m;
        outlet(1, "her_note", m);
    }
    pitch_last = m;
}

// ── rests of the song are not remembered ──────────────────────
// ss.recall knows the form and says `rest 1` / `rest 0` (on ss_form): what
// begins in a rest — humming in an interlude, the introduction, after the
// last strophe — is not a segment, and recall is not told she has begun
// (the ghost does not shadow it). A rest ends one beat before the strophe.
var form_rest = false;
var form_rest_from = 0;
var form_rests = [];           // [from, to] in samples: the rests of this take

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

// ── phrase ends: a gate that follows this performance ──────────
// The ghost answers when she stops singing, so the end of a phrase must be
// known when her voice falls away — not when the next onset arrives, which
// is when she has already started again. [average~ 1024 rms] arrives every
// 20ms (level). The gate threshold is relative to tonight: 10 dB over the
// noise floor and no lower than 24 dB under the loudest moment so far. The
// floor is the quietest level of the last 8s, so a steady sound that is not
// her — the room, accompaniment leaking from headphones into the mic — sets
// it, while her phrases (which always leave a breath somewhere) do not. It
// is kept 20 dB under her loudest moment, so a long held line can never
// lift it over her own voice. The same threshold is sent to the gate in front of
// fluid.onsetslice~. Closed for PHRASE_GAP_MS = the phrase has ended: its
// last segment is cut there at once (with a 100ms tail), and the rest that
// follows is not recorded as a segment.
var LEVEL_MS       = 20;
var PHRASE_GAP_MS  = 400;
var PHRASE_TAIL_MS = 100;
var PREROLL_MS     = 40;
var FLOOR_OVER     = 3.16;     // +10 dB
var PEAK_UNDER     = 0.06;     // -24 dB
var GATE_MIN       = 0.0005;   // -66 dBFS: never lower than this
var PEAK_MIN       = 0.003;
var PEAK_DECAY     = 0.9997;   // per 20ms: about a minute
var FLOOR_WINDOW = 400;       // ticks: 8 s
var floor_hist = [];
var floor_rms = 0.001;
var peak_rms  = PEAK_MIN;
var gate_open = false;
var closed_ms = 0;
// Two things for recall, so that it can guard against its own sound coming
// back through the microphone (loudspeakers): the level at the input, ten
// times a second (in_level), and a phrase that never closes. Feedback holds
// the gate open, so the phrase would never end and the voice that sings
// along with her would never let go: after PHRASE_LONG_MS it is told to.
var IN_LEVEL_EVERY = 5;            // x LEVEL_MS = 100 ms
var PHRASE_LONG_MS = 8000;
var level_n = 0;
var open_ms = 0;
var long_sent = false;
var in_rest   = false;         // true between a phrase end and the next phrase
var rest_from = 0;
var sent_thr  = -1;
var last_item = null;          // the last segment emitted (for a phrase end with no new piece)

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
    form_rests = [];                // positions restart with the recording;
    form_rest_from = 0;             // recall answers the clear below with the rest in force
    // record~ starts again at frame 0, so every segment of a previous
    // take now points at audio that is being overwritten, and seg_N ids
    // restart — the dataset would reject them as duplicates. Drop the old
    // take everywhere: our dataset and every device on the ss_segment bus.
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

// The patch snapshots record~'s sync position as it stops and passes it
// here, so the phrase sung since the last onset becomes a segment too
// (otherwise the last line of the song is never remembered).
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

// ── onset handling ─────────────────────────────────────────────

function onset(sync_pos) {
    if (!recording) return;
    if (typeof sync_pos !== "number" || sync_pos < 0) return;
    var cur = Math.round(sync_pos * buf_samps);
    rec_pos = cur;
    if (in_rest) {                // the first onset of a new phrase starts it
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
    // she has begun: recall may sing along with what is being recorded now
    if (!form_rest) outlet(1, "phrase_begin", prev_onset);
}

// end the segment running since prev_onset at cur; is_phrase marks the last
// piece as the end of a sung phrase
function cut(cur, is_phrase) {
    var span = cur - prev_onset;
    if (span < MIN_SEG_SAMPS) return false;

    var start = prev_onset;
    prev_onset = cur;

    if (span <= MAX_SEG_SAMPS) {
        consider(start, span, is_phrase);
        return true;
    }

    // Longer than 4s without an onset: a held note, a legato line — or a
    // pause. Truncating to the first 4s would drop everything sung after
    // it, so the stretch is cut into consecutive pieces and only the
    // silent ones are left out.
    var last = null;
    while (span >= MIN_SEG_SAMPS) {
        var len = span;
        if (len > MAX_SEG_SAMPS) {
            len = MAX_SEG_SAMPS;
            // never leave a tail too short to be a segment
            if (span - len < MIN_SEG_SAMPS) len = Math.floor(span / 2);
        }
        var last_piece = span - len < MIN_SEG_SAMPS;
        if (compute_time_features(start, len).rms >= Math.max(SILENCE_RMS_MIN, 0.7 * gate_threshold())) {
            last = consider(start, len, is_phrase && last_piece);
        }
        start += len;
        span  -= len;
    }
    // the phrase flag belongs to the last piece that was kept
    if (is_phrase && last && !last.phrase) last.phrase = true;
    return true;
}

function near_samps() { return Math.round(sr * SEG_NEAR_MS / 1000); }

// a piece that is dropped may have ended the phrase: the mark goes to the
// last piece before it
function pass_phrase(phrase) {
    if (!phrase) return;
    if (held.length) held[held.length - 1].phrase = true;
    else if (last_item) mark_phrase_end(last_item);
}

// the quiet pieces still waiting: kept if her voice begins within reach of
// their end (at sample `at`), dropped otherwise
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

// returns the emitted item, or null if the piece waits or is dropped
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

// held pieces whose time has run out: called as the recording moves on
function expire_held(cur) {
    while (held.length && cur - (held[0].start + held[0].length) > near_samps()) {
        var h = held.shift();
        drop_piece(h);
    }
}

// ── level: the gate, and phrase ends ───────────────────────────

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
            outlet(1, "phrase_stop");               // the phrase goes on; what sings along lets go
            outlet(3, "/ss/phrase_long", seg_count);
        }
        return;
    }
    if (in_rest) return;
    closed_ms += LEVEL_MS;
    if (closed_ms >= PHRASE_GAP_MS) {
        var end = cur - Math.round(sr * Math.max(0, closed_ms - PHRASE_TAIL_MS) / 1000);
        // if what is left since the last onset is too short to be a segment,
        // the phrase ended with the last one: mark it (before it is announced
        // ready, or with a phrase_end message if it already has been)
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

    // notify other devices (outlet 1) before analysis, so seg_chroma and
    // seg_desc always follow the segment they describe
    outlet(1, "segment", id, seg_start, seg_length, ts_ms);
    outlet(1, "onset_notify", seg_count);

    outlet(3, "/ss/onset", id, seg_count, ts_ms);
    outlet(3, "/ss/log/onset", id, seg_start, seg_length, ts_ms, seg_count);
    outlet(3, "count", seg_count);

    // if analysis_done never came back for the head, do not let one lost
    // result stop every later phrase from being analysed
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

// The split is computed on the segment plus SPLIT_PAD_MS of the recording on
// either side, and only the segment itself is written to ss_corpus_p. A
// segment analysed alone starts and ends with a hard edge, which the split
// reads as a transient: a phrase that returns across several segments then
// clicks at every joint (in erode and when the percussive part plays alone).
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

    // transient split (outlet 4), see run_split(): it needs the audio just
    // after the segment, so it may start a moment later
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

    // chroma analysis last (outlet 0 → fluid.bufchroma~): with @blocking 1
    // analysis_done is called back before this outlet() returns
    outlet(0, "startframe",  seg.start);
    outlet(0, "numframes",   seg.length);
    outlet(0, "bang");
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
    if (!busy || queue.length === 0 || chroma_ok) return;
    chroma_ok = true;
    read_analysis();
    advance();
}

// fluid.bufcompose~ has written the head's percussive part into ss_corpus_p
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
    // only now may the segment be played: until its split is written,
    // ss_corpus_p at its frames still holds whatever was there before
    // (zeros, or the previous take), and erode would add that instead of
    // taking the consonants away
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
    reset_queue();
    outlet(2, "clear");               // clear dataset
    outlet(3, "count", 0);
    post("ss.listener: cleared\n");
}
