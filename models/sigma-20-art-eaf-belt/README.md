---
title: Sigma 20mm Art EAF Belt Saddle
summary: Partial-wrap saddle with a built-in belt lock for an open GT2 belt on the Sigma 20mm Art focus ring and an EAF.
category: Camera
tags: [sigma-20mm-art, eaf, belt, gt2, astrophotography]
status: draft
parametric: no
---

# Sigma 20mm Art EAF Belt Saddle

![cover](images/cover.png)

One printed part. The saddle covers about 140 degrees of the focus ring, has coarse ridges on the lens side, a GT2 toothed channel on the outside and a belt lock at the apex. An open GT2 6 mm belt lies in the channel and runs to the EAF pulley (not part of this model). Belt tension, set only by sliding the EAF, presses the saddle onto the ring.

## Constraints

- Fits: Sigma 20mm f/1.4 Art focus ring, 80 mm over the ribs, 30 mm wide. Saddle is 16 mm wide.
- Clearance: 24 mm free below the ring is the only hard limit. The saddle is 5.7 mm thick over the ring (flange radius 45.7 mm against 40 mm), the belt lock stands 15.8 mm above the ring surface at the apex. Rotate the saddle so the lock faces away from the plate.
- Belt: open GT2, 6 mm wide, 2 mm pitch, teeth inward. Channel teeth are 140-tooth GT2 (pitch diameter 89.13 mm). Cut about 400 mm: the 360 mm path plus two tails of about 20 mm at the lock; trim the tails after tensioning.
- EAF pulley: not modelled. GT2 20-tooth; centre distance about 92 mm, set by the EAF carrier slot.

## Belt lock

- A bridge covers the channel at the apex with one slot in the middle (2.4 mm). It is the retention plate with a hole in the middle.
- Both belt ends run under the bridge from either side, turn 90 degrees up into the slot round rounded edges, and the tails stick out of the top. Turning up puts the two ends tooth to tooth, so the teeth interlock inside the slot.
- One M3x10 set screw through the side of the bridge, with an M3 nut in a hex pocket on the outer face, pins the tails against the slot wall.
- To tension: pull the tails, tighten the screw, trim the tails. Both ends are held by tooth interlock, the 90 degree turn and the screw, not by bolts through the belt.

## Decisions

- **Partial wrap:** the belt tension is what holds the saddle on, so it does not wrap the whole ring. Span is `half_deg` each side of the apex, the ends ramp down to the ring over `ramp_deg`.
- **Prior art read before this design:** the [Samyang 135mm EAF adapter](https://www.printables.com/model/56485-zwo-eaf-adapter-for-samyang-135mm-lens) uses a one-piece slight interference ring, a 2GT 308 mm x 6 mm belt and slides the EAF to tension; the [Canon 70-200 ring](https://www.printables.com/model/436283-ring-focus-belt-canon-70-200mm-f4) has no teeth and pins the ends of an open belt with a screw or pin to cut backlash; the [Ardufocus Sigma 70-300 mount](https://www.printables.com/model/130686-motor-focus-for-sigma-apo-70-300mm-lens-ardufocus-) glues an inverted GT2 belt to the ring and uses a belt coupler; the [GT2 belt coupler](https://www.thingiverse.com/thing:40710) joins two belt ends tooth to tooth in a tight tube and takes a hard pull. The belt lock follows the coupler idea (two ends meshed teeth to teeth) with a clamp screw and tails for tensioning.
- **Teeth under the belt:** the channel teeth stop the belt creeping along the saddle.
- **Coarse ridges (1.5 mm pitch, 0.5 mm high):** the ring's own ribs are finer than a 0.4 mm nozzle can print. Ridges bite 0.2 mm into the rib peaks.
- **Overlapping solids:** the body, shoulders, channel teeth and bridge are separate extrusions that overlap, so the STL is watertight (every edge shared by exactly two triangles, no degenerate triangles).

## Print

- Material: PETG or ASA.
- Orientation: axis vertical, as modelled.
- Layer height / walls / infill: 0.12 mm layers, 4 walls, 40% infill.
- Hardware: 1x M3x10 set screw, 1x M3 nut.
- Notes: tune `ring_fit`, `ridge_h` and `slot` width in `src/lib/drive.scad`. `src/lib/assembly.scad` draws the belt, ring and EAF pulley for screenshots (`-D section=true` for the cut view) and is not rendered.
