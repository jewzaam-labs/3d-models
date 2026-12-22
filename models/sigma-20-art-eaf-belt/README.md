---
title: Sigma 20mm Art EAF Belt Saddle
summary: Partial-wrap saddle and clamp bar that pin an open GT2 belt to the Sigma 20mm f/1.4 Art focus ring for an EAF.
category: Camera
tags: [sigma-20mm-art, eaf, belt, gt2, astrophotography]
status: draft
parametric: no
---

# Sigma 20mm Art EAF Belt Saddle

![cover](images/cover.png)

A saddle covers about 140 degrees of the focus ring. Its lens side has axial ridges that mesh with the ring ribs, its outside has a GT2 toothed channel with belt guides. An open GT2 6 mm belt wraps over it and runs to the EAF pulley (not part of this model); both belt ends finish in the clamp window and are pinned by the clamp bar. Belt tension, set only by sliding the EAF, presses the saddle onto the ring.

## Constraints

- Fits: Sigma 20mm f/1.4 Art focus ring, 80 mm over the ribs, 30 mm wide. Saddle is 22 mm wide.
- Clearance: 24 mm free below the ring is the only hard limit. Saddle outer radius is 45.7 mm (flange) against the 40 mm ring radius.
- Belt: open GT2, 6 mm wide, 2 mm pitch. Saddle teeth are 140-tooth GT2 (pitch diameter 89.13 mm). Start from a 360 mm length and trim so the two ends meet inside the clamp window at the tension you want; there is no extra belt.
- EAF pulley: not modelled. Use a GT2 20-tooth pulley; centre distance about 92 mm, set by the EAF carrier slot.
- Rib pitch: `ridge_pitch` in `src/lib/drive.scad` is 0.75 mm, estimated from a photo. Count the ring ribs over 10 mm and set it.

## Clamp

- Four M3x8 screws. Heads sit in counterbores on the lens side, recessed below the ridges. Screws go radially out through the saddle shoulders and the bar. M3 nuts sit in hex pockets in the top of the bar.
- Tightening the nuts draws the bar onto the belt ends. The bar underside is 0.15 mm below the belt back, so it squeezes the belt into the channel teeth.
- Two screws hold each belt end, one either side of the belt.

## Decisions

- **Partial wrap:** the belt tension is what holds the saddle on, so it does not need to go round the whole ring. Span is `half_deg` either side of the apex, ends ramp down to the ring over `ramp_deg`.
- **Teeth under the belt, including the clamp window,** so the belt cannot slide on the saddle.
- **Open retail GT2 belt:** a closed loop in a stock length was hard to buy; an open belt is cut to length.
- **Saddle outline is one polygon per solid:** the toothed channel, shoulders and body are separate extrusions that overlap, so the STLs are watertight (checked: every edge shared by exactly two triangles).

## Print

- Material: PETG or ASA.
- Orientation: saddle axis vertical, as modelled. Bar prints as an arch with the nut pockets facing up.
- Layer height / walls / infill: 0.12 mm layers, 4 walls, 40% infill.
- Hardware: 4x M3x8 screw, 4x M3 nut.
- Notes: tune `ring_fit` and `ridge_pitch` in `src/lib/drive.scad` first. `src/lib/assembly.scad` shows the belt, ring and EAF pulley for screenshots and is not rendered.
