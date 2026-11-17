# Second Self: Learning to Leave

A live performance for a singer and a "ghost" assembled, during the song, from their own recorded voice. Sound only: the ghost has a place in the room and a voice that is gradually abstracted, but no image.

Three Max for Live devices, no neural inference, no discrete GPU (M2 MacBook Air).

## Prerequisites

- Ableton Live 12 (with Max for Live / Max 8.6+)
- [FluCoMa toolkit](https://www.flucoma.org/download/) v1.0.9+ for Max (BSD-3, free)
- Audio interface + mic
- MIDI keyboard (chord input to ss.recall)
- Python 3 + `python-osc` (event logging: `pip install python-osc`)
- Node.js 18+ (only for running the offline tests)

### FluCoMa

1. Download the FluCoMa Max package from https://www.flucoma.org/download/
2. Unzip into `~/Documents/Max 8/Packages/`
3. Restart Max/Ableton — verify by creating a `fluid.onsetslice~` object in a blank patcher

## Devices

| Device | M4L type | Track | Purpose |
|--------|----------|-------|---------|
| `ss.listener` | Audio Effect | vocal audio track | records into `ss_corpus`, detects onsets, extracts chroma + timbral descriptors, builds the kdtree |
| `ss.autonomy` | Audio Effect | same vocal track, after ss.listener | amplitude → autonomy level; four-act state machine with semi-autonomous transitions |
| `ss.recall` | **Instrument** | MIDI track (keyboard input) | MIDI chord → TIV query → kdtree → timbral re-rank → 8-voice stereo playback; owns the memory-layer model |

`ss_voice.maxpat` (the `poly~` voice), `ss_sieve.maxpat` and `ss_reverb.maxpat` are abstractions used by ss.recall, not devices. Naming: `ss.<name>.maxpat` = device, `ss_<name>.maxpat` = abstraction, `ss_<name>_logic.js` = the device's logic.

### Loading into Live

Live only loads `.amxd`, not `.maxpat`. For each device:

1. Drop an empty **Max Audio Effect** (listener, autonomy) or **Max Instrument** (recall) from Live's browser onto the right track.
2. Click the device's **Edit** button to open it in Max, delete the default contents, and paste in the contents of the corresponding `m4l/ss.<name>.maxpat` (open it in Max, Select All, Copy).
3. **Save As… into this repo's `m4l/` folder** (e.g. `m4l/ss.listener.amxd`). The `js`, `poly~` and `pfft~` objects look for `ss_<name>_logic.js`, `ss_voice.maxpat`, `ss_sieve.maxpat` and `ss_reverb.maxpat` next to the device, so saving there means nothing has to be copied. If you save elsewhere, copy those files alongside the `.amxd`.

### Routing

- Mic → vocal audio track → `ss.listener` → `ss.autonomy` → main out (both pass audio through)
- MIDI keyboard → MIDI track → `ss.recall` → main out (the ghost)
- The sample rate is read automatically when a device loads (any rate works). If you change Live's sample rate afterwards, reload the devices.
- Wear headphones: the ghost coming out of speakers gets recorded back into the corpus.
- **Start Live's transport** at the song's tempo: recalls are released on the next beat (`metro 4n @quantize 4n`). If the transport is stopped, each recall plays after a 1.5 s fallback instead. The `sync` toggle on the device (or `set_beat_sync 0`) disables quantization; `set_beat_timeout <ms>` changes the fallback.

### Inter-device communication

Plain Max `send`/`receive`, no OSC:

| Name | Direction | Messages |
|------|-----------|----------|
| `ss_segment` | listener → recall, autonomy | `segment <id> <start> <len> <ts_ms>`, `onset_notify <count>`, `seg_chroma <id> <c0..c11>`, `seg_desc <id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>` |
| `ss_autonomy` | autonomy → recall | float 0–1 every 100 ms (also recall's clock) |
| `ss_act` | autonomy → recall | int 1–4 |

`ss_segment` is a shared bus: every device that receives it needs a handler (or a no-op) for each message, otherwise Max logs "no function" errors.

All devices also send OSC to `127.0.0.1:9000` for event logging only.

## Quick test (audio only)

1. Load the three devices as above.
2. Hit **REC** in ss.listener — sing a few phrases.
3. Play chords on the keyboard — ss.recall queries the growing corpus and plays back harmonically matched segments.
4. The retrieval strategy follows the acts (1 mirror, 2 recency, 3–4 harmony). `strategy m` / `r` / `a` / `h` in ss.recall pins one — it then survives act changes, which an ablation run needs — and `strategy auto` follows the acts again. `act 1`–`act 4` in ss.autonomy forces an act (transitions also happen on their own, see below).

## Offline tests

The logic in `m4l/*_logic.js` runs under node with stubs for the Max globals (`outlet`, `post`, `Buffer`, `Task`, `arrayfromargs`):

```bash
node --test 'test/*.test.js'
```

`test/max_stub.js` is the stub, `test/load.js` loads a logic file into an isolated `vm` context. Tests cover TIV, conflict scoring, the availability table, voice allocation, beat-sync queueing and its fallback, proactive/associative recall, act transitions, dynamics normalization, onset segmentation and descriptor extraction. They do not exercise FluCoMa objects or the patches themselves.

## Event logging

```bash
pip install python-osc
python tools/osc_logger.py
```

Writes timestamped CSV files to `logs/`, one per event type. Needed for the R/A/H ablation and for practice-based evaluation.

For an ablation run send `ablation r`, `ablation a` or `ablation h` to ss.recall (buttons on the device): it pins the strategy and switches off everything else that differs between conditions — voice processing, layering, proactive recall, position, random gain. `ablation off` restores normal behaviour.

## Signal flow

```
Mic ──► [ss.listener]  record~ ss_corpus (8 min, non-looping)
             │         fluid.onsetslice~ → segment → fluid.bufchroma~ → mean chroma → TIV → fluid.dataset~/kdtree~
             │         + rms / zcr / crest / chroma entropy / chroma flux
             ▼ send ss_segment
      [ss.autonomy]    peakamp~ → density · average~ rms → dynamics · onset_notify → onset_count
             │         autonomy = clamp(act baseline + density/silence/dynamics offsets)
             │         acts 1→2→3→4 advance on performance metrics (8 s cooldown, forward-only)
             ▼ send ss_autonomy / ss_act
MIDI ──► [ss.recall]   chord → chroma → TIV → kdtree k=5 → conflict penalty + timbral re-rank
                       → queue until Live's next beat (1.5 s fallback) → poly~ 8 voices ──► out
                       memory layers: immediate / origin / recent / old, gated by act + autonomy
                       acts 3–4: when she stops playing, the ghost continues her chord progression
                       voice: one layer of form leaves per act (words → body → the voice itself)
All devices ──► OSC 127.0.0.1:9000 ──► tools/osc_logger.py
```

## File structure

```
SS/
├── m4l/
│   ├── ss.listener.maxpat      device: recording + analysis
│   ├── ss_listener_logic.js
│   ├── ss.autonomy.maxpat      device: four-act state machine
│   ├── ss_autonomy_logic.js
│   ├── ss.recall.maxpat        device: retrieval + playback + memory layers
│   ├── ss_recall_logic.js
│   ├── ss_voice.maxpat         poly~ voice: one subpatcher per act (used by ss.recall)
│   ├── ss_sieve.maxpat         chroma sieve (pfft~): the voice rings on the chord being played
│   └── ss_reverb.maxpat        shared reverb (MSP feedback delay network)
├── test/                       node test suite + Max stubs
├── tools/osc_logger.py         OSC → CSV
├── docs/                       project brief, research notes, paper skeleton
├── data/                       test audio (gitignored)
├── logs/                       rehearsal event logs (gitignored)
├── CHANGELOG.md                engineering decisions, with the why
└── CONVENTIONS.md                   conventions
```

## OSC protocol (port 9000)

### Live events

| Address | Args | Source |
|---------|------|--------|
| `/ss/recall` | seg_id timestamp_ms autonomy pan | ss.recall |
| `/ss/recall/tension` | TIV distance query↔segment, −1 if unavailable | ss.recall |
| `/ss/recall/assoc` | from_id to_id tiv_distance | ss.recall |
| `/ss/recall/quantize` | ms the recall waited for the beat (0 when sync is off) | ss.recall |
| `/ss/autonomy` | float 0–1, every 100 ms | ss.autonomy |
| `/ss/act` | int name | ss.autonomy |
| `/ss/onset` | seg_id count timestamp_ms | ss.listener |
| `/ss/recording` | 0/1 | ss.listener |
| `/ss/memory/layers` | origin recent immediate | ss.recall |
| `/ss/memory/total` | count | ss.recall |
| `/ss/memory/available` | count | ss.recall |

### Event log

| Address | Args |
|---------|------|
| `/ss/log/recall` | seg_id strategy voice autonomy pan dur_ms tension source (chord/proactive/assoc) |
| `/ss/log/act` | prev_act new_act name autonomy |
| `/ss/log/autonomy` | autonomy act vocal_density silence_ms dynamics |
| `/ss/log/onset` | seg_id start_samp length_samp timestamp_ms count |
| `/ss/log/analysis` | seg_id chroma_frames chroma_bins |
| `/ss/log/descriptors` | seg_id rms zcr crest entropy flux dur_ms |
| `/ss/log/memory` | elapsed_ms act autonomy origin recent immediate available |

## Recall strategies

- **R (Random)** — control condition: a random available segment
- **A (Recency)** — random among the newer 60 % of the available pool
- **M (Mirror)** — not an ablation condition: Act 1's behaviour, the newest available phrase
- **H (Harmony)** — MIDI chord → 12-dim chroma → TIV → kdtree nearest neighbours, then conflict penalty and timbral re-ranking

Acts select the strategy automatically: 1 → M, 2 → A, 3–4 → H. From autonomy 0.4 a harmony query brings back two, from 0.6 three compatible phrases at once (`set_max_layers 1` turns this off).

## Memory layers and availability

| Layer | Condition | Available when |
|-------|-----------|----------------|
| Immediate | age < 5 s | act ≤ 2 |
| Origin | recorded in the first 30 s | act ≥ 2 |
| Recent | age 5–60 s | always |
| Old | age > 60 s | autonomy > 0.4 |

Classification order matters: a segment from the first 30 s is *immediate* while fresh and only becomes *origin* afterwards. No eviction — `record~` is non-looping, so after five minutes recording stops and no segment ever points at overwritten audio.

## Act transitions

Forward-only, 8 s cooldown, toggle with `set_auto_act 0/1`, retune with `set_threshold <to_2|to_3|to_4> <param> <value>`:

| Transition | Condition |
|------------|-----------|
| 1→2 | ≥ 6 onsets and ≥ 15 s |
| 2→3 | density > 0.45 and dynamics > 0.55 and ≥ 45 s |
| 3→4 | (silence ratio > 0.35 or density < 0.2) and ≥ 90 s |

`dynamics` is RMS divided by a slowly decaying running peak, so thresholds are relative to the loudest moment of this performance, not to mic gain.
