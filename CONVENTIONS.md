# Second Self — Project Conventions

## What This Is
A live performance: singer + a "ghost" assembled during the song from their own recorded voice and silhouette. Three M4L audio devices + one planned Jitter visual device. No discrete GPU, no neural inference (M2 MacBook Air). Do not describe this project as "mixed reality" — silhouette projection is not MR.

## Code Layout
- `m4l/` — flat on purpose: Max resolves `js <file>` and `poly~ <abstraction>` relative to the device, so logic files stay next to their patches.
  - `ss.<name>.maxpat` = M4L device, `ss_<name>_logic.js` = its logic, `ss_<name>.maxpat` = abstraction (only `ss_voice`).
  - `ss.listener` (Audio Effect), `ss.autonomy` (Audio Effect), `ss.recall` (**Instrument** — it takes MIDI, so it must sit on a MIDI track).
  - Planned: `ss.visual` (Jitter), gated by the 2026-10-25 checkpoint; receives `ss_segment`, no OSC hop.
- `test/` — node test suite. `max_stub.js` fakes the Max globals, `load.js` runs a logic file in a `vm` context. Run `node --test 'test/*.test.js'` after any JS change.
- `docs/` — project brief, research notes, NIME skeleton.
- `tools/osc_logger.py` — OSC → CSV.
- `data/`, `logs/` — gitignored test audio and rehearsal logs.

## Max/JS Conventions
- Max patches are JSON. Edit carefully — broken JSON = unopenable patch.
- JS uses Max 8.6 JS API: `Buffer`, `Task`, `outlet()`, `arrayfromargs()`, `post()`. No ES6 (no let/const/arrow/template literals).
- FluCoMa API: `addpoint <id> <buffer_name>`, `knearest <buffer_name> <k>`, `fit <dataset_name>`.
- Buffer channels are 1-indexed in `peek()`/`poke()`, frames are 0-indexed.
- Named FluCoMa objects (fluid.dataset~, fluid.kdtree~) are shared across M4L devices in the same Live Set.
- Live 12 bundles Max 8.6.0 (checked 2026-10-14), so no `v8`/`require`.
- Max `js` has **no sample-rate global**. Patches send `set_samplerate` from `[live.thisdevice] → [adstatus sr] → [prepend set_samplerate]`; never reference `samplerate` in a logic file. `test/max_stub.js` deliberately leaves it undefined so such a reference fails the tests.
- Wiring facts that bit us: `record~` starts/stops from an int in its **left** inlet (the right two inlets are start/end points); `fluid.onsetslice~` outlet 0 is the impulse signal, outlet 1 is the attribute-dump outlet — go through `edge~` to get a bang.
- More wiring facts (found 2026-11-11 on the first real run in Max): `line` with an int first argument outputs ints, so gains below 1 truncate to 0 — write `line 0. 5`; `fluid.kdtree~` prefixes its result with `knearest`, so put `route knearest` before the logic file; `fluid.onsetslice~ @minslicelength` is in **hops** (512 samples by default), not samples — the JS enforces the 400ms minimum.
- `ss.listener` `start` clears the dataset and sends `clear` on `ss_segment`, because `record~` rewrites the buffer from frame 0 and `seg_N` ids restart. `stop <sync_pos>` synthesizes a final onset so the last phrase is stored.
- Max 8 `js` has no `require`/`include`. `chroma_to_tiv()` is therefore duplicated in listener and recall; `test/listener.test.js` asserts the two agree. Do not add a third copy — put shared logic in recall.
- The logic files are testable because every Max global they touch is stubbed in `test/max_stub.js`. If you use a new Max API in a logic file, add it to the stub.
- Note-value `metro` (e.g. `metro 4n @quantize 4n`) follows Live's transport inside M4L and does not fire while the transport is stopped — anything driven by it needs a time-based fallback.

## Signal Flow
```
ss.listener (vocal track) → record~ ss_corpus · onsetslice~ · bufchroma~ → ss_descriptors / ss_tree
  └─ send ss_segment: segment · onset_notify · seg_chroma <c0..c11> · seg_desc <rms zcr crest entropy flux dur_ms> · clear (on start)
ss.autonomy (vocal track) ← peakamp~ (density) · average~ rms (dynamics) · ss_segment (onset_notify)
  ├─ autonomy = clamp(act baseline + offsets)  → send ss_autonomy (100ms) / ss_act
  └─ semi-autonomous act transitions (forward-only 1→2→3→4, 8s cooldown)
ss.recall (MIDI track) ← ss_segment · ss_autonomy (also its clock) · ss_act
  ├─ memory layers: classify() immediate/origin/recent/old, layer_available() by act + autonomy
  ├─ MIDI chord → chroma → TIV → kdtree k=5 → conflict penalty → timbral re-rank
  ├─ beat sync: queue until `beat` (metro 4n @quantize 4n on Live's transport), 1.5s fallback → poly~ 8 voices
  ├─ timbral re-ranking: autonomy < 0.5 → prefer similar (罔两), > 0.5 → different (物化)
  ├─ proactive recall (acts 3–4, silence > 3s); associative jump at autonomy > 0.6 → TIV-most-distant
  └─ /ss/memory/* layer report every 500ms
ss_segment is a shared bus: every device that receives it needs a handler (or no-op) for
  segment / onset_notify / seg_chroma / seg_desc / clear, otherwise Max logs "no function" errors.
All devices → OSC 127.0.0.1:9000 → tools/osc_logger.py (event log only)
```

## Segment Availability (`ss_recall_logic.js`: `classify()` + `layer_available()`)
| Layer | Condition | Available when |
|-------|-----------|---------------|
| Immediate | age < 5s | act <= 2 |
| Origin | timestamp <= 30s (and not immediate) | act >= 2 |
| Recent | age 5-60s | always |
| Old | age > 60s | autonomy > 0.4 |

Check immediate before origin, or Act 1 has nothing to play. No eviction: `record~` is non-looping, recording stops at 5 min.

At autonomy > 0.6, proactive recall (ghost-initiated, Acts 3–4, silence > 3s) bypasses the kdtree and jumps to the most harmonically distant available segment (associative jump, logged as `/ss/recall/assoc`).

## Semi-Autonomous Act Transitions
Forward-only (1→2→3→4), 8s cooldown between transitions. Toggleable via `set_auto_act 0/1`.

| Transition | Condition |
|------------|-----------|
| 1→2 | onset_count >= 6 AND elapsed >= 15s |
| 2→3 | density > 0.45 AND dynamics > 0.55 AND elapsed >= 45s (dynamics = RMS / running peak, so it is relative to this performance's loudest moment) |
| 3→4 | silence_ratio > 0.35 OR density < 0.2, AND elapsed >= 90s |

Thresholds tunable at runtime via `set_threshold <act_name> <param> <val>` (e.g., `set_threshold to_2 min_onsets 8`).

## Timbral Descriptors (per segment)
Computed by listener, broadcast via `seg_desc`, stored in memory + recall:
- **rms** — root-mean-square energy
- **zcr** — zero crossing rate (brightness proxy)
- **crest** — crest factor (peak/rms, transient vs. sustained)
- **entropy** — Shannon entropy of chroma distribution (tonal focus)
- **flux** — frame-to-frame chroma Euclidean distance (harmonic stability)
- **dur_ms** — segment duration

Used for timbral re-ranking in recall: `desc_distance()` with perceptual weights. Low autonomy prefers timbrally similar segments (mirror/罔两); high autonomy prefers different (transformation/物化).

## OSC Protocol (port 9000)
### Live events
- `/ss/recall <seg_id> <timestamp_ms> <autonomy> <pan>` — segment recalled
- `/ss/recall/tension <float>` — TIV distance between query and recalled segment (-1 if unavailable)
- `/ss/autonomy <float>` — autonomy level (0-1, every 100ms)
- `/ss/act <int> <name>` — act change (1-4)
- `/ss/onset <seg_id> <count> <timestamp_ms>` — new segment detected
- `/ss/recording <0|1>` — recording state
- `/ss/memory/layers <origin> <recent> <immediate>` — layer counts
- `/ss/memory/total <int>` — total segments
- `/ss/memory/available <int>` — available for recall
- `/ss/recall/assoc <from_id> <to_id> <tiv_distance>` — associative jump triggered
- `/ss/recall/quantize <waited_ms>` — how long the recall waited for the beat (0 = sync off; 100ms resolution)

### Event log (for recording/ablation)
- `/ss/log/recall <seg_id> <strategy> <voice> <autonomy> <pan> <dur_ms> <tension> <source>` — source ∈ chord | proactive | assoc
- `/ss/log/act <prev_act> <new_act> <name> <autonomy>`
- `/ss/log/autonomy <autonomy> <act> <vocal_density> <silence_ms> <dynamics>`
- `/ss/log/onset <seg_id> <start_samp> <length_samp> <timestamp_ms> <count>`
- `/ss/log/analysis <seg_id> <chroma_frames> <chroma_bins>`
- `/ss/log/descriptors <seg_id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>` — timbral descriptors
- `/ss/log/memory <elapsed_ms> <act> <autonomy> <origin> <recent> <immediate> <available>`

## Key Principles
- Song-first: engineering serves the 3-5 minute piece, not the other way around.
- Anti-looper: if a looper could do it, redesign.
- No discrete GPU, no neural inference. Jitter rendering on the integrated GPU is fine; never write "entirely on CPU".
- Vear Type 5-6 boundary: autonomous decisions via rules, not learning.
