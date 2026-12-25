// Named values for the Sigma 20mm Art EAF mount. Every value marked ASK is a placeholder for a real
// measurement; the drawing sheets use the same names. Units mm. Include with `use <lib/mount.scad>`.
//
// Frame: x across the plate (+x = EAF side), y up from the plate top surface, z along the plate from
// its front end (the end under the lens hood) toward the camera.

// ---- dovetail plate (William Optics, lens centred on it)
function PW()  = 105;     // plate width (known)
function PT()  = 18;      // plate thickness (sheet 1, A: measured)
function PL()  = 200;     // ASK plate length

// ---- lens on the plate
function AH()  = 64;      // ASK lens axis height above the plate top (24 below the ring + 40 ring radius, assumed)
function RZ()  = 51;      // plate front end to the focus ring front face: B = 82 to the mounting ring, minus 30 ring and 1 dead zone
function RW()  = 30;      // focus ring width (known)
function RR()  = 40;      // focus ring radius (known)
function LENS_R() = 45;   // lens body radius: OD about 90 mm (owner), from the front of the plate to the focus ring
function HOOD_R() = 45;   // front of the lens: same 90 mm OD as the body (owner: no wider hood)
function BELT_SHIFT() = 4; // belt plane moved toward the plate front from the ring centre: the 21 mm saddle then sits flush with the ring's front edge (ring 30 wide), which moves the riser away from the plate bolt heads
function BZ()  = RZ() + RW() / 2 - BELT_SHIFT();   // belt plane: centre of the saddle channel, along z

// ---- belt
function LENS_GAP() = 3;  // riser lens-side edge to the lens body with the sled pushed fully in (tight, not crazy); the sled then slides OUT to tension the belt
function CD()  = sqrt(shaft_x() * shaft_x() + (AH() - shaft_y()) * (AH() - shaft_y()));   // derived: axis to shaft centre distance

// ---- FocusCube v2 (Pegasus): body 56 x 63 x 39, 5 mm motor shaft, 4 x M3 bolts
function CUBE_X() = 56;   // body size across the plate (assumed orientation)
function CUBE_Y() = 63;   // body size up (assumed orientation)
function CUBE_D() = 39;   // body depth, from the shaft face toward the lens front
function MHX() = 40;      // mounting hole spacing across (sheet 2, C: measured)
function MHY() = 27.5;    // mounting hole spacing up (sheet 2, D: measured)
function MHD() = 3.2;     // M3 clearance
function SX()  = 0;       // shaft centre offset from the face centre, across (sheet 2, E = 28 = 56/2)
function SY()  = -MHY() / 2;   // shaft centre offset from the face centre, up: owner's test print shows the shaft is centred between the two lens-side mounting screws (13.75 mm from the face centre), not at F = 14 mm from the end
function SL()  = 14;      // shaft stub beyond the cube face (sheet 3, H: measured)
function SHAFT_D() = 5;   // motor shaft (Pegasus guide)
function PUL_H() = 20.1;  // printed 20T pulley total height (Thingiverse 7015604: 7.6 base + 11 teeth + 1.5 retainer)
function PUL_BZ() = 13.3;  // belt zone centre from the cube end (base 7.6 + 0.5 idler, belt zone to 18.6; centre 13.35)
function PUL_D() = 21.45; // pulley largest diameter (Thingiverse 7015604 bounding box)

// ---- sled (cube bolts straight to it)
function MT()  = 6;       // riser plate thickness
function FT()  = 6;       // foot thickness
function PUL_OFF() = 2;   // cube face to the pulley start (sheet 3, K: measured); the riser's big hole lets the gear base sit this close
function GEAR_HOLE_D() = 24; // hole through the riser for the gear base (21.45 mm across), a slot as long as the cube's slide
function HZ1() = 15.5;      // ASK plate hole / slot centre 1: z from the plate front end
function HX1() = 0;       // ASK plate hole / slot centre 1: x from the lens axis
function HZ2() = 15.5;      // ASK plate hole / slot centre 2
function HX2() = 21.5;      // ASK plate hole / slot centre 2
function BOLT_D() = 5.5;  // ASK plate thread diameter + clearance
function SLOT_L() = 18;      // sled slot length along x (tension travel is this minus the bolt)
// one sled slot per plate hole in both rows, over x = 0 and 21.5. With the sled pushed fully in the plate bolt sits at the
// slot's outer (+x) end; the slot runs inward (-x) from the hole, so sliding the sled out moves the bolt toward its inner end
function SLOTS() = [for (z = PH_Z(), x = [HX1(), HX2()]) [x, z]];   // both rows of plate holes


// derived: cube lying on its side on the foot (a 56 mm side face down, shaft 14 mm from the end that faces the lens).
// shaft height above the plate top = foot thickness + shaft distance from the side face (E). The belt is open,
// so the centre distance is free: the cube sits as close to the lens as LENS_GAP allows, to keep its weight near the plate.
function CUBE_LIFT() = 3;  // nominal gap between the cube's side and the foot; the riser's holes are slots so the cube slides down onto the foot
function SLOT_DOWN() = 3.5; // slot travel below the nominal hole position: cube rests 3 mm down, 0.5 mm to spare (owner's print: about 1 mm was left)
function SLOT_UP() = 0.5;   // slot travel above it
function shaft_y() = FT() + CUBE_LIFT() + CUBE_X() / 2 + SX();
function cube_x0() = LENS_R() + LENS_GAP() + 5;           // cube end nearest the lens: 5 mm riser overhang plus the gap
function shaft_x() = cube_x0() + (CUBE_Y() / 2 + SY());
function cube_x1() = cube_x0() + CUBE_Y();
function face_cx() = cube_x0() + CUBE_Y() / 2;            // centre of the shaft face, across the plate
function face_cy() = FT() + CUBE_LIFT() + CUBE_X() / 2;                 // centre of the shaft face, up
// shaft face z: the belt plane minus coupler/pulley stack back from the riser
function HUB_EXT() = MT(); // extra hub length on the owner's reprinted gear: its base starts PUL_OFF from the cube face (inside the riser's big hole) and reaches this much further, so the belt zone still lands on the ring
function z_face() = BZ() - PUL_BZ() - PUL_OFF() - HUB_EXT();   // the riser stays where it was; the gear is the part that is adjusted

// ---- the plate's own holes and slots (owner sketch, sheet 1; spacing and slot z are read from a not-to-scale sketch)
function PH_X() = [-21.5, 0, 21.5];   // three round holes across, centred on the lens axis (31 mm from the left edge)
function PH_Z() = [15.5, 55];         // z of the two hole rows from the plate front end (same three x in each row)
function PH_D() = 6;                  // hole diameter
function PS_L() = 19;                 // side slot length along the plate
function PS_W() = 5.5;                // side slot width (assumed from the sketch)
function PS_XZ() = [[-44.5, 17], [-44.5, 64], [44.5, 64]];   // side slots: x (8 mm in from the edge), z
