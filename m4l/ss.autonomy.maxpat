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
		"rect": [ 100.0, 100.0, 700.0, 480.0 ],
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
		"devicewidth": 260.0,
		"description": "Second Self — Autonomy State Machine. Four-act envelope with musical-behavior offsets.",
		"digest": "",
		"tags": "",
		"style": "",
		"subpatcher_template": "",
		"assistshowspatchername": 0,
		"boxes": [
			{
				"box": {
					"maxclass": "comment",
					"text": "=== ss.autonomy ===\nFour-Act Envelope · Density/Silence/Dynamics",
					"id": "obj-1",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 12.0, 300.0, 34.0 ],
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
					"patching_rect": [ 500.0, 12.0, 95.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "plugin~",
					"id": "obj-3",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [ "signal", "signal" ],
					"patching_rect": [ 30.0, 60.0, 65.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "plugout~",
					"id": "obj-4",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 400.0, 70.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "peakamp~ 100",
					"id": "obj-5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "float" ],
					"patching_rect": [ 30.0, 100.0, 90.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend density",
					"id": "obj-6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 30.0, 140.0, 97.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "metro 100",
					"id": "obj-7",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "bang" ],
					"patching_rect": [ 300.0, 60.0, 70.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadmess 1",
					"id": "obj-8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 300.0, 35.0, 75.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "tick",
					"id": "obj-9",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 300.0, 100.0, 32.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "js ss_autonomy_logic.js @autowatch 1",
					"id": "obj-10",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [ "", "", "" ],
					"patching_rect": [ 30.0, 195.0, 225.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send ss_autonomy",
					"id": "obj-11",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 245.0, 110.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send ss_act",
					"id": "obj-12",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 150.0, 245.0, 73.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "udpsend 127.0.0.1 9000",
					"id": "obj-13",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 270.0, 245.0, 140.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "flonum",
					"id": "obj-14",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [ "", "bang" ],
					"patching_rect": [ 30.0, 280.0, 60.0, 22.0 ],
					"presentation": 1,
					"presentation_rect": [ 10.0, 35.0, 60.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "autonomy",
					"id": "obj-15",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 95.0, 282.0, 60.0, 20.0 ],
					"presentation": 1,
					"presentation_rect": [ 75.0, 37.0, 60.0, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "act 1",
					"id": "obj-16",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 350.0, 150.0, 40.0, 22.0 ],
					"presentation": 1,
					"presentation_rect": [ 10.0, 10.0, 40.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "act 2",
					"id": "obj-17",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 400.0, 150.0, 40.0, 22.0 ],
					"presentation": 1,
					"presentation_rect": [ 55.0, 10.0, 40.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "act 3",
					"id": "obj-18",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 450.0, 150.0, 40.0, 22.0 ],
					"presentation": 1,
					"presentation_rect": [ 100.0, 10.0, 40.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "act 4",
					"id": "obj-19",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 500.0, 150.0, 40.0, 22.0 ],
					"presentation": 1,
					"presentation_rect": [ 145.0, 10.0, 40.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "peakamp~ → density (silence tracked in JS) · average~ rms → dynamics (normalized in JS) · ss_segment → onset_notify",
					"id": "obj-20",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 168.0, 640.0, 20.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "average~ 4410 rms",
					"id": "obj-21",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "signal" ],
					"patching_rect": [ 160.0, 60.0, 115.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "snapshot~ 100",
					"id": "obj-22",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "float" ],
					"patching_rect": [ 160.0, 100.0, 90.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dynamics",
					"id": "obj-23",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 160.0, 140.0, 105.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive ss_segment",
					"id": "obj-24",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 560.0, 60.0, 115.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route onset_notify clear",
					"id": "obj-25",
					"numinlets": 3,
					"numoutlets": 3,
					"outlettype": [ "", "", "" ],
					"patching_rect": [ 560.0, 100.0, 150.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend onset_notify",
					"id": "obj-26",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 560.0, 140.0, 125.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "clear",
					"id": "obj-27",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 700.0, 140.0, 40.0, 22.0 ]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [ "obj-3", 0 ],
					"destination": [ "obj-5", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-3", 0 ],
					"destination": [ "obj-4", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-5", 0 ],
					"destination": [ "obj-6", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-6", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 0 ],
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-7", 0 ],
					"destination": [ "obj-9", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-9", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 0 ],
					"destination": [ "obj-11", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 0 ],
					"destination": [ "obj-14", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 1 ],
					"destination": [ "obj-12", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 2 ],
					"destination": [ "obj-13", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-16", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-17", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-18", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-19", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-3", 0 ],
					"destination": [ "obj-21", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-21", 0 ],
					"destination": [ "obj-22", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-22", 0 ],
					"destination": [ "obj-23", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-23", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-24", 0 ],
					"destination": [ "obj-25", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-25", 0 ],
					"destination": [ "obj-26", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-26", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-3", 1 ],
					"destination": [ "obj-4", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-25", 1 ],
					"destination": [ "obj-27", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-27", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "ss_autonomy_logic.js",
				"bootpath": ".",
				"type": "TEXT"
			}
		],
		"autosave": 0
	}
}
