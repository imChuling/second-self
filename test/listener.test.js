"use strict";
const { test } = require("node:test");
const assert = require("node:assert/strict");
const { load } = require("./load");

const SR = 44100;
const BUF_SAMPS = 300 * SR;

function fresh() {
    const l = load("ss_listener_logic.js");
    l.loadbang();
    l.set_samplerate(SR);                    // the patch sends this from [adstatus sr]
    l.start();
    l.__test.clearOut();
    return l;
}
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
    l.onset(0.001);                          // 300ms into the buffer
    assert.equal(l.__test.calls(1, "segment").length, 0);
    assert.equal(l.prev_onset, 0);
});

test("onset: emits segment + onset_notify + analysis trigger + OSC", () => {
    const l = fresh();
    l.onset(0.01);                           // 3s
    const seg = l.__test.last(1, "segment").args;
    assert.deepEqual(seg, ["segment", "seg_1", 0, Math.round(0.01 * BUF_SAMPS), 0]);
    assert.deepEqual(l.__test.last(1, "onset_notify").args, ["onset_notify", 1]);
    assert.equal(l.__test.last(0, "numframes").args[1], Math.round(0.01 * BUF_SAMPS));
    assert.ok(l.__test.last(0, "bang"));
    assert.equal(l.__test.last(3, "/ss/onset").args[1], "seg_1");
});

test("onset: segment length is clamped to 4s", () => {
    const l = fresh();
    l.onset(0.01);
    l.onset(0.1);                            // 27s later
    const seg = l.__test.last(1, "segment").args;
    assert.equal(seg[3], 4 * SR);
    assert.equal(seg[1], "seg_2");
});

test("stop: onsets ignored after stop", () => {
    const l = fresh();
    l.stop();
    l.onset(0.05);
    assert.equal(l.__test.calls(1, "segment").length, 0);
    assert.deepEqual(l.__test.last(3, "/ss/recording").args, ["/ss/recording", 0]);
});

test("analysis_done: mean chroma, entropy, flux, TIV matches recall's copy, addpoint", () => {
    const l = fresh();
    l.onset(0.01);
    l.onset(0.02);                           // seg_2: start 132300, length 132300 (3s)
    const start = Math.round(0.01 * BUF_SAMPS), length = 3 * SR;
    fillSine(l, start, length, 0.5, 100);
    const cmaj = chroma([0, 4, 7]);
    fillChroma(l, [cmaj, cmaj, cmaj, cmaj]);
    l.__test.clearOut();

    l.analysis_done();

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
    l.onset(0.01); l.onset(0.02);
    fillSine(l, Math.round(0.01 * BUF_SAMPS), 3 * SR, 0.5, 100);
    fillChroma(l, [chroma([0]), chroma([1])]);
    l.analysis_done();
    const d = l.__test.last(1, "seg_desc").args;
    assert.ok(Math.abs(d[6] - Math.SQRT2) < 1e-12);
});

test("analysis_done: empty chroma buffer is skipped without output", () => {
    const l = fresh();
    l.onset(0.01); l.onset(0.02);
    l.__test.resizeBuffer("_chroma_temp", 1, 0);
    l.__test.clearOut();
    l.analysis_done();
    assert.equal(l.__test.out.length, 0);
});

test("stop: the phrase since the last onset becomes a final segment", () => {
    const l = fresh();
    l.onset(0.01);                           // seg_1: 0 → 3s
    l.stop(0.02);                            // stopped at 6s: seg_2 = 3s → 6s
    const seg = l.__test.last(1, "segment").args;
    assert.deepEqual(seg, ["segment", "seg_2", Math.round(0.01 * BUF_SAMPS), 3 * SR, 3000]);
    assert.ok(l.__test.last(0, "bang"), "final segment is analysed");
    assert.equal(l.recording, false);
});

test("stop: a tail shorter than 400ms is not kept", () => {
    const l = fresh();
    l.onset(0.01);
    l.__test.clearOut();
    l.stop(0.01 + 0.001);                    // 300ms after the last onset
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
    l.onset(0.01);
    l.stop(0.02);
    l.__test.clearOut();
    l.start();
    assert.ok(l.__test.last(2, "clear"), "dataset cleared");
    assert.ok(l.__test.last(1, "clear"), "ss_segment bus cleared");
    l.onset(0.01);
    assert.equal(l.__test.last(1, "segment").args[1], "seg_1");
});

test("onset: the segment is announced before its analysis is triggered", () => {
    const l = fresh();
    l.onset(0.01);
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
    assert.equal(l.buf_samps, 300 * 48000);
});

test("onset: each segment is split into a time-aligned transient buffer (ss_corpus_p)", () => {
    const l = fresh();
    l.onset(0.01);
    const start = 0, len = Math.round(0.01 * BUF_SAMPS);
    const four = l.__test.calls(4).map(c => c.args);
    assert.deepEqual(four, [
        ["comp", "deststartframe", start],
        ["hpss", "startframe", start],
        ["hpss", "numframes", len],
        ["hpss", "bang"]
    ]);
    l.__test.clearOut();
    l.onset(0.0005 + 0.01);                  // too short: no split either
    assert.equal(l.__test.calls(4).length, 0);
});
