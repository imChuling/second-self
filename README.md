# Second Self: Learning to Leave

Mixed-reality music performance — a singer performs with a "ghost" assembled from their own recorded traces.

## Prerequisites

- Ableton Live 12 (with Max for Live / Max 8.6.0+)
- [FluCoMa toolkit](https://www.flucoma.org/download/) v1.0.9+ for Max (BSD-3, free)
- TouchDesigner (for visuals, optional for audio-only testing)
- Audio interface + mic
- MIDI keyboard (for chord input to ss.recall)
- Python 3 + `python-osc` (for event logging: `pip install python-osc`)

## FluCoMa Installation

1. Download the FluCoMa Max package from https://www.flucoma.org/download/
2. Unzip into `~/Documents/Max 8/Packages/` (or Max 9 equivalent)
3. Restart Max/Ableton — verify by creating a `fluid.onsetslice~` object in a blank patcher

## Project Setup

### 1. Create Ableton Live Set

Create a new Live Set and save it into this project folder.

### 2. Load M4L Devices (in this order)

The four devices are in `m4l/`. Drag each `.maxpat` onto a track:

| Order | Device | Track Type | Purpose |
|-------|--------|------------|---------|
| 1 | `ss.listener` | Audio (vocal mic in) | Records, detects onsets, extracts chroma, builds dataset |
| 2 | `ss.autonomy` | Same audio track | Reads amplitude, computes autonomy level |
| 3 | `ss.memory` | Any track (no audio needed) | Manages segment layers (origin/recent/immediate) |
| 4 | `ss.recall` | Audio (output to speakers) | MIDI chord → chroma query → 8-voice stereo playback |

### 3. Routing

- **Mic** → Audio track with ss.listener + ss.autonomy
- **MIDI keyboard** → Track with ss.recall (set MIDI input)
- **ss.recall output** → Main out (or a separate return channel)

### 4. Inter-device Communication

The devices talk via Max `send`/`receive`:
- `ss_segment` — listener → recall, memory (new segment info)
- `ss_autonomy` — autonomy → recall, memory (autonomy level float)
- `ss_act` — autonomy → recall, memory (act number 1-4)

All devices also send OSC to `127.0.0.1:9000` for TouchDesigner and event logging.

## Quick Test (Audio Only)

1. Load ss.listener on your vocal mic track
2. Load ss.autonomy on the same track (after ss.listener in the chain)
3. Load ss.recall on a second audio track, set MIDI input to your keyboard
4. Hit the REC toggle in ss.listener — sing a few phrases
5. Play chords on the MIDI keyboard — ss.recall queries the growing corpus and plays back harmonically matched segments
6. Click `strategy r` / `strategy a` / `strategy h` in ss.recall to switch retrieval modes
7. Click `act 1` through `act 4` in ss.autonomy to test the four-act progression

## Event Logging

Run the OSC logger alongside Ableton to capture all events to CSV:

```bash
pip install python-osc
python tools/osc_logger.py
```

This creates timestamped CSV files in `logs/` — one per event type. Essential for ablation experiments (R/A/H strategy comparison) and practice-based research.

Note: the logger and TouchDesigner both receive on port 9000. If you need both simultaneously, run the logger on a different port (`--port 9001`) and add a second `udpsend` in the Max patches.

## Signal Flow

```
Mic → [ss.listener] → record + onset detect + chroma analysis → dataset
                            ↓ (segment info via send)
MIDI keyboard → [ss.recall] → chroma query → kdtree → poly~ 8 voices → stereo out
                     ↑ (autonomy + act via receive)
Mic amplitude → [ss.autonomy] → autonomy level → send ss_autonomy / send ss_act
                     ↑ (act 1-4 buttons)
segments + act + autonomy → [ss.memory] → layer classification + eviction
                                   ↓ (OSC port 9000)
                            TouchDesigner (visuals) / osc_logger.py
```

## File Structure

```
SS/
├── m4l/
│   ├── ss.listener.maxpat      Max patch: recording + analysis
│   ├── ss.recall.maxpat        Max patch: harmony-aware retrieval + 8-voice playback
│   ├── ss.autonomy.maxpat      Max patch: four-act state machine
│   ├── ss.memory.maxpat        Max patch: three-layer buffer management
│   ├── ss_voice.maxpat         Max patch: poly~ voice subpatcher (used by ss.recall)
│   ├── ss_listener_logic.js    JS: onset tracking, chroma computation, dataset
│   ├── ss_recall_logic.js      JS: MIDI chord → chroma query, R/A/H strategies, availability
│   ├── ss_autonomy_logic.js    JS: act envelope + density/silence/dynamics offsets
│   └── ss_memory_logic.js      JS: origin/recent/immediate classification
├── td/
│   └── osc_receiver.py         TD Python script: OSC In setup template
├── tools/
│   └── osc_logger.py           Standalone OSC → CSV logger
├── logs/                       Rehearsal/performance event logs (CSV)
├── data/                       Test audio data
├── CONVENTIONS.md                   Project conventions
└── README.md
```

## OSC Protocol (port 9000)

### Live events

| Address | Args | Source |
|---------|------|--------|
| `/ss/recall` | seg_id timestamp_ms autonomy pan | ss.recall |
| `/ss/autonomy` | float (0-1, every 100ms) | ss.autonomy |
| `/ss/act` | int name | ss.autonomy |
| `/ss/onset` | seg_id count timestamp_ms | ss.listener |
| `/ss/recording` | 0/1 | ss.listener |
| `/ss/memory/layers` | origin recent immediate | ss.memory |
| `/ss/memory/total` | count | ss.memory |
| `/ss/memory/available` | count | ss.memory |

### Event log (for recording/ablation)

| Address | Args |
|---------|------|
| `/ss/log/recall` | seg_id strategy voice autonomy pan dur_ms |
| `/ss/log/act` | prev_act new_act name autonomy |
| `/ss/log/autonomy` | autonomy act vocal_density silence_ms dynamics |
| `/ss/log/onset` | seg_id start_samp length_samp timestamp_ms count |
| `/ss/log/analysis` | seg_id chroma_frames chroma_bins |
| `/ss/log/memory` | elapsed_ms act autonomy origin recent immediate available |

## Recall Strategies (R/A/H)

- **R (Random)** — control condition: picks a random available segment
- **A (Age+Energy)** — prefers recent available segments (last 60% of pool)
- **H (Harmony)** — core innovation: MIDI chord → 12-dim chroma vector → kdtree nearest-neighbor query, filtered by segment availability

## Segment Availability

Both ss.memory and ss.recall track segment availability using the same rules:

| Layer | Age | Available when |
|-------|-----|---------------|
| Origin | recorded in first 30s | act >= 2 |
| Immediate | < 5s ago | act <= 2 |
| Recent | 5-60s ago | always |
| Old | > 60s ago | autonomy > 0.4 |
