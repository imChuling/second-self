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
		"devicewidth": 240.0,
		"description": "Second Self — Memory Manager. Three-layer buffer: Origin / Recent / Immediate.",
		"digest": "",
		"tags": "",
		"style": "",
		"subpatcher_template": "",
		"assistshowspatchername": 0,
		"boxes": [
			{
				"box": {
					"maxclass": "comment",
					"text": "=== ss.memory ===\nOrigin · Recent · Immediate",
					"id": "obj-1",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 12.0, 250.0, 34.0 ],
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
					"patching_rect": [ 450.0, 12.0, 95.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive ss_segment",
					"id": "obj-3",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 30.0, 60.0, 115.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "segment messages already carry 'segment' selector",
					"id": "obj-4",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 95.0, 300.0, 20.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive ss_act",
					"id": "obj-5",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 200.0, 60.0, 88.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend act",
					"id": "obj-6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 200.0, 95.0, 72.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive ss_autonomy",
					"id": "obj-7",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 350.0, 60.0, 122.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend autonomy",
					"id": "obj-8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 350.0, 95.0, 110.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "metro 500",
					"id": "obj-9",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "bang" ],
					"patching_rect": [ 500.0, 60.0, 65.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadmess 1",
					"id": "obj-10",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 500.0, 35.0, 75.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "tick",
					"id": "obj-11",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 500.0, 95.0, 32.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "elapsed time tracked internally in JS tick()",
					"id": "obj-12",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 500.0, 130.0, 260.0, 20.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "js ss_memory_logic.js @autowatch 1",
					"id": "obj-14",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [ "", "", "" ],
					"patching_rect": [ 30.0, 215.0, 215.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "udpsend 127.0.0.1 9000",
					"id": "obj-15",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 270.0, 275.0, 140.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "available | layers | OSC",
					"id": "obj-16",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 250.0, 160.0, 20.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ],
					"presentation": 1,
					"presentation_rect": [ 10.0, 10.0, 160.0, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send ss_memory_available",
					"id": "obj-17",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 275.0, 150.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send ss_memory_layers",
					"id": "obj-18",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 140.0, 305.0, 135.0, 22.0 ]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [ "obj-3", 0 ],
					"destination": [ "obj-14", 0 ]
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
					"destination": [ "obj-14", 0 ]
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
					"destination": [ "obj-14", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 0 ],
					"destination": [ "obj-9", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-9", 0 ],
					"destination": [ "obj-11", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 0 ],
					"destination": [ "obj-14", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 0 ],
					"destination": [ "obj-17", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 1 ],
					"destination": [ "obj-18", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 2 ],
					"destination": [ "obj-15", 0 ]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "ss_memory_logic.js",
				"bootpath": ".",
				"type": "TEXT"
			}
		],
		"autosave": 0
	}
}
