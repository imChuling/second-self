# Second Self — Project Conventions

## What This Is
A live performance: singer + a "ghost" assembled during the song from their own recorded voice. Three M4L audio devices. Sound only — the visual layer (silhouette projection in Jitter) was dropped on 2026-11-17; do not plan for it or describe the piece as audiovisual or "mixed reality". No discrete GPU, no neural inference (M2 MacBook Air).

Boundary for all sound design: **everything that sounds is driven by the voice recorded that night or by the chords being played** — transformation and resynthesis are allowed as long as the result is still recognizably the same voice; no pre-made samples, no unrelated synthesis, no generated material. The line of the piece is distance: the ghost starts beside her and ends on its own. Along the way its voice is thinned a little more each act (words → body → the voice itself; 离形得似).

**Frozen on 2026-11-30** after nine takes in Live (2026-11-29 and 30): the sound and the patch design are final. In this version every voice is at her pitch. Sections below still describe what was designed first and then set aside by ear (intervals under her, the reversed rest, three parts in the ending, act 4 down to one note); each says so where it differs, and each is behind a switch that is off by default: `set_shadow_unison 0`, `set_follow`, `set_canon_part 1`, `set_ending_parts 1`, `set_rest_backwards 1`.

## Code Layout
- `m4l/` — flat on purpose: Max resolves `js <file>` and `poly~ <abstraction>` relative to the device, so logic files stay next to their patches.
  - `ss.<name>.maxpat` = M4L device, `ss_<name>_logic.js` = its logic, `ss_<name>.maxpat` = abstraction used by `ss.recall`: `ss_voice` (`poly~ ss_voice 8`; `[p sources]` → one subpatcher per act: `[p I_mirror]`, `[p II_words]`, `[p III_body]`, `[p IV_voice]` → `[p output]` → `[p far]`, the loss of top with distance on the direct outs only), `ss_sieve` (`pfft~ ss_sieve 8192 4`, the chroma sieve), `ss_reverb` (`poly~ ss_reverb 1`, MSP feedback delay network). `[p master]` in `ss.recall` is the output limiter. All visible MSP patching — no `gen~`.
  - `ss.listener` (Audio Effect), `ss.autonomy` (Audio Effect), `ss.recall` (**Instrument** — it takes MIDI, so it must sit on a MIDI track).
- `test/` — node test suite. `max_stub.js` fakes the Max globals, `load.js` runs a logic file in a `vm` context. `patches.test.js` checks the `.maxpat` files themselves (valid JSON, patchcords in range, referenced files present, every message wired into a `js` has a function, no `gen~`). Run `node --test 'test/*.test.js'` after any JS **or patch** change.
- `docs/` — working notes (brief, research notes, paper outline) and panel captures. Local only, not in the repository.
- `tools/osc_logger.py` — OSC → CSV. `tools/make_amxd.py` — rebuild the `.amxd` devices after a patch change. `tools/patch_layout.py [out_dir]` — layout check for every patcher (overlapping boxes, cords through boxes, cords running upward; draws PNGs with a directory argument). Cords are measured from the real inlet and outlet positions, segment by segment (a segmented cord is checked too). Every patcher, subpatchers included, reads 0 overlaps and 0 through; keep it so. **A patch must read as a chain, not as a black box, and with few words.**
  - *Top level of a device*: one screen, top to bottom. What is left on it is the audio pass-through, the interface objects (anything in presentation must stay there), the `js`, the main audio chain, and one named subpatcher per stage: `ss.autonomy` `[p meters]`; `ss.listener` `[p record]` `[p onsets]` `[p analysis]` `[p out]`; `ss.recall` `[p inputs]` `[p controls]` `[p form]` `[p master]`. Beside each `js` one label says where its outlets go.
  - *A subpatcher*: one job, one header line (name, what it does, in -> out), signal down one spine, control chains to the right, hover text (`comment`) on every inlet and outlet.
  - *Comments are labels*: 1 to 4 words beside the first object of a stage, only where the object box does not already say it; a NOTE (at most two `- ` bullets) only for what breaks the patch if ignored. No paragraphs, no numbered step lists, no badges. `test/patches.test.js` fails on a comment of more than three lines or 72 characters a line.
  - *Patching view*: boxes on an 8 px grid, one header per patcher at (16,16) in Arial 12 bold, the window sized to its content. Each stage of a device top level, of `p master`, `p form` and `ss_reverb` sits on a band: a patching-only background `panel` (`background 1`, `ignoreclick 1`, one grey tint) with the stage name in its top-left corner. Presentation-only decoration is gathered in a PANEL ONLY band. No band overlaps another.
  - *Links between patches*: under each header one place line in the same form, e.g. `mic -> [ss.listener] -> ss_segment, ss_corpus, ss_tree`. Every named link (`s` / `r`, shared `buffer~`, `fluid.dataset~` / `fluid.kdtree~`, hosted `poly~` / `pfft~`, `udpsend`) carries an arrow label naming the other end (`-> ss.recall`, `<- ss.listener`); a `[p ...]` that hides one carries the same label at the level above; each inlet and outlet of a `[p ...]` has an arrow label naming its neighbour, in agreement with the hover text. `test/patches.test.js` fails on an `ss_*` send, receive, buffer, dataset or tree with no arrow label near it.
  - All text English, plain keyboard characters (`->`, `x`, `sqrt()`, `^2`), ids `obj-<n>`, no scripting names on comments.
  - Inlets and outlets of a subpatcher are numbered left to right (Max 9 also stores `index`): a new layout keeps that order.
  - Firing order of a message fan-out is right to left, then bottom to top, so moving boxes can change behaviour. After any move or fold run `python3 tools/patch_equal.py <before.maxpat> <after.maxpat>`: it opens out the `[p ...]` boxes and compares objects, every connection and the order of every fan-out.
  - The files are as Max 9.0.9 saved them (2026-11-27, every subpatcher window opened once first, so the stored box sizes are the ones Max computed). Max sizes a box from its text: a long message box wraps to several lines, a comment with a `linecount` attribute is resized to that many lines, a multi-line comment is widened to its longest line. A layout edited outside Max is only known to be clean after Max has opened and saved it.
- `data/`, `logs/` — gitignored test audio and rehearsal logs.

## Max/JS Conventions
- Max patches are JSON. Edit carefully — broken JSON = unopenable patch.
- JS uses Max 8.6 JS API: `Buffer`, `Task`, `outlet()`, `arrayfromargs()`, `post()`. No ES6 (no let/const/arrow/template literals).
- FluCoMa API: `addpoint <id> <buffer_name>`, `knearest <buffer_name> <k>`, `fit <dataset_name>`.
- Buffer channels are 1-indexed in `peek()`/`poke()`, frames are 0-indexed.
- Named FluCoMa objects (fluid.dataset~, fluid.kdtree~) are shared across M4L devices in the same Live Set.
- Which Max a device runs in depends on the Live version: Live 12.0 bundles Max 8.6.0, Live 12.3 bundles Max 9.0.9 and 12.3.5 bundles 9.0.10 (Ableton release notes, checked 2026-11-17). The patches were verified in standalone Max 9.0.9. Keep the logic files ES5 with no `v8`/`require` so they load in either.
- Max `js` has **no sample-rate global**. Patches send `set_samplerate` from `[live.thisdevice] → [adstatus sr] → [prepend set_samplerate]`; never reference `samplerate` in a logic file. `test/max_stub.js` deliberately leaves it undefined so such a reference fails the tests.
- Wiring facts that bit us: `record~` starts/stops from an int in its **left** inlet (the right two inlets are start/end points); `fluid.onsetslice~` outlet 0 is the impulse signal, outlet 1 is the attribute-dump outlet — go through `edge~` to get a bang.
- More wiring facts (found 2026-11-11 on the first real run in Max): `line` with an int first argument outputs ints, so gains below 1 truncate to 0 — write `line 0. 5`; `fluid.kdtree~` prefixes its result with `knearest`, so put `route knearest` before the logic file; `fluid.onsetslice~ @minslicelength` is in **hops** (512 samples by default), not samples — the JS enforces the 400ms minimum.
- `adstatus sr` sends menu messages (`clear` / `append …`) out its **left** outlet and the number out its **right** — wire the right outlet to `prepend set_samplerate`. The logic files ignore anything that is not a positive number; do not hardcode 44100 (this machine runs at 48000).
- In M4L, `plugin~` / `plugout~` take **no channel argument** (it is disabled: `plugout~ 2` has one inlet and Max deletes the right-channel patchcord on load). Use bare `plugin~` → `plugout~` as a stereo pass-through; analysis reads channel 1 only.
- Voice processing (`ss_voice`, `ss_sieve`, `ss_reverb`): MC wrappers, classic MSP and FluCoMa only (verified in standalone Max 9.0.9; **not yet run inside Live**). `poly~ ss_voice` has 5 signal outlets (1/2 direct, 3/4 → `ss_reverb`, 5 → `ss_sieve`) and a message outlet (6: the pitch shifter's latency). Rules that keep it clean:
  - `fx_depth 0` must stay sample-identical to the dry reference (`play~` with a 30ms signal-rate fade). Every process either adds with gain 0 or crossfades as √(1−x²)/x, so at 0 nothing but dry passes. The sieve is a send; the voice itself never goes through `pfft~`.
  - Every per-recall amount (`mirror`, `erode`, `ring`, `ghost`, `smear`, `send`) must **jump** to its new value when a recall starts — ramping from the previous recall's value leaks the old state into the new phrase.
  - Gains go through signal-rate `line~`, never `line` → `*~` (that steps every 5ms). The js sends a recall's four gain messages **after** `jump`/`ramp`: messages from `js` reach the audio thread one by one, and a gain that opens before the jump has landed plays 1–8ms of the voice's old position (measured in 4 of 40 recalls) — a tick. A stolen voice is faded for 5ms before the new phrase starts.
  - Grain offsets are latched (`mc.sah~`) while the grain's window is at zero; never change them mid-grain.
  - Per-channel constants in an MC cord: `mc.sig~ @chans N` + `setvalue <chan> <v>` (1-indexed); sum with `mc.mixdown~ 1 @autogain 0`. Voice-local parameters travel on `#0`-prefixed `s`/`r`.
  - `fluid.buf*` objects finish with `buffer <name>`, not a bang — put `[t b]` before chaining into another FluCoMa object, or the message retargets it.
  - **Never send `mute 0 1` to `poly~`.** Muting all voices at once locks them: later `mute <n> 0` is ignored and nothing ever sounds. Mute and unmute voice by voice (`mute <v> 1` on load/clear and 30ms after a release fade has ended, `mute <v> 0` before playing).
  - `[*]` with no argument does integer math — write `[* 1.]`. `spigot` is a Pd object, not Max (use `gate`). `fluid.loudness~` outputs −inf on silence, which becomes NaN downstream — clip it. `reson~` at 0Hz blows up.
  - `test/patches.test.js` cannot see an object that fails to instantiate; in Max, walk the patcher and check for `jbogus` boxes after loading.
- `fluid.bufhpss~` takes ~60ms for a 4s segment, so it runs `@blocking 0`; its completion (`hpss_done`, 3s timeout) is part of the analysis queue. The split is computed on the segment plus 85ms of the recording on either side (`SPLIT_PAD_MS`; it waits until the audio after the segment exists) and only the segment is written to `ss_corpus_p`: a segment analysed alone has hard edges, which the split reads as transients, and a phrase returning across several segments then clicks at every joint. When a segment is fully analysed the listener sends `seg_ready <id> <p_ok> <phrase>` (`phrase` 1 = this segment ends a sung phrase), and recall only plays segments that are ready — otherwise `erode` would subtract the percussive part of an older take.
- The memory is high-passed on the way in (`cross~ 85.` twice, 36dB/oct, in `ss.listener` before `record~`): mic pops, handling thumps and room rumble are not remembered, so recalls cannot sing them back. The live voice passes through unfiltered. Filtering the memory rather than the ghost's output keeps `fx_depth 0` sample-identical to the buffer.
- `ss.listener` `start` clears the dataset and sends `clear` on `ss_segment`, because `record~` rewrites the buffer from frame 0 and `seg_N` ids restart. `stop <sync_pos>` synthesizes a final onset so the last phrase is stored.
- Max 8 `js` has no `require`/`include`. `chroma_to_tiv()` is therefore duplicated in listener and recall; `test/listener.test.js` asserts the two agree. Do not add a third copy — put shared logic in recall.
- The logic files are testable because every Max global they touch is stubbed in `test/max_stub.js`. If you use a new Max API in a logic file, add it to the stub.
- Note-value `metro` (e.g. `metro 4n @quantize 4n`) follows Live's transport inside M4L and does not fire while the transport is stopped — anything driven by it needs a time-based fallback.

## Signal Flow
```
ss.listener (vocal track) → high-pass 85Hz → record~ ss_corpus · onsetslice~ · bufchroma~ → ss_descriptors / ss_tree
  ├─ per segment: fluid.bufhpss~ (non-blocking) → percussive part written to ss_corpus_p at the same frames (for erode)
  ├─ receive ss_form ← ss.recall: rest 1 | rest 0 (what begins in a rest of the song is not a segment)
  └─ send ss_segment: segment · onset_notify · seg_chroma <c0..c11> · seg_desc <rms zcr crest entropy flux dur_ms> · seg_ready <id> <p_ok> · clear (on start)
ss.autonomy (vocal track) ← peakamp~ (density = share of the last 2s with voice) · average~ rms (dynamics) · ss_segment (onset_notify · clear)
  ├─ autonomy = clamp(act baseline + offsets)  → send ss_autonomy (100ms) / ss_act
  └─ semi-autonomous act transitions (forward-only 1→2→3→4, 8s cooldown); `clear` restarts the arc at act 1
ss.recall (MIDI track) ← ss_segment · ss_autonomy (also its clock) · ss_act
  ├─ memory layers: classify() immediate/origin/recent/old, layer_available() by act + autonomy
  ├─ strategy by act: 1 mirror (m) · 2 recency (a) · 3–4 harmony (h); random (r) is the ablation control only
  ├─ h: MIDI chord → chroma → TIV → kdtree k=5 → conflict penalty → timbral re-rank → 1–3 layers
  ├─ beat sync: queue until `beat` (metro 4n @quantize 4n on Live's transport), 1.5s fallback → poly~ 8 voices
  ├─ timbral re-ranking: autonomy < 0.5 → prefer similar (罔两), > 0.5 → different (物化)
  ├─ voice fx per recall: fx_params(autonomy, fx_depth) → mirror · erode · ring → ss_sieve · ghost · smear <ms> · send → ss_reverb
  ├─ current chord (hers, or the ghost's continuation of her progression) → query, conflict penalty and the sieve mask (buffer~ ss_chroma_sieve)
  ├─ proactive recall (acts 3–4, no chord for 3s): irregular spacing, follows the remembered progression; associative jump is a 15% exception
  ├─ position: one stable place that moves to one side with autonomy; layers stand around it
  └─ [p master] limiter → plugout~
  (/ss/memory/* layer report every 500ms)
ss_segment is a shared bus: every device that receives it needs a handler (or no-op) for
  segment / onset_notify / seg_chroma / seg_desc / seg_ready / phrase_end / phrase_begin / phrase_stop / in_level / her_note / clear, otherwise Max logs "no function" errors.
All devices → OSC 127.0.0.1:9000 → tools/osc_logger.py (event log only)
```

## Segment Availability (`ss_recall_logic.js`: `classify()` + `layer_available()`)
| Layer | Condition | Available when |
|-------|-----------|---------------|
| Immediate | age < 5s | act <= 2 |
| Origin | timestamp <= 30s (and not immediate) | act >= 2 |
| Recent | age 5-60s | always |
| Old | age > 60s | autonomy > 0.4 |

Check immediate before origin, or Act 1 has nothing to play. No eviction: `record~` is non-looping, recording stops at 8 min. REC is a `live.toggle` (MIDI-mappable; resets to off on load).

**Which pieces count** (`consider()` in `ss_listener_logic.js`; `set_seg_gate <0|1>`, default 1): a cut piece is a segment only if it sounds like her. The reference is her loudest segment tonight (from -50 dBFS until she sings). Within 26 dB of it: kept. 26 to 42 dB under it: kept only within 1 s before or after a kept piece (a soft onset, a breath, a tail) — a quiet piece waits up to 1 s for her voice and is judged again against the reference as it then stands. Lower: noise, dropped (`/ss/log/drop <start> <length> <db>`), not counted, never sent. A dropped piece that ended a phrase passes the mark to the piece before it. On the first take in Live (2026-11-29) this drops 21 of 108 pieces, all between -71 and -97 dBFS, and keeps every sung one.

**Rests are not remembered** (`rest_gate()` in recall, `rest()` in the listener; `set_rest_gate <0|1>`, default 1): humming in an interlude is as loud as singing, so the form decides. With the chord clip and the form running, recall sends `rest 1` / `rest 0` (outlet 3 -> `p form` -> `s ss_form` -> `r ss_form` -> the listener's js) at each chord: the introduction, the rests between strophes and everything after the last strophe are rests; a rest closes one beat (from Live's `beat`) before the strophe it leads into, so a pickup note is kept. A piece that begins in a rest is dropped (`/ss/log/drop ... rest`), and no `phrase_begin` is sent for it (no shadow of a hum). The ghost goes on singing in the rests. When the music stops, or with the form, alignment or the gate off, `rest 0`.

Segments are 0.4–4s. A stretch with no onset for more than 4s is cut into consecutive pieces (silent pieces, RMS < 0.003, are skipped) — never truncated, or held notes and legato lines would not be remembered. Analysis is queued: one segment at a time, the next starts when `analysis_done` has read the previous result.

## The Ghost on Its Own (proactive recall, acts 3–4)
- **Progression.** Every chord she plays is remembered (consecutive repeats are not). When no chord has come for 3s, the ghost has a current chord of its own: it loops through her last 8 chords in order, stepping at the median interval she changed chords at (clamped to 1–8s). That chord drives the kdtree query, the conflict penalty and the sieve mask — one source (`current_pcs`). As soon as she plays again it follows her. No chord history → no proactive recall.
- **Spacing.** After each proactive recall the next interval is drawn again: `(4000 − 2500·a) × (1 − 0.4·min(1, (silence − 3s)/20s)) × U(0.6, 1.5)` ms, and 15% of turns are rests. Shorter with autonomy and the longer she stays silent; never a fixed period. Beat sync still applies. From autonomy 0.85 a proactive recall waits for the previous phrase to end (≤300ms overlap), so act 4 is one line.
- **Associative jump** (to the most harmonically distant available segment, logged as `/ss/recall/assoc`) is an exception: only at autonomy > 0.6, with 15% probability.
- **Position.** `0.5 + side × 0.35 × s(0.1, 0.8, a)`, ±0.04 jitter per recall. `side` is drawn once per take (`set_side <-1|1>` fixes it). Act 3 layers stand up to ±0.3 either side of it; in act 4 they gather on its side. The mirror double of act 1 sits on the opposite side.
- `set_proactive <0|1>` turns proactive recall and the continuation off.

## Recall Strategies and Layering (`ss_recall_logic.js`)
| Strategy | What it picks | Used in |
|----------|---------------|---------|
| m — Mirror | the newest available phrase (not the one answered last time) | Act 1 |
| a — Recency | random among the newer 60% of the available pool | Act 2 |
| h — Harmony | kdtree query on the chord's TIV, conflict penalty, timbral re-rank | Acts 3–4 |
| r — Random | random available phrase | ablation control only — no act maps to it |

`strategy <m|r|a|h>` **pins** the strategy (act changes no longer override it — an ablation run needs this); `strategy auto` follows the acts again. The act mapping is applied on load and on `clear`, not only when the act changes.

Layering (the wall, Act 3): from autonomy 0.4 a harmony query brings back the best 2, from 0.6 the best 3 compatible phrases, each scaled by 1/√n; it thins again for act 4 (2 from 0.85, 1 from 0.88) so the ending is a single line. Layers count for anti-repetition but do not become "last recalled". `set_max_layers <1-4>` (default 3, 1 = off).

`compute_conflict()` normalizes the candidate chroma to sum 1 (it arrives as raw magnitudes that scale with how loud the phrase was sung), so the penalty is 0..1.

## Semi-Autonomous Act Transitions
Forward-only (1→2→3→4), 8s cooldown between transitions. Toggleable via `set_auto_act 0/1`.

All clocks and counters start with the take, not with the device: `ss.listener` `start` sends `clear` on `ss_segment`, and `ss.autonomy` then resets elapsed time, silence, onsets and the running peak and returns to act 1 (the one backwards move). Without this, time spent between loading the Live Set and singing counts as elapsed time and as silence.

`density` is the share of the last 2s (20 ticks) in which the peak amplitude was above `SILENCE_AMP` — not an averaged amplitude, which would make every density threshold depend on mic gain.

| Transition | Condition |
|------------|-----------|
| 1→2 | onset_count >= 6 AND elapsed >= 44s |
| 2→3 | density > 0.45 AND dynamics > 0.55 AND elapsed >= 89s (dynamics = RMS / running peak, so it is relative to this performance's loudest moment) |
| 3→4 | silence_ratio > 0.35 OR density < 0.2, AND elapsed >= 162s |

The earliest times follow the song's form at 65 BPM (a bar is 3.69s): 4 bars of introduction, then four sung sections of 8, 8, 16 and 16 bars with 4 bars of rest between them (sung: 14.8–44.3s, 59.1–88.6s, 103.4–162.5s, 177.2–236.3s; with a 4-bar ending about 4:10). The first three sections end at 44.3s, 88.6s and 162.5s, so each act can begin only in the rest after a section; elapsed time counts from the start of the take (REC on, together with play).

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

## Voice Processing (`ss_recall_logic.js`: `fx_params()`; `ss_voice.maxpat`)
**Leaving the form (离形得似): each act takes one thing away from the ghost's voice, and what is left is still recognizably her.** One continuous arc driven by autonomy `a`; `s` = smoothstep; every amount is scaled by `fx_depth`.

| Act | What leaves | Parameter | What it does | Mapping |
|-----|-------------|-----------|--------------|---------|
| I Mirror | nothing (with voice trigger the ghost is silent in act 1; this applies to chord-triggered recalls) | mirror | a faint double on the opposite side: 22ms late, 3kHz low-pass, drifting about −8 cents | 0.35 × (1 − s(0.15, 0.45, a)) |
| II Trace | the words | erode | `dry − k·P`: the segment's percussive part (per-segment HPSS, sample-aligned) is subtracted, so consonants and breath fall away | 0.9 × s(0.15, 0.45, a) |
| III Wall | the body | ring | **chroma sieve** (`ss_sieve`, `pfft~` 8192): only the spectrum on the current chord's pitch classes passes, in every octave (σ ≈ 0.5 semitone; the mask fades out from 1.5kHz to 4kHz, because single thin partials up there read as whistling); the direct voice yields as √(1−ring²). The chord decides not only which phrase returns but how it sounds | 0.8 × s(0.40, 0.70, a) × (1 − s(0.75, 1.0, a)) |
| IV Departure | the voice itself | ghost | a pure-tone double driven by the recalled recording's pitch and loudness (`fluid.pitch~`, `fluid.loudness~`); brighter when louder; where the phrase is unpitched the line rests (the breath-noise path is multiplied by 0 — it read as hiss); the voice yields as √(1−ghost²) | 1.0 × s(0.70, 0.95, a) |
| support | — | smear (ms) | a short grain scatter, act 2 only | 45 × s(0.20, 0.40, a) × (1 − s(0.50, 0.65, a)) |
| support | — | send | send into `ss_reverb` (8-line FDN); pulled back a little in act 4. Raised on 2026-11-30 (acts 3 and 4 richer); with depth capped at 0.6 (`SEND_CAP`) | 0.32 × s(0.10, 0.80, a) × (1 − 0.3·s(0.82, 1.0, a)) |

The mirror's delay line is cleared at each onset (`r #0_onset` → `clear` → `tapin~`), or the double's first 22ms is the end of the phrase the voice played before. Verified in Max 9 (2026-11-24, speech sample): reversed playback is the forward output time-reversed to −45dB with every stage in step; a voice reading `ss_corpus` behind `record~` is clean from about 5ms of lag (the shadow uses 40ms or more); a 150ms attack measures 148.5ms.

Phrase endings: a segment ends where the next onset was detected, often mid-note, so each voice is released over 400ms (40% of the phrase if that is shorter; `RELEASE_MS`, `RELEASE_SHARE`) and comes in over 80 ms (`ATTACK_MS`) — softened on 2026-11-30 from 180 ms and 30 ms (her words: the cuts could be kneaded softer); act 4's cut fades over up to 900 ms (`SHORT_TAIL_MS`). `test/recall.test.js` `fresh()` keeps the old values for the timing tests; `{ soft: true }` checks the new ones. The voice is muted 30ms after that fade has ended.

Tried and removed, do not bring back without a reason: octave shadow, spectral dissolve and freeze (they added noise to the act 4 line), comb and `reson~` resonators for act 3 (comb teeth are too narrow for a voice with vibrato; `reson~` whistles).

`[p master]` on the device output: first TONE (2026-11-30, by ear, before measuring a take: some bands sounded strange) — `mc.biquad~` × 3 on both channels, high-pass 120 Hz (Q 0.707), peak −3 dB at 3 kHz (Q 0.9), high shelf −4 dB from 8 kHz; measured with noise in Max: −14 dB at 50 Hz, −3 at 120 Hz, flat 0.5–1 kHz, −3 at 3 kHz, −4 at 14 kHz. Then the limiter: peak follower, 4ms look-ahead, soft knee above 0.891, hard guard at ±0.98; sample-transparent below the knee.

`set_fx_depth <0..1>` scales the whole arc (default 1, 0 = bypass, sample-identical to plain playback).

## What Makes the Ghost Answer (`ss_recall_logic.js`: `on_voice()`, `voice_answers()`)
She sings; she does not play. The accompaniment is a pre-recorded loop, and the ghost answers her voice, not a keyboard.
- **Phrase ends.** `ss.listener` runs a level gate that follows this performance; when her voice has been away for `PHRASE_GAP_MS` (400ms, `set_phrase_gap <ms>`) the last segment is marked as ending a phrase (`seg_ready … 1`).
- **How readily, by act.** 1: never — the ghost listens and remembers, it does not sing. 2: every phrase she ends. 3: any new segment may bring an answer over her singing, at most one per bar (3.5s). 4: every phrase she ends, and on its own when she is silent. In ablation every condition answers each phrase end.
- **Harmony in force (`current_pcs`).** The MIDI chord if one arrived recently (within max(4s, 1.5 × the chord spacing)) — in performance a silent MIDI clip on recall's track that loops with the backing; otherwise the pitch classes of the phrase she just sang. MIDI always sets the harmony; it triggers a recall only with `set_trigger chord|both` (default `voice`).
- The harmony clip should hold plain triads even when the backing plays extended chords: a 5–6 note chord covers most of the scale, so the query barely discriminates (TIV distance between neighbouring chords about half) and the sieve has nothing to take away.
- In Live the vocal track's Monitor must be **In**, or the devices hear nothing.

## Aligned Recall (`aligned_tick()`, `tag_segment()`; `set_align <0|1>`, default 1)
The accompaniment is a loop, so a phrase belongs to a place in it. With the chord clip running (and not in ablation), the ghost brings a phrase back **only over the chord it was sung on and at the same offset from that chord's onset** — on the harmony and on the pulse by construction, never at an arbitrary moment.
- Every chord of the clip is stamped (`chord_onsets`, wall-clock ms since `clear`); every segment is tagged with the chord in force when it began and its offset into it (`seg_chord`). A segment's timestamp is its position in the recording, which starts at `clear` too. `elapsed_ms` is not used here: it only has the 100ms resolution of the autonomy clock.
- An answer is *owed* when she ends a phrase or when the ghost sings on its own; it is paid by an available phrase whose place still lies ahead under the chord now sounding (checked at each chord and every 100ms, started by a `Task` at the exact offset). Nothing of hers at this place of the loop → the ghost waits.
- **Which of her returns (`which_self`): the memory runs backwards.** Act 2 the newest phrase at that place (what she sang a loop ago); act 3 the one least like what she is singing now (most like it below autonomy 0.5, by `desc_distance`); act 4 the oldest — the ending is made of the beginning.
- **Thin while she sings**: one phrase at a time, gain 0.3, no layering, no random gain. **Thick only when she has stopped in act 4** (8s without her voice): up to 3 phrases at once, gain 0.36 each.
- This path replaces strategy selection, layering and beat sync for these recalls (logged as strategy `h`). Without a chord clip, in ablation, or with `set_trigger chord|both` / `set_align 0`, the older paths below apply.
- Not yet verified in Live: the offset between `clear` and the first sample recorded, which shifts every phrase by the same amount.

## The Song's Form: Autonomy as a Distance (`ghost_units()`, `form_at()`; `set_form <bars…>`)
The melody is strophic: A | A | A B | A B (8, 8, 16, 16 bars over a 4-bar loop, 4 bars of rest before each). Each loop pass of a strophe is one **unit** of the melody (0 1 for A, 2 3 for B). Loops are counted from the chord that opens the clip; every segment is tagged with its unit and strophe (`seg_chord[id].unit / .section`). The act decides which unit the ghost draws from, relative to the unit she is singing now — all units lie over the same chords, so every choice stays aligned:

| Act | Unit it sings (preference order) | What is heard |
|-----|----------------------------------|---------------|
| 2 | the same unit | unison with her earlier take of the line she is singing |
| 3 | `u^1`, then `u^2`, then `u` | one loop away: a canon with herself; under a line she sings for the first time, the old line |
| 4 | `u^2`, `u^3`, `u^1`, `u` | half a strophe away: already in B while she is in A, back at the beginning when she reaches B |
| after the last strophe | 2 loops (8 bars), any unit in an order it draws per loop; then one held note | it sings on its own from the earliest takes; its second loop comes to one pitch and the middle; on the next downbeat it holds one note of hers and lets it die away: the piece ends itself |

- Rests between strophes: acts 2 and 3 return the last line of the strophe just sung, forwards and at her pitch (the words layer is off), act 4 begins unit 0 before she does.
- **The ending** (`ending_units()`, `closing_note()`; `set_ending_loops <n>`, default 2): after the last strophe the ghost sings `ENDING_LOOPS` loops, any unit in an order drawn once per loop. On the last bar of the ending (bar 72 of the song; `ending_last_bar()`, by time, since the loop's last bar may hold two chords) it holds one held note of hers (`held_note()`): the root of that chord, else its fifth, else its third, by purity; its attack skipped, gain 0.7 × `set_ghost_gain`, centre and forward, fading over 75% of its length (`/ss/log/close <seg_id> <pc> <purity>`, source `close`). Then nothing. Stopping the transport does not fade the closing note (`hush(true)`); the mute and the runaway guard do. Asked for after the first run in Live: 16 bars on its own were too long. **Since the fourth take on 2026-11-30 the ending is at her pitch** (`set_ending_parts 1` brings back the three parts above and below): the moved pure tones, tracked from phrases whose pitch was read wrong, sounded atonal. The pure tones are at most half (`ENDING_GHOST` 0.5) so half of her voice stays. If no held note is clear enough for the closing, the longest phrase whose strongest pitch class is a chord tone closes instead. Since 2026-11-30 (her words: bar 73 is only room for tails): nothing new begins in bar 72 but the closing note, every return is cut to end, with a fade, before bar 73 (`ending_ends_ms()`), and the closing note lasts at most two bars.
- Within the chosen unit `which_self` still decides which take (act 2 the newest pass of the loop, act 3 by descriptor distance, act 4 the oldest pass) — by loop pass, not by timestamp, or the later half of a bar would always win.
- **No chops** (`MIN_RETURN_MS` 1200, 2026-11-30; her words: avoid the very short cuts, they sound strange): a phrase whose whole span is shorter than 1.2 s never returns; act 4's shortening keeps at least 1.2 s (`SHORT_MIN_MS`); an inner-voice note lasts at least 1 s (`NOTE_MIN_MS`, 800 ms of it sounding).
- **A phrase returns whole** (`phrase_span()`): the listener cuts at onsets, so a sung phrase is several segments; from the chosen one the return runs on through the segments that follow without a gap (≤60ms) up to the phrase end, 8s at most, on one voice. Its later segments are busy until it ends and cannot return on top of it.
- No associative jump while aligned: it lands off its place in the loop.
- `test/` cannot hear this. To read what the ghost would do over a whole take, run a simulated take through the logic (her phrases per bar, the chord clip, the act times) and print each return by loop, bar and source strophe — do this after any change to the rules above.
- Phrases recorded outside a strophe (introduction, rests — usually leakage) have no unit and never return.
- Thick needs the form to have ended as well as her silence, so it cannot happen in the rest before the last strophe.
- **Loops are counted from Live's song position** (`songpos <bars> <beats>`, `p inputs`: `metro 4n` -> `transport` -> `pack` -> js, at every beat; `song_loop_at()`): bars 1-4 are loop 0. It does not depend on when the take started or on which chord came first — on 2026-11-30 the take started mid-song, the first chord heard was G, and the ending ran a bar over. **The song must start at bar 1 of Live's arrangement / transport.** Without a position (older than 4 beats, transport stopped) the loop falls back to chord counting: opened by the first chord if it comes within 1 s of the take (`OPEN_LATE_MS`), otherwise by the chord within half a beat of a loop boundary of the beat clock.
- `set_form 0` turns the form off (any unit may return — the earlier behaviour); `set_form 4 8 4 8 4 16 4 16` is the default; `set_loop_bars <n>` (default 4). The clip must start with the take: a first chord up to 500ms before `clear` still opens the loop.
- `set_align_shift <ms>` moves every return later (+) or earlier (−), to trim the recording offset by ear.
- `/ss/log/form <seg_id> <loop> <her_unit> <its_unit> <its_strophe> <offset_ms>` is written for every aligned recall.

## A Part of Its Own (`harmony_shift()`, `harmony_role()`; `set_harmony <0|1>`, `set_ghost_gain <0..4>`)
The ghost does not only repeat her (her words after the first run in Live: it was too faint and "only repeats what I sang"). A returning phrase can be sung at an interval, chosen per phrase so that as much of it as possible lands on the chord in force; what still lies off the chord is thinned by the sieve, with the conflict measured on the moved phrase.
- Roles: act 2 **below** her (−3, −4 or −5 semitones; at her pitch while the shadow is in unison); act 3's canon at her pitch (a part a fourth to a sixth below, `set_canon_part 1`, sounded strange in the fifth take on 2026-11-30); act 4 at pitch (the lead); after the last strophe the takes that sound together take three parts — at pitch, above (+3, +4, +5), below. Her recorded voice is only ever moved **down**; above happens only where the pure tones have taken over.
- `harmony_shift` picks, among the role's intervals, the one with the best `chord_fit` (share of the moved chroma on chord tones minus semitone clashes); 0 without chroma or without a harmony in force, with `set_harmony 0`, at `fx_depth 0` and in ablation.
- **Formants kept** (since 2026-11-30; she heard `pitchshift~` as coarse and noisy). The js sends `harm <semitones>` before `jump`, and after `ramp` `hseg <start_frame> <frames> <rate 1|-1> <position_ms> <-erode>`. `ss_voice` `[p harm]` copies the phrase out of `ss_corpus` into the voice's own `buffer~ #0_hb` and adds `ss_corpus_p` × −erode (`fluid.bufcompose~`, blocking; about 5 ms for 5 s), then `groove~ #0_hb @timestretch 1 @mode monophonic @quality best` plays the copy: `pitchshiftcent` = 100 × harm, `formant` = 2^(−harm/12) × 1.026 (the formants put back, and 2.6% over: her choice of the "thinner" version, 1.37 at −5). The onset closes the shifted path; the copy opens it (30 ms, about 10 ms after the onset). At harm 0 both shifted paths are closed and the words stage passes × 1. A returning phrase is not started early (`place.late` 0). A moved phrase has no grain cloud (`smear` 0: the cloud reads the memory at her pitch) and its erode does not ramp in.
- **Never let `groove~` read a buffer that `record~` is writing** (or that is written to every 100 ms): with timestretch on it stalls Max's main thread — delays, metro and the UI stop while audio runs on (measured 2026-11-30 in Max 9.0.9, several times). Hence the private copy. One overwrite of a buffer `groove~` is playing (the next recall on the same voice) is fine. Measured in Max: -3 and -5 semitones within 1 dB of the unshifted level; pitch down, spectral centroid not lowered.
- Gains: thin 0.7, thick 0.55 per voice, both × `set_ghost_gain` (default 2, up to 4). A recorded phrase sung at an interval is × 1.4 (`HARM_GAIN`). Raised twice after she found the ghost too quiet in Live; `[p master]` limits the sum.
- `/ss/log/fx` has `harm` as its last column, after `conflict`.
- This is transposition, which the Reflexive Looper also does; do not describe the piece as "never transposes" any more. What stays ours is the order of relations in the form and the sieve depth following the conflict that remains after the move.

## Five Dimensions of the Arc
Her frame for building the sound (2026-11-23): timbre, density, space, spectrum, material. What each act does in each:

| | I Mirror | II Trace | III Wall | IV Departure | after the last strophe |
|---|---|---|---|---|---|
| timbre | — | the words thin on the earlier take (`erode`); the shadow is untouched | the body thins toward the chord (sieve, at most 0.55) | pure tones take over part of the voice | tones at most half |
| density | 0 | 2: the shadow and the take of a strophe ago | 2: the canon and the inner voice (a third line with `set_wall 1`) | 2: the lead and the inner voice | up to 3, then one held note |
| space | — | the shadow beside her, dry; the earlier take across the room | alternating sides, mid-depth, crossing | far to one side, receding | the whole width, then the middle and forward |
| spectrum | — | at her pitch; the earlier take dark with distance | at her pitch, thinned to the chord | at pitch, top lost with distance | at her pitch |
| material | — | whole phrases; in the rest the last line again, forwards | whole phrases in canon, and single held notes re-harmonised (inner voice) | the oldest takes, leading her; the inner voice; phrases shortened to 1.2 s at least | two loops in a drawn order, then one held note |

- **The rest answers forwards** (2026-11-30: backwards, shifted down and sieved, the rest after the first strophe sounded strange): the line of the strophe just sung returns at its place, forwards (`set_rest_backwards 1` brings the reversal back), at her pitch (harm 0) and not sieved (`place.noring`). What follows describes the reversal as designed.
- **Reversed rest** (`reverse_rest()`, `set_reverse <0|1>`, default 1): in the rests of acts 2 and 3 each phrase of the strophe just sung returns in its own window of the loop, played from its end to its beginning (`jump end`, `ramp start`), so it swells into the attack it began with. One is always owed while the rest lasts (source `reverse`). The words layer, if on, takes these rests instead.
- **Time: act 4 wears down** (`shortened()`, `set_shorten <0|1>`, default 1; since 2026-11-30 never below 1.2 s, so it no longer reaches a single note: a 2.6 s phrase sounds for 2.6, 2.3, 2.1 and 2.1 s): while she sings the last strophe the lead keeps less of every phrase on each pass of the loop — all of it, 60%, 35%, then one note (the first segment, at most a quarter of the phrase, at least 500ms). Passes are counted from its first return inside a strophe in act 4. The cut goes to the end of a note if one ends within 12% of the phrase from it, otherwise it falls inside a note. **Never a hard cut**: the voice plays on past the kept part into what was cut and fades over that margin (600ms at most; `place.release` replaces the usual 180ms release), so the next note is still heard as a trace. The cut notes stay busy and do not return on their own. The reversed rests, the thick ending and the strophe the ghost sings alone are whole. In the simulated take a 2.6s phrase sounds for 2.6, 2.0, 1.5 and 1.3s over the four loops. `fresh()` in the tests turns it off; its test passes through `set_shorten 1`.
- **Movement** (`movement()`, `set_motion <0..1>`, default 1): a return keeps its place only as a starting point and moves over its length — the reversed line of a rest **approaches** (from 45% of its gain to all of it, 60% of the way to the middle, so the swell of the reversal and the approach arrive together on the attack), the canon of act 3 **crosses** (0.25 towards the other side), the lead of act 4 **recedes** (0.12 further out, down to 60%) — both doubled on 2026-11-30, with the canon's width 0.6 and the lead's 0.5 (were 0.4 and 0.3), when she asked for acts 3 and 4 richer. The shadow, the inner voice and the ending stand still. Done with a second breakpoint on the gain `line~`s (`gainL <v0> <attack> <v1> <glide>`; the glide ends where the release begins), so no patch change; phrases under 600ms do not move; `far` stays latched at the onset. Needs `set_space 1`. Not yet checked in Max that the four-element list reaches `line~` through `route` and `s`/`r` intact.
- **Chance, held on a lead** (`stray()`, `stray_p()`, `set_chance <0..1>`, default 1): where the ghost chooses by a score — the interval of a part (`harmony_shift`, `shadow_interval`) and the note of the inner voice (`inner_choice`) — it takes the second best with probability `0.1 + 0.2·s(0.3, 0.8, a)`: one time in ten beside her, three in ten at full autonomy. Only if the second best is nearly as good (chord fit within 0.15, inner-voice cost within 0.8), so chance never buys a clash. The same place in the loop then does not always get the same answer, and she can predict the ghost less the further it is from her. Off in ablation and at `fx_depth 0`. `test/recall.test.js` `fresh()` sets it to 0; tests of chance pass `{ chance: true }`.
- **Wall** (`set_wall <0|1>`, default 0 since the inner voice: with it act 3 already has two parts of hers): in act 3, inside a strophe, the phrase that returns brings a second one from another unit that begins within 600ms of the same place, × 0.7, source `layer`; `spatial_place` puts it on the other side.

## The Inner Voice: Her Notes, Its Line (`inner_voice()`, `inner_choice()`; `set_inner <0|1>`, default 1)
The chords repeat, so a held note she has sung can be heard again under a chord it was not sung on: the same C is the third of A minor, the seventh of D minor, the root of C. In acts 3 and 4 (act 4 since 2026-11-30), inside a strophe, at each chord of the clip the ghost takes one held note of hers that is a tone of that chord and holds it until the next chord. Chord after chord this is a line she never sang, made only of notes she did; nothing is transposed.
- **A held note** (`held_note()`): a ready segment of at least 1000 ms whose chroma has ≥ 0.3 of its energy on one pitch class (0.4 and 600 ms before 2026-11-30: with her real chroma no note passed, and the inner voice never sounded in the take). The first 20% (the attack and its consonant) is skipped; it enters over 150ms. Her held notes are shorter than a bar, so a chord of 2.4s or more takes two notes, the second from its middle (or as the first ends): the line moves in half bars. `set_note_purity <0.2..0.9>` moves the threshold; `/ss/log/inner <seg_id> <pc> <purity>` is written for each note, so a take's log shows whether her real notes pass it (not yet checked against real chroma).
- **Which tone** (`inner_choice()`): cost = voice leading from the note held before (a step of 1–2 semitones 0, a held common tone 1, a third 0.8, wider 0.4 per semitone) + function (third 0, seventh 0.5, fifth 1, root 1.5; the seventh is the one in the loop's own scale, `chord_tones()`) + 3 falling to 0 over 45s if this segment was just used − purity. Octaves are unknown from chroma, so distance is by pitch class.
- Gain 0.6 × `set_ghost_gain`, on the side opposite the ghost, mid-depth and wide. Logged with source `inner`. Runs through the act 3 processing like any recall (the note is a chord tone, so the sieve leaves it nearly whole).
- Depends on her melody having held notes; with none that fit the chord, that chord has no inner voice. `tools/simulate_take.js` sings a moving figure and a held note in each bar and prints the inner line by note name, the shadow, and how many voices sound at once (3 of 8 at most, none stolen, in the default take).
- Using a performer's own recorded material for harmony has precedent (corpus-based concatenation; the Reflexive Looper); not checked whether re-harmonising single notes under a repeating loop by voice leading does.

## Bound to the Music (`clip_take()`, `music_stopped()`, `hush()`)
A take that runs with the chord clip belongs to it. When the chords stop coming (`midi_fresh()` false) or no `beat` has arrived for 2.5 beats (the transport stopped; `beat` comes from `metro 4n` on Live's transport), every sounding voice is faded over 250ms, pending returns are dropped, and nothing new starts — not aligned returns, not the shadow, and not the older free paths (answers at phrase ends, proactive recall), which used to take over once the chords went stale and went on echoing after the song. Her words: no echo once the music has stopped. Without a chord clip in the take (or in ablation, `set_align 0`, `set_trigger chord|both`) the older paths behave as before.

## Space: Far in the Memory Is Far in the Room (`spatial_place()`; `set_space <0|1>`, default 1)
She is in the middle, close and dry. Each of her other selves stands where its distance from her in the song puts it:

| Self | Pan | Depth | Width |
|------|-----|-------|-------|
| shadow (what she sings now, act 2) | just beside her, on the ghost's side | 0 | 0 |
| the take of a strophe ago (act 2) | the far side, 0.5 ∓ 0.46 | 0.95 | 0.8 |
| the canon (act 3) | alternating sides, ±0.36 | 0.45 | 0.6 |
| the lead (act 4, the oldest take) | far on the ghost's side | 0.75 | 0.5 |
| the ending, three parts | centre, right, left across the whole width | 0.55 | 0.5 |
| the ending's last line | all three within ±0.06 of the centre | 0.15 | 0.2 |

An older take stands up to 0.1 deeper. **Tonal distance is spatial distance:** the conflict of the phrase with the chord now sounding (the number that sets the sieve depth) also pushes it out (pan offset × (1 + 0.5·conflict)), back (depth + 0.3·conflict) and wide (width + 0.3·conflict) — one measure decides which phrase returns, how much of it is left, and where it stands. Mapping tonal measures to spatial behaviour has precedent (Graham & Bridges 2015, multichannel guitar); what is ours is tying it to the same score as retrieval and filtering. Depth: direct gain × (1 − 0.2·depth), reverb send + 0.3·depth (capped 0.45), and `far <0..1>` to the voice (sent after `src`, before `jump`) for the loss of top with distance. `[p far]`: two one-pole low-passes in series, −3dB point 16kHz × (3.5/16)^far (measured at far 1: −2.9dB at 3.5kHz, −8.6dB at 7.5kHz, −16.5dB at 16kHz); latched at the recall's onset and switched out at 0, which nulls against the voice without it. No pre-delay: it would move the direct voice against its double, the sieve and the reverb. Width: the level of the late dark double on the opposite side (`mirror`, at least 0.5·width). Off in ablation and at `fx_depth 0`; these returns then use the older `placement()`.

## The Shadow: the Nearest Self (`phrase_begin()`, `phrase_stop()`; `set_shadow <0|1>`, default 1)
**At her pitch** (`set_shadow_unison <0|1>`, default 1, since the third take on 2026-11-30: a part under her, fixed or following her notes, sounded strange; she wanted the voice that sticks to hers). The shadow is unshifted — her own voice about 40 ms behind her, beside her — and the earlier take of act 2 returns at her pitch too, set apart by space instead of harmony: on the far side of the room (pan 0.5 ∓ 0.46, depth 0.95 — the darkest `far`, the most room — width 0.8; made more pronounced after the fifth take, at her request), while the shadow stands beside her, dry. With `set_shadow_unison 0` both are parts under her as below.

**It follows her notes** (`her_note()`, `follow_interval()`; `set_follow <0|1>`, default 1; only with `set_shadow_unison 0`). A fixed interval moved in parallel with her and pulled her off pitch (her words, 2026-11-30: the parallel thirds made her want to drift). `ss.listener` runs `fluid.pitch~ @algorithm 2` on the input (`p onsets`, `speedlim 40`) and sends `her_note <midi>` on `ss_segment` once a note reads the same three times running (about 120 ms: a slide or the edge of a vibrato is not a note) while the gate is open (not in a rest). Recall ignores a note outside the loop's scale (`loop_pcs`), and keeps the interval it holds whenever it still lands on a chord tone — it changes only when it would fall off the chord (first take with following, 2026-11-30: C♯/D♯ read from her vibrato gave tritones for a tenth of a second). At each note the shadow takes a chord tone 3 to 9 semitones under her: a third costs 1.5 more than a fourth, fifth or sixth, and each semitone away from the tone it held costs 0.25 — a line of its own under her, not a copy a third down. A note outside the chord keeps the interval. The change is sent 60 ms later (`SHADOW_NOTE_DELAY_MS`: the note arrives about 60 ms after she sang it, the shadow sounds about 125 ms after her). Logged as `/ss/log/shadow <midi> <harm>`.

**The shadow keeps `pitchshift~`** (`[p harm]`, the second shifted path): it reads what is being recorded, which `groove~` cannot (see "A Part of Its Own"). So it has the shifter's timbre and its delay, 4096 samples (85 ms at 48k), reported out of the voice's message outlet → `set_harm_latency <ms>` (also what tells the status line the audio engine is on); the shadow is released that much later. In `[p harm]` the onset opens the shifter's path after its latency when harm ≠ 0; an `hseg` (only a returning phrase sends one) cancels that and opens the copied path instead. Turned off for one take on 2026-11-30; she missed it at once ("the sound used to stick to my voice"), so it is back as before.
Her words after hearing act 2: the harmony should start out close against her voice, and be richer. In act 2 the distance between her and the ghost starts at nothing: as soon as she begins a phrase (`ss.listener` sends `phrase_begin <start_samp>` on `ss_segment`), one voice plays what is being recorded now, read from `ss_corpus` a moment behind the recording, a third or a fourth below her. It follows what she does this time. The earlier take still returns at its place in the loop and takes a different interval from the same set, so act 2 is her and two lower parts — one of now, one of then. From act 3 there is no shadow: the ghost has left her side.
- The interval is chosen from what she sang over this chord in the same unit before (`expected_chroma()`), because the phrase itself is not analysed yet; −3 without such a take.
- Nothing may read ahead of the recording and the percussive part does not exist yet: `erode`, `smear`, `mirror` and `ghost` are 0 for this voice. It is released when the listener sends `phrase_stop` (her voice away for `PHRASE_GAP_MS`, the phrase open for 8s, or the take stopped), 8s at most.
- It is heard about 40ms (pre-roll) + scheduling + the shifter's 85ms after her — a shadow just behind the body, not a simultaneous harmony.
- Gain 1.0 × `set_ghost_gain`. Logged as segment `now`, source `shadow`; it is not a segment and never counts as recalled.
- **With loudspeakers this can feed back** (her mic hears the shadow, which is recorded and shadowed again, a third lower each time). Rehearse on headphones first; `set_shadow 0` turns it off.
- Not in ablation, at `fx_depth 0`, with `set_harmony 0`, or with `set_trigger chord|both`.

## Guards: Its Own Sound Coming Back (`leak_test`, `in_level()`, `shadow_scale()`)
Her words (2026-11-28): no howling, no junk. With loudspeakers the microphone hears the ghost, and two things follow that software cannot undo: the shadow re-records and re-sings itself (a third lower each time), and whatever the ghost sings is remembered together with her voice and returns later. What the logic does about it:
- `ss.listener` sends `in_level <rms>` on `ss_segment` ten times a second, and a second `phrase_stop` when a phrase has stayed open for 8s (`PHRASE_LONG_MS`): feedback holds the gate open, so without it the shadow would never let go. The shadow itself lasts 8s at most.
- **`leak_test`** (the `leak_test` button on the device; soundcheck, REC on, one line sung, then silence): the newest phrase is played at the shadow's level and the level at the microphone is divided by the level the phrase had when she sang it. That is the loop gain; it is kept across takes (`leak_reset` forgets it) and logged as `/ss/log/leak <seg_id> <loop_gain> <shadow_scale>`.
- The result is shown on the device under the ablation row (`leak <dB>: shadow on | at n% | OFF`; `p form` routes `leak` to it), and so is a runaway.
- Calibration (Max 9, 2026-11-28, shadow output fed back into the recording, sample source): loop gain 0.7 dies within 1s; 1.4 rings as a falling cascade for 3 to 5s; 2.8 runs away and is held at -1 dB by the limiter. Pitching down and the 85 Hz high-pass stop it only below about 1.
- `shadow_scale()`: not measured or loop gain <= 0.25 (`LEAK_SAFE`) -> the shadow at its own level; up to 0.5 (`LEAK_OFF`) -> turned down so the loop gain stays 0.25; from 0.5 -> no shadow.
- **Runaway** (last resort in a take): input above 4 x her loudest of act 1 (the ghost is silent there, so that level is hers) for 300ms while a ghost voice sounds -> everything is faded (`hush()`), the shadow stays off for the take, `/ss/log/guard runaway <rms> <her_peak>`.
- Not guarded: the ghost's sound in the memory. On loudspeakers every phrase she sings over the ghost is stored with the ghost in it. Only isolation helps (in-ear monitoring, a close directional microphone, the ghost kept out of her wedge).

## On Stage (`status_now()`, `set_mute`; README "On stage")
- **Status line** on `ss.recall`, second row: the first thing missing, in the order it has to be fixed (listener, sound at the input, autonomy clock, audio engine, transport, chord clip), else `ready: press play` or `running: act N`. The audio engine counts as on once the voice patch has reported its shifter latency at all (`harm_reported`; a latency of 0 counts). Checked on every `in_level` and autonomy tick, sent (`status <text>` out of outlet 3, routed in `p form`) only when it changes, and again on load.
- **`mute`**: a `live.text` (MIDI-mappable) -> `p controls` -> `set_mute`. On: `hush()`, and `play_now` starts nothing but the leak test. It is a Live parameter and is saved with the Set; the status line says `GHOST MUTED`. Never wire `live.thisdevice` to it (a bang toggles a `live.text`).
- **Panels** (presentation view, what Live shows; captures in `docs/panels/`, kept local and not in the repository). One 8 px grid, labels above controls, Ableton Sans Medium at 8 / 10 / 14 pt, every colour a Live theme name (`themecolor`: `live_lcd_*` strips, `live_control_*` controls, `live_record` for REC and MUTE), hairlines as `live.line`. `ss.listener`: IN meter, RECORD (the same `live.toggle`, transparent when off over a grey square with a `live_record` dot, two background panels with the dot first in the box list so it is in front; filled red when on), STATE LCD (READY / RECORDING, from the REC toggle), SEGMENTS LCD, AUTO. `ss.autonomy`: ACT as one row of four tabs (I II III IV, names under them; lit from the js through `[- 1] [prepend set]`, act I lit at load by `loadmess set 0`, display only; a click sends `act N`) and AUTONOMY as a display-only bar with ticks at 0.15 / 0.45 / 0.70 / 0.95. `ss.recall` (devicewidth 440): STATUS LCD with MUTE beside it, FORM LCD with the strategy in force, VOICES as 8 `led`s from `voices <mask>`, OUT meter, a GHOST GAIN / HARMONY (OFF / ON) / LEAK TEST row (a `textbutton` MEASURE bangs the `leak_test` message box; in `p form` `[regexp ^leak:?.(.*)]` drops the `leak` prefix for the LCD, the js text is unchanged), and a RESEARCH strip (strategy and ablation as button-mode `tab`s into the existing message boxes, SYNC, SHIFT).
- Display objects are plain Max `tab`, `multislider`, `led`, comments and `live.meter~`: none is a Live parameter, so nothing new is restored or sent when the Set loads. A `live.tab` for the act or the strategy would send its saved value at load and force an act or pin a strategy. The research tabs are in button mode: they keep no selection and send only on click.
- A Live Set keeps a path to each `.amxd`: after `tools/make_amxd.py`, reopen the Set. Never *Collect All and Save* the show Set.

## The Words That Left (`words_rest()`; `set_words <0|1>`)
What erode takes from the ghost's voice is not thrown away. In the rests between strophes, acts 2 and 3, the ghost returns only the percussive part of the strophe she has just sung (`src 1` → the voice plays `ss_corpus_p`): her consonants and breaths, each phrase at its own place in the loop, unprocessed, on the side opposite the ghost, gain 0.7 × `set_ghost_gain`. One is always owed while such a rest lasts, and what is still owed when the rest ends is dropped. The first sound the ghost makes in the piece, in the rest after the first strophe, is therefore her words without her. Only segments whose percussive part was written (`p_ok`) can return this way. Logged with source `words`. **Off by default** (`set_words 1` turns it on): in the first run she heard it as noise in the rest. With it off, act 2 rests are silent and act 3 lets the last line ring.

The ending's last line (unit 3 after the last strophe) is sung by all takes at pitch, not in three parts: takes of the same note differ by a few cents, and as pure tones they beat slowly against each other.

## Subtractive Harmonization (`fx_params(a, depth, conflict)`, `harmony_conflict()`)
**In an aligned take there is no clash to fix** (her words, 2026-11-30: a clash with the chord should not exist). A phrase returns only over the chords it was sung on, so it cannot clash with them. The logs of the seven takes of 2026-11-30 agree: over 423 returns the conflict score lay between 0.58 and 0.74 (mean 0.69, sd 0.02) — it reads the non-chord notes of her own melody, not a clash, and since `s(0.15, 0.6, conflict)` is 1 from 0.6 it acts as a constant: the sieve sits at `SUB_TOP` and the spatial push is the same for every phrase. Do not describe the piece as correcting clashes, or the score as deciding depth or distance; describe the sieve as act 3's thinning toward the chord and the place as given by the voice's role. The code is unchanged (the sound is frozen). What follows is the design as written.

Fit by taking away: a recalled phrase is first given its interval, if its role has one (see above), and whatever then does not fit the harmony in force is not corrected note by note — what lies off the chord is attenuated by the chroma sieve, the more the less it fits. The retrieval criterion becomes the depth of processing. (A pitch-class mask, not a harmonic one: an off-chord note keeps the partials of its own that land on chord pitch classes. It thins the voice toward the chord; it does not re-voice it. The mask itself is established practice — see the research notes, §0-quater; what is ours is the coupling of conflict to depth.)
- `conflict = 0.5 × min(1, compute_conflict(chord, phrase)) + 0.5 × clamp((off − 0.35)/0.45, 0, 1)`, `off` = share of the phrase's chroma outside the chord. No harmony in force → 0.
- `ring = base(a) + (SUB_TOP − base(a)) × SUBTRACT × s(0.15, 0.35, a) × s(0.15, 0.6, conflict)`; `base(a)` is the act 3 mapping in the table below and stays the floor. Act 1 takes nothing away. The deepest is 0.55 (`SUB_TOP`, lowered from 0.8 on 2026-11-30 so acts 3 and 4 keep more of her body; she asked for them richer): the direct voice stays at 0.83 — at 1.0 only the sieve sounded, and on its own it is thin and whistling.
- `set_subtract <0..1>` (default 1; 0 = autonomy only). `fx_depth 0` and ablation make it 0. The conflict is the last column of `/ss/log/fx`.

## Ablation Mode
`ablation <r|a|h>` puts recall into one experimental condition with a single message: strategy pinned, `fx_depth` 0, one layer, no proactive recall or continuation, ghost centred, no random gain. Beat sync is left as it is (the same for all three). `ablation off` restores the previous settings and `strategy auto`. With it on, the three conditions send identical messages to the voices except for which segment is chosen (asserted in `test/recall.test.js`). Never compare R/A/H runs made without it.

`/ss/log/config` is written on load, on `clear`, and whenever one of these settings changes, so the log itself says under which condition each recall happened.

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
- `/ss/log/recall <seg_id> <strategy> <voice> <autonomy> <pan> <dur_ms> <tension> <source>` — source ∈ chord | proactive | assoc | layer (extra voice of a layered recall) | fallback (harmony query had no playable hit, random was used — do not count as harmony-aware). Strategy and source are fixed when the recall is queued, not when it plays
- `/ss/log/fx <seg_id> <voice> <fx_depth> <smear_ms> <0> <send> <erode> <0> <mirror> <ring> <ghost> <conflict> <harm>` — and the voice gets `src <0|1>` after `harm` — processing applied to that recall (columns 5 and 8 were shadow and dissolve; kept as 0 so older logs line up)
- `/ss/log/config <elapsed_ms> <ablation: off|r|a|h> <strategy> <pinned 0|1> <fx_depth> <max_layers> <beat_sync 0|1> <trigger voice|chord|both> <subtract>`
- `/ss/log/progression <elapsed_ms> <step> <pitch-class bitmask> <performer|ghost>` — each chord she plays, and each step the ghost takes on its own
- `/ss/log/act <prev_act> <new_act> <name> <autonomy>`
- `/ss/log/autonomy <autonomy> <act> <vocal_density> <silence_ms> <dynamics>`
- `/ss/log/onset <seg_id> <start_samp> <length_samp> <timestamp_ms> <count>`
- `/ss/log/analysis <seg_id> <chroma_frames> <chroma_bins>`
- `/ss/log/descriptors <seg_id> <rms> <zcr> <crest> <entropy> <flux> <dur_ms>` — timbral descriptors
- `/ss/log/memory <elapsed_ms> <act> <autonomy> <origin> <recent> <immediate> <available>`

## Key Principles
- Song-first: engineering serves the 3-5 minute piece, not the other way around.
- Anti-looper: if a looper could do it, redesign.
- No discrete GPU, no neural inference.
- Vear Type 5-6 boundary: autonomous decisions via rules, not learning.
