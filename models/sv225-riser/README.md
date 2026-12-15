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

A solid 240 mm column between the SV225T tripod and the SV225 mount head, so a tall observer can use an 80 mm refractor with a diagonal without lying down. A 3/8-16 rod clamps it: tripod stud, coupler nut (in a hex pocket at the tripod end), rod (in a rod-sized hole), mount thread.

![section](images/section.png)

## Constraints

- Mount base: 77.85 mm diameter measured, recessed with a rim, three ridges and a hub (about 21 mm flat around the threaded hole), female 3/8-16.
- Tripod top: 81.8 mm diameter, flat, male 3/8-16 stud.
- Coupler nut: 14.1 mm across flats, 29.6 mm long (caliper measurement), 16 mm across the corners.
- Rod: 3/8-16 threaded rod, cut to length when assembled. It carries the clamp; the riser carries compression.
- Load: a scope up to 3 kg (tripod rating) on a manual alt-az head.

## Decisions

- **Solid cylinder, flat full-face ends:** the mount's rim, ridges and hub all bear on one flat face. A ribbed or open design leaves the ridges unsupported because the ribs cannot line up with them.
- **Outer diameter matches the mount base (77.9):** more of the mount's rim sits on the riser wall. A 76 mm first print came out about 1 mm short in radius.
- **Rod-sized hole (10 mm) from the mount face, separate hex pocket at the tripod end:** the print showed the 10 mm hole is a snug fit for the 3/8 rod and centres it, and the coupler nut fits the hex (14.5 across flats against 14.1). A hex bore all the way through left too little material under the mount's hub (about 21 mm flat around the threaded hole); with the rod-sized hole the hub sits on plastic.
- **Pocket depth 60 mm, about twice the coupler length (29.6):** generous so the coupler cannot collide with the pocket floor, and it avoids a test print for the depth.
- **Long taper from the rod hole to the hex, not a step:** an abrupt change in section concentrates stress, a fillet reduces it, and a gradual change gives the lowest concentration of the three (Cambridge, *Fundamentals of Machine Design*, stress concentration chapter). The taper is a loft from the Ø10 circle to the hex. Its length is derived from an angle parameter, `angle = 10` degrees from the axis, as (hex corner radius - rod radius) / tan(angle), which is about 19 mm here. The references give no taper-angle rule, so 10 degrees is a judgment; a smaller angle gives a longer taper. The pocket opens at the top of the print, so the wall steps outward as it rises and nothing needs supports at any taper angle.
- **12 walls on a 0.4 mm nozzle (about 5 mm shell):** puts a solid outer wall under the mount's rim, where most of the compression goes. The walls also follow the inner holes, so the rod hole, taper and pocket each get a 5 mm solid shell, which adds strength around the bore. A rib under each of the mount's three ridges was considered and rejected: the mount can sit at any angle on the riser, so ribs could not line up, and the infill below the solid shell already carries that load.
- **No chamfer:** it removes flat bearing area, and the slicer's elephant foot compensation handles the first layer.
- **`test_plate.scad`:** a 3 mm plate with the same hex and rod hole, the rod hole off-centre and at least 10 mm from every other edge, so the fit can be checked with a short print using the final wall count.

![test plate](images/test-plate.png)

## Print

- Material: PETG. ASA also works.
- Orientation: as exported. The mount face is on the bed and the hex pocket opens at the top, so nothing needs supports.
- Walls / infill: 12 walls, honeycomb or grid infill at 20 percent (the load is vertical compression, so straight vertical infill walls suit it). Raise the bottom and top solid layers so the faces sit on a solid shell over the infill.
- Brim recommended for the 240 mm tall ring.
- Assembly: coupler nut on the tripod stud, rod into the coupler, slide the riser over the rod, spin the mount on until tight. Cut the rod so it stops short of the bottom of the mount's thread.
