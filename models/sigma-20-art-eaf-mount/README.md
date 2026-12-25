---
title: Sigma 20mm Art FocusCube Sled (proof of concept)
summary: Proof of concept sled carrying a Pegasus FocusCube v2 beside the Sigma 20mm Art on a dovetail plate.
category: Camera
tags: [sigma-20mm-art, focuscube, eaf, sled, dovetail]
status: draft
parametric: no
---

# Sigma 20mm Art FocusCube Sled (proof of concept)

![cover](images/cover.png)

Proof of concept; plate, cube and pulley values are measured, the plate holes and slots are still placeholders. The Pegasus FocusCube v2 lies on its side on the foot and bolts straight to a riser plate, its shaft points back toward the camera through the riser, and the printed 20-tooth pulley lands in the belt plane of the saddle in [sigma-20-art-eaf-belt](../sigma-20-art-eaf-belt/README.md). A foot rests on the dovetail plate with two slots across the plate: loosen, slide, tighten to set the belt tension.

## Measurement sheets

Only the circled letters need a measurement; everything else is known or calculated.

![the plate](images/measure-sheet1-plate.png)

![the cube face](images/measure-sheet2-cube-face.png)

![shaft and pulley](images/measure-sheet3-pulley.png)

## Constraints

- Fits: William Optics dovetail plate, 105 mm wide, lens centred; Pegasus FocusCube v2 (body 56 x 63 x 39, 5 mm shaft, 4 x M3 mounting bolts, from the Pegasus manual).
- Belt: open GT2 belt, so the centre distance is free; the length is cut to fit (centre distance about 75 mm now).
- Open values: every value marked `ASK` in `src/lib/mount.scad` is a placeholder. The three sheets in `images/measure-sheet*.png` name each one; fill them in and the model follows.
- Not modelled yet: the guide-scope shoe (dropped for now) and how the sled foot slots line up with the plate's real holes.

## Decisions

- **Cube bolts straight to the sled** (not through the Pegasus L-bracket): fewer parts and a lower stack.
- **Cube beside the lens, on its side on the foot shelf past the plate edge:** a 56 mm side face lies on the foot, so the cube's weight is on the foot, not the riser. The shaft is 14 mm from the cube end that faces the lens and 28 mm above the foot, so it sits lower than the lens axis; the belt is open, so the centre distance is free: the riser's lens-side edge sits 3 mm from the 90 mm lens with the sled pushed fully in, which puts the shaft about 67 mm across from the axis. The slots run inward from the plate holes, so tension is the sled sliding OUT (up to 12.5 mm), and the belt is cut to the length that fits at the fully-in position.
- **Shaft toward the camera:** the cube body sits in front of the belt plane, where there is room beside the hood.
- **No coupler:** the printed 20-tooth GT2 pulley sits straight on the 5 mm shaft, offset from the cube face to make room for its set screw inserts.
- **Saddle on the far side:** the belt saddle and its lock are on the side of the lens opposite the cube.

## Print

- Material: PETG.
- Orientation: lie the sled on its foot with the riser up. Check supports for the slots when the real geometry is in.
- Notes: proof of concept, dimensions are not final.
