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
		"rect": [ 60.0, 60.0, 964.8, 438.0 ],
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
					"text": "fftin~ 1",
					"id": "obj-1",
					"numinlets": 1,
					"numoutlets": 3,
					"patching_rect": [ 170.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "signal", "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "cartopol~",
					"id": "obj-2",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 152.0, 126.0, 73.4, 22.0 ],
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-3",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 42.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "slide 2 90",
					"id": "obj-4",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 20.0, 126.0, 80.0, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vectral~ 2048",
					"id": "obj-5",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 111.0, 172.0, 99.8, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": ">=~ 10",
					"id": "obj-6",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 247.0, 126.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"id": "obj-7",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 166.0, 218.0, 36.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 2.6",
					"id": "obj-8",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 145.0, 264.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "noise~",
					"id": "obj-9",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 322.0, 80.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 3.14159265",
					"id": "obj-10",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 323.0, 126.0, 99.8, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "poltocar~",
					"id": "obj-11",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 202.0, 310.0, 73.4, 22.0 ],
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "fftout~ 1",
					"id": "obj-12",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [ 202.0, 356.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "noise~",
					"id": "obj-13",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 444.0, 80.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 3.14159265",
					"id": "obj-14",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 445.0, 126.0, 99.8, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "poltocar~",
					"id": "obj-15",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 297.0, 310.0, 73.4, 22.0 ],
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "fftout~ 2",
					"id": "obj-16",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [ 297.0, 356.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ss_freeze — pfft~ ss_freeze 4096 4 on the freeze send bus: each phrase's ending is held and decays over seconds",
					"id": "obj-17",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
					"fontface": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "magnitudes rise at once and fall slowly (vectral~ slide 2 / 90 frames ≈ 1.9 s time constant); phases are re-drawn every frame",
					"id": "obj-18",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 42.0, 700.0, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "4096-point frames (11.7 Hz bins) resolve her harmonics: the held sound is pitched — a sustained chord of her own voice.",
					"id": "obj-19",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 594.8, 80.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "the two outputs draw independent phases: the same spectrum, decorrelated left and right.",
					"id": "obj-20",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 594.8, 150.0, 330.0, 40.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "bins below 10 (≈ 117 Hz) are dropped. ×2.6 ≈ unity for a steady input.",
					"id": "obj-21",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 594.8, 200.0, 330.0, 40.0 ]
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
					"source": [ "obj-1", 1 ],
					"destination": [ "obj-2", 1 ]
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
					"source": [ "obj-1", 2 ],
					"destination": [ "obj-5", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-1", 2 ],
					"destination": [ "obj-5", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 0 ],
					"destination": [ "obj-5", 2 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-1", 2 ],
					"destination": [ "obj-6", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-5", 0 ],
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-6", 0 ],
					"destination": [ "obj-7", 1 ]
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
					"source": [ "obj-9", 0 ],
					"destination": [ "obj-10", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 0 ],
					"destination": [ "obj-11", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-10", 0 ],
					"destination": [ "obj-11", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 0 ],
					"destination": [ "obj-12", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-11", 1 ],
					"destination": [ "obj-12", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 0 ],
					"destination": [ "obj-14", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-8", 0 ],
					"destination": [ "obj-15", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 0 ],
					"destination": [ "obj-15", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-15", 0 ],
					"destination": [ "obj-16", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-15", 1 ],
					"destination": [ "obj-16", 1 ]
				}
			}
		]
	}
}
