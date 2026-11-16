{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 8,
			"minor": 6,
			"revision": 5,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [ 100.0, 100.0, 950.0, 800.0 ],
		"bglocked": 0,
		"openinpresentation": 1,
		"default_fontsize": 12.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 1,
		"gridsize": [ 15.0, 15.0 ],
		"gridsnaponopen": 1,
		"objectsnaponopen": 1,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"lefttoolbarpinned": 0,
		"toptoolbarpinned": 0,
		"righttoolbarpinned": 0,
		"bottomtoolbarpinned": 0,
		"toolbars_unpinned_last_save": 0,
		"tallnewobj": 0,
		"boxanimatetime": 200,
		"enablehscroll": 1,
		"enablevscroll": 1,
		"devicewidth": 280.0,
		"description": "Second Self — Harmony-Aware Recall (Max Instrument, on a MIDI track). MIDI chord → chroma query → kdtree retrieval → 8-voice poly~ stereo playback with autonomy-driven panning. Also owns the memory-layer model.",
		"digest": "",
		"tags": "",
		"style": "",
		"subpatcher_template": "",
		"assistshowspatchername": 0,
		"boxes": [
			{
				"box": {
					"maxclass": "comment",
					"text": "=== ss.recall (Max Instrument) ===\nMIDI → Chroma Query → KDTree → 8-Voice Stereo Playback · Memory Layers",
					"id": "obj-1",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 12.0, 340.0, 34.0 ],
					"fontsize": 13.0,
					"fontface": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "live.thisdevice",
					"id": "obj-2",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 650.0, 12.0, 95.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ _query_chroma 12 1",
					"id": "obj-4",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [ "float", "bang" ],
					"patching_rect": [ 500.0, 55.0, 162.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiin",
					"id": "obj-5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "int" ],
					"patching_rect": [ 30.0, 95.0, 45.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiparse",
					"id": "obj-6",
					"numinlets": 1,
					"numoutlets": 8,
					"outlettype": [ "", "", "", "", "", "", "", "" ],
					"patching_rect": [ 30.0, 130.0, 100.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend note",
					"id": "obj-7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 30.0, 170.0, 82.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "js ss_recall_logic.js @autowatch 1",
					"id": "obj-8",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [ "", "", "", "" ],
					"patching_rect": [ 30.0, 220.0, 210.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "fluid.kdtree~ ss_tree",
					"id": "obj-9",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 30.0, 265.0, 130.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend recall_result",
					"id": "obj-10",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 30.0, 300.0, 127.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "poly~ ss_voice 8",
					"id": "obj-11",
					"numinlets": 1,
					"numoutlets": 6,
					"outlettype": [ "signal", "signal", "signal", "signal", "signal", "signal" ],
					"patching_rect": [ 30.0, 370.0, 110.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "plugout~",
					"id": "obj-16",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 440.0, 70.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive ss_segment",
					"id": "obj-17",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 400.0, 130.0, 115.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive ss_autonomy",
					"id": "obj-18",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 400.0, 195.0, 122.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend autonomy",
					"id": "obj-20",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 400.0, 225.0, 110.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive ss_act",
					"id": "obj-33",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 560.0, 195.0, 88.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend act",
					"id": "obj-34",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 560.0, 225.0, 72.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "udpsend 127.0.0.1 9000",
					"id": "obj-21",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 400.0, 265.0, 140.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route match strategy",
					"id": "obj-22",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [ "", "", "" ],
					"patching_rect": [ 400.0, 310.0, 127.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "strategy h",
					"id": "obj-23",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 400.0, 370.0, 68.0, 22.0 ],
					"presentation": 1,
					"presentation_rect": [ 10.0, 10.0, 68.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "strategy a",
					"id": "obj-24",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 480.0, 370.0, 65.0, 22.0 ],
					"presentation": 1,
					"presentation_rect": [ 85.0, 10.0, 65.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "strategy r",
					"id": "obj-25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 555.0, 370.0, 63.0, 22.0 ],
					"presentation": 1,
					"presentation_rect": [ 157.0, 10.0, 63.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Recall strategy: H = Harmony (default) | A = Age+Energy | R = Random",
					"id": "obj-26",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 400.0, 400.0, 380.0, 20.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "poly~ sums all 8 voices internally → stereo out. Instrument device: no audio input, the vocal is heard on its own track.",
					"id": "obj-27",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 150.0, 372.0, 420.0, 34.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "metro 4n @active 1 @quantize 4n",
					"id": "obj-40",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "bang" ],
					"patching_rect": [ 700.0, 130.0, 190.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "beat",
					"id": "obj-41",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 700.0, 165.0, 38.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadmess 1",
					"id": "obj-42",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 700.0, 215.0, 75.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "toggle",
					"id": "obj-43",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "int" ],
					"parameter_enable": 0,
					"patching_rect": [ 700.0, 245.0, 24.0, 24.0 ],
					"presentation": 1,
					"presentation_rect": [ 235.0, 10.0, 24.0, 24.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set_beat_sync",
					"id": "obj-44",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 700.0, 280.0, 135.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "beat sync: recalls wait for Live's next beat (1.5 s fallback if the transport is stopped)",
					"id": "obj-45",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 700.0, 310.0, 230.0, 34.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "sync",
					"id": "obj-46",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 730.0, 248.0, 40.0, 20.0 ],
					"presentation": 1,
					"presentation_rect": [ 262.0, 12.0, 40.0, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "adstatus sr",
					"id": "obj-47",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [ "", "" ],
					"patching_rect": [ 650.0, 45.0, 75.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set_samplerate",
					"id": "obj-48",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 650.0, 75.0, 140.0, 22.0 ]
				}
			},
			{
				"box": {
					"id": "obj-49",
					"maxclass": "newobj",
					"text": "route knearest",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [ "", "" ],
					"patching_rect": [ 175.0, 265.0, 90.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"id": "obj-50",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 200.0, 405.0, 135.0, 22.0 ],
					"text": "poly~ ss_reverb 1",
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"id": "obj-51",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 650.0, 110.0, 114.0, 22.0 ],
					"text": "set_fx_depth 1",
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"id": "obj-52",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 760.0, 110.0, 114.0, 22.0 ],
					"text": "set_fx_depth 0",
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "flonum",
					"id": "obj-53",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [ 650.0, 140.0, 50.0, 22.0 ],
					"outlettype": [ "", "bang" ],
					"minimum": 0.0,
					"maximum": 1.0,
					"format": 6
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"id": "obj-54",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 650.0, 170.0, 156.0, 22.0 ],
					"text": "prepend set_fx_depth",
					"outlettype": [ "" ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "voice processing depth: 1 = arc on (default), 0 = bypass (use 0 for R/A/H ablation)",
					"id": "obj-55",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 650.0, 200.0, 280.0, 33.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "pfft~ ss_dissolve 2048 4",
					"id": "obj-56",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [ "signal", "signal" ],
					"patching_rect": [ 355.0, 405.0, 160.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "voice outs 1/2 dry · 3/4 → reverb · 5/6 → dissolve (pfft~)",
					"id": "obj-57",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 200.0, 431.0, 360.0, 20.0 ]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [ "obj-5", 0 ],
					"destination": [ "obj-6", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-6", 0 ],
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-7", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 0 ],
					"destination": [ "obj-9", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 1 ],
					"destination": [ "obj-11", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 0 ],
					"destination": [ "obj-16", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 1 ],
					"destination": [ "obj-16", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-17", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-18", 0 ],
					"destination": [ "obj-20", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-20", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 2 ],
					"destination": [ "obj-21", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 3 ],
					"destination": [ "obj-22", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-23", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-24", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-25", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-33", 0 ],
					"destination": [ "obj-34", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-34", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-40", 0 ],
					"destination": [ "obj-41", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-41", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-42", 0 ],
					"destination": [ "obj-43", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-43", 0 ],
					"destination": [ "obj-44", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-44", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 0 ],
					"destination": [ "obj-47", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-47", 1 ],
					"destination": [ "obj-48", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-48", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-9", 0 ],
					"destination": [ "obj-49", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-49", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 2 ],
					"destination": [ "obj-50", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 3 ],
					"destination": [ "obj-50", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-50", 0 ],
					"destination": [ "obj-16", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-50", 1 ],
					"destination": [ "obj-16", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-51", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-52", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-54", 0 ],
					"destination": [ "obj-8", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-53", 0 ],
					"destination": [ "obj-54", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 4 ],
					"destination": [ "obj-56", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 5 ],
					"destination": [ "obj-56", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-56", 0 ],
					"destination": [ "obj-16", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-56", 1 ],
					"destination": [ "obj-16", 1 ]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "ss_recall_logic.js",
				"bootpath": ".",
				"type": "TEXT"
			},
			{
				"name": "ss_voice.maxpat",
				"bootpath": ".",
				"type": "JSON"
			}
		],
		"autosave": 0
	}
}
