---
title: Tri-Bahtinov Mask
summary: Floating tri-Bahtinov focus mask for Celestron SCTs (C9.25 EdgeHD, C6) that clears the dew heater ring.
category: Camera
tags: [bahtinov, tri-bahtinov, telescope, celestron, sct, focus]
status: draft
parametric: no
---

# Tri-Bahtinov Mask

![cover](images/cover.png)

A tri-Bahtinov focus mask for the front of a Celestron Schmidt-Cassegrain, generated from the focal length and aperture. A short sleeve in the centre seats on the secondary housing, so the plate floats above the corrector and clears the dew heater ring, its cable clips and the front-cell pins.

![C6 mechanical drawing](images/drawing.png)

C6 clearances on the telescope (half cut away; the red zone is the dew ring wiring keep-out):

![C6 clearances](images/clearance.png)

## Constraints

- Pattern: Takagi's tri-Bahtinov calculator (port of C.Y. Tan's generate.py, [calculator](https://satakagi.github.io/tribahtinovWebApps/Tri-Bahtinov_symmetric.html)): period p = F / 150, slit = stem = p/2, three 120 degree sectors, inner ring horizontal, outer ring tilted +-10 degrees. Slit ends are rounded on the C9.25 and square on the C6 (`round_slits`), which passes more light.
- C9.25 EdgeHD: aperture 235, F 2350, secondary housing 91 mm (seat radius 45.5, same as the reference mask [Printables 731680](https://www.printables.com/model/731680) that was printed and fits). Housing face is 17 mm above the corrector (measured), dew ring cable clips are 8.75 mm tall (measured), plate underside is 22 mm above the corrector.
- C6: aperture 150, F 1500 ([Celestron](https://www.celestron.com/products/c6-optical-tube-assembly-cg-5-dovetail)). Measured on the telescope: secondary housing OD 57.0 mm (sleeve bore 57.5, seat radius 28.75), housing face 15 mm above the corrector, dew ring 4 mm tall with cables and clips 19 mm above it, so the plate underside must be at least 23 mm above the corrector. Hardware on the housing face fits inside a 46 mm circle. Sleeve 10 mm puts the plate underside 25 mm above the corrector; the 2 mm wide shelf (radius 26.75 to 28.75) rests on the housing face with 3.75 mm radial clearance to the hardware; skirt 6 mm, so the barrel below the plate is 16 mm and ends 9 mm above the corrector. The C6 mask has no ribs under the plate (`rib_h` 0): they would hang into the cable zone. Its solid rings are narrow (`in_w` and `out_w` 3 mm), so the slits run from r 31.75 to r 72; the 1, 2, 3 sector pits (3 mm diameter) sit in the 6 mm outer band. `outer_shift` 7 moves the outer slit grid so no narrow slit sits beside the sector stems.
- The three screw sectors are marked by 1, 2, 3 blind 1 mm pits on the sky face (not through holes, so no extra light).
- Support ribs (2 mm wide, 3 mm deep, C9.25 only) run only under solid stems, never under a slit, so they add no diffraction.

## Decisions

- **Seat radius with zero clearance:** copied from the printed reference. An added 0.4 mm clearance printed loose. `fittest_*` parts print just the sleeve and a full-radius strip at 0, 0.15 and 0.3 mm to tune it.
- **No anti-rotation ribs in the skirt:** the knurled retaining ring was never measured.
- **Other sizes:** C8, C11 and C14 EdgeHD need their housing diameter and height measured first; render them by overriding `F`, `aperture`, `obstr` and `sleeve_h` in a new top-level file.

## Print

- Material: PETG or PLA.
- Orientation: sky face on the bed, sleeve and ribs pointing up.
- Layer height / walls / infill: 0.2 mm layers, 2 walls, 15 % infill suggested, not yet printed (plate 2.4 mm).
- Supports: none.
- Notes: the 9.25 mask is 241 mm across, the C6 156 mm. The C6 plate has no ribs, so only the sleeve hangs below it. Fit-test strips: `fittest_c925_clearance_0mm`, `_0_15mm`, `_0_3mm`, `fittest_c6`.

