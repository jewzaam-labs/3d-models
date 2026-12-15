---
title: SV225 Riser
summary: Raises a Svbony SV225 alt-az mount head 9 in (12 in with a 3 in spacer) above its SV225T tripod on a 3/8-16 rod.
category: Telescope
tags: [telescope, svbony, sv225, alt-az, riser, mount]
status: draft
parametric: no
---

# SV225 Riser

![cover](images/cover.png)

A solid 9 inch (228.6 mm) column between the SV225T tripod and the SV225 mount head, plus a plain 3 inch spacer that stacks on top for 12 inches, so a tall observer can use an 80 mm refractor with a diagonal without lying down. A 3/8-16 rod is anchored to the tripod top by a 1/4-20 bolt through the tripod's center hole and carries the clamp; the riser and spacer carry compression.

![section](images/section.png)

![spacer](images/spacer.png)

## Constraints

- Mount base: 77.85 mm diameter measured, recessed with a rim, three ridges and a hub (about 21 mm flat around the threaded hole), female 3/8-16.
- Tripod top: 81.8 mm diameter, flat, with a plain center hole that passes a 1/4 in bolt (no thread). The spreader attaches to the underside of the top, separate from the mount load, so nothing can be added under the plate except a bolt head.
- Coupling nut: the original 3/8-16 coupler is 14.1 mm across flats, 29.6 mm long, 16 mm across the corners. The pocket is sized for it. The reducing coupling nut (3/8-16 to 1/4-20, about 1 in long, 1/2 in hex) fits with room to spare; check the hex width of the one you buy.
- Rod: 3/8-16 threaded rod (a 2 ft length). The mount's threaded hole is a bit over 5/8 in deep; target 1/2 in of rod engagement. It carries the clamp; the riser carries compression.
- Load: a scope up to 3 kg (tripod rating) on a manual alt-az head.
- Print volume: Bambu X1 Carbon is 256 mm in Z, so a single piece cannot be 12 inches. 9 in plus a 3 in spacer reaches 12 in.

## Decisions

- **9 in riser plus 3 in spacer:** the riser is 228.6 mm and the spacer 76.2 mm; together 304.8 mm (12 in). Use the riser alone for 9 in. The spacer is the top portion only: the rod hole, no pocket. Glue it to the riser to keep them together if wanted. For another height, stretch the spacer in Z in the slicer; the hole and diameter stay the same.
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
- Orientation: as exported. The riser's mount face is on the bed and the hex pocket opens at the top, so nothing needs supports. The spacer can print either end down.
- Walls / infill: 12 walls, honeycomb or grid infill at 20 percent (the load is vertical compression, so straight vertical infill walls suit it). Raise the bottom and top solid layers so the faces sit on a solid shell over the infill.
- Brim recommended for the tall riser.

## Install

Parts: 1/4-20 bolt, washer (optional), 3/8-16 to 1/4-20 reducing coupling nut, 3/8-16 threaded rod (cut to the stack height), the riser (and spacer if used).

1. Remove the tripod's center pin and its hardware. Take the spreader off if you need access to the underside of the top.
2. Insert the 1/4-20 bolt up through the center hole from below, head against the underside of the top plate.
3. Thread the reducing coupling nut onto the bolt from above and tighten it down onto the top plate. Hold the bolt head from below if it turns. The bolt needs about 7 mm of thread (about 6 threads) engaged in the nut: length at least the plate thickness plus 7 mm, plus a washer if used.
4. Thread the 3/8-16 rod into the nut's 3/8 side, about 1/2 in deep. With a 1 in nut the rod length comes out equal to the stack height (9 in riser: 9 in; with the 3 in spacer: 12 in), so that 1/2 in of rod shows above the top.
5. Refit the spreader on the underside if it does not collide with the bolt head.
6. Slide the riser over the rod and the nut: the hex pocket drops over it. Put the spacer on top if used.
7. Confirm 1/2 in of threaded rod shows above the top of the stack.
8. Screw the mount down onto the exposed rod until it is firm. The mount's threaded hole is a bit over 5/8 in deep, so 1/2 in of rod leaves a margin and keeps the rod from bottoming out.

The mount threads are metal. The firm clamp keeps the mount-to-riser joint closed when the head is tilted to 45 degrees. The clamp load runs through the bolt head and the top plate, not the spreader.
