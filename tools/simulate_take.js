// - A whole take through the recall logic: prints each return by loop, bar and source strophe.
// - node tools/simulate_take.js [loops]
const { load } = require("../test/load");
const SR = 48000, BAR = 60000 / 65 * 4, LOOP = 4 * BAR;
const r = load("ss_recall_logic.js");
const c = { now: 100000 };
r.wall_ms = () => c.now;
let seed = 7; const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
r.Math.random = rnd;
r.loadbang(); r.set_samplerate(SR); r.set_beat_sync(0);
r.clear(); r.__test.clearOut();
const CH = { Am: [57, 60, 64], Dm: [62, 65, 69], G: [55, 59, 62], C: [48, 52, 55], E: [52, 56, 59] };
const chroma = pcs => { const v = new Array(12).fill(0); pcs.forEach(p => v[p % 12] = 1); return v; };
const ev = [];
const NLOOPS = +process.argv[2] || 20;
for (let k = 0; k < NLOOPS; k++) {
  [["Am", 0], ["Dm", 1], ["G", 2], ["C", 3], ["E", 3.5]].forEach(([n, b]) => ev.push({ t: k * LOOP + b * BAR, kind: "chord", n }));
}
// - her melody: strophes as loops; each bar one phrase of two segments
const sections = [[1, 2], [4, 5], [7, 8, 9, 10], [12, 13, 14, 15]];
const barPcs = [[9, 0, 4], [2, 5, 9], [7, 11, 2], [0, 4, 7]];
// - each bar: a moving figure, then a held note (A and B end their bars on different notes)
const HELD = { A1: [4, 5, 2, 4], A2: [0, 9, 11, 7], B1: [9, 2, 7, 0], B2: [4, 5, 7, 4] };
const NAMES = "C C# D D# E F F# G G# A A# B".split(" ");
const heldChroma = pc => { const v = new Array(12).fill(0.04); v[pc] = 1; v[(pc + 7) % 12] = 0.25; return v; };
let sid = 0; const segInfo = {};
sections.forEach((loops, s) => loops.forEach((L, u) => { for (let b = 0; b < 4; b++) {
  const j = (rnd() - 0.5) * 80;
  const t0 = L * LOOP + b * BAR + 400 + j;
  [[0, 1400], [1400, 1200]].forEach(([o, len], i) => {
    const id = "seg_" + (sid++);
    segInfo[id] = { s: s + 1, u: "A1 A2 B1 B2".split(" ")[u], bar: b + 1, part: i + 1 };
    const un = "A1 A2 B1 B2".split(" ")[u];
    if (i === 0) ev.push({ t: t0 - 40, kind: "begin", start: t0 - 40 });
    if (i === 1) { segInfo[id].held = HELD[un][b]; ev.push({ t: t0 + o + len + 400, kind: "stop" }); }
    ev.push({ t: t0 + o + len + 250, kind: "seg", id, start: t0 + o, len, pcs: barPcs[b], held: i === 1 ? HELD[un][b] : -1, phrase: i === 1 });
  });
}}));
ev.push({ t: 44500, kind: "act", n: 2, a: 0.3 }, { t: 92000, kind: "act", n: 3, a: 0.6 }, { t: 166000, kind: "act", n: 4, a: 0.9 });
ev.sort((x, y) => x.t - y.t);
let aut = 0.1, ei = 0, nJump = 0; const out = [];
let maxVoices = 0, maxAt = 0; const voiceSum = {}, voiceN = {};
const STOP_AT = NLOOPS * LOOP;
for (let t = 0; t < NLOOPS * LOOP; t += 20) {
  c.now = 100000 + t;
  while (ei < ev.length && ev[ei].t <= t) {
    const e = ev[ei++];
    if (e.kind === "chord") { CH[e.n].forEach(p => r.note(p, 100)); r.__test.advance(60); CH[e.n].forEach(p => r.note(p, 0)); }
    else if (e.kind === "act") { r.act(e.n); aut = e.a; }
    else if (e.kind === "begin") { r.phrase_begin(Math.round(e.start * SR / 1000)); }
    else if (e.kind === "stop") { r.phrase_stop(); }
    else { r.segment(e.id, Math.round(e.start * SR / 1000), Math.round(e.len * SR / 1000), e.start);
           r.seg_chroma.apply(null, [e.id].concat(e.held >= 0 ? heldChroma(e.held) : chroma(e.pcs))); r.seg_ready(e.id, 1, e.phrase ? 1 : 0); }
  }
  if (t % 100 === 0) r.autonomy(aut);
  if (t % Math.round(BAR / 4 / 20) * 20 === 0 && t < STOP_AT) r.beat();
  const act_n = r.voice_active.filter(Boolean).length;
  if (act_n > maxVoices) { maxVoices = act_n; maxAt = t; }
  voiceSum[r.current_act] = (voiceSum[r.current_act] || 0) + act_n; voiceN[r.current_act] = (voiceN[r.current_act] || 0) + 1;
  r.__test.advance(20);
  const jumps = r.__test.calls(1, "jump").length;
  if (jumps > nJump) {
    const recs = r.__test.calls(2, "/ss/log/recall").slice(-(jumps - nJump));
    recs.forEach(rc => { const id = rc.args[1], g = segInfo[id] || {};
      out.push({ t, loop: Math.floor(t / LOOP), bar: Math.floor((t % LOOP) / BAR) + 1, off: Math.round(t % BAR), id, src: id === "now" ? "now" : `S${g.s} ${g.u} bar${g.bar}.${g.part}`, held: g.held, source: rc.args[8], act: r.current_act, dur: Math.round(rc.args[6]) }); });
    nJump = jumps;
  }
}
const her = L => { for (let s = 0; s < sections.length; s++) { const u = sections[s].indexOf(L); if (u >= 0) return `S${s + 1} ${"A1 A2 B1 B2".split(" ")[u]}`; } return L >= 16 ? "(ended)" : "(rest)"; };
for (let L = 0; L < NLOOPS; L++) {
  const g = out.filter(o => o.loop === L);
  console.log(`loop ${String(L).padStart(2)} | she: ${her(L).padEnd(8)} | act ${g[0] ? g[0].act : "-"} | ghost: ` + (g.length ? g.map(o => `b${o.bar}+${o.off}ms ${o.src}${o.source === "proactive" ? "*" : o.source === "words" ? "~" : o.source === "reverse" ? "<" : o.source === "layer" ? "+" : ""}`).filter((x, i) => g[i].source !== "inner" && g[i].source !== "shadow").join("; ") || "—" : "—"));
  const inn = g.filter(o => o.source === "inner"), sh = g.filter(o => o.source === "shadow").length;
  if (inn.length || sh) console.log("        |" + " ".repeat(15) + "|       | " + (sh ? `shadow ×${sh}  ` : "") + (inn.length ? "inner: " + inn.map(o => `b${o.bar} ${o.held === undefined ? "-" : NAMES[o.held]}`).join("  ") : ""));
  const a4 = g.filter(o => o.act === 4 && o.source !== "inner" && o.source !== "shadow");
  if (a4.length && L < 16) console.log("        |" + " ".repeat(15) + "|       | lengths: " + a4.map(o => (o.dur / 1000).toFixed(1) + "s").join("  "));
}

const steals = r.__test.calls(1, "gainL").filter(c => c.args[1] === 0 && c.args[2] === r.STEAL_FADE_MS).length;
console.log(`\nvoices: most at once ${maxVoices} of 8 (at ${(maxAt / 1000).toFixed(1)} s), stolen ${steals}; mean by act ` +
  Object.keys(voiceSum).map(a => `${a}: ${(voiceSum[a] / voiceN[a]).toFixed(2)}`).join("  "));
const bySrc = {}; out.forEach(o => { bySrc[o.source] = (bySrc[o.source] || 0) + 1; });
console.log("returns by source: " + Object.keys(bySrc).map(k => `${k} ${bySrc[k]}`).join(", "));
