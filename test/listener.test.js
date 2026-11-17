"use strict";
const { test } = require("node:test");
const assert = require("node:assert/strict");
const { load } = require("./load");

const SR = 44100;
const BUF_SEC = 480;                     // ss.listener records up to 8 minutes
const BUF_SAMPS = BUF_SEC * SR;
const P = sec => sec / BUF_SEC;          // record position (0..1) of a time in seconds

function fresh() {
    const l = load("ss_listener_logic.js");
    l.loadbang();
    l.set_samplerate(SR);                    // the patch sends this from [adstatus sr]
    l.start();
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
    assert.equal(l.__test.calls(4, "hpss").filter(c => c.args[1] === "bang").length, 1);
    l.hpss_done();
    assert.equal(l.__test.calls(0, "bang").length, 2, "seg_2 starts once seg_1 is complete");
    assert.equal(l.__test.last(0, "startframe").args[1], Math.round(P(3) * BUF_SAMPS));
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
    l.onset(P(3));
    const start = 0, len = Math.round(P(3) * BUF_SAMPS);
    const four = l.__test.calls(4).map(c => c.args);
    assert.deepEqual(four, [
        ["comp", "deststartframe", start],
        ["hpss", "startframe", start],
        ["hpss", "numframes", len],
        ["hpss", "bang"]
    ]);
    l.__test.clearOut();
    l.onset(P(3.15));                  // too short: no split either
    assert.equal(l.__test.calls(4).length, 0);
});

test("seg_ready: sent once both analyses are in, with p_ok 0 after a split timeout", () => {
    const l = fresh();
    l.onset(P(3));
    l.onset(P(6));
    fillChroma(l, [chroma([0, 4, 7])]);
    l.analysis_done();
    assert.equal(l.__test.calls(1, "seg_ready").length, 0, "not before the split");
    l.hpss_done();
    assert.deepEqual(Array.from(l.__test.last(1, "seg_ready").args), ["seg_ready", "seg_1", 1]);
    l.analysis_done();
    l.__test.advance(3100);                                   // split never answers
    assert.deepEqual(Array.from(l.__test.last(1, "seg_ready").args), ["seg_ready", "seg_2", 0]);
});
