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
		"rect": [ 200.0, 200.0, 500.0, 450.0 ],
		"bglocked": 0,
		"openinpresentation": 0,
		"default_fontsize": 12.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 1,
		"gridsize": [ 15.0, 15.0 ],
		"gridsnaponopen": 1,
		"objectsnaponopen": 1,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"boxanimatetime": 200,
		"enablehscroll": 1,
		"enablevscroll": 1,
		"boxes": [
			{
				"box": {
					"maxclass": "newobj",
					"text": "in 1",
					"id": "obj-1",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 30.0, 30.0, 30.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route jump ramp gainL gainR",
					"id": "obj-2",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [ "", "", "", "", "" ],
					"patching_rect": [ 30.0, 70.0, 172.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~ 0.",
					"id": "obj-3",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [ "signal", "bang" ],
					"patching_rect": [ 30.0, 130.0, 50.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "play~ ss_corpus",
					"id": "obj-4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [ "signal" ],
					"patching_rect": [ 30.0, 180.0, 100.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.",
					"id": "obj-5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "signal" ],
					"patching_rect": [ 30.0, 250.0, 35.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.",
					"id": "obj-6",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "signal" ],
					"patching_rect": [ 160.0, 250.0, 35.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "pak 0. 20.",
					"id": "obj-7",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 100.0, 130.0, 65.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line 0. 5",
					"id": "obj-8",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 100.0, 165.0, 38.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "pak 0. 20.",
					"id": "obj-9",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 230.0, 130.0, 65.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line 0. 5",
					"id": "obj-10",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 230.0, 165.0, 38.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 1",
					"id": "obj-11",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 30.0, 310.0, 42.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "out~ 2",
					"id": "obj-12",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 160.0, 310.0, 42.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "L gain (20ms ramp)",
					"id": "obj-13",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 140.0, 167.0, 110.0, 20.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "R gain (20ms ramp)",
					"id": "obj-14",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 270.0, 167.0, 110.0, 20.0 ],
					"textcolor": [ 0.5, 0.5, 0.5, 1.0 ]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [ "obj-1", 0 ],
					"destination": [ "obj-2", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 0 ],
					"destination": [ "obj-3", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 1 ],
					"destination": [ "obj-3", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 2 ],
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 3 ],
					"destination": [ "obj-9", 0 ]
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
					"destination": [ "obj-5", 1 ]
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
					"destination": [ "obj-6", 1 ]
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
					"source": [ "obj-4", 0 ],
					"destination": [ "obj-5", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-4", 0 ],
					"destination": [ "obj-6", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-5", 0 ],
					"destination": [ "obj-11", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-6", 0 ],
					"destination": [ "obj-12", 0 ]
				}
			}
		]
	}
}
