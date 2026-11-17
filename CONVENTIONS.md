# Second Self — Project Conventions

## What This Is
A live performance: singer + a "ghost" assembled during the song from their own recorded voice. Three M4L audio devices. Sound only — the visual layer (silhouette projection in Jitter) was dropped on 2026-11-17; do not plan for it or describe the piece as audiovisual or "mixed reality". No discrete GPU, no neural inference (M2 MacBook Air).

Boundary for all sound design: **everything that sounds is driven by the voice recorded that night or by the chords being played** — transformation and resynthesis are allowed as long as the result is still recognizably the same voice; no pre-made samples, no unrelated synthesis, no generated material. The timbral arc removes one layer of form per act (words → body → the voice itself; 离形得似).

## Code Layout
- `m4l/` — flat on purpose: Max resolves `js <file>` and `poly~ <abstraction>` relative to the device, so logic files stay next to their patches.
  - `ss.<name>.maxpat` = M4L device, `ss_<name>_logic.js` = its logic, `ss_<name>.maxpat` = abstraction used by `ss.recall`: `ss_voice` (`poly~ ss_voice 8`; `[p sources]` → one subpatcher per act: `[p I_mirror]`, `[p II_words]`, `[p III_body]`, `[p IV_voice]` → `[p output]`), `ss_sieve` (`pfft~ ss_sieve 4096 4`, the chroma sieve), `ss_reverb` (`poly~ ss_reverb 1`, MSP feedback delay network). `[p master]` in `ss.recall` is the output limiter. All visible MSP patching — no `gen~`.
  - `ss.listener` (Audio Effect), `ss.autonomy` (Audio Effect), `ss.recall` (**Instrument** — it takes MIDI, so it must sit on a MIDI track).
- `test/` — node test suite. `max_stub.js` fakes the Max globals, `load.js` runs a logic file in a `vm` context. `patches.test.js` checks the `.maxpat` files themselves (valid JSON, patchcords in range, referenced files present, every message wired into a `js` has a function, no `gen~`). Run `node --test 'test/*.test.js'` after any JS **or patch** change.
- `docs/` — project brief, research notes, NIME skeleton.
- `tools/osc_logger.py` — OSC → CSV.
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
- Voice processing (`ss_voice`, `ss_sieve`, `ss_reverb`): MC wrappers, classic MSP and FluCoMa only (verified in standalone Max 9.0.9; **not yet run inside Live**). `poly~ ss_voice` has 5 outlets (1/2 direct, 3/4 → `ss_reverb`, 5 → `ss_sieve`). Rules that keep it clean:
  - `fx_depth 0` must stay sample-identical to the dry reference (`play~` with a 30ms signal-rate fade). Every process either adds with gain 0 or crossfades as √(1−x²)/x, so at 0 nothing but dry passes. The sieve is a send; the voice itself never goes through `pfft~`.
  - Every per-recall amount (`mirror`, `erode`, `ring`, `ghost`, `smear`, `send`) must **jump** to its new value when a recall starts — ramping from the previous recall's value leaks the old state into the new phrase.
  - Gains go through signal-rate `line~`, never `line` → `*~` (that steps every 5ms). A stolen voice is faded for 5ms before the new phrase starts.
  - Grain offsets are latched (`mc.sah~`) while the grain's window is at zero; never change them mid-grain.
  - Per-channel constants in an MC cord: `mc.sig~ @chans N` + `setvalue <chan> <v>` (1-indexed); sum with `mc.mixdown~ 1 @autogain 0`. Voice-local parameters travel on `#0`-prefixed `s`/`r`.
  - `fluid.buf*` objects finish with `buffer <name>`, not a bang — put `[t b]` before chaining into another FluCoMa object, or the message retargets it.
  - **Never send `mute 0 1` to `poly~`.** Muting all voices at once locks them: later `mute <n> 0` is ignored and nothing ever sounds. Mute and unmute voice by voice (`mute <v> 1` on load/clear and 60ms after a release fade, `mute <v> 0` before playing).
  - `[*]` with no argument does integer math — write `[* 1.]`. `spigot` is a Pd object, not Max (use `gate`). `fluid.loudness~` outputs −inf on silence, which becomes NaN downstream — clip it. `reson~` at 0Hz blows up.
  - `test/patches.test.js` cannot see an object that fails to instantiate; in Max, walk the patcher and check for `jbogus` boxes after loading.
- `fluid.bufhpss~` takes ~60ms for a 4s segment, so it runs `@blocking 0`; its completion (`hpss_done`, 3s timeout) is part of the analysis queue. When a segment is fully analysed the listener sends `seg_ready <id> <p_ok>`, and recall only plays segments that are ready — otherwise `erode` would subtract the percussive part of an older take.
- `ss.listener` `start` clears the dataset and sends `clear` on `ss_segment`, because `record~` rewrites the buffer from frame 0 and `seg_N` ids restart. `stop <sync_pos>` synthesizes a final onset so the last phrase is stored.
- Max 8 `js` has no `require`/`include`. `chroma_to_tiv()` is therefore duplicated in listener and recall; `test/listener.test.js` asserts the two agree. Do not add a third copy — put shared logic in recall.
- The logic files are testable because every Max global they touch is stubbed in `test/max_stub.js`. If you use a new Max API in a logic file, add it to the stub.
- Note-value `metro` (e.g. `metro 4n @quantize 4n`) follows Live's transport inside M4L and does not fire while the transport is stopped — anything driven by it needs a time-based fallback.

## Signal Flow
```
ss.listener (vocal track) → record~ ss_corpus · onsetslice~ · bufchroma~ → ss_descriptors / ss_tree
  ├─ per segment: fluid.bufhpss~ (non-blocking) → percussive part written to ss_corpus_p at the same frames (for erode)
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
  segment / onset_notify / seg_chroma / seg_desc / seg_ready / clear, otherwise Max logs "no function" errors.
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

## Voice Processing (`ss_recall_logic.js`: `fx_params()`; `ss_voice.maxpat`)
**Leaving the form (离形得似): each act takes one thing away from the ghost's voice, and what is left is still recognizably her.** One continuous arc driven by autonomy `a`; `s` = smoothstep; every amount is scaled by `fx_depth`.

| Act | What leaves | Parameter | What it does | Mapping |
|-----|-------------|-----------|--------------|---------|
| I Mirror | nothing | mirror | a faint double on the opposite side: 22ms late, 3kHz low-pass, drifting about −8 cents | 0.35 × (1 − s(0.15, 0.45, a)) |
| II Trace | the words | erode | `dry − k·P`: the segment's percussive part (per-segment HPSS, sample-aligned) is subtracted, so consonants and breath fall away | 0.9 × s(0.15, 0.45, a) |
| III Wall | the body | ring | **chroma sieve** (`ss_sieve`, `pfft~` 4096): only the spectrum on the current chord's pitch classes passes, in every octave (σ ≈ 0.35 semitone); the direct voice yields as √(1−ring²). The chord decides not only which phrase returns but how it sounds | 0.85 × s(0.40, 0.70, a) × (1 − s(0.75, 1.0, a)) |
| IV Departure | the voice itself | ghost | a pure-tone double driven by the recalled recording's pitch and loudness (`fluid.pitch~`, `fluid.loudness~`); brighter when louder, breath noise at its pitch where there is no pitch; the voice yields as √(1−ghost²) | 1.0 × s(0.70, 0.95, a) |
| support | — | smear (ms) | a short grain scatter, act 2 only | 45 × s(0.20, 0.40, a) × (1 − s(0.50, 0.65, a)) |
| support | — | send | send into `ss_reverb` (8-line FDN); pulled back to 30% in act 4 | 0.35 × s(0.10, 0.80, a) × (1 − 0.7·s(0.82, 1.0, a)) |

Tried and removed, do not bring back without a reason: octave shadow, spectral dissolve and freeze (they added noise to the act 4 line), comb and `reson~` resonators for act 3 (comb teeth are too narrow for a voice with vibrato; `reson~` whistles).

`[p master]` on the device output: peak follower, 4ms look-ahead, soft knee above 0.891, hard guard at ±0.98; sample-transparent below the knee.

`set_fx_depth <0..1>` scales the whole arc (default 1, 0 = bypass, sample-identical to plain playback).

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
- `/ss/log/fx <seg_id> <voice> <fx_depth> <smear_ms> <0> <send> <erode> <0> <mirror> <ring> <ghost>` — processing applied to that recall (columns 5 and 8 were shadow and dissolve; kept as 0 so older logs line up)
- `/ss/log/config <elapsed_ms> <ablation: off|r|a|h> <strategy> <pinned 0|1> <fx_depth> <max_layers> <beat_sync 0|1>`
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
