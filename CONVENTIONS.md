# Second Self — Project Conventions

## What This Is
A live performance: singer + a "ghost" assembled during the song from their own recorded voice and silhouette. Four M4L audio devices + one planned Jitter visual device. No discrete GPU, no neural inference (M2 MacBook Air). Do not describe this project as "mixed reality" — silhouette projection is not MR.

## Code Layout
- `m4l/` — Max for Live devices (.maxpat) and JS logic (.js). Each device has paired files: `ss.<name>.maxpat` + `ss_<name>_logic.js`.
- Visual layer (planned, gated by the 2026-10-25 checkpoint): a fifth M4L device `ss.visual` built in Jitter. It shares segment timestamps via `receive ss_segment` — no OSC hop.
- `data/` — Test audio/MIDI data.
- `logs/` — Rehearsal event logs.

## Max/JS Conventions
- Max patches are JSON. Edit carefully — broken JSON = unopenable patch.
- JS uses Max 8.6 JS API: `Buffer`, `Task`, `outlet()`, `arrayfromargs()`, `post()`. No ES6 (no let/const/arrow/template literals).
- FluCoMa API: `addpoint <id> <buffer_name>`, `knearest <buffer_name> <k>`, `fit <dataset_name>`.
- Buffer channels are 1-indexed in `peek()`/`poke()`, frames are 0-indexed.
- Named FluCoMa objects (fluid.dataset~, fluid.kdtree~) are shared across M4L devices in the same Live Set.

## Signal Flow
```
ss.listener (analyze vocal) → ss_segment / ss_descriptors / ss_tree (shared)
  ├─ seg_chroma <id> <c0..c11>           → recall + memory (harmony)
  ├─ seg_desc <id> <rms zcr crest entropy flux dur_ms> → recall + memory (timbre)
  └─ onset_notify                        → autonomy (act transition tracking)
ss.autonomy (amplitude + onset density → 4-act state machine)
  ├─ ss_autonomy (float) + ss_act (int)
  └─ semi-autonomous act transitions (forward-only 1→2→3→4, 8s cooldown)
ss.memory (segment aging/eviction) → layer classification
ss.recall (MIDI chord → chroma → kdtree → timbral re-rank → poly~ 8 voices)
  ├─ timbral re-ranking: autonomy < 0.5 → prefer similar (罔两), > 0.5 → different (物化)
  ├─ associative jumps: autonomy > 0.6 → proactive recall picks the TIV-most-distant available segment
  └─ recall receives: ss_segment, ss_autonomy, ss_act — filters by availability
ss_segment is a shared bus: every device that receives it needs a handler (or no-op) for
  segment / onset_notify / seg_chroma / seg_desc, otherwise Max logs "no function" errors.
All devices → OSC 127.0.0.1:9000 → osc_logger.py (event log only)
```

## Segment Availability (shared logic in recall + memory)
| Layer | Condition | Available when |
|-------|-----------|---------------|
| Origin | timestamp <= 30s | act >= 2 |
| Immediate | age < 5s | act <= 2 |
| Recent | age 5-60s | always |
| Old | age > 60s | autonomy > 0.4 |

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

### Event log (for recording/ablation)
- `/ss/log/recall <seg_id> <strategy> <voice> <autonomy> <pan> <dur_ms> <tension>`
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
