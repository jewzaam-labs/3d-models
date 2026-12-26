---
title: Sigma 20mm Art Synta Guide Scope Shoe Mount
summary: Synta-style guide scope shoe turned 90 degrees on a foot that bolts to the dovetail plate opposite the FocusCube sled.
category: Camera
tags: [sigma-20mm-art, synta-shoe, guide-scope, dovetail]
status: draft
parametric: no
---

# Sigma 20mm Art Synta Guide Scope Shoe Mount

![cover](images/cover.png)

The owner's SQA55 adapter shoe (from `telescope-guide-rings.scad`) stands with its base as a vertical wall on the side of the dovetail plate opposite the [FocusCube sled](../sigma-20-art-eaf-mount/README.md), so a guide scope's shoe slides in along the plate with the dovetail channel opening sideways. A foot on the plate carries two slots across the plate, over the plate's two rear slots and offset from each other in z, and two curved arms tie the back of the shoe wall to the foot.

## Constraints

- Fits: William Optics dovetail plate, 105 mm wide. Rear plate slots at x = -44.5 mm (8 mm in from the edge) and x = -21.5 mm (31 mm in), from the owner's description.
- Shoe: the SQA55 rear-ring shoe profile unchanged: 34 mm channel at the base, walls leaning in at 30 degrees, 11 mm high, two holes (4 mm, 6 mm deep) for M3 x 5.7 heat set inserts at 22 mm spacing, shortened from 52 to 42 mm long.
- Foot: 7.25 mm margin from the slots to the foot edge, as on the FocusCube sled. Slots are 24 mm long (18.5 mm of travel), across the plate, 12 mm apart in z.
- Position along the plate is not fixed by the model: the plate's slots run along z, so the shoe goes wherever the bolts are set in them. `REAR_SLOT_Z` only places the mount in the model's frame.

## Decisions

- **Base wall back face clears the outer slot's bolt head:** the wall stands 6 mm outside the outer slot, so the shoe overhangs the plate edge by 4.5 mm.
- **Foot slots run across the plate, staggered in z:** the plate's own slots run along z, so crossing them gives adjustment in both directions; the two bolts are 12 mm apart in z (inside the plate slots' 19 mm length) rather than in a line. Nominally each bolt sits at the slot's outer end, so the foot slides outward, away from the bolt heads.
- **Curved arms are quarter-circle fillets (34 mm radius):** the same smooth curve as the FocusCube sled's wall, one at each end of the shoe so the foot's slots stay clear.
- **Insert holes on the top side of the shoe:** the M3 x 5.7 heat set inserts sit in the upper wall so the screws are reached from above.

## Print

- Material: PETG.
- Orientation: foot flat on the bed; the shoe's leaning walls print without supports.
- Notes: the shoe is the owner's SQA55 shoe geometry, not remeasured.
