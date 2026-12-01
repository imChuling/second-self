# Second Self — Engineering Changelog

Critical fixes and breakthrough improvements to the SS engine.
Each entry records **what changed**, **why**, and **where** it came from.

---

## 2026-11-30 — Nine Takes in Live: Everything at Her Pitch, Set Apart by Distance

**Source**: nine takes in Live over 2026-11-29 and 30 (the logs hold nine runs that reach act 4), with the performer listening; each change answers something she heard.

- **No voice is moved in pitch any more.** A part under her was tried three ways (a fixed third or fourth, a chord tone that follows her notes, a lower part under the canon) and sounded strange each time; parallel thirds pulled her off pitch. The shadow of act 2 is her own voice 40 ms behind her and beside her; the earlier take answers from the far side of the room. The older versions stay behind `set_shadow_unison 0`, `set_follow`, `set_canon_part 1`, `set_ending_parts 1`.
- **Formant-kept shifting, kept for those switches.** A returning phrase is copied into the voice's own buffer and moved by `groove~` with the formants put back; `groove~` must never read a buffer that `record~` is writing (it stalls Max's main thread), so the shadow keeps `pitchshift~`.
- **The ending is shorter and ends on one note.** Eight bars on its own at her pitch, pure tones at most half, then one held note of hers on bar 72; nothing sounds in bar 73. Moved pure tones in three parts had sounded atonal.
- **Rests answer forwards**, at pitch and unsieved, instead of reversed, shifted and sieved.
- **What is remembered.** A piece counts only if it is within 26 dB of her loudest segment (26 to 42 dB only next to her voice), and nothing begun in the intro, a rest or after the last verse is recorded (`ss_form`).
- **Softer edges.** Attack 80 ms, release 400 ms, no return under 1.2 s; act 4 keeps at least 1.2 s of a phrase.
- **Acts 3 and 4 fuller.** The inner voice runs in both (purity 0.3, notes of at least 1 s); the sieve stops at 0.55; more reverb, width and movement; a tone EQ before the limiter.
- **Loops counted from Live's song position.** A take that started mid-song heard G first and counted its loops from there, so the ending ran a bar over. `ss.recall` now reads the bar and beat from Live's transport at every beat (`songpos`) and counts loops from it; chord counting is the fallback. The song must start at bar 1.
- **What this did to the concept.** The line of the piece is now distance (beside her, across the room, one loop away, ahead of her, alone); the loss of form per act is still there but gentler.

## 2026-11-17 — She Only Sings: Voice-Triggered Recall; Subtractive Harmonization; First Run in Live

**Source**: first runs inside Live 12.4 with the performer's own voice (73 segments, all four acts), and offline renders in standalone Max.

- **The ghost answers her voice, not a keyboard.** The song is a pre-recorded loop and she only sings. `ss.listener` marks the segment that ends a sung phrase (`seg_ready <id> <p_ok> <phrase>`, 400ms gate); how readily the ghost answers depends on the act. The harmony in force is a silent MIDI clip looping with the backing, or, without one, the pitch classes of the phrase she just sang. `set_trigger <voice|chord|both>`, default `voice`.
- **Subtractive harmonization.** A recalled phrase that does not fit the harmony in force is not transposed: what lies off the chord is removed by the chroma sieve, the more the less it fits (`fx_params(a, depth, conflict)`, `set_subtract`). Act 1 is untouched; the act 3 mapping stays the floor. On the same recalls and chords the off-chord share of the ghost's energy fell from 76% to 40% at equal level (one test sample).
- **Feed the harmony clip triads.** With the extended chords of the backing (9ths, 13ths) a chord covers most of the scale: neighbouring chords are about half as far apart in TIV space and the sieve takes nothing from a diatonic phrase.
- **Cleaner memory and endings**: the memory is high-passed at 85Hz (36dB/oct) before `record~`; phrase releases are 180ms; the reverb send is lower; the unpitched breath path of act 4 is off.
- **`tools/make_amxd.py`** builds the `.amxd` devices from the `.maxpat` files; run it after any device patch change.
- **Found in Live**: the vocal track's Monitor must be In, or the devices hear nothing.

- **Panels redrawn for the stage.** Each device shows its state at a glance: an input meter and a red REC on `ss.listener`; the act as four lit tabs and an autonomy bar on `ss.autonomy`; on `ss.recall` a show group (status, act, eight voice lights, output meter, a large mute) above a small research group. Display objects only; behaviour unchanged (checked with `tools/patch_equal.py`).
- **The links between patches are written on the patches.** One place line under every header, an arrow label naming the other end at every send, receive, shared buffer, tree and hosted abstraction, and at every inlet and outlet of a subpatcher. Comments only; a test fails on an unlabelled `ss_*` link.
- **Panels and patching views, second pass.** RECORD reads as a record button, the leak test is a MEASURE button, one row height on `ss.recall`, the OUT meter as tall as the voice lights. In the patching views every stage sits on a labelled band, boxes are on an 8 px grid, and `ss_reverb` is one spine with its line constants in a column. Display and position only (`tools/patch_equal.py`); saved from Max 9.0.9.
- **The show runs from the device panels.** A status line on `ss.recall` names the first thing missing before a take (listener, input, clock, audio engine, transport, chord clip) and then shows the act; a `mute` switch for a foot pedal fades the ghost and holds it; `ss.autonomy` shows the act. A rebuilt device is loaded by reopening the Set, not by dragging it in again.
- **Guards against its own sound.** With loudspeakers the shadow can re-record and re-sing itself. A soundcheck measurement (`leak_test`) finds the loop gain and turns the shadow down or off; a phrase held open for 8s releases it; input far above her act 1 level while the ghost sounds fades everything. `ss.listener` reports the input level on the bus (`in_level`). The device has a `leak_test` button and shows the result.
- **Two faults found by rendering the chain in Max.** The harmony switch flipped to off on load (a bang from `live.thisdevice` into a `live.text` in toggle mode toggles it; the cord is removed). A phrase sung at an interval began with a tick: the shifted path reopened in 5ms while the gain attack had already passed during the shifter's 85ms delay (now 30ms). Otherwise 64 rendered recalls across the four acts: no sample above 0.98, no NaN, phrase edges smooth, the two-breakpoint gains arrive intact, the reverb decays to -60 dB within 2.4s.
- **Movement and chance.** Two things the arc lacked when read against the usual dimensions of electroacoustic form: every return stood still, and every choice was the best one. A return now moves over its length — the reversed line approaches, the canon of act 3 crosses, the lead of act 4 recedes (`set_motion`) — and choices by score take a near-equal second best one time in ten beside her, three in ten far from her (`set_chance`). No patch change. **Time.** In act 4 the lead keeps less of each phrase on every pass of the loop, down to a single note, and fades over a margin of what was cut instead of being cut at the edge (`set_shorten`). Not built: time-stretching (it needs a phase vocoder on the voice, and spectral freeze was already removed for the noise it added).
- **The words that left come back alone.** In the rests of acts 2 and 3 the ghost returns only the percussive part of the strophe just sung — consonants and breaths at their places, no voice (`src 1`, `set_words`). The ending's last line returns to unison, where takes of the same note beat against each other as pure tones.
- **Two sources of ticks at the start of a phrase.** The gains opened before the jump had landed (now sent after it), and the mirror double began with the tail of the previous phrase (its delay line is now cleared at each onset). Found by driving one voice in Max; reversed playback, the shadow's read behind the recording and the slow attack measured clean.
- **The inner voice.** In act 3 each chord takes one of her held notes that is a tone of it, chosen by voice leading: a line she never sang, made of notes she did, and the same note returns under different chords with a different function (`set_inner`). The second canon line (`set_wall`) is off by default beside it.
- **Five dimensions.** The arc is now laid out in timbre, density, space, spectrum and material. Two gaps were filled: act 3 was thinner than act 2 — it is now two lines at once (`set_wall`); and the material only ever repeated — in the rests of acts 2 and 3 the last line now returns reversed in its own window (`set_reverse`).
- **Bound to the music.** When the chord clip or the transport stops, the ghost is faded and nothing new starts; the older free paths no longer take over after the song. **Space.** Each returning self is placed by its distance from her in the form: pan, depth (gain, room, `far`) and width (`spatial_place()`, `set_space`).
- **The shadow.** In act 2 one voice sings what she is singing now, read from the memory just behind the recording, a third or a fourth below her; the earlier take takes another interval. Her request: the harmony should start close against her voice and be richer. `set_shadow`. The harmony part is louder (× 1.6); the words layer is off by default — she heard it as noise.
- **Clicks at the joints of a returning phrase.** Heard in Live as hard, badly cut edges. The transient split ran on each segment alone, so every segment began and ended with an edge the split read as a transient; a phrase returning across several segments carried one at each joint. The split now runs on the segment with 85ms of context on either side and writes only the segment (`run_split()` in `ss_listener_logic.js`).
- **The ghost sings a part of its own.** After the first run in Live it was too faint and only repeated her. Returns are louder (thin 0.5, `set_ghost_gain`), and a returning phrase can be moved to the interval that best fits the chord in force: below her in act 2, above in act 3, three parts after the last strophe (`harmony_shift`, `harm` to the voices, `set_harmony`). The sieve then works on what still does not fit.
- **Autonomy is a distance in the song's form.** The melody is strophic (A | A | A B | A B), so every phrase is tagged with the unit of the melody it belongs to, and the act sets how far from her the ghost sings: act 2 the same line in unison with her earlier take, act 3 one loop away (a canon with herself; the old line under a new one), act 4 half a strophe away, and after the last strophe it sings the strophe through alone from the earliest takes. Phrases recorded outside a strophe never return. A phrase returns whole (the segments that follow without a gap, on one voice), not as the first fragment the onset detector cut. After the last strophe the ghost sings it through once and falls silent. `set_form`, `set_align_shift`, `/ss/log/form`; `tools/patch_layout.py` checks patch layout.
- **The ghost keeps to the loop.** With the chord clip running, a phrase returns only over the chord it was sung on and at the same offset into it (`aligned_tick`); before, a recall started on the next beat whatever the chord, and several were stacked, which read as arbitrary and too solid. Act 1 is silent (it only listens); while she sings there is one quiet phrase at a time; the layered, fuller sound is kept for the end, when she has stopped in act 4. Which of her returns runs backwards through the piece: act 2 the newest phrase at that place, act 3 the one least like what she is singing, act 4 the oldest. The chroma sieve is gentler (wider bands, fades out above 1.5kHz, deepest 0.8) — on its own it whistled.
- **Act timing follows the song's form** (65 BPM; 4 bars in, sung sections of 8, 8, 16 and 16 bars, 4 bars of rest between): an act can begin no earlier than the end of a section — 44s, 89s, 162s.

Not yet done: a run of the new act timing in Live; act 4 as one clean line; a run with the finished song.

---

## 2026-11-17 — Voice Arc Rebuilt Around "Leaving the Form"; the Ghost Continues the Progression

**Source**: full-chain runs in standalone Max 9.0.9 with the real device files, driven through the logic files, including a 4.6-minute run through all four acts.

- **One thing leaves per act.** I mirror (a faint double); II the words (`erode`); III the body — a **chroma sieve** (`ss_sieve`, `pfft~` 4096) passes only the spectrum on the pitch classes of the chord being played, so the chord decides how the ghost sounds as well as which phrase returns; IV the voice itself — a pure-tone double driven by the recalled recording's pitch and loudness. Grain scatter and reverb remain as support.
- **Removed**: octave shadow, spectral dissolve, freeze, comb and `reson~` resonators (see the conventions for why).
- **The ghost on its own**: continues the last eight chords she played at her own pace instead of jumping to the farthest harmony (now a 15% exception); proactive recalls are irregularly spaced and more frequent the longer she is silent; one stable position that moves to a side with autonomy.
- **Ablation mode**: `ablation <r|a|h|off>` and `/ss/log/config`.
- **Bugs found on the way**:
  - `mute 0 1` on `poly~` locked every voice muted — the previous device would never have sounded in Live. Voices are now muted one by one.
  - A recall could play a segment whose percussive split was not finished, subtracting an older take's transients. The listener now sends `seg_ready`; recall waits for it.
  - `fluid.bufhpss~` blocked Max for ~60ms per 4s segment; it now runs non-blocking inside the analysis queue.
  - `[*]` without an argument is integer math; `fluid.loudness~` gives −inf on silence; stolen voices clicked (now faded for 5ms first).
- **Output limiter** (`[p master]`), 8-minute buffer, REC as a `live.toggle`.
- **Measured**: depth 0 is sample-identical to plain playback; 8 voices at full processing about 36% CPU, a typical act 3 about 30%; no drift and no single-sample discontinuities over the long run. Act 3 keeps a 0.91 envelope correlation with the dry voice.
- **Weakest point**: act 4 is not yet one clean line (a single clear pitch in 28–38% of sung frames), and all tests used one 16-second sample, so recalls repeat audibly. It needs a real song and the performer's own voice.

Not yet done: a run inside Live.

## 2026-11-17 — Scope Decisions: Sound Only; "Leaving the Form" as the Timbral Arc

**Source**: review of the whole project against the brief, after the engine first ran end to end in Max.

- **Visual layer dropped.** The 2026-10-25 checkpoint passed with its precondition (engine running + one rehearsal recording) unmet and `ss.visual` not started. The piece is a sound-only double: it has a place in the room and a voice, not a body. Brief, paper skeleton, research notes, README and conventions revised; the "audiovisual double" element of the novelty claim has to be re-checked as "vocal double" before it is asserted again.
- **Boundary for sound design restated.** "It only selects, it never makes" became: everything that sounds is driven by the voice recorded that night or by the chords being played. Resynthesis is allowed as long as the result is still recognizably the same voice (离形得似). The arc removes one layer of form per act: words, then the body of the voice, then the voice itself.
- **Recall behaviour.** Act 1 is a mirror strategy, not random; random is the ablation control only. The ghost continues the chord progression that was played instead of jumping to the harmonically farthest phrase by default; proactive recalls are no longer evenly spaced; the ghost holds a stable position that moves to one side with autonomy.
- **Citations checked.** Xiao Ying's "以化为本、以游为道" is his own wording (abstract of 《庄子美学辨正》, 《文学评论》 2023 no. 5). The sentence attributed to Yang Lihua is Wang Yubin's paraphrase of him (《中国社会科学报》, 2024-07-10) and must be cited as such.

## 2026-11-17 — Audit: The Four-Act Arc Was Not Anchored to the Performance

**Source**: line-by-line read of the three logic files against the brief.

- **Act clocks ran from device load.** Time thresholds and the silence ratio counted the minutes between loading the Live Set and singing, so the acts could race through; and since acts only move forward, a second take stayed in act 4. `ss.listener` `start` now sends `clear`; `ss.autonomy` resets every clock and counter and returns to act 1.
- **"Density" was an averaged peak amplitude**, so every density threshold scaled with mic gain: a normally loud voice could not reach act 3. It is now the share of the last 2s with voice.
- **Phrases longer than 4s were truncated**, dropping everything sung after the first 4s of a held note or legato line. They are now cut into consecutive segments, silent pieces skipped; analysis is queued one segment at a time.
- **Act 1 was running the harmony strategy**: the act-to-strategy mapping was only applied when the act changed, never at load.
- **A manually chosen strategy was overwritten at the next act change**, which made a fixed-condition ablation run impossible. `strategy <x>` now pins; `strategy auto` releases.
- **Conflict penalty scaled with how loud a phrase was sung** (raw chroma magnitudes). The candidate chroma is normalized; the penalty is 0..1.
- **Layering.** One phrase per chord could not build the wall act 3 calls for; a harmony query now brings back up to three compatible phrases from autonomy 0.4.
- **Logs.** Random fallbacks of the harmony query and extra layers are labelled; source and strategy are fixed when a recall is queued. `tools/osc_logger.py` now records every `/ss/log/*` address.
- **Tests.** `test/patches.test.js` checks the patches themselves offline.

## 2026-11-11 to 2026-11-16 — First Real Runs in Max; Voice Processing

**Source**: loading the actual device files in Max 9 and driving them with a recorded voice.

- **The ghost was silent**: `line 5` in `ss_voice` output integers, truncating every gain below 1 to 0. Now `line 0. 5`, later replaced by signal-rate ramps.
- **At most one slice per song**: `fluid.onsetslice~ @minslicelength` is in hops, not samples.
- **`knearest` prefix ranked as a segment id**: `route knearest` added after `fluid.kdtree~`.
- **Sample rate never set**: `adstatus sr` sends the number from its right outlet.
- **Right channel dropped**: `plugin~`/`plugout~` take no channel argument in Max for Live.
- **Last phrase lost on stop**; **second take reused segment ids**. Both fixed in `ss.listener`.
- **Voice processing** added as visible MSP patching, driven by autonomy and bypassed sample-exactly at depth 0: grain cloud, octave shadow, erosion of the percussive part (per-segment HPSS), shared feedback-delay-network reverb, shared spectral dissolve.

Not yet done: a run inside Live, and a run with the performer's own voice.

---

## 2026-10-14 — Full-Implementation Audit: Three Patch-Level Show-Stoppers

**Source**: Line-by-line review of every patch connection, the voice abstraction and the logger, checked against the Max 8 reference, the Max js reference and the FluCoMa help patch. The offline tests could not have caught any of these — they are wiring and runtime-environment errors.

### 1. Recording never started
- **File**: `m4l/ss.listener.maxpat` — REC toggle went to `record~` inlet 1.
- **Fact** (Max reference): an int 1/0 starts/stops `record~` from the **left** inlet; the two rightmost inlets set the record start and end points in ms. Inlet 1 of a mono `record~` is the start point. Toggling REC set the start point to 1 ms and never recorded anything.
- **Fix**: toggle → inlet 0.

### 2. Onsets never fired
- **File**: `m4l/ss.listener.maxpat` — `fluid.onsetslice~` outlet 1 → `snapshot~`.
- **Fact** (FluCoMa help patch): `fluid.onsetslice~` has outlets `[signal, ""]`; outlet 0 is the impulse signal, outlet 1 only answers attribute queries (`getattr latency`). `snapshot~ 0` outputs only when banged, so no onset could ever reach `onset()`.
- **Fix**: outlet 0 → `edge~` → `snapshot~` (bang on the rising edge of the impulse samples the `record~` sync position).

### 3. `loadbang()` threw in both devices
- **Files**: `m4l/ss_listener_logic.js`, `m4l/ss_recall_logic.js`, both device patches, `test/max_stub.js`.
- **Fact** (Max js reference): there is no `samplerate` global. `sr = samplerate || 44100` is a ReferenceError, so `loadbang()` aborted before `recalc()` (listener: `buf_samps = MIN_SEG_SAMPS = 0`) and before `init_voices()` (recall: every playback on voice 1). The test stub defined `samplerate`, which is exactly why the tests passed — the stub was more generous than Max.
- **Fix**: `[live.thisdevice] → [adstatus sr] → [prepend set_samplerate] → js` in listener and recall; `loadbang()` no longer references the global; the stub no longer defines it, so this class of error now fails the suite.

### Also fixed
- **Voice tail at full gain** (`ss_recall_logic.js` `make_releaser`): after a segment ended, `line~` held the end position and `play~` sat on the last sample at full gain until the voice was reused. The releaser now fires 30 ms before the end, sends `gainL 0 / gainR 0` (20 ms ramp in `ss_voice`) and frees the voice.
- **Note-off cancelled the chord query** (`note()`): the 60 ms collection timer was cancelled on every note message, so a staccato chord released inside the window was never queried. Note-off now only updates `NOTE_HOLD`.
- **Unavailable fallback** (`recall_result()`): if no kdtree hit was available it played `args[0]` anyway, violating the act gating. It now falls back to a random *available* segment, or stays silent.
- **`fluid.bufchroma~ @blocking 1`**: makes `analysis_done` synchronous with the onset that triggered it, so `current_id` cannot be overwritten by a second onset before the first analysis returns.
- **Logger** (`tools/osc_logger.py`): `/ss/log/descriptors` was never captured; `/ss/log/recall` header lacked `tension`; now also records `source` (chord/proactive/assoc), `/ss/recall/quantize` and `/ss/recall/assoc`. Previously the ablation CSV could not tell a chord-triggered recall from a proactive one.
- 4 new tests (note-off, availability fallback ×2, release fade + source).

### Verified correct (no change)
- `ss_voice.maxpat`: `route jump ramp gainL gainR` → `line~` → `play~ ss_corpus`; `target n` is consumed by `poly~` and subsequent messages reach `in 1` of voice n; `out~ 1/2` summed by `poly~`.
- Recall patch: `midiparse` outlet 0 → `prepend note`; kdtree query/result loop; `ss_segment`/`ss_autonomy`/`ss_act` receives; beat metro; sync toggle.
- Autonomy patch: density, dynamics and onset_notify paths.
- Listener: `startframe`/`numframes`/`bang` → `bufchroma~` → done bang → `analysis_done`; `addpoint` → `dataset~`; `rebuild` → `fit` → `kdtree~`.
- Live 12 Suite on this machine bundles Max 8.6.0: no `v8`, so `chroma_to_tiv` stays duplicated.

---

## 2026-10-14 — Beat-Synchronized Playback

**Source**: The paper abstract and project brief claimed "beat-synchronized" recall; the code triggered playback immediately. Implemented rather than retracted.

- **Files**: `m4l/ss_recall_logic.js` (`trigger_playback()` → queue, `beat()`, `flush_pending()`, `play_now()`, `set_beat_sync()`, `set_beat_timeout()`), `m4l/ss.recall.maxpat` (obj-40..46), `test/recall.test.js` (+5 tests).
- **What**: `trigger_playback()` now enqueues; a `beat` message from `metro 4n @active 1 @quantize 4n` (Live's transport) flushes the queue in order. A `Task` set when the first item is queued releases it after `BEAT_TIMEOUT_MS` (1500) if no beat arrives; a beat cancels the task. `set_beat_sync 0` flushes and plays immediately from then on (UI toggle on the device, default on). Each play emits `/ss/recall/quantize <waited_ms>`.
- **Why the fallback**: a note-value `metro` only fires while Live's transport runs. Without the timeout, forgetting to press play would silence the ghost for the whole piece. The 1.5 s ceiling also bounds latency below ~40 bpm.
- **Resolution**: `waited_ms` uses `elapsed_ms` (100 ms autonomy ticks), enough for the paper's latency distribution; a finer clock would need `Date` in Max js and a stub for it.
- **Quantization grid**: quarter notes, hard-coded in the metro. Change `4n` → `8n` in the patch for eighths; not exposed as a message because it has not been needed yet.
- **Tests**: queue holds until `beat()`, wait is reported, multiple recalls flush in order to distinct voices, timeout releases at exactly 1500 ms and a later beat does not replay, a beat cancels the timeout, `set_beat_sync 0` flushes, `clear()` drops the queue and the timer.

---

## 2026-10-14 — Refactor: Three Devices, Offline Test Suite, ss.recall as Instrument

**Source**: Structural audit after the wiring fixes. Goal: remove duplicated state, make 1400 LOC of never-run logic verifiable without Ableton, and fix a device-type error that would have blocked the first rehearsal.

### ss.memory merged into ss.recall (4 devices → 3)
- **Files**: `m4l/ss_recall_logic.js` (`classify()`, `layer_available()`, `report_layers()`); `m4l/ss.memory.maxpat` and `m4l/ss_memory_logic.js` deleted.
- **Why**: memory and recall each kept their own copy of the layer constants, the availability rules and a clock (500 ms vs 100 ms). Memory's eviction only shrank its own counts — recall never evicted — so it changed nothing audible. Its one real output, the `/ss/memory/*` layer report, now comes from recall every 5 autonomy ticks (500 ms) using the same classification that gates playback, so what is reported is exactly what is available.
- **Eviction dropped entirely**: `record~ ss_corpus` has no `@loop`, so recording stops at `BUFFER_MS` and no segment ever points at overwritten audio. The "buffer wraparound" note in the 2026-10-03 hygiene entry was wrong about the mechanism; the conclusion (no fix needed for a 3–5 min piece) stands.
- **Paper impact**: none. The three-layer memory is still a named component — it is a module inside recall rather than a separate device.

### ss.recall is a Max Instrument, not an Audio Effect
- **File**: `m4l/ss.recall.maxpat` — removed `plugin~ 1`, the two `+~` dry mixes and their comments; `poly~` L/R go straight to `plugout~ 2`.
- **Why**: the patch took MIDI via `midiin` but was wired as an audio effect, and the README put it on an audio track with a MIDI keyboard routed in. Live cannot route MIDI into an audio track's effects, so ss.recall would never have received a chord. As an Instrument on a MIDI track it gets MIDI and outputs the ghost; the vocal is heard on its own track, so the dry path was never needed.

### Offline test suite (`test/`)
- `max_stub.js` fakes `outlet`, `post`, `arrayfromargs`, `Buffer` (named, peek/poke/framecount/channelcount), `Task` (schedule/cancel + a manual clock) and `samplerate`. `load.js` runs a logic file in a `vm` context so top-level functions and vars are inspectable.
- 34 tests, `node --test 'test/*.test.js'`, ~150 ms, no dependencies. Cover: TIV properties (scale invariance, transposition preserves magnitudes), conflict penalty, descriptor distance, the full availability table, anti-repetition, voice allocation and steal, act→strategy, harmony query, conflict vs rank at low/high autonomy, the proactive zero-history guard (regression for the 2026-10-03 bug), associative jump target, layer reporting, autonomy baselines/clamping/offsets, dynamics gain-invariance, every act transition including the cooldown, forward-only, `set_auto_act`, `set_threshold`, onset segmentation (min length, max clamp, stop), descriptor extraction on a synthetic sine + chroma frames, and that listener's stored TIV equals recall's `chroma_to_tiv()` of the same chroma (guards the unavoidable duplication).
- **Found while writing them**: nothing in the logic was wrong, but two of my own test assumptions were (the realm-prototype of vm arrays; `loadbang()` ticking once). The suite is the regression net for the 10-25 checkpoint precondition.

### Layout
- `docs/` now holds the project brief, research notes and NIME skeleton. `m4l/` stays flat because Max resolves `js` and `poly~` files relative to the device. `ss_voice.maxpat` keeps its underscore: dot = device, underscore = abstraction.

### Not done, deliberately
- `chroma_to_tiv()` remains duplicated (listener, recall): Max 8 `js` has no module system. If the bundled Max is 9, the `v8` object's `require()` would remove it — check in Live before deciding.
- `desc_distance()` weights are still guesses; they need a rehearsal log to tune.
- No `.amxd` files in the repo: Live writes them next to the Set. README documents the paste-into-empty-device route.

---

## 2026-10-14 — Wiring Fixes: Act Transitions Can Now Fire; Dead Topology Removed

**Source**: Strict audit found the semi-autonomous act transitions could never trigger and memory's topology graph was never consumed.

### onset_notify now has a sender and a receiver
- **Files**: `m4l/ss_listener_logic.js` (`onset()`), `m4l/ss.autonomy.maxpat` (obj-24..26)
- **What**: Listener emits `onset_notify <count>` on outlet 1 (the `ss_segment` bus). Autonomy patch adds `receive ss_segment → route onset_notify → prepend onset_notify → js`.
- **Why**: `onset_count` stayed at 0 forever, so the 1→2 transition (`min_onsets: 6`) was unreachable.
- **Side effect**: `ss_segment` now carries a message memory and recall don't use. Both got empty `onset_notify()` handlers (same pattern as the earlier empty `seg_chroma()` in memory).

### dynamics now has a signal source, normalized in JS
- **Files**: `m4l/ss.autonomy.maxpat` (obj-21..23), `m4l/ss_autonomy_logic.js` (`dynamics()`)
- **What**: `plugin~ → average~ 4410 rms → snapshot~ 100 → prepend dynamics → js`. JS keeps a slowly decaying running peak (`DYN_PEAK_DECAY = 0.998` per 100ms snapshot) and sets `dynamics_level = rms / peak`.
- **Why**: `dynamics_level` was stuck at 0.5, so 2→3 (`dynamics_above: 0.55`) and therefore 3→4 were unreachable. Raw RMS depends on mic gain; dividing by the running peak makes the threshold mean "near the loudest you've sung tonight" regardless of input level. Below `DYN_FLOOR` (no signal) it falls back to neutral 0.5.
- **Still untested**: the 0.998 decay and the 0.55 threshold are first guesses; tune against a rehearsal log.

### Memory topology graph deleted
- **File**: `m4l/ss_memory_logic.js` (−120 LOC)
- **What**: Removed `seg_tivs`, `topo_edges`, `rebuild_edges_for()`, `insert_edge()`, `get_associative_jump()`, `is_seg_available()`, and the duplicated `chroma_to_tiv()`/`tiv_distance()`. `seg_chroma()`/`seg_desc()` remain as no-ops.
- **Why**: Nothing ever sent `get_associative_jump` to memory, and recall's `find_associative_target()` already does an exhaustive TIV scan over the available pool — at a few hundred segments that is sub-millisecond, so a cross-device graph lookup would add latency for no gain. A computed-but-unread graph is worse than no graph: it misleads readers (and the earlier changelog entry below) into thinking it drives behavior. `chroma_to_tiv` is back to two copies (listener, recall).
- **Correction to the entry below**: "recall follows topology edges" was never true; recall scans. Documentation now says so.

### Associative jumps are now logged
- **File**: `m4l/ss_recall_logic.js` (`attempt_proactive()`, `find_associative_target()`)
- **What**: `/ss/recall/assoc <from_id> <to_id> <tiv_distance>` emitted when a jump fires. Replaces the never-emitted `/ss/memory/assoc`.

---

## 2026-10-14 — Scope Cut: TouchDesigner → Jitter, "Mixed Reality" Removed

**Source**: Strict project audit for portfolio positioning. `td/` contained only a 48-line commented-out Python stub; no `.toe` ever existed. The project called itself "mixed-reality" with zero visual implementation.

### Removed
- `td/` directory and `.gitignore` TouchDesigner entries.
- Every "mixed reality" / MR claim (README, CONVENTIONS.md, project brief §MR 定位, NIME skeleton §2.4, Milgram & Kishino citation). Silhouette projection has no spatial registration and is not MR in Milgram's sense. The project brief's "空间共存" and "双向作用" claims are withdrawn; only "时间混合" (now and minutes-ago in one frame) survives.

### Retargeted
- Visual layer: TouchDesigner → Jitter, as a planned fifth M4L device `ss.visual`. Rationale: stays in one ecosystem, receives the same `segment` message via `send/receive` (no OSC hop), and audio `buffer~` + visual `jit.matrixset` share one timestamp — "shared audiovisual memory" (paper contribution 2) becomes literally true. OSC is now event-logging only.
- Hard checkpoint moved to 2026-10-25 with a precondition: engine running + one full rehearsal in `logs/`. Three days, pass = silhouette + 30s delayed playback + VHS degradation visible; fail = cut visuals, piece becomes audio-only (segments carry position via pan/spread, not a body).
- Key principle reworded: "CPU-only, no GPU compute" → "no discrete GPU, no neural inference" (integrated-GPU Jitter rendering is fine; matches NIME skeleton §4).

### Known: engine has never been run
- `logs/` and `data/` are empty. `onset_notify` has no sender; `dynamics` has no source (so auto act transitions 1→2 and 2→3 cannot fire); `get_associative_jump()` in memory is never invoked (recall does its own brute-force scan). These block the 10-25 checkpoint precondition and are the next work item.

---

## 2026-10-14 — Portfolio-Grade Analytical Depth

**Source**: Technical depth audit for grad school portfolio positioning (SS as lead project alongside Quill).

Three additions that elevate SS from a routing engine to a system with genuine analytical and decision-making depth — each defensible in a NIME paper.

### 1. Multi-dimensional spectral descriptors (listener)
- **Files**: `m4l/ss_listener_logic.js:143-217, 252-273`
- **What**: Added 6 per-segment timbral descriptors computed from raw audio + chroma analysis: RMS energy, zero crossing rate, crest factor, chroma entropy (Shannon), chroma flux (frame-to-frame Euclidean distance), segment duration. Broadcast via `seg_desc` message and logged at `/ss/log/descriptors`.
- **Why**: The system previously made recall decisions using only harmony (TIV). Timbral descriptors enable the ghost to distinguish a whispered note from a belted one, a sustained vowel from a percussive consonant — perceptual dimensions critical for a vocal performance system.
- **Implementation detail**: Time-domain features (RMS, ZCR, crest) read from `ss_corpus` buffer with adaptive hop size (max 8192 samples). Chroma-derived features (entropy, flux) read from `_chroma_temp` buffer post-analysis.

### 2. Memory topology with associative recall (memory + recall)
- **Files**: `m4l/ss_memory_logic.js:52-63, 152-275`, `m4l/ss_recall_logic.js` (seg_desc storage, desc_distance, timbral re-ranking, associative jump)
- **What**: TIV distance graph between all segments (top-8 most distant neighbors per node, sorted descending). At high autonomy (> 0.6), recall follows topology edges to harmonically distant segments ("associative jump"). Timbral re-ranking adjusts kdtree results: low autonomy → prefer timbrally similar (mirror/罔两), high autonomy → prefer different (transformation/物化).
- **Why**: Without topology, the ghost's recall was purely reactive (responding to the performer's chord input). The topology graph gives the ghost its own navigation through the corpus — it can "associate" between distant harmonic regions, creating the anti-looper behavior that is the project's core design principle.
- **Architecture decision**: Kept kdtree 12-dim TIV-only for harmony search; timbral descriptors used for re-ranking (separation of concerns). This is cleaner and more defensible than a high-dimensional mixed-feature kdtree.

### 3. Semi-autonomous act transitions (autonomy)
- **Files**: `m4l/ss_autonomy_logic.js:56-77, 95-104, 163-189, 210-215`
- **What**: Performance-level metrics (onset count, vocal density, dynamics, silence ratio) drive forward-only act transitions (1→2→3→4) with 8s cooldown. Thresholds configurable at runtime via `set_threshold`. Toggleable via `set_auto_act`.
- **Why**: Manual act changes require the performer to break flow and interact with a controller — antithetical to the "song-first" principle. The system now reads the performance's natural arc (material accumulation → intensification → yielding) and transitions autonomously. This is the key Vear Type 5→6 move: the system makes dramaturgical decisions, not just signal-level ones.
- **Transition logic**: Act 1→2 on material threshold (6+ onsets, 15s elapsed). Act 2→3 on intensification (density > 0.45, dynamics > 0.55, 45s elapsed). Act 3→4 on yielding (silence ratio > 0.35 or density drop, 90s elapsed).

### New messages (inlet)
- `seg_desc <id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>` — timbral descriptors (memory + recall)
- `onset_notify` — onset event for act transition tracking (autonomy)
- `set_auto_act <0|1>` — toggle semi-autonomous transitions (autonomy)
- `set_threshold <act_name> <param> <val>` — tune transition thresholds (autonomy)

### New OSC messages
- `/ss/log/descriptors <seg_id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>` — per-segment timbral log
- `/ss/memory/assoc <from_id> <to_id> <distance>` — associative jump event

### Patch wiring needed
- Route `onset_notify` from listener → autonomy (for onset counting)
- Wire RMS follower → `dynamics` message in `ss.autonomy.maxpat` (enables dynamics-based transitions)

### chroma_to_tiv duplication note
`chroma_to_tiv()` is now in 3 files: listener, memory, recall. Max JS has no module system. All three must stay in sync.

---

## 2026-10-04 — Autonomy Input Separation + Recall Buffer Cache

### Separate density and dynamics inputs
- **File**: `m4l/ss_autonomy_logic.js:74-90`
- **What**: Removed `dynamics_level = v;` from `density()`. Added independent `dynamics(v)` handler. Updated docstring: removed phantom `silence <ms>` input (silence is tracked internally from sub-threshold density ticks), documented `dynamics` as optional with separate RMS source.
- **Why**: `density()` was assigning the same amplitude value to both `vocal_density` (smoothed, for d_offset) and `dynamics_level` (raw, for dy_offset). The amplitude follower was double-counted in the autonomy equation: total offset at full amplitude was -0.20 instead of the intended -0.15. Musically, density ("are you singing?") and dynamics ("how loud?") are distinct parameters — a singer humming pp vs. belting ff should produce different autonomy responses. The docstring already described them as separate inputs but only `density()` existed.
- **Behavior change**: Without a dynamics source wired in the maxpat, `dynamics_level` stays at 0.5 (neutral), so dy_offset = 0. Max autonomy shift vs. old behavior: ±0.05. To activate the dynamics dimension, wire an RMS follower → `dynamics` message in `ss.autonomy.maxpat`.

### Cache query buffer reference in recall
- **File**: `m4l/ss_recall_logic.js:156, 270, 143, 537`
- **What**: Added `var query_buf = null;` at file scope. `loadbang()` initializes it; `do_harmony_recall()` and `attempt_proactive()` reuse it via `if (!query_buf) query_buf = new Buffer(...)` instead of `new Buffer(...)` on every call.
- **Why**: Listener caches its Buffer references (`chroma_buf`, `mean_buf`); recall allocated a new JS Buffer object on every harmony query and every proactive recall. `new Buffer("name")` in Max JS is lightweight (it references an existing named buffer, not a new allocation), but repeated allocation is wasteful and inconsistent with listener's pattern.

---

## 2026-10-03 — Code Hygiene Pass

### parseInt radix
- **File**: `m4l/ss_recall_logic.js:206`
- **What**: `parseInt(pitch)` → `parseInt(pitch, 10)`.
- **Why**: Object keys are strings; without radix, legacy JS engines may parse `"08"`/`"09"` as octal → NaN. Max JS likely unaffected, but explicit radix costs nothing and prevents a class of silent misparse.

### Deduplicate STRATEGY_NAMES
- **File**: `m4l/ss_recall_logic.js:449-456`
- **What**: Removed local `var names = { r: "Random", ... }` inside `strategy()`, replaced with top-level `STRATEGY_NAMES` (already defined at line 151).
- **Why**: Two sources of truth for the same mapping. `act()` used `STRATEGY_NAMES`, `strategy()` used its own copy.

### Docstring updates
- **File**: `m4l/ss_listener_logic.js:12` — outlet 1 now documents `seg_chroma` message.
- **File**: `m4l/ss_recall_logic.js:16` — inlet 0 now documents `seg_chroma` message.
- **Why**: After TIV implementation, listener sends and recall receives `seg_chroma` via `send/receive ss_segment`. Docstrings were stale.

### Known: buffer wraparound for rehearsals > 5 min
- Listener's circular buffer is 5 minutes (`BUFFER_MS = 300000`). After wraparound, origin-layer segments point to overwritten audio, but recall still considers them available. No fix needed for the target 3–5 minute piece. For extended rehearsals: call `clear` between runs, or accept that origin-layer playback may use wrong audio after minute 5.

---

## 2026-10-03 — Architecture & Maintainability Audit

**Source**: Full codebase review (4 JS files, 1021 LOC total)

### Fixes applied

**memory.clear() state reset**
- **File**: `m4l/ss_memory_logic.js:137-143`
- **What**: Added `current_act = 1` and `autonomy_level = 0.0` to `clear()`.
- **Why**: `recall.clear()` resets both values; `memory.clear()` did not. After clear, memory would use stale act/autonomy for layer classification until new ticks arrived. Now consistent with recall.

**memory docstring — removed phantom `elapsed` message**
- **File**: `m4l/ss_memory_logic.js:20`
- **What**: Removed `elapsed <ms>` from the inlet docstring. No `elapsed()` function exists; memory uses its own `tick()` for time tracking. Stale documentation from an earlier design.

**Layer constant sync annotation**
- **File**: `m4l/ss_recall_logic.js:45-47`
- **What**: Added comment marking `ORIGIN_DURATION_MS`, `IMMEDIATE_WINDOW_MS`, `RECENT_MAX_AGE_MS` as mirrored from `ss_memory_logic.js`. Both files define these constants independently because Max JS has no module system; if changed in one, the other must match, or segment availability diverges silently between recall (what gets played) and memory (what gets reported/evicted).

### Documented risks (no code change, accepted)

**recall_logic.js concentration** (538 LOC, 53% of total)
- 10+ responsibilities: MIDI state, chord collection, 3 strategies, TIV, chroma storage, conflict scoring, tension tracking, proactive recall, act mapping, segment registry, 8-voice management, availability classification, playback trigger.
- Max JS has no module system, so splitting is not possible. This file is the single point of fragility — any change requires navigating 538 lines of interleaved concerns.

**seg_chromas unbounded growth**
- `seg_chromas` in recall stores raw chroma for every segment ever received. Memory evicts old segments, but recall's `seg_chromas` and `segments` dicts never shrink. A 5-minute piece (~300 entries) is fine; a 30-minute rehearsal (~1800 entries) wastes memory but won't crash. Could add eviction in a future pass if rehearsals prove problematic.

**Implicit clock divergence**
- recall.elapsed_ms increments by 100ms (autonomy tick), memory.elapsed_ms by 500ms (metro tick). Both compute segment age independently. Maximum disagreement ~400ms — negligible against 5s/60s layer boundaries. Accepted.

**chroma_to_tiv duplication**
- Identical 26-line function in `ss_listener_logic.js:39-64` and `ss_recall_logic.js:58-83`. Both need it (listener for dataset, recall for query+tension). Max JS has no imports. Must stay in sync manually.

---

## 2026-10-03 — Post-Implementation Audit Fixes

**Source**: Self-review of 2026-10-03 innovation implementation

### Parameter Shadowing Fix
- **File**: `m4l/ss_recall_logic.js:101`
- **What**: Renamed `compute_conflict(query_chroma, seg_chroma)` parameter to `candidate_chroma`.
- **Why**: Parameter `seg_chroma` shadowed the outer function `seg_chroma()` (line 90, the Max message handler). No runtime bug — JS resolves the parameter correctly — but shadowing a function with a parameter of the same name invites confusion and masks errors in future edits.

### Proactive Recall Zero-History Guard
- **File**: `m4l/ss_recall_logic.js:465`
- **What**: Added `last_chord_ms > 0` guard to the proactive recall condition. Old: `current_act >= 3 && seg_count >= 2`. New: `current_act >= 3 && seg_count >= 2 && last_chord_ms > 0`.
- **Why**: `last_chord_ms` initializes to 0. If the performer reaches Act 3 without ever playing a MIDI chord (acts advance via vocal amplitude, not MIDI), `silence = elapsed_ms - 0` is always > 3s, causing proactive recall to fire every 2 seconds from the moment the act changes. The "silence" concept presupposes prior chord activity; without that guard, proactive recall becomes a runaway random playback generator.
- **Impact**: Without fix, reaching Act 3 without any MIDI input causes continuous 2s-interval random recall that fills all 8 voices within 16 seconds.

### Audit observations (no code change needed)
- **Continuity bias vs. conflict penalty**: Continuity bias (temporal successor preference) can override conflict penalty scoring — the successor is selected regardless of its conflict score if it appears in the kdtree candidate pool. This is the pre-existing design (Concatenator-inspired coherence), and the kdtree's k=5 window makes the successor rarely present. Accepted as intentional.
- **TIV function duplication**: `chroma_to_tiv()` is duplicated in `ss_listener_logic.js:39-64` and `ss_recall_logic.js:58-83`. Both must stay in sync. Max JS has no module system, so duplication is unavoidable. Flagged for attention on future edits.

---

## 2026-10-03 — Full Paper Innovation Points (Implemented)

**Source**: Code audit + literature survey (TIV, Reflector, MAAL, MACataRT)

Five innovation points implemented after self-audit cut over-designed features.

### Implemented (5 points)
1. **TIV-weighted harmonic distance** — `ss_listener_logic.js:35-64, 153-176`, `ss_recall_logic.js:54-83, 259-272`
   - Chroma → DFT-based TIV (Bernardes et al. 2016) with perceptual weights [3, 8, 11.5, 15, 14.5, 7.5]. Dataset stores TIV instead of raw chroma; kdtree searches in perceptually-weighted space.

2. **Conflict penalty scoring** — `ss_recall_logic.js:99-112, 318-351`
   - `score = rank − α·conflict`. Semitone clash detection (Plomp & Levelt 1965). α = 1.0 − autonomy × 0.8: less autonomous → stronger dissonance avoidance.

3. **Ghost proactive recall** — `ss_recall_logic.js:127-147, 461-471`
   - Ghost-initiated playback in Acts 3–4 when silence > 3s. Key Vear Type 5→6 transition. Reuses last harmonic context; falls back to random if none.

4. **Act→strategy auto-switch** — `ss_recall_logic.js:150-151, 473-481`
   - {1:R, 2:A, 3:H, 4:H}. Dramaturgy = algorithm. No manual switching needed.

5. **Harmonic tension tracking** — `ss_recall_logic.js:114-125, 421-424`
   - TIV distance between query and recalled segment. OSC output `/ss/recall/tension` for TouchDesigner visualization and evaluation metrics.

### Deferred to rehearsal
- f0-weighted descriptors (may solve a non-problem for short monophonic segments)
- Dynamic K (needs empirical tuning)
- Transposition gating (high complexity, risky for live stability)

### Cut
- Self-listening density (redundant with gain control)
- Segment quality gating (engineering, not innovation)
- Dynamic K + voice density (arbitrary thresholds without rehearsal data)

### Supporting edits
- `ss_listener_logic.js`: sends raw `seg_chroma` to recall via `send ss_segment` for conflict scoring
- `ss_memory_logic.js`: empty `seg_chroma()` handler prevents Max errors

### References
- Bernardes et al., "A multi-level tonal interval space…," JNMR 2016 (TIV theory)
- Rockman, "Reflector: Arrangement-Aware Harmonic Retrieval…," arXiv:2607.22413, 2026 (nearest neighbor in harmonic retrieval)
- Plomp & Levelt, "Tonal Consonance and Critical Bandwidth," JASA 1965 (conflict penalty basis)
- Bernardes et al., "Tonal Tension Profile…in the Tonal Interval Space," Entropy 2020 (tension tracking)

---

## 2026-10-02 — Anti-Repetition + Continuity Bias

**Source**: Algorithmic patterns from *The Concatenator* (Tralie & Cantil, ISMIR 2024)

### Anti-Repetition Buffer
- **File**: `m4l/ss_recall_logic.js:49-52, 172-193`
- **What**: Ring buffer (`recent_recalls[]`, size 4) tracks recently recalled segment IDs. `filter_recent()` excludes them from the candidate pool across all three strategies (R/A/H). Graceful fallback: if filtering empties the pool, use the unfiltered pool.
- **Why**: Without this, the ghost could recall the same segment on consecutive chord inputs, producing a looper-like effect — violating the anti-looper principle.
- **Inspired by**: Concatenator's `r=3` repeated activation cutoff in `bayes.py:91-92`.

### Continuity Bias
- **File**: `m4l/ss_recall_logic.js:239-255`
- **What**: In `recall_result()`, when multiple kdtree candidates pass filtering, prefer the segment that is the temporal successor of the last recalled segment (`seg_ids[last_idx + 1]`).
- **Why**: Without this, each recall was statistically independent — the ghost's output was a random walk through harmonic space. With continuity bias, recalls can form coherent phrase fragments, making the ghost sound more like a memory and less like a sampler.
- **Inspired by**: Concatenator's state transition probability `pd` that promotes consecutive corpus windows.

---

## 2026-10-02 — Voice-Steal Task Leak Fix

### Task Cancellation on Voice Steal
- **File**: `m4l/ss_recall_logic.js:59-60, 86-96, 220-224, 255`
- **What**: Added `voice_tasks[]` array parallel to `voice_active[]`. When a voice is stolen (all 8 busy, round-robin allocates over an active voice), the old release Task is cancelled before the new segment starts.
- **Why**: Without cancellation, the old Task fires at its original scheduled time and sets `voice_active[idx] = false` while the new segment is still playing. This could cause: (a) the voice to be allocated to a third segment mid-playback, (b) two segments fighting over the same play~ channel.

---

## 2026-10-02 — Memory Module Improvements

### Eviction Optimization
- **File**: `m4l/ss_memory_logic.js:120-129`
- **What**: Replaced `splice()` inside a for-loop with single-pass filter into a new array.
- **Why**: `splice()` in a loop is O(n²) and requires `i--` index adjustment — error-prone pattern.

### Outlet Wiring
- **File**: `m4l/ss.memory.maxpat`
- **What**: Connected JS outlet 0 → `send ss_memory_available`, outlet 1 → `send ss_memory_layers`. Previously these outlets were dead (only outlet 2 → OSC was wired).
- **Why**: Other devices can now `receive` memory state without parsing OSC.

---

## 2026-10-02 — Critical Bug Fixes

### Origin/Immediate Priority Inversion
- **Files**: `m4l/ss_recall_logic.js:291-300`, `m4l/ss_memory_logic.js:80-103`
- **What**: Reordered `is_available()` to check `age < IMMEDIATE_WINDOW_MS` **before** `seg.timestamp_ms <= ORIGIN_DURATION_MS`.
- **Why**: The old order classified any segment from the first 30 seconds as "origin" regardless of age. Since origin requires `act >= 2`, the entire Act I "Mirror" phase had **zero available segments** during the first 30 seconds — the core mirror/echo behavior was completely non-functional.
- **Impact**: Show-stopping. Without this fix, the piece's opening act would be silent.

### Time Base Mismatch
- **Files**: `m4l/ss_recall_logic.js:248-251, 54`, `m4l/ss_memory_logic.js:46, 50-54`
- **What**: Added `first_seg_ts` variable. On first segment arrival, `first_seg_ts = ts_ms` and `elapsed_ms = 0`. All subsequent segment timestamps normalized as `ts_ms - first_seg_ts`.
- **Why**: `elapsed_ms` counted from device load (via autonomy ticks), while segment `timestamp_ms` was buffer-position-based (relative to recording start). If ss.autonomy ran for 30s before recording started, the first segment appeared 30s old on arrival and got misclassified into the wrong memory layer.
- **Impact**: Show-stopping. Segment layer classification was arbitrary without a shared time base.
