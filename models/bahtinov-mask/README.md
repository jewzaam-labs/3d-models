---
title: Bahtinov Mask
summary: Floating plain Bahtinov focus mask for the Celestron C6 SCT that clears the dew heater ring.
category: Camera
tags: [bahtinov, telescope, celestron, sct, c6, focus]
status: draft
parametric: no
---

# Bahtinov Mask

![cover](images/cover.png)

A plain Bahtinov focus mask for the front of a Celestron C6, generated from the focal length and aperture. A short sleeve in the centre seats on the secondary housing, so the plate floats above the corrector and clears the dew heater ring and its cable clips. Same mount as the [tri-Bahtinov mask](../tri-bahtinov-mask/README.md); the pattern is the classic three-group Bahtinov.

![mechanical drawing](images/drawing.png)

Clearances on the telescope (half cut away; the red zone is the dew ring wiring keep-out):

![clearances](images/clearance.png)

## Constraints

- Pattern: period p = F / 150 = 10 mm, slit = stem = p / 2 = 5 mm (same convention as the tri-Bahtinov calculator by Takagi, [calculator](https://satakagi.github.io/tribahtinovWebApps/Tri-Bahtinov_symmetric.html)). Upper half slits vertical, lower half split by a vertical stem, slits tilted +-20 degrees and fanning outward toward the rim.
- C6: aperture 150 mm, F 1500 mm ([Celestron](https://www.celestron.com/products/c6-optical-tube-assembly-cg-5-dovetail)), secondary housing 57.5 mm (seat radius 28.75 mm, from an existing C6 mask). Checked by eye against the Printables C6 mask ([843358](https://www.printables.com/model/843358-bahtinov-focus-mask-celestron-6-sct)): its centre hole is about 0.36 of the outer diameter, ours 57.5 / 156 = 0.37. No dimensions were taken from that model.
- Measured on the telescope: secondary housing OD 57.0 mm (sleeve bore 57.5), housing face 15 mm above the corrector, dew ring 4 mm tall with cables and obstructions 19 mm above it, so the plate underside must be at least 23 mm above the corrector. Hardware on the secondary face (Bob's knobs) fits inside a 46 mm circle.
- Sleeve 10 mm puts the plate underside 25 mm above the corrector. The 2 mm wide shelf (radius 26.75 to 28.75 mm) rests on the housing face and leaves 3.75 mm radial clearance to the 46 mm hardware circle. Skirt 6 mm, so the barrel below the plate is 16 mm and ends 9 mm above the corrector; the print never touches the corrector.
- Slits are square-ended and run to the aperture edge and to the sleeve wall, to pass as much light as possible. No extra support rings: the plate is small and stiff enough.
- No ribs or rings under the plate: only the sleeve hangs below it, so nothing can catch the dew ring clips and wires.

## Print

- Material: PETG or PLA.
- Orientation: sky face on the bed, sleeve pointing up.
- Layer height / walls / infill: 0.2 mm layers, 2 walls, 15 % infill suggested, not yet printed (plate 2.4 mm).
- Supports: none.
- Notes: mask is 156 mm across. Print `fittest_c6` first to check the seat on the secondary housing.
