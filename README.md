# Second Self: Learning to Leave

A live performance for a singer and a "ghost" assembled, during the song, from their own recorded voice. Sound only: the ghost has a place in the room and a voice that is gradually abstracted, but no image.

Three Max for Live devices, no neural inference, no discrete GPU (M2 MacBook Air).

Video: [Second Self, an introduction](https://youtu.be/G2TyYyDR-Zc) (3 min: the idea, the setup in Live, and the four acts).

## What the ghost does

The song is a four-bar chord loop under four verses (A, A, AB, AB) with rests between them. Every voice of the ghost is at her pitch; what changes from act to act is how far it stands from her.

| Act | What is heard |
|-----|---------------|
| I | Nothing. The system records and remembers. |
| II | A shadow: what she is singing now, about 40 ms behind her and right beside her. Across the room, the same line from the previous verse, with its consonants thinned. In the rest, her last line returns at its place in the loop. |
| III | A canon: the line one loop away from her. Under it an inner voice made of single notes she has held, each placed under a chord that contains it. |
| IV | A lead: the line half a verse ahead of her, from the earliest takes, partly replaced by tones that follow her recorded pitch. The inner voice continues. Each pass of the loop keeps less of every phrase. |
| after the last verse | Eight bars on its own, then one long note of hers that fades. The piece ends itself. |

A returning phrase comes back only over the chord it was sung on and at the same offset into it. Intervals under her voice (a fixed third or fourth, one that follows her notes, a lower part under the canon) were tried across the takes of 2026-11-29 and 30 and set aside by ear; they remain behind `set_shadow_unison 0`, `set_follow`, `set_canon_part 1` and `set_ending_parts 1`.

## Prerequisites

- Ableton Live 12 (with Max for Live / Max 8.6+)
- [FluCoMa toolkit](https://www.flucoma.org/download/) v1.0.9+ for Max (BSD-3, free)
- Audio interface + mic
- A MIDI clip with the song's chords on ss.recall's track (optional; a keyboard works too)
- Python 3 + `python-osc` (event logging: `pip install python-osc`)
- Node.js 18+ (only for running the offline tests)

### FluCoMa

1. Download the FluCoMa Max package from https://www.flucoma.org/download/
2. Unzip into `~/Documents/Max 9/Packages/` (`Max 8` for Live 12.0)
3. Restart Max/Ableton — verify by creating a `fluid.onsetslice~` object in a blank patcher

## Devices

| Device | M4L type | Track | Purpose |
|--------|----------|-------|---------|
| `ss.listener` | Audio Effect | vocal audio track | records into `ss_corpus`, detects onsets, extracts chroma + timbral descriptors, builds the kdtree |
| `ss.autonomy` | Audio Effect | same vocal track, after ss.listener | amplitude → autonomy level; four-act state machine with semi-autonomous transitions |
| `ss.recall` | **Instrument** | MIDI track (chord clip) | answers the end of each sung phrase: harmony in force → TIV query → kdtree → timbral re-rank → 8-voice stereo playback; owns the memory-layer model |

`ss_voice.maxpat` (the `poly~` voice), `ss_sieve.maxpat` and `ss_reverb.maxpat` are abstractions used by ss.recall, not devices. Naming: `ss.<name>.maxpat` = device, `ss_<name>.maxpat` = abstraction, `ss_<name>_logic.js` = the device's logic.

### Loading into Live

Live only loads `.amxd`, not `.maxpat`. Build the devices and drag them in:

```bash
python3 tools/make_amxd.py
```

This writes `m4l/ss.<name>.amxd` next to the patches, where the `js`, `poly~` and `pfft~` objects find their files. Drag them in once: `ss.listener` and `ss.autonomy` on the vocal track in that order, `ss.recall` on a MIDI track. A Live Set stores a path to each `.amxd`, not the device itself, so after a rebuild **reopen the Set** and it loads the new devices; there is no need to drag them in again. Never use *Collect All and Save* on the show Set: it copies the devices into the project folder and later rebuilds no longer reach it.

### Routing

- Mic → vocal audio track (**Monitor: In**, or the devices hear nothing) → `ss.listener` → `ss.autonomy` → main out (both pass audio through)
- Backing loop on its own audio track
- Chord clip → MIDI track → `ss.recall` → main out (the ghost). The clip is silent: its notes only tell the ghost which chord is sounding. Use plain triads even if the backing plays extended chords — a 9th or 13th chord covers most of the scale and leaves the ghost nothing to tell apart or take away.
- The sample rate is read automatically when a device loads (any rate works). If you change Live's sample rate afterwards, reload the devices.
- Wear headphones or in-ears. With speakers the ghost is recorded back into the memory, and the act 2 shadow can feed back: run the leak test below.
- **Start Live's transport** at the song's tempo: recalls are released on the next beat (`metro 4n @quantize 4n`). If the transport is stopped, each recall plays after a 1.5 s fallback instead. The `sync` toggle on the device (or `set_beat_sync 0`) disables quantization; `set_beat_timeout <ms>` changes the fallback.

### Inter-device communication

Plain Max `send`/`receive`, no OSC:

| Name | Direction | Messages |
|------|-----------|----------|
| `ss_segment` | listener → recall, autonomy | `segment <id> <start> <len> <ts_ms>`, `onset_notify <count>`, `seg_chroma <id> <c0..c11>`, `seg_desc <id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>`, `seg_ready <id> <p_ok> <phrase>`, `phrase_begin <start>`, `phrase_stop`, `in_level <rms>`, `her_note <midi>`, `clear` |
| `ss_autonomy` | autonomy → recall | float 0–1 every 100 ms (also recall's clock) |
| `ss_act` | autonomy → recall | int 1–4 |
| `ss_form` | recall → listener | `rest 1` / `rest 0`: what begins in the intro, a rest or after the last verse is not remembered |

`ss_segment` is a shared bus: every device that receives it needs a handler (or a no-op) for each message, otherwise Max logs "no function" errors.

All devices also send OSC to `127.0.0.1:9000` for event logging only.

## On stage

The status line on `ss.recall` (second row) names the first thing that is missing; fix it and it moves on to the next.

| Status line | What to do |
|---|---|
| `no input: load ss.listener on the vocal track` | `ss.listener` is missing, or the audio engine is off |
| `silent input: vocal track Monitor In?` | set the vocal track's Monitor to **In**, check the mic input |
| `no clock: load ss.autonomy after ss.listener` | `ss.autonomy` is missing from the vocal track |
| `waiting for the audio engine` | the pitch shifter has not reported yet; turn the audio engine on |
| `ready: press play` | everything is in place |
| `no chords: start the chord clip on this track` | the transport runs but the chord clip on the `ss.recall` track does not |
| `running: act N` | a take is running |
| `GHOST MUTED` | the `mute` switch is on |

**Once, at soundcheck** (only with speakers): turn REC on, sing one line, stop and stay silent, press MEASURE. The LEAK TEST display shows the result: `shadow on`, `at n%` (turned down) or `OFF`. The measurement holds for every take until the Set is reopened.

**Each take:** start Live from bar 1: the ghost counts the loops and verses from Live's song position. With AUTO on, Live's play starts the take (REC follows the transport) and resets the acts, the memory and the guards; stop ends it, and the ghost fades within 2.5 beats. `ss.autonomy` shows the act.

**If something goes wrong:** `mute` fades the ghost at once and keeps it silent until it is switched off. It is a Live parameter: map a foot switch to it (CMD-M). It is saved with the Set, so check that the status line does not say `GHOST MUTED` before the show.

**After a change to the patches or the logic:** `python3 tools/make_amxd.py`, then reopen the Set. A change to a `_logic.js` file alone reloads by itself (`@autowatch 1`).

**Logging** (optional): `python3 tools/osc_logger.py` in a terminal before the take.

## Quick test (audio only)

1. Load the three devices as above.
2. Hit **REC** in ss.listener — sing a few phrases.
3. Stop at the end of a phrase — from act 2 on, ss.recall answers with an earlier phrase. With a chord clip looping on its track the phrase returns over the chord it was sung on, at the same offset into it; without one it is chosen by the harmony of what you just sang. `set_trigger chord` makes it answer MIDI chords instead.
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
             │         pieces far below her loudest singing, and anything begun in a rest, are dropped
             ▼ send ss_segment
      [ss.autonomy]    peakamp~ → density · average~ rms → dynamics · onset_notify → onset_count
             │         autonomy = clamp(act baseline + density/silence/dynamics offsets)
             │         acts 1→2→3→4 advance on performance metrics (8 s cooldown, forward-only)
             ▼ send ss_autonomy / ss_act
MIDI ──► [ss.recall]   chord → chroma → TIV → kdtree k=5 → conflict penalty + timbral re-rank
                       → queue until Live's next beat (1.5 s fallback) → poly~ 8 voices ──► out
                       memory layers: immediate / origin / recent / old, gated by act + autonomy
                       acts 3–4: when she stops playing, the ghost continues her chord progression
                       with a chord clip: a phrase returns over the chord it was sung on, at the same offset
                       voice: thinned a little more each act (consonants, then off-chord partials, then tones)
                       a phrase in place cannot clash with the chord; each voice stands where its role puts it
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
| `/ss/log/recall` | seg_id strategy voice autonomy pan dur_ms tension source (phrase/chord/proactive/assoc/layer/fallback) |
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

Classification order matters: a segment from the first 30 s is *immediate* while fresh and only becomes *origin* afterwards. No eviction — `record~` is non-looping, so after eight minutes recording stops and no segment ever points at overwritten audio.

## Act transitions

Forward-only, 8 s cooldown, toggle with `set_auto_act 0/1`, retune with `set_threshold <to_2|to_3|to_4> <param> <value>`:

| Transition | Condition |
|------------|-----------|
| 1→2 | ≥ 6 onsets and ≥ 44 s |
| 2→3 | density > 0.45 and dynamics > 0.55 and ≥ 89 s |
| 3→4 | (silence ratio > 0.35 or density < 0.2) and ≥ 162 s |

`dynamics` is RMS divided by a slowly decaying running peak, so thresholds are relative to the loudest moment of this performance, not to mic gain.
