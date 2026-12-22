---
title: Sigma 20mm Art EAF Belt Drive
summary: Split clamp pulley, EAF pulley and printed TPU belt that drive the Sigma 20mm f/1.4 Art focus ring from an EAF.
category: Camera
tags: [sigma-20mm-art, eaf, focuscube2, belt, astrophotography]
status: draft
parametric: no
---

# Sigma 20mm Art EAF Belt Drive

![cover](images/cover.png)

A two-half clamp pulley grips the focus ring; a custom-pitch printed TPU belt runs to a small pulley on the EAF shaft. Pulley and belt tooth pitch are ours, so nothing needs to match a retail belt.

## Constraints

- Fits: Sigma 20mm f/1.4 Art focus ring, 80 mm over the ribs, 30 mm wide.
- Clearance: 24 mm free below the focus ring is the only hard limit. The lens pulley is 21 mm long, 92.1 mm flange diameter.
- EAF: FocusCube2 universal, shaft bore `eaf_shaft_d` (6 mm placeholder, set to the real coupler) with an M3 set screw.
- Plate: William Optics dovetail plate, 105 mm wide, lens centred. Motor carrier is not modelled yet (needs plate slot positions and FocusCube2 bracket holes).
- Drive: 2.5 mm pitch, 112 teeth on the lens, 20 on the EAF (5.6:1), 147-tooth belt, centre distance 94.13 mm for the exact belt length.

## Decisions

- **Printed belt, custom pitch:** both pulleys and the belt are ours, so the profile is free. A retail GT2 belt was the alternative; rejected by the owner.
- **Split clamp, not a solid ring:** the ring cannot be slid on from either end with the lens assembled.
- **Belt printed as a round loop** (as in the first prototype), stretched into a stadium on the pulleys. Belt is 1 tooth short of the path so it sits taut.

## Print

- Material: PETG or ASA for the pulleys, TPU 95A for the belt.
- Orientation: all parts with the axis vertical, as rendered. `lens_pulley` prints both halves.
- Layer height / walls / infill: 0.12 mm layers for the belt teeth; 4 walls, 40% infill on the pulleys.
- Hardware: 2x M3x16 bolt and nut for the clamp, 1x M3 set screw and nut for the EAF pulley.
- Notes: first print is a fit test. Tune `lens_fit`, `clr` and `clamp_gap` in `src/lib/drive.scad` and the clamp.
