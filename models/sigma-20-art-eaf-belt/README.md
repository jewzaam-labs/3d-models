---
title: Sigma 20mm Art EAF Belt Saddle
summary: Partial-wrap saddle and separate belt lock plate for an open GT2 belt on the Sigma 20mm Art focus ring and an EAF.
category: Camera
tags: [sigma-20mm-art, eaf, belt, gt2, astrophotography]
status: draft
parametric: no
---

# Sigma 20mm Art EAF Belt Saddle

![cover](images/cover.png)

Two printed parts: the saddle and a separate belt lock plate. The saddle covers about 140 degrees of the focus ring, has coarse ridges on the lens side, a GT2 toothed channel on the outside, a 45 degree chamfer along the outside edges of both shoulders and two insert pockets at the apex for the plate. An open GT2 6 mm belt lies in the channel and runs to the EAF pulley (not part of this model). Belt tension, set only by sliding the EAF, presses the saddle onto the ring.

## Constraints

- Fits: Sigma 20mm f/1.4 Art focus ring, 80 mm over the ribs, 30 mm wide. Saddle is 21 mm wide.
- Clearance: 24 mm free below the ring is the only hard limit. The saddle is 5.7 mm thick over the ring (flange radius 45.7 mm against 40 mm); the plate sits on the shoulders and its top is 13.0 mm above the ring surface at the apex. Rotate the saddle so the lock faces away from the plate.
- Belt: open GT2, 6 mm wide, 2 mm pitch, teeth inward. Channel teeth are 140-tooth GT2 (pitch diameter 89.13 mm). Cut about 400 mm: the 360 mm path plus two tails of about 20 mm at the lock; trim the tails after tensioning.
- EAF pulley: not modelled. GT2 20-tooth; centre distance about 92 mm, set by the EAF carrier slot.

## Belt lock

- The plate (`lens_belt_lock`) is a separate part. Lay the belt in the saddle channel first, then fit the plate on the shoulders at the apex. Two M3x10 screws with washers (6 mm plate, 0.5 mm washer, about 3.5 mm into the insert) go into two M3 heat-set inserts (4 mm long) in the saddle shoulders, one either side of the slot. The screw holes are plain through holes, no head recess.
- The plate has one slot in the middle (2.4 mm). The belt ends run under the plate from either side, turn 90 degrees up into the slot round rounded underside edges (radius 2 mm), and the tails stick out of the top. Turning up puts the two ends tooth to tooth.
- The clamp is a rib on the plate underside over the channel. Its underside is concentric with the saddle, 0.15 mm (`lock_squeeze`) below the belt back, so when the two plate screws pull the plate onto the shoulders the rib presses both belt ends into mesh with the channel teeth. Tension is held there, not by the slot. The slot is not a snug fit: the two meshed ends measure 2.2 mm and the printed slot comes out about 0.15 mm under the modelled width.
- The plate body underside is concave, the same radius as the shoulder tops, so it rests on the shoulders along its whole length.
- To tension: pull the tails, trim them. Undo the two plate screws to remove the belt.
- The channel teeth on the +y half of the saddle are shifted half a pitch from the -y half. Without that, mirror-image teeth would meet tooth to tooth in the slot instead of interlocking.

## Decisions

- **Partial wrap:** the belt tension is what holds the saddle on, so it does not wrap the whole ring. Span is `half_deg` each side of the apex, the ends ramp down to the ring over `ramp_deg`.
- **Prior art read before this design:** the [Samyang 135mm EAF adapter](https://www.printables.com/model/56485-zwo-eaf-adapter-for-samyang-135mm-lens) uses a one-piece slight interference ring, a 2GT 308 mm x 6 mm belt and slides the EAF to tension; the [Canon 70-200 ring](https://www.printables.com/model/436283-ring-focus-belt-canon-70-200mm-f4) has no teeth and pins the ends of an open belt with a screw or pin to cut backlash; the [Ardufocus Sigma 70-300 mount](https://www.printables.com/model/130686-motor-focus-for-sigma-apo-70-300mm-lens-ardufocus-) glues an inverted GT2 belt to the ring and uses a belt coupler; the [GT2 belt coupler](https://www.thingiverse.com/thing:40710) joins two belt ends tooth to tooth in a tight tube and takes a hard pull. The belt lock follows the coupler idea (two ends meshed teeth to teeth) with tails for tensioning.
- **Teeth under the belt:** the channel teeth stop the belt creeping along the saddle.
- **Channel walls flare 45 degrees from the tooth tips up:** printed with the saddle axis vertical, the upper guide wall would otherwise be a flat ledge over the channel. The walls are vertical only up to the tooth tips (the underside there is a short bridge across each tooth gap), then widen at 45 degrees to the shoulder top, so no overhang is steeper than 45 degrees and no supports are needed. The saddle stays 21 mm wide; the insert pockets are centred on the flat top of the shoulder, so their walls are about 1.1 mm, not 1.6 mm, by design.
- **Build order, so nothing pokes through anything:** the body, shoulders and teeth are unioned while longer than needed, trimmed to exactly the saddle span by one wedge (so all three end in the same plane), then the 45 degree outside chamfer and the insert pockets are cut last. Sample angles and the ridge phase are chosen so no vertex lies on the cut plane.
- **One ramp factor for every outer surface:** at the saddle ends the channel floor, tooth tips and shoulder top are all lowered by the same factor, so the teeth get shallower and shorter until they are 0.3 mm high, the flare shrinks with them and stays 45 degrees. Teeth continue into the ramp, so the shoulder underside there is a bridge over the teeth, not an overhang. Everything is built from the same functions (`lib/drive.scad`), not from separately fitted parts, to avoid slivers where surfaces meet.
- **Teeth offset half a pitch between the two halves of the saddle:** see Belt lock.
- **Coarse ridges (1.5 mm pitch, 0.5 mm high):** the ring's own ribs are finer than a 0.4 mm nozzle can print. Ridges bite 0.2 mm into the rib peaks.
- **Overlapping solids:** the body, shoulders and channel teeth are separate extrusions that overlap, so the STL is watertight (every edge shared by exactly two triangles, no degenerate triangles).

## Print

- Material: PETG or ASA.
- Orientation: saddle as modelled (axis vertical). Plate lying on its top face (outer face down), underside up. No supports needed.
- Layer height / walls / infill: 0.12 mm layers, 4 walls, 40% infill.
- Hardware: 2x M3 heat-set insert (4 mm long, 4.0 mm pockets, 4.0 mm deep, centred on the shoulder top), 2x M3x10 screw, 2x M3 washer.
- Notes: tune `ring_fit`, `ridge_h` and `lock_slot_w` in `src/lib/drive.scad`. `src/lib/assembly.scad` draws the belt, ring and EAF pulley for screenshots (`-D section=true` for the cut view, `-D explode=30` to lift the plate) and is not rendered.
