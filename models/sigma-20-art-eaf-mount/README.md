---
title: Sigma 20mm Art FocusCube Sled
summary: Sled carrying a Pegasus FocusCube v2 beside the Sigma 20mm Art on a dovetail plate.
category: Camera
tags: [sigma-20mm-art, focuscube, eaf, sled, dovetail]
status: draft
parametric: no
---

# Sigma 20mm Art FocusCube Sled

![cover](images/cover.png)

Plate, lens, cube and pulley values are measured; the plate hole spacing and the side slot positions were read from a not-to-scale sketch. The Pegasus FocusCube v2 lies on its side on the foot and bolts straight to a riser plate, its shaft points back toward the camera through the riser, and the printed 20-tooth pulley lands in the belt plane of the saddle in [sigma-20-art-eaf-belt](../sigma-20-art-eaf-belt/README.md). A foot rests on the dovetail plate with four slots over the plate's two rows of holes: loosen, slide the sled out, tighten to set the belt tension.

## Measurement sheets

Only the circled letters need a measurement; everything else is known or calculated.

![the plate](images/measure-sheet1-plate.png)

![the cube face](images/measure-sheet2-cube-face.png)

![shaft and pulley](images/measure-sheet3-pulley.png)

## Constraints

- Fits: William Optics dovetail plate, 105 mm wide, lens centred; Pegasus FocusCube v2 (body 56 x 63 x 39, 5 mm shaft, 4 x M3 mounting bolts, from the Pegasus manual).
- Belt: open GT2 belt, so the centre distance is free; the length is cut to fit (centre distance about 75 mm now).
- Lens: about 90 mm outer diameter from the plate front to the focus ring; the focus ring is 30 mm wide and starts 51 mm from the plate front (82 mm to the mounting ring).
- Not modelled: the guide-scope shoe (dropped for now).

## Decisions

- **Cube bolts straight to the sled** (not through the Pegasus L-bracket): fewer parts and a lower stack.
- **Cube beside the lens, on its side on the foot shelf past the plate edge:** a 56 mm side face lies on the foot, so the cube's weight is on the foot, not the riser. The shaft is 18.75 mm from the cube end that faces the lens (between the two lens-side mounting screws, then moved 1 mm away from the lens after the first test print) and 28 mm above the foot, so it sits lower than the lens axis; the belt is open, so the centre distance is free: the riser's lens-side edge sits 3 mm from the 90 mm lens with the sled pushed fully in, which puts the shaft about 67 mm across from the axis. The slots run inward from the plate holes, so tension is the sled sliding OUT (up to 12.5 mm), and the belt is cut to the length that fits at the fully-in position.
- **Belt plane 4 mm forward of the ring centre:** the 21 mm saddle then sits flush with the ring's front edge, which moves the riser clear of the plate bolt heads and lets the wall under the lens be as thick as the riser. Place the saddle at the front of the ring.
- **Wall under the lens:** one quarter-circle fillet (radius 44 mm), tangent to the foot and tangent to the riser's lens-side face, so it is a single smooth curve with no step. Its closest point to the lens is the top, where it is level with the riser edge (3 mm from the lens). Corners are rounded (foot plan corners, riser top corners); the riser's vertical edges stay square so the back gussets meet it.
- **Short vertical slots in the riser:** the shaft hole and the four M3 holes are short vertical slots (4 mm down, 2 mm up from nominal) and the cube is placed 3 mm above the foot, so measurement error is taken up by sliding the cube down until its side rests on the foot. The cube's weight then rests on the foot and the wall shares it, which also resists the belt twisting the cube.
- **Shaft toward the camera:** the cube body sits in front of the belt plane, where there is room beside the hood.
- **No coupler, big gear hole:** the printed 20-tooth GT2 pulley sits straight on the 5 mm shaft, 2 mm from the cube face. A 25 mm hole through the riser (a vertical slot as long as the cube's slide) lets its 21.45 mm base sit inside the wall, so the wall causes no step. The riser stays where it is and the gear is the adjustable part: the gear's belt zone has to land 21.3 mm from its start, so the reprinted gear gets a 6 mm longer hub than the Thingiverse one.
- **Saddle on the far side:** the belt saddle and its lock are on the side of the lens opposite the cube.

## Print

- Material: PETG.
- Orientation: lie the sled on its foot with the riser up; no supports needed.
