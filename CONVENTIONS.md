# Second Self — Project Conventions

## What This Is
A mixed-reality music performance: singer + audiovisual "ghost" made from their own recorded traces. Four M4L devices + TouchDesigner. CPU-only (M2 MacBook Air).

## Code Layout
- `m4l/` — Max for Live devices (.maxpat) and JS logic (.js). Each device has paired files: `ss.<name>.maxpat` + `ss_<name>_logic.js`.
- `td/` — TouchDesigner project (receives OSC from M4L).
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
ss.autonomy (amplitude → 4-act state machine) → ss_autonomy (float) + ss_act (int)
ss.memory (segment aging/eviction) → layer classification
ss.recall (MIDI chord → chroma → kdtree → poly~ 8 voices) → stereo output
  recall receives: ss_segment, ss_autonomy, ss_act — filters by availability
All devices → OSC 127.0.0.1:9000 → TouchDesigner / osc_logger.py
```

## Segment Availability (shared logic in recall + memory)
| Layer | Condition | Available when |
|-------|-----------|---------------|
| Origin | timestamp <= 30s | act >= 2 |
| Immediate | age < 5s | act <= 2 |
| Recent | age 5-60s | always |
| Old | age > 60s | autonomy > 0.4 |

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

### Event log (for recording/ablation)
- `/ss/log/recall <seg_id> <strategy> <voice> <autonomy> <pan> <dur_ms> <tension>`
- `/ss/log/act <prev_act> <new_act> <name> <autonomy>`
- `/ss/log/autonomy <autonomy> <act> <vocal_density> <silence_ms> <dynamics>`
- `/ss/log/onset <seg_id> <start_samp> <length_samp> <timestamp_ms> <count>`
- `/ss/log/analysis <seg_id> <chroma_frames> <chroma_bins>`
- `/ss/log/memory <elapsed_ms> <act> <autonomy> <origin> <recent> <immediate> <available>`

## Key Principles
- Song-first: engineering serves the 3-5 minute piece, not the other way around.
- Anti-looper: if a looper could do it, redesign.
- CPU-only: no neural inference, no GPU compute.
- Vear Type 5-6 boundary: autonomous decisions via rules, not learning.
