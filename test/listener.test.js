"use strict";
const { test } = require("node:test");
const assert = require("node:assert/strict");
const { load } = require("./load");

const SR = 44100;
const BUF_SEC = 480;                     // ss.listener records up to 8 minutes
const BUF_SAMPS = BUF_SEC * SR;
const P = sec => sec / BUF_SEC;          // record position (0..1) of a time in seconds

function fresh(gate) {
    const l = load("ss_listener_logic.js");
    l.loadbang();
    l.set_samplerate(SR);                    // the patch sends this from [adstatus sr]
    l.start();
    if (!gate) l.set_seg_gate(0);            // these tests record into a silent buffer
    l.__test.clearOut();
    return l;
}
// the head segment is finished when chroma (analysis_done) and the
// transient split (hpss_done, from bufcompose~) have both answered
function done(l) { l.analysis_done(); l.hpss_done(); }
function chroma(pcs) {
    const c = new Array(12).fill(0);
    pcs.forEach(pc => { c[pc] = 1; });
    return c;
}
// write `frames` identical chroma frames into _chroma_temp
function fillChroma(l, frames) {
    const b = l.__test.resizeBuffer("_chroma_temp", 12, frames.length);
    frames.forEach((fr, f) => fr.forEach((v, c) => { b.data[c][f] = v; }));
}
function fillSine(l, start, length, amp, period) {
    const b = l.__test.resizeBuffer("ss_corpus", 1, start + length);
    for (let i = 0; i < length; i++) b.data[0][start + i] = amp * Math.sin(2 * Math.PI * i / period);
}

test("onset: segments shorter than 400ms are ignored, prev_onset unchanged", () => {
    const l = fresh();
    l.onset(P(0.3));                          // 300ms into the buffer
    assert.equal(l.__test.calls(1, "segment").length, 0);
    assert.equal(l.prev_onset, 0);
});

test("onset: emits segment + onset_notify + analysis trigger + OSC", () => {
    const l = fresh();
    l.onset(P(3));                           // 3s
    const seg = l.__test.last(1, "segment").args;
    assert.deepEqual(seg, ["segment", "seg_1", 0, Math.round(P(3) * BUF_SAMPS), 0]);
    assert.deepEqual(l.__test.last(1, "onset_notify").args, ["onset_notify", 1]);
    assert.equal(l.__test.last(0, "numframes").args[1], Math.round(P(3) * BUF_SAMPS));
    assert.ok(l.__test.last(0, "bang"));
    assert.equal(l.__test.last(3, "/ss/onset").args[1], "seg_1");
});

test("onset: a stretch longer than 4s is cut into pieces, nothing sung is dropped", () => {
    const l = fresh();
    l.onset(P(3));                           // seg_1: 0 → 3s
    done(l);
    const start = Math.round(P(3) * BUF_SAMPS);
    fillSine(l, start, 10 * SR, 0.5, 100);   // 10s held note, no onset inside
    l.onset(P(13));
    const segs = l.__test.calls(1, "segment").map(o => o.args);
    assert.deepEqual(segs.map(a => a[1]), ["seg_1", "seg_2", "seg_3", "seg_4"]);
    assert.deepEqual(segs.slice(1).map(a => a[3]), [4 * SR, 4 * SR, 2 * SR]);
    assert.equal(segs[1][2], start);
    assert.equal(segs[3][2] + segs[3][3], start + 10 * SR, "pieces are contiguous to the onset");
});

test("onset: silent pieces of a long stretch are a pause, not segments", () => {
    const l = fresh();
    l.onset(P(3)); done(l);
    const start = Math.round(P(3) * BUF_SAMPS);
    const b = l.__test.resizeBuffer("ss_corpus", 1, start + 27 * SR);
    for (let i = 0; i < 3 * SR; i++) b.data[0][start + i] = 0.5 * Math.sin(2 * Math.PI * i / 100);
                                             // 3s of voice, then 24s of nothing
    l.onset(P(30));                            // next onset 27s later
    const segs = l.__test.calls(1, "segment").map(o => o.args);
    assert.deepEqual(segs.map(a => a[1]), ["seg_1", "seg_2"]);
    assert.equal(segs[1][2], start);
    assert.equal(l.prev_onset, Math.round(P(30) * BUF_SAMPS));
});

test("onset: a tail shorter than 400ms is not left over when cutting", () => {
    const l = fresh();
    fillSine(l, 0, 5 * SR, 0.5, 100);
    l.onset(P(4.2));                      // 4.2s: 4s + 0.2s would leave a stub
    const lens = l.__test.calls(1, "segment").map(o => o.args[3]);
    assert.equal(lens.length, 2);
    assert.equal(lens[0] + lens[1], Math.round(P(4.2) * BUF_SAMPS));
    assert.ok(lens.every(n => n >= 0.4 * SR));
});

test("analysis is serialized: a second segment waits until both analyses of the first are back", () => {
    const l = fresh();
    l.onset(P(3));
    l.onset(P(6));                           // arrives before seg_1 was read
    assert.equal(l.__test.calls(0, "bang").length, 1, "only seg_1 is being analysed");
    fillChroma(l, [chroma([0, 4, 7])]);
    l.analysis_done();
    assert.equal(l.__test.last(1, "seg_chroma").args[1], "seg_1");
    assert.equal(l.__test.calls(0, "bang").length, 1, "seg_1's transient split is still running");
    l.__test.advance(150);                   // the split waits for the audio after the segment
    assert.equal(l.__test.calls(4, "hpss").filter(c => c.args[1] === "bang").length, 1);
    l.hpss_done();
    assert.equal(l.__test.calls(0, "bang").length, 2, "seg_2 starts once seg_1 is complete");
    assert.equal(l.__test.last(0, "startframe").args[1], Math.round(P(3) * BUF_SAMPS));
    l.__test.advance(150);
    assert.equal(l.__test.last(4, "comp").args[2], Math.round(P(3) * BUF_SAMPS), "compose target follows the head");
    l.hpss_done();                           // order does not matter
    l.analysis_done();
    assert.equal(l.__test.last(1, "seg_chroma").args[1], "seg_2");
    done(l);                                 // nothing pending: ignored
    assert.equal(l.__test.calls(1, "seg_chroma").length, 2);
});

test("analysis: a transient split that never answers releases the queue after 3s", () => {
    const l = fresh();
    l.onset(P(3));
    l.onset(P(6));
    l.analysis_done();
    l.__test.advance(2900);
    assert.equal(l.__test.calls(0, "bang").length, 1);
    l.__test.advance(200);
    assert.equal(l.__test.calls(0, "bang").length, 2, "timeout moved on to seg_2");
    l.hpss_done();                           // late answer, now counted for seg_2
    l.analysis_done();
    assert.equal(l.busy, false);
});

test("analysis: start() drops a pending split, a late hpss_done is ignored", () => {
    const l = fresh();
    l.onset(P(3));
    l.start();
    l.hpss_done();
    l.analysis_done();
    assert.equal(l.busy, false);
    l.onset(P(3));
    assert.equal(l.__test.calls(0, "bang").length, 2);
});

test("stop: onsets ignored after stop", () => {
    const l = fresh();
    l.stop();
    l.onset(P(15));
    assert.equal(l.__test.calls(1, "segment").length, 0);
    assert.deepEqual(l.__test.last(3, "/ss/recording").args, ["/ss/recording", 0]);
});

test("analysis_done: mean chroma, entropy, flux, TIV matches recall's copy, addpoint", () => {
    const l = fresh();
    l.onset(P(3));
    done(l);                       // seg_1 done (empty result, skipped)
    l.onset(P(6));                           // seg_2: start 132300, length 132300 (3s)
    const start = Math.round(P(3) * BUF_SAMPS), length = 3 * SR;
    fillSine(l, start, length, 0.5, 100);
    const cmaj = chroma([0, 4, 7]);
    fillChroma(l, [cmaj, cmaj, cmaj, cmaj]);
    l.__test.clearOut();

    done(l);

    const sc = l.__test.last(1, "seg_chroma").args;
    assert.equal(sc[1], "seg_2");
    assert.deepEqual(sc.slice(2), cmaj);

    const d = l.__test.last(1, "seg_desc").args;   // id rms zcr crest entropy flux dur
    assert.equal(d[1], "seg_2");
    assert.ok(Math.abs(d[2] - 0.5 / Math.SQRT2) < 0.02, "rms " + d[2]);
    assert.ok(d[3] > 0, "zcr");
    assert.ok(Math.abs(d[4] - Math.SQRT2) < 0.1, "crest " + d[4]);
    assert.ok(Math.abs(d[5] - Math.log(3)) < 1e-9, "entropy " + d[5]);
    assert.ok(Math.abs(d[6]) < 1e-12, "flux " + d[6]);
    assert.equal(d[7], 3000);

    assert.deepEqual(l.__test.last(2, "addpoint").args, ["addpoint", "seg_2", "_mean_temp"]);
    assert.equal(l.__test.last(3, "/ss/log/descriptors").args[1], "seg_2");

    // the duplicated chroma_to_tiv in recall must agree with what listener stored
    const r = load("ss_recall_logic.js");
    const expected = r.chroma_to_tiv(cmaj);
    const stored = l.__test.buffers._mean_temp.data[0];
    expected.forEach((v, i) => assert.ok(Math.abs(v - stored[i]) < 1e-12, "tiv[" + i + "]"));
});

test("analysis_done: chroma flux is nonzero when frames change", () => {
    const l = fresh();
    l.onset(P(3)); done(l); l.onset(P(6));
    fillSine(l, Math.round(P(3) * BUF_SAMPS), 3 * SR, 0.5, 100);
    fillChroma(l, [chroma([0]), chroma([1])]);
    done(l);
    const d = l.__test.last(1, "seg_desc").args;
    assert.ok(Math.abs(d[6] - Math.SQRT2) < 1e-12);
});

test("analysis_done: empty chroma buffer is skipped without analysis output (the audio is still ready)", () => {
    const l = fresh();
    l.onset(P(3)); done(l); l.onset(P(6));
    l.__test.resizeBuffer("_chroma_temp", 1, 0);
    l.__test.clearOut();
    done(l);
    assert.deepEqual(l.__test.out.map(o => o.args[0]), ["seg_ready"]);
});

test("stop: the phrase since the last onset becomes a final segment", () => {
    const l = fresh();
    l.onset(P(3));                           // seg_1: 0 → 3s
    l.stop(P(6));                            // stopped at 6s: seg_2 = 3s → 6s
    const seg = l.__test.last(1, "segment").args;
    assert.deepEqual(seg, ["segment", "seg_2", Math.round(P(3) * BUF_SAMPS), 3 * SR, 3000]);
    assert.ok(l.__test.last(0, "bang"), "final segment is analysed");
    assert.equal(l.recording, false);
});

test("stop: a tail shorter than 400ms is not kept", () => {
    const l = fresh();
    l.onset(P(3));
    l.__test.clearOut();
    l.stop(P(3.3));                    // 300ms after the last onset
    assert.equal(l.__test.calls(1, "segment").length, 0);
});

test("stop: without a position (or when not recording) nothing is synthesized", () => {
    const l = fresh();
    l.stop();
    l.stop(0.5);
    assert.equal(l.__test.calls(1, "segment").length, 0);
});

test("start: clears the dataset and tells the bus to drop the previous take", () => {
    const l = fresh();
    l.onset(P(3));
    l.stop(P(6));
    l.__test.clearOut();
    l.start();
    assert.ok(l.__test.last(2, "clear"), "dataset cleared");
    assert.ok(l.__test.last(1, "clear"), "ss_segment bus cleared");
    l.onset(P(3));
    assert.equal(l.__test.last(1, "segment").args[1], "seg_1");
});

test("onset: the segment is announced before its analysis is triggered", () => {
    const l = fresh();
    l.onset(P(3));
    const out = l.__test.out;
    const segAt = out.findIndex(o => o.outlet === 1 && o.args[0] === "segment");
    const bangAt = out.findIndex(o => o.outlet === 0 && o.args[0] === "bang");
    assert.ok(segAt >= 0 && bangAt > segAt);
});

test("set_samplerate: ignores adstatus menu messages, accepts a positive number", () => {
    const l = fresh();
    l.set_samplerate("append");
    l.set_samplerate("clear");
    l.set_samplerate(0);
    assert.equal(l.sr, SR);
    l.set_samplerate(48000);
    assert.equal(l.sr, 48000);
    assert.equal(l.buf_samps, 480 * 48000);
});

test("onset: each segment is split into a time-aligned transient buffer (ss_corpus_p)", () => {
    const l = fresh();
    const pad = Math.round(SR * 0.085);
    l.onset(P(3));
    const len = Math.round(P(3) * BUF_SAMPS);
    assert.equal(l.__test.calls(4).length, 0, "the audio after the segment is not recorded yet");
    l.__test.advance(150);
    assert.deepEqual(l.__test.calls(4).map(c => Array.from(c.args)), [
        ["comp", "startframe", 0],              // first segment: nothing before it
        ["comp", "numframes", len],
        ["comp", "deststartframe", 0],
        ["hpss", "startframe", 0],
        ["hpss", "numframes", len + pad],
        ["hpss", "bang"]
    ]);
    done(l);
    l.__test.clearOut();
    l.onset(P(3.15));                  // too short: no split either
    l.__test.advance(150);
    assert.equal(l.__test.calls(4).length, 0);
});

test("split: computed with context on both sides, only the segment is written", () => {
    const l = fresh();
    const pad = Math.round(SR * 0.085);
    l.onset(P(3)); done(l);
    l.__test.clearOut();
    l.onset(P(5));
    l.level(0.2, P(5.2));                    // the recording is already past the padding
    l.__test.advance(150);
    const start = Math.round(P(3) * BUF_SAMPS), len = Math.round(P(5) * BUF_SAMPS) - start;
    assert.deepEqual(l.__test.calls(4).map(c => Array.from(c.args)), [
        ["comp", "startframe", pad],
        ["comp", "numframes", len],
        ["comp", "deststartframe", start],
        ["hpss", "startframe", start - pad],
        ["hpss", "numframes", len + 2 * pad],
        ["hpss", "bang"]
    ]);
});

test("split: the last segment of a take has nothing after it", () => {
    const l = fresh();
    const pad = Math.round(SR * 0.085);
    l.onset(P(3)); done(l);
    l.__test.clearOut();
    l.stop(P(5));
    const start = Math.round(P(3) * BUF_SAMPS), len = Math.round(P(5) * BUF_SAMPS) - start;
    const hp = l.__test.calls(4, "hpss").map(c => Array.from(c.args));
    assert.deepEqual(hp[1], ["hpss", "numframes", len + pad], "context before only, and no waiting");
});

test("split: an answer for the head cancels a split that has not started", () => {
    const l = fresh();
    l.onset(P(3));
    l.onset(P(6));
    done(l);                                 // seg_1 finished before its split ran
    l.__test.clearOut();
    l.__test.advance(150);
    const starts = l.__test.calls(4, "comp").filter(c => c.args[1] === "deststartframe").map(c => c.args[2]);
    assert.deepEqual(starts, [Math.round(P(3) * BUF_SAMPS)], "only seg_2's split runs");
});

test("seg_ready: sent once both analyses are in, with p_ok 0 after a split timeout", () => {
    const l = fresh();
    l.onset(P(3));
    l.onset(P(6));
    fillChroma(l, [chroma([0, 4, 7])]);
    l.analysis_done();
    assert.equal(l.__test.calls(1, "seg_ready").length, 0, "not before the split");
    l.hpss_done();
    assert.deepEqual(Array.from(l.__test.last(1, "seg_ready").args), ["seg_ready", "seg_1", 1, 0]);
    l.analysis_done();
    l.__test.advance(3100);                                   // split never answers
    assert.deepEqual(Array.from(l.__test.last(1, "seg_ready").args), ["seg_ready", "seg_2", 0, 0]);
});

// ── phrase ends from the level gate ───────────────────────────

// feed level messages: rms for `ms` milliseconds, record position advancing in real time
function sing(l, rms, ms, t0) {
    for (let t = 0; t < ms; t += 20) l.level(rms, P((t0 + t) / 1000));
    return t0 + ms;
}

test("gate: the threshold follows the room and the loudest moment, not a fixed number", () => {
    const l = fresh();
    sing(l, 0.0002, 3000, 0);                         // a quiet room
    const quiet = l.gate_threshold();
    assert.ok(quiet < 0.0015, "quiet room: " + quiet);
    sing(l, 0.05, 1000, 3000);                        // she sings once
    sing(l, 0.004, 10000, 4000);                      // then only accompaniment leaking into the mic
    const leak = l.gate_threshold();
    assert.ok(leak > 0.004, "after 8 s the leakage is under the gate: " + leak);
    assert.equal(l.gate_open, false);
    sing(l, 0.2, 500, 14000);                          // she sings loud once
    assert.ok(l.gate_threshold() >= 0.2 * 0.06 - 1e-12, "never more than 24 dB under her loudest");
    assert.equal(l.__test.last(3, "gate").args[0], "gate", "the threshold goes to the onset gate");
});

test("phrase end: 400ms under the gate closes the phrase at once, flagged for the ghost", () => {
    const l = fresh();
    let t = sing(l, 0.0005, 1000, 0);                 // room
    t = sing(l, 0.05, 2000, t);                       // a 2 s phrase from 1.0 s
    assert.equal(l.__test.calls(1, "segment").length, 0, "nothing yet while she sings");
    t = sing(l, 0.0005, 380, t);
    assert.equal(l.__test.calls(1, "segment").length, 0, "not before 400ms");
    t = sing(l, 0.0005, 40, t);
    const seg = l.__test.last(1, "segment").args;
    assert.equal(seg[1], "seg_1");
    const startS = seg[2] / SR, endS = (seg[2] + seg[3]) / SR;
    assert.ok(Math.abs(startS - 0.96) < 0.03, "starts with the phrase (40ms pre-roll): " + startS);
    assert.ok(Math.abs(endS - 3.1) < 0.03, "ends 100ms after her voice fell: " + endS);
    done(l);
    assert.deepEqual(Array.from(l.__test.last(1, "seg_ready").args), ["seg_ready", "seg_1", 1, 1]);
});

test("phrase end: the rest is not a segment; the next phrase starts where she starts", () => {
    const l = fresh();
    let t = sing(l, 0.05, 1500, 0);
    t = sing(l, 0.0005, 3000, t);                     // 3 s rest
    t = sing(l, 0.05, 1500, t);                       // next phrase at 4.5 s
    t = sing(l, 0.0005, 500, t);
    const segs = l.__test.calls(1, "segment").map(c => c.args);
    assert.equal(segs.length, 2, "two phrases, no rest segment");
    assert.ok(Math.abs(segs[1][2] / SR - 4.46) < 0.03, "second phrase starts at her voice: " + segs[1][2] / SR);
});

test("phrase end: onsets inside a phrase still cut segments; only the last carries the flag", () => {
    const l = fresh();
    let t = sing(l, 0.05, 1000, 0);
    l.onset(P(1.0)); t = sing(l, 0.05, 1000, t);
    l.onset(P(2.0)); t = sing(l, 0.05, 1000, t);
    t = sing(l, 0.0005, 500, t);
    const ids = l.__test.calls(1, "segment").map(c => c.args[1]);
    assert.deepEqual(ids, ["seg_1", "seg_2", "seg_3"]);
    done(l); done(l); done(l);
    const flags = l.__test.calls(1, "seg_ready").map(c => c.args[3]);
    assert.deepEqual(flags, [0, 0, 1]);
});

test("stop during a rest does not invent a segment; set_phrase_gap changes the wait", () => {
    const l = fresh();
    let t = sing(l, 0.05, 1500, 0);
    t = sing(l, 0.0005, 600, t);
    const n = l.__test.calls(1, "segment").length;
    l.stop(P(t / 1000 + 2));
    assert.equal(l.__test.calls(1, "segment").length, n);
    const m = fresh();
    m.set_phrase_gap(800);
    let u = sing(m, 0.05, 1500, 0);
    u = sing(m, 0.0005, 600, u);
    assert.equal(m.__test.calls(1, "segment").length, 0, "800ms gap: not yet");
});

test("phrase end works with accompaniment leaking into the mic", () => {
    const l = fresh();
    let t = sing(l, 0.004, 9000, 0);                  // leak only
    t = sing(l, 0.04, 2000, t);                       // she sings over it: now the leak is learnable
    t = sing(l, 0.004, 9000, t);                      // leak again
    const n = l.__test.calls(1, "segment").length;
    t = sing(l, 0.04, 2000, t);                       // next phrase
    t = sing(l, 0.004, 500, t);
    const segs = l.__test.calls(1, "segment").map(c => c.args);
    assert.equal(segs.length, n + 1, "the phrase over the leak ends on its own, without the leak in it");
    assert.ok(segs[segs.length - 1][3] / SR < 2.3, "length " + segs[segs.length - 1][3] / SR);
});

test("phrase end right after an onset: the last segment carries the phrase (flag or phrase_end)", () => {
    const l = fresh();
    let t = sing(l, 0.05, 2000, 0);
    l.onset(P(1.9));                                  // an onset 100 ms before she stops
    t = sing(l, 0.0005, 500, t);
    assert.equal(l.__test.calls(1, "segment").length, 1, "no stub after the onset");
    done(l);
    assert.equal(l.__test.last(1, "seg_ready").args[3], 1, "still queued: flagged before it is announced");
    const m = fresh();
    let u = sing(m, 0.05, 2000, 0);
    m.onset(P(1.9));
    done(m);                                          // already announced ready, without the flag
    u = sing(m, 0.0005, 500, u);
    assert.deepEqual(Array.from(m.__test.last(1, "phrase_end").args), ["phrase_end", "seg_1"]);
});

test("phrase_begin / phrase_stop: recall is told when she starts and when she has stopped", () => {
    const l = fresh();
    sing(l, 0.2, 2000, 0);
    sing(l, 0.0001, 1000, 2000);                             // she stops: the gap passes
    assert.equal(l.__test.calls(1, "phrase_stop").length, 1);
    const n = l.__test.calls(1, "phrase_begin").length;
    sing(l, 0.2, 500, 3000);
    assert.equal(l.__test.calls(1, "phrase_begin").length, n + 1);
    const at = l.__test.last(1, "phrase_begin").args[1];
    assert.ok(at > 2.9 * SR && at <= 3.02 * SR, "where the new phrase begins in the recording: " + at / SR);
});

test("guards: the input level goes out ten times a second, and a phrase that never closes lets the sing-along voice go", () => {
    const l = fresh();
    sing(l, 0.2, 1000, 0);
    const n = l.__test.calls(1, "in_level").length;
    assert.ok(n >= 9 && n <= 11, "one in five level reports: " + n);
    assert.equal(l.__test.last(1, "in_level").args[1], 0.2);
    assert.equal(l.__test.calls(1, "phrase_stop").length, 0);
    sing(l, 0.2, 7500, 1000);                                // 8.5 s without a gap: not a phrase any more
    assert.equal(l.__test.calls(1, "phrase_stop").length, 1, "told once");
    sing(l, 0.2, 3000, 8500);
    assert.equal(l.__test.calls(1, "phrase_stop").length, 1, "and not again while it stays open");
    sing(l, 0.0001, 1000, 11500);                            // it does close: the usual stop
    sing(l, 0.2, 500, 12500);
    sing(l, 0.2, 8200, 13000);
    assert.equal(l.__test.calls(1, "phrase_stop").length, 3, "a new phrase is watched again");
});

// ── which pieces are her voice ────────────────────────────────

// a stretch of the recording at a level in dB under full scale (a sine: rms = amp / sqrt 2)
// (writes into the buffer as it stands; resizing would clear what was written before)
function voiceAt(l, from_s, to_s, db) {
    let b = l.__test.buffers.ss_corpus;
    if (!b || b.frames < 60 * SR) b = l.__test.resizeBuffer("ss_corpus", 1, 60 * SR);
    const amp = Math.SQRT2 * Math.pow(10, db / 20);
    for (let i = Math.round(from_s * SR); i < Math.round(to_s * SR); i++) b.data[0][i] = amp * Math.sin(2 * Math.PI * i / 100);
}
const kept = l => l.__test.calls(1, "segment").map(c => Math.round(c.args[2] / SR * 10) / 10);

test("segment gate: her voice is kept, noise on its own is not counted", () => {
    const l = fresh(true);
    voiceAt(l, 0, 60, -85);                     // the room
    voiceAt(l, 2, 4, -35);                      // she sings
    l.onset(P(2)); l.onset(P(4));            // 0-2 s: room only; 2-4 s: her
    l.onset(P(10));                          // 4-10 s: room again (cut in pieces, all quiet)
    l.level(0.001, P(12));                   // time passes
    assert.deepEqual(kept(l), [2], "only the sung piece");
    assert.equal(l.__test.last(3, "count").args[1], 1, "the counter says 1");
    assert.ok(l.__test.calls(3, "/ss/log/drop").length >= 1, "the noise is logged as dropped (the long silent stretch is skipped as a pause before that)");
});

test("segment gate: a quiet piece is kept next to her voice, before or after it, and not on its own", () => {
    const l = fresh(true);
    voiceAt(l, 0, 60, -90);
    voiceAt(l, 1, 3, -30);                      // her
    voiceAt(l, 3, 4, -62);                      // a soft tail: 32 dB under her, right after
    voiceAt(l, 8, 9, -62);                      // the same level alone
    voiceAt(l, 12, 13, -62);                    // a breath before she sings again
    voiceAt(l, 13.5, 15, -31);                  // her
    [1, 3, 4, 8, 9, 12, 13, 13.5, 15].forEach(t => l.onset(P(t)));
    l.level(0.001, P(17));
    assert.deepEqual(kept(l), [1, 3, 12, 13.5], "the tail and the breath; not the piece at 8 s");
});

test("segment gate: the reference is tonight's loudest segment, not a fixed level", () => {
    const quiet = fresh(true);
    voiceAt(quiet, 0, 30, -95);
    voiceAt(quiet, 1, 3, -48); voiceAt(quiet, 5, 7, -70);   // a quiet singer: her voice at -48, a sound 22 dB under
    [1, 3, 5, 7].forEach(t => quiet.onset(P(t)));
    quiet.level(0.001, P(9));
    assert.deepEqual(kept(quiet), [1, 5], "-70 is within 26 dB of her -48");
});

test("segment gate: a dropped piece that ended a phrase passes the mark to the piece before it", () => {
    const l = fresh(true);
    voiceAt(l, 0, 30, -90);
    voiceAt(l, 1, 3, -30);
    l.onset(P(1)); l.onset(P(3));            // seg_1 is her, 1-3 s
    l.stop(P(5));                            // 3-5 s: nothing; the take ends there
    assert.deepEqual(kept(l), [1]);
    done(l);
    const r = l.__test.last(1, "seg_ready");
    assert.equal(r.args[3], 1, "seg_1 now ends the phrase");
});

test("rests of the song: what begins in a rest is not a segment, and recall is not told she began", () => {
    const l = fresh(true);
    const quiet = (from, to) => { for (let x = from; x < to; x += 0.02) l.level(0.0005, P(x)); };
    voiceAt(l, 0, 30, -90);
    voiceAt(l, 1, 3, -30);                   // she sings
    l.level(0.05, P(1)); l.onset(P(1)); l.onset(P(3));
    quiet(3, 4);                             // and stops: the phrase closes
    l.rest(1);                               // recall: the interlude
    voiceAt(l, 5, 7, -30);                   // she hums in it
    const begun = l.__test.calls(1, "phrase_begin").length;
    l.level(0.05, P(5));                     // her voice opens the gate
    assert.equal(l.__test.calls(1, "phrase_begin").length, begun, "no shadow of a hum");
    l.onset(P(7));
    quiet(7, 7.6);
    l.rest(0);                               // one beat before the strophe
    voiceAt(l, 8, 10, -30);
    l.level(0.05, P(8)); l.onset(P(8)); l.onset(P(10));
    quiet(10, 11);
    assert.deepEqual(kept(l).map(Math.round), [1, 8], "the hum at 5 s is gone, the strophe is kept");
    assert.ok(l.__test.calls(3, "/ss/log/drop").some(c => c.args[4] === "rest"), "logged as a rest");
});

test("her pitch: a note that reads the same three times, while she sings, goes out once as her_note <midi>", () => {
    const l = fresh();
    const notes = () => l.__test.calls(1, "her_note").map(c => c.args[1]);
    l.pitch(440, 0.9);                                       // the gate is closed: not her
    assert.deepEqual(notes(), []);
    l.level(0.1, P(1));                                      // she sings
    l.pitch(440, 0.9); l.pitch(441, 0.9);
    assert.deepEqual(notes(), [], "twice is a slide, not yet a note");
    l.pitch(439, 0.9);
    assert.deepEqual(notes(), [69], "A, once settled");
    l.pitch(440, 0.9);
    assert.deepEqual(notes(), [69], "once per note");
    l.pitch(523.3, 0.2); l.pitch(523.3, 0.2);
    assert.deepEqual(notes(), [69], "not sure enough");
    l.pitch(523.3, 0.9); l.pitch(523.3, 0.9); l.pitch(523.3, 0.9);
    assert.deepEqual(notes(), [69, 72]);
    l.rest(1);
    l.pitch(440, 0.9); l.pitch(440, 0.9); l.pitch(440, 0.9);
    assert.deepEqual(notes(), [69, 72], "nothing in a rest of the song");
});
