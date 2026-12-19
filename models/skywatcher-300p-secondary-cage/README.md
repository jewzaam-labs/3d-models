---
title: Sky-Watcher 300P Secondary Dust Cage
summary: Lattice cage plus hinged lid clamp that keeps a fabric dust sock off the secondary mirror of a Sky-Watcher 300P Dob.
category: Astronomy
tags: [secondary-mirror, dust-cover, dobsonian, sky-watcher-300p, flextube]
status: draft
parametric: no
---

# Sky-Watcher 300P Secondary Dust Cage

![cover](images/cover.png)

![open](images/open.png) ![hinge knuckle](images/knuckle_n.png) ![print bed](images/print_bed.png)

A lid clamps onto the secondary holder's post. A lattice cylinder comes up from below along the tube axis and locks onto the lid with a 60 degree bayonet twist. A fabric sock goes over the outside of the cage, so nothing touches the glass. Install and remove it only with the primary covered.

## Constraints

- Fits: Sky-Watcher Flextube 300P (12") secondary. Measured on the owner's scope with a ruler (calipers pending). Glass 98.6 x ~70 x ~12 mm with square edges. Post ~31 mm. Hub 34.5 x 20 mm. Post-to-hub gap 2.7 mm. Glass top to hub 16 mm. Vanes 0.8 mm thick.
- Clearance: cage bore is 8.5 mm clear of the glass outline radially and 10 mm below the lowest glass point. The lid bottom is 4 mm above the glass top. The lid top (z 72) stays under the hub (75) and the vanes (75.5). The hinge and knob sit between the vanes, at 135 and 315 degrees.
- Bore: 32.0 (post 31 + 0.5 per side). 31.8 test-fitted 0.1 to 0.2 mm tight.
- The hinge must swing 0 to 90 degrees without the halves touching. Check it with `part="hinge_check"` and several `ANG` values (empty result = clear). Nothing may sit outboard of the pin except the round knuckles.
- The lid's outer radius is 47.5 inside the 48 cage bore. The bayonet lugs keep full-size bearing faces.

## Decisions

- **Full-thickness lid (9 mm):** the hinge knuckles join a solid lid instead of a thin post. The thin post was rejected as a shear line across the print layers.
- **Two-knuckle hinge:** P has the lower knuckle with an M3 heat-set insert pressed in from the bed. N has the upper knuckle, and an M3 x 8 goes down through it from the top. A third knuckle was removed.
- **No gaps:** each half is solid from z 63 to 72. The only clearance is the 0.3 mm between the knuckles. Next to a knuckle, the clearance cut closes at 45 degrees, leaving no ledge.
- **Screw tab:** P's tab sits in a pocket in N's top and is flush with it. The pocket is open to the rim, because the tab swings out toward the rim as the lid opens and a wall there catches it.
- **45 degree scarf split, all the way to the knuckles:** P laps over N. P's first layer is pulled in 0.4 mm (a chamfer, not a step). On the hinge side the gap opens linearly by 0.3 mm toward the pin, so the clamp force goes onto the post, not onto the faces near the hinge (a test print bound there).
- **No bayonet detent:** the lug's fit in the run holds the cage. A test print could not pass the detent bump.
- **Tab underside chamfer 0.4 mm:** eases the tab over N when closing.
- **Captive knob screw:** an M3 self-taps through a 2.7 mm hole in the tab, and its upper threads are filed off so it spins free. A knurled knob is heat-pressed onto the head.
- **Fabric sock outside the cage**, not inside it.

## Print

- Material: PETG or ASA. PLA is fine for a test fit.
- Orientation: as exported. Lid halves on their flat underside. Cage upright with the base on the bed. Knob with the head pocket up.
- Layer height / walls / infill: 0.2 mm, 3+ walls. Use low infill on the lid halves; the solid lid is about 28 cm3 per half.
- Supports: under P's tab and N's upper knuckle only. The cage needs none.
- Hardware: M3 heat-set inserts 4 mm long in 4.0 holes (wall at least 1.6). Hinge screw M3 x 8 from the top. Knob screw M3 x 14 (ends flush with the lid underside). Head 5.4 x 3, heat-pressed into the knob's 5.3 pocket.
- Notes: bore size is still being dialed in with test prints.
