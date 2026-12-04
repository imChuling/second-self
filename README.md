# Second Self: Learning to Leave

I sing an original song, and a second voice sings with me. It is made from nothing but my own voice, recorded during the same performance. At the start of the song it has nothing; a few minutes in, it has everything I have sung so far, and it uses that to move away from me. It starts right beside me and ends up singing on its own, and it is the one that closes the song.

Under the hood it is three Max for Live devices running in Ableton Live on an M2 MacBook Air. The second voice uses no neural network and no prepared samples. All of it is my voice from that night, moved in time and in the room.

Video: [Second Self, an introduction](https://youtu.be/G2TyYyDR-Zc) (3 min: the idea, the setup in Live, and the four acts).

## The idea in brief

The song sits on a four-bar chord loop that repeats under four verses. Since the loop keeps coming round, every line I sing lies over chords that will return, and the system is built on that.

`ss.listener` records me and cuts my singing into short phrases. Each phrase is tagged with the chord it was sung on and the point in that chord where it began. Noise and humming between verses are thrown out.

`ss.autonomy` follows how much and how loudly I sing and moves the piece through four acts. In each act the second voice is allowed a little further from me.

`ss.recall` brings an old phrase back only when its chord comes round again, at the same point in it. That is why it never needs pitch or timing correction: the phrase is back where it was first sung.

The four acts:

| Act | The second voice |
|-----|------------------|
| I | Silent. It listens and remembers. |
| II | Stays close. My voice about 40 ms behind me, right at my side, and across the room the same line from the verse before. |
| III | Sings a canon, the line one loop away from mine. Underneath, an inner voice made of single notes I held, each moved under a chord that contains it. |
| IV | Leads. It sings half a verse ahead of me, from my earliest takes, and slowly turns into pure tones. |
| After the last verse | Sings eight bars alone, then holds one long note of mine and lets it fade. The piece ends there. |

Every voice stays at my pitch. The acts differ in distance: how far back in the song a phrase comes from, and how far from me it stands in the room.

## Before you start

You will need:

- Ableton Live 12 Suite, or Standard with Max for Live. I recommend Live 12.3 or later, because it ships with Max 9 and that is where I tested the devices.
- [FluCoMa](https://www.flucoma.org/download/) for Max, version 1.0.9 or later. It is free.
- A microphone and an audio interface.
- Headphones or in-ear monitors for the singer. Speakers can work, but see step 5.
- A song: the chord loop as an audio file for the backing, and the same chords as a MIDI clip.
- Optionally Python 3, to log a take, and Node.js 18 or later, to run the tests without Live.

My song and backing are not in this repository, so you bring your own. The section on using your own song says which numbers to change.

## Reproducing the piece

### 1. Install FluCoMa

Download the Max package from https://www.flucoma.org/download/ and unzip it into `~/Documents/Max 9/Packages/` (or `Max 8` on Live 12.0 to 12.2). Restart Live.

To check that it worked, open any Max for Live device for editing, make a new object and type `fluid.onsetslice~`. A solid box means FluCoMa is installed; a dashed red one means Max cannot find it.

### 2. Get the code and build the devices

```bash
git clone https://github.com/imChuling/second-self.git
```

```bash
cd second-self
```

```bash
python3 tools/make_amxd.py
```

The script writes `ss.listener.amxd`, `ss.autonomy.amxd` and `ss.recall.amxd` into `m4l/`. Leave them in that folder, since each one loads its `.js` and `.maxpat` files from next to itself.

### 3. Set up the Live Set

Make a new Live Set with three tracks:

| Track | Type | Contents |
|-------|------|----------|
| Voice | Audio | Input from your microphone, Monitor set to **In**. Then `ss.listener`, followed by `ss.autonomy`. |
| Backing | Audio | Your chord loop, starting at bar 1. |
| Second voice | MIDI | `ss.recall`, and a MIDI clip with the backing's chords, looping from bar 1. |

You can drag the devices in from the `m4l/` folder in Finder or from Live's browser.

A few details decide whether it works at all. The voice track needs Monitor set to In; on Auto or Off the devices hear nothing. The chord clip makes no sound, since `ss.recall` only reads which chord is playing, and it should hold plain triads even if the backing plays richer chords. Set Live's tempo to the song's, because the second voice keeps time with Live's beat. Start the song at bar 1, because the system counts loops and verses from Live's song position.

Any sample rate is fine. To save the Set, use plain Save and avoid *Collect All and Save*: it copies the devices into the project folder, and after that a rebuild no longer reaches them.

### 4. Read the status line

The second row of `ss.recall` names the first thing still missing. Fix that and it moves on to the next one.

| Status line | Fix |
|---|---|
| `no input: load ss.listener on the vocal track` | Put `ss.listener` on the voice track, or turn the audio engine on. |
| `silent input: vocal track Monitor In?` | Set the voice track's Monitor to **In** and check the mic input. |
| `no clock: load ss.autonomy after ss.listener` | Put `ss.autonomy` on the voice track, after `ss.listener`. |
| `waiting for the audio engine` | Turn the audio engine on. |
| `no chords: start the chord clip on this track` | The transport is running but the chord clip is not. Start it. |
| `ready: press play` | All set. |
| `running: act N` | A take is running. |
| `GHOST MUTED` | MUTE on `ss.recall` is on. Switch it off. |

### 5. With speakers, measure the leak

On headphones you can skip this. With speakers the microphone picks up the second voice, which then gets recorded and sung back again, and that can feed back.

Do it once at soundcheck. Turn REC on in `ss.listener`, sing one line, stop and stay quiet, then press **MEASURE** on `ss.recall`. The LEAK TEST display then reads `shadow on` (safe), `at n%` (the closest voice is turned down) or `OFF` (it is switched off for the night). The result holds until you reopen the Set.

### 6. Perform

Leave **AUTO** on in `ss.listener`, as it is by default, so recording follows Live's transport. Press play from bar 1 and sing. Every press of play starts a clean take, with the memory, the acts and the clocks reset. `ss.autonomy` shows which act you are in; the acts change on their own and nobody needs to touch the laptop. Press stop at the end and the second voice fades within a few beats.

If something goes wrong, **MUTE** on `ss.recall` silences the second voice immediately. Map it to a foot switch with Live's MIDI map mode (Cmd-M on a Mac, Ctrl-M on Windows). Because it is saved with the Set, glance at the status line before a show to make sure it does not say `GHOST MUTED`.

### 7. Log the take (optional)

```bash
pip install python-osc
```

```bash
python3 tools/osc_logger.py
```

Start the logger before you press play. It writes one CSV file per kind of event into `logs/`: every phrase recorded, every phrase that came back, every change of act. I used these logs to go through each of my nine takes afterwards.

## Using your own song

The defaults are set for my song: a four-bar loop at 65 BPM and four verses of 8, 8, 16 and 16 bars, each preceded by 4 bars of rest. For a different song, change two things in a text editor. The devices pick up a saved `.js` file by themselves.

The form is at the top of the form section in `m4l/ss_recall_logic.js`:

```js
var LOOP_BARS = 4;                          // bars in one pass of the chord loop
var FORM_BARS = [4, 8, 4, 8, 4, 16, 4, 16]; // rest, verse, rest, verse, ... in bars
```

The list alternates between a rest (the first one is the intro) and a verse, and each length should be a whole number of loops.

The earliest moment each act may begin is in `m4l/ss_autonomy_logic.js`, under `ACT_THRESHOLDS`. The three `min_elapsed_ms` values, 44000, 89000 and 162000, are where my first three verses end at 65 BPM. Put in the ends of your own verses, so that each new act begins in a rest.

## Trying it without Live

The decision logic also runs in Node.js, with no Max and no Live:

```bash
node --test 'test/*.test.js'
```

```bash
node tools/simulate_take.js
```

The first command runs the 192 tests. The second plays an invented take through the logic and prints, loop by loop, which phrases the second voice would sing and where each came from. Neither of them can tell you how it sounds; for that you need Max.

## After changing the code

A saved change to a `*_logic.js` file reloads on its own. After changing a `.maxpat` file, run `python3 tools/make_amxd.py` and reopen the Live Set. Either way, run `node --test 'test/*.test.js'` afterwards.

## Layout of the repository

```
m4l/
  ss.listener.maxpat   + ss_listener_logic.js   records and analyses the voice
  ss.autonomy.maxpat   + ss_autonomy_logic.js   decides the act
  ss.recall.maxpat     + ss_recall_logic.js     picks the phrases that return and plays them
  ss_voice.maxpat      one voice of the second voice (eight run at once)
  ss_sieve.maxpat      in act III, lets through only the parts of the sound on the current chord
  ss_reverb.maxpat     the shared reverb
test/                  Node.js tests, with stand-ins for Max
tools/                 make_amxd.py (build), osc_logger.py (logging),
                       simulate_take.js (a take without Live), patch_layout.py and
                       patch_equal.py (checks after editing a patch)
CHANGELOG.md           every change, with the reason for it
CONVENTIONS.md         conventions for working on the code
```

Inside Max the three devices pass messages to each other:

| Name | From, to | Carries |
|------|----------|---------|
| `ss_segment` | listener to recall and autonomy | each new phrase and its analysis, the input level, the notes being sung |
| `ss_autonomy` | autonomy to recall | how far the second voice may go, 0 to 1, ten times a second |
| `ss_act` | autonomy to recall | the act, 1 to 4 |
| `ss_form` | recall to listener | `rest 1` or `rest 0`, so that nothing sung in a rest is remembered |

All three also send events over OSC to `127.0.0.1:9000`. Only the logger listens there.

## Ablation mode, for research

To compare ways of choosing phrases under controlled conditions, the research buttons on `ss.recall` lock the system into a single condition:

| Button | The second voice picks |
|--------|------------------------|
| R | a random remembered phrase |
| A | a random phrase among the newer ones |
| H | the phrase that best fits the current chord |
| off | back to normal |

Under R, A and H everything else that could differ between runs is switched off (voice processing, layering, placement in the room), so the choice of phrase is the only difference. Log the takes as in step 7 and compare them.

## Reference

### Act changes

Acts only move forward, I to II to III to IV, with at least 8 s between changes. Each also has a minimum time since play, so that it can only start in the rest after a verse.

| Change | Condition |
|--------|-----------|
| I to II | at least 6 phrases sung, and at least 44 s |
| II to III | the singer sings most of the time (density above 0.45) and loudly for her (dynamics above 0.55), and at least 89 s |
| III to IV | silence a third of the time or more, or density below 0.2, and at least 162 s |

Density is the share of the last 2 s with singing in it. Dynamics is the current level divided by the loudest moment so far in the take, so neither depends on the microphone gain.

### Logged events

| OSC address | Values |
|-------------|--------|
| `/ss/log/onset` | seg_id start_samp length_samp timestamp_ms count |
| `/ss/log/descriptors` | seg_id rms zcr crest entropy flux dur_ms |
| `/ss/log/recall` | seg_id strategy voice autonomy pan dur_ms tension source |
| `/ss/log/fx` | the processing applied to each returning phrase |
| `/ss/log/act` | prev_act new_act name autonomy |
| `/ss/log/autonomy` | autonomy act vocal_density silence_ms dynamics |
| `/ss/log/memory` | elapsed_ms act autonomy origin recent immediate available |

Every setting a device accepts is a function named `set_...` in its `*_logic.js` file.
