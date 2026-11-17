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
		"rect": [ 60.0, 60.0, 881.6, 438.0 ],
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
					"patching_rect": [ 149.0, 80.0, 66.8, 22.0 ],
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
					"patching_rect": [ 132.0, 126.0, 73.4, 22.0 ],
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "index~ ss_chroma_sieve",
					"id": "obj-3",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 227.0, 126.0, 159.2, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"id": "obj-4",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 166.0, 172.0, 36.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"id": "obj-5",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 20.0, 80.0, 66.8, 22.0 ],
					"outlettype": [ "bang" ]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "slide 1 20",
					"id": "obj-6",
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
					"id": "obj-7",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [ 105.0, 218.0, 99.8, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 2.",
					"id": "obj-8",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 86.0, 264.0, 47.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "poltocar~",
					"id": "obj-9",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 109.0, 310.0, 73.4, 22.0 ],
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "fftout~ 1",
					"id": "obj-10",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [ 109.0, 356.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "noise~",
					"id": "obj-11",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [ 377.0, 80.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.5",
					"id": "obj-12",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 408.0, 126.0, 53.599999999999994, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~",
					"id": "obj-13",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [ 289.0, 172.0, 36.0, 22.0 ],
					"outlettype": [ "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "poltocar~",
					"id": "obj-14",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [ 204.0, 310.0, 73.4, 22.0 ],
					"outlettype": [ "signal", "signal" ]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "fftout~ 2",
					"id": "obj-15",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [ 204.0, 356.0, 73.4, 22.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ss_sieve — III BODY: pfft~ ss_sieve 4096 4 on the ring send bus. Only the chord's pitch classes of her voice pass",
					"id": "obj-16",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 20.0, 700.0, 20.0 ],
					"fontface": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "mask: buffer~ ss_chroma_sieve, one value per bin, written by the js whenever the chord in force changes (hers, or the ghost's own progression)",
					"id": "obj-17",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 20.0, 42.0, 700.0, 20.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "the phrase was chosen by its chroma; here only the chord's chroma of it sounds. The mask is 1 on the chord's pitch classes",
					"id": "obj-18",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 511.6, 80.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "in every octave and falls off within ~0.35 semitone, so it multiplies her own spectrum: formants, vibrato and breath shape stay.",
					"id": "obj-19",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 511.6, 150.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "magnitudes rise at once and fall over ~0.4 s (vectral~ slide 1 / 20 frames): a chord tone she touches keeps ringing a moment.",
					"id": "obj-20",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 511.6, 220.0, 330.0, 60.0 ]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "left keeps her phase; right turns it a little at random (×0.5 rad): the same sound, opened out. ×2 ≈ unity for a chord tone.",
					"id": "obj-21",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [ 511.6, 290.0, 330.0, 60.0 ]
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
					"source": [ "obj-1", 2 ],
					"destination": [ "obj-3", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-2", 0 ],
					"destination": [ "obj-4", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-3", 0 ],
					"destination": [ "obj-4", 1 ]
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
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-1", 2 ],
					"destination": [ "obj-7", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-1", 2 ],
					"destination": [ "obj-7", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-4", 0 ],
					"destination": [ "obj-7", 2 ]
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
					"source": [ "obj-2", 1 ],
					"destination": [ "obj-9", 1 ]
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
					"source": [ "obj-9", 1 ],
					"destination": [ "obj-10", 1 ]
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
					"source": [ "obj-2", 1 ],
					"destination": [ "obj-13", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-12", 0 ],
					"destination": [ "obj-13", 1 ]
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
					"source": [ "obj-13", 0 ],
					"destination": [ "obj-14", 1 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 0 ],
					"destination": [ "obj-15", 0 ]
				}
			},
			{
				"patchline": {
					"source": [ "obj-14", 1 ],
					"destination": [ "obj-15", 1 ]
				}
			}
		]
	}
}
