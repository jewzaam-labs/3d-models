---
title: SCT Step-Down Ring
summary: Carrier and step-down ring that stop a Celestron C9.25 EdgeHD down to 210 mm, with rim fit gauges.
category: Telescope
tags: [sct, celestron, c925, edgehd, aperture-mask, step-down, collimation]
status: draft
parametric: no
---

# SCT Step-Down Ring

![cover](images/cover.png)

A carrier ring sits on the outside of the telescope's plastic front rim and holds a thin step-down ring that stops the aperture down to 210 mm. Used for the SCT collimation work ([work#16](https://github.com/thelenorith/work/issues/16)).

## Constraints

- Fits: Celestron C9.25 EdgeHD front rim, rim OD 268 mm (tape-measured, uncertain), rim radial width 3.6 mm (measured). The skirt hugs the rim OD with 0.5 mm radial clearance.
- Stop: 210 mm diameter, ring OD 252 mm, 1.2 mm plate, 45 degree chamfers 0.4 mm on both faces of the stop edge.
- Wires: an open 16 mm slot through carrier skirt and ring lets the carrier be lowered over the connected dew heater wires. Slot angle (`notch_ang`) is unknown until the wire exit is measured.
- The carrier is 273 mm across, over the X1 Carbon bed (256 mm). It must be printed as 3 x 120 degree pieces; the split is not built yet.

## Decisions

- **Outside the rim, not inside:** the dew ring leaves no clearance at its wire clips, so an earlier flat ring with a lip inside the dew ring ID was dropped.
- **Separate ring on a ledge:** the stop plate is a clean flat part that drops into the carrier, so the stop diameter can change without reprinting the carrier.
- **Gauges first:** `gauges.scad` prints five throw-away arcs (ID 266 to 270 mm, engraved). Pick the one that slips on the rim, then set `rim_od` and `skirt_cl` in `src/lib/stepdown.scad`.
- **Rejected:** a standoff and a tall lip, as too complex.

## Print

- Material: PETG or PLA; ASA for long outdoor use.
- Orientation: carrier flange on the bed, skirt up; ring and gauges flat.
- Layer height / walls / infill: 0.2 mm layers, 3 walls; ring 1.2 mm (6 layers) solid.
- Supports: none.
- Notes: not printed yet. Parameters are documented in the header of `src/lib/stepdown.scad`. Print `gauges` first; set `rim_od`, `notch_ang`, `skirt_cl` from the result, then re-render.
