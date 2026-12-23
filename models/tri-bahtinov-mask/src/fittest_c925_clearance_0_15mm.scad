// C9.25 fit test: sleeve plus a plain full-radius strip, to check the seat on the secondary and swing round the telescope for clearance.
// Seat radius = 45.5 + skirt_cl (0.15 mm).
include <lib/tribahtinov.scad>
test_part = true; skirt_cl = 0.15;
part_mask();
