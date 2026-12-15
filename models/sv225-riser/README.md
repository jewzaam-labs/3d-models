---
title: SV225 Riser
summary: Raises a Svbony SV225 alt-az mount head 240 mm above its SV225T tripod, clamped by a 3/8-16 threaded rod.
category: Telescope
tags: [telescope, svbony, sv225, alt-az, riser, mount]
status: draft
parametric: no
---

# SV225 Riser

![cover](images/cover.png)

A solid 240 mm column between the SV225T tripod and the SV225 mount head, so a tall observer can use an 80 mm refractor with a diagonal without lying down. A 3/8-16 rod runs through the bore: tripod stud, coupler nut, rod, mount thread.

![section](images/section.png)

## Constraints

- Mount base: 77.85 mm diameter measured, recessed with a rim, three ridges and a hub (about 21 mm flat around the threaded hole), female 3/8-16.
- Tripod top: 81.8 mm diameter, flat, male 3/8-16 stud.
- Coupler nut: 14.1 mm across flats, 28.5 mm long, 16 mm across the corners.
- Rod: 3/8-16 threaded rod, cut to length when assembled. It carries the clamp; the riser carries compression.
- Load: a scope up to 3 kg (tripod rating) on a manual alt-az head.

## Decisions

- **Solid cylinder, flat full-face ends:** the mount's rim, ridges and hub all bear on one flat face. A ribbed or open design leaves the ridges unsupported because the ribs cannot line up with them.
- **Outer diameter matches the mount base (77.9):** more of the mount's rim sits on the riser wall. A 76 mm first print came out about 1 mm short in radius.
- **One straight hex bore, no pocket, no cone:** the coupler nut drops in with a tight fit (14.5 across flats against 14.1). The hex also centres the tripod end. Rejected: a stepped pocket with a 45 degree cone, which was only there to avoid an overhang.
- **1 mm web with a 10 mm hole at the mount face:** centres the rod at the mount end. The rod thread cuts the hole, or ream it with a drill bit. The older 10.5 mm hole was slightly loose.
- **No chamfer:** it removes flat bearing area, and the slicer's elephant foot compensation handles the first layer.
- **`test_plate.scad`:** a 3 mm plate with the same hex and rod hole, the rod hole off-centre and at least 10 mm from every other edge, so the fit can be checked with a short print using the final wall count.

![test plate](images/test-plate.png)

## Print

- Material: PETG. ASA also works.
- Orientation: as exported. The mount face is on the bed and the web prints first; the bore opens upward, so nothing needs supports.
- Walls / infill: about 10 walls, grid or honeycomb infill at 15 to 20 percent (the load is vertical compression, so straight vertical infill walls suit it).
- Brim recommended for the 240 mm tall ring.
- Assembly: coupler nut on the tripod stud, rod into the coupler, slide the riser over the rod, spin the mount on until tight. Cut the rod so it stops short of the bottom of the mount's thread.
