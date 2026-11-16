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
		"rect": [ 60.0, 60.0, 1207.8, 438.0 ],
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
					"patching_rect": [ 121.0, 80.0, 66.8, 22.0 ],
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
					"patching_rect": [ 198.0, 126.0, 73.4, 22.0 ],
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
					"patching_rect": [ 20.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "slide 28 36",
					"id": "obj-4",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 20.0, 126.0, 86.6, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vectral~ 1024",
					"id": "obj-5",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 58.0, 172.0, 99.8, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": ">=~ 5",
					"id": "obj-6",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 129.0, 126.0, 47.0, 22.0 ],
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
					"patching_rect": [ 103.0, 218.0, 36.0, 22.0 ],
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
					"patching_rect": [ 116.0, 264.0, 53.599999999999994, 22.0 ],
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
					"patching_rect": [ 271.0, 80.0, 53.599999999999994, 22.0 ],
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
					"patching_rect": [ 293.0, 126.0, 99.8, 22.0 ],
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
					"patching_rect": [ 137.0, 310.0, 73.4, 22.0 ],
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
					"patching_rect": [ 137.0, 356.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "fftin~ 2",
					"id": "obj-13",
					"numinlets": 1,
					"numoutlets": 3,
					"patching_rect": [ 509.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "signal", "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "cartopol~",
					"id": "obj-14",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 592.0, 126.0, 73.4, 22.0 ],
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-15",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 386.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "slide 28 36",
					"id": "obj-16",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [ "" ],
					"patching_rect": [ 415.0, 126.0, 86.6, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vectral~ 1024",
					"id": "obj-17",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 435.0, 172.0, 99.8, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": ">=~ 5",
					"id": "obj-18",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 523.0, 126.0, 47.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"id": "obj-19",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 480.0, 218.0, 36.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 2.6",
					"id": "obj-20",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 493.0, 264.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "noise~",
					"id": "obj-21",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 666.0, 80.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 3.14159265",
					"id": "obj-22",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 688.0, 126.0, 99.8, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "poltocar~",
					"id": "obj-23",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 514.0, 310.0, 73.4, 22.0 ],
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "fftout~ 2",
					"id": "obj-24",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [ 514.0, 356.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ss_dissolve — pfft~ ss_dissolve 2048 4 on the dissolve send bus (one instance for all voices)",
					"id": "obj-25",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 20.0, 787.8, 20.0 ],
					"fontface": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "magnitudes slide frame to frame (vectral~), phases are re-drawn at random: the memory melts into its own spectrum",
					"id": "obj-26",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 42.0, 787.8, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "slide up 28 / down 36 frames (hop 512): ≈0.3–0.4 s of spectral smear.",
					"id": "obj-27",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 837.8, 80.0, 330.0, 40.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "bins below 5 (≈117 Hz) are dropped: the melt has no mud.",
					"id": "obj-28",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 837.8, 130.0, 330.0, 40.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "×2.6 = unity level (measured −8.4 dB without it).",
					"id": "obj-29",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 837.8, 180.0, 330.0, 40.0 ]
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
					"source": [ "obj-13", 1 ],
					"destination": [ "obj-14", 1 ]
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
					"source": [ "obj-16", 0 ],
					"destination": [ "obj-17", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 2 ],
					"destination": [ "obj-17", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 2 ],
					"destination": [ "obj-17", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 0 ],
					"destination": [ "obj-17", 2 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-13", 2 ],
					"destination": [ "obj-18", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-17", 0 ],
					"destination": [ "obj-19", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-18", 0 ],
					"destination": [ "obj-19", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-19", 0 ],
					"destination": [ "obj-20", 0 ]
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
					"source": [ "obj-20", 0 ],
					"destination": [ "obj-23", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-22", 0 ],
					"destination": [ "obj-23", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-23", 0 ],
					"destination": [ "obj-24", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-23", 1 ],
					"destination": [ "obj-24", 1 ]
				}
			}
		]
	}
}
