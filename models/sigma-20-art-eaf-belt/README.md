---
title: Sigma 20mm Art EAF Belt Drive
summary: Split clamp pulley and GT2 EAF pulley that drive the Sigma 20mm f/1.4 Art focus ring with an open GT2 belt.
category: Camera
tags: [sigma-20mm-art, eaf, focuscube2, belt, astrophotography]
status: draft
parametric: no
---

# Sigma 20mm Art EAF Belt Drive

![cover](images/cover.png)

A two-half clamp pulley grips the focus ring; an open retail GT2 6 mm belt runs to a 20-tooth pulley on the EAF shaft. Both belt ends are pinned in an anchor block on the clamp, opposite the EAF.

## Constraints

- Fits: Sigma 20mm f/1.4 Art focus ring, 80 mm over the ribs, 30 mm wide.
- Clearance: 24 mm free below the focus ring is the only hard limit. The lens pulley is 19.6 mm long, 91.4 mm flange diameter.
- EAF: FocusCube2 universal, shaft bore `eaf_shaft_d` (6 mm placeholder, set to the real coupler) with an M3 set screw.
- Plate: William Optics dovetail plate, 105 mm wide, lens centred. Motor carrier is not modelled yet (needs plate slot positions and FocusCube2 bracket holes).
- Drive: GT2, 140 teeth on the lens (pitch diameter 89.13 mm, tip OD 88.37 mm), 20 on the EAF (12.73 / 11.97 mm), 7:1. Centre distance 92 mm, EAF carrier slot to adjust.
- Belt: open GT2 6 mm. Loop-equivalent length 359.9 mm; cut 400 mm so both ends reach the anchor.

## Decisions

- **Open belt, ends pinned:** the lens needs little travel, so a long belt with both ends anchored on the pulley opposite the EAF avoids hunting for a stock closed-loop length. A custom-pitch printed TPU belt was built first and dropped in favour of retail GT2.
- **Split clamp, not a solid ring:** the ring cannot be slid on from either end with the lens assembled.
- **Set screws pinch the belt ends:** two M3x8 self-tapping screws, one per end. A buckle-in-pocket anchor is the alternative if they slip.

## Print

- Material: PETG or ASA for both pulleys.
- Orientation: axis vertical, as rendered. `lens_pulley` prints both halves.
- Layer height / walls / infill: 4 walls, 40% infill on the pulleys.
- Hardware: 2x M3x16 bolt and nut for the clamp, 2x M3x8 for the belt ends, 1x M3 set screw and nut for the EAF pulley.
- Notes: first print is a fit test. Tune `lens_fit` in `src/lib/drive.scad` and `clamp_gap` in `src/lens_pulley.scad`.
