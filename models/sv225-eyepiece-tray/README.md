---
title: SV225 Arm Eyepiece Tray
summary: Eyepiece tray (two 2 inch, three 1.25 inch) hung from the SV225 fork arm slots by a front and back plate clamp.
category: Telescope
tags: [telescope, svbony, sv225, alt-az, eyepiece, tray, accessory]
status: draft
parametric: no
---

# SV225 Arm Eyepiece Tray

![cover](images/cover.png)

A flat PETG tray that holds two 2 inch and three 1.25 inch eyepieces, hung level from the fork arm of a Svbony SV225 alt-az mount with the arm at 45 degrees. A clamp plate on the arm's front face and a short plate behind it squeeze the arm through its two slots.

![front](images/front.png)

## Constraints

- Arm (measured): 78.12 mm wide, three 8.3 mm strips, two 26.5 mm slots 112 mm long, 22.5 mm thick, held at 45 degrees. Tray goes on the front (logo) face.
- Arm-face screws and the hardware behind the lower arm are taken from a photo (about plus or minus 10 percent): screws about 70 mm above and 87 mm below the slot centre and two about 106 mm above it, hardware starting about 22 mm below the slot centre and assumed 40 mm deep. The mount base and tripod are not modelled.
- Eyepieces: 2 inch barrels in 54 mm holes, 1.25 inch barrels in 34 mm holes; they hang on their shoulders. Wide shoulders and the bolt heads were checked against stand-in cylinders.
- Hardware: four M5x40 socket head bolts, four M5 nuts.
- The plate is assumed vertical and leaning 45 degrees in its own plane, so the tray hangs level.

![rear](images/rear.png)

## Decisions

- **Slab through the middle of the clamp plate:** the slab's rear face sits flush on the arm and the plate rises above it, so there is no web or gusset and the slab itself bears on the arm. Rejected: a gusset web under a tilted plate (heavy), a leg clamp (compound angles, stability), a long rear plate (hits the hardware behind the lower arm).
- **Bolts above the slab:** two rows at 38 and 52 mm above the slot centre, so every head is at least 12 mm over the slab and the shortened rear plate stays clear of the hardware behind the arm.
- **Eyepiece rows 12 mm further out:** wide shoulders clear the bolt heads.
- **Teardrop bolt holes:** the holes in the plate print horizontally.

## Print

- Material: PETG (ASA if a hand warmer is ever added; PLA softens near warm objects).
- `tray`: slab down on the bed, plate rising from it (75 mm tall). No supports; about 1 percent of the surface is steeper than 45 degrees. Brim recommended. Walls at least 3 perimeters.
- `back_plate`: nut pockets up, flat.
- Assembly: tray plate on the arm front face, back plate behind, bolts through the slots from the front, nuts in the back plate pockets. Slide the clamp to the free upper part of the slots before tightening.
