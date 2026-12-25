// Named values for the Sigma 20mm Art EAF mount. Every value marked ASK is a placeholder for a real
// measurement; the drawing sheets use the same names. Units mm. Include with `use <lib/mount.scad>`.
//
// Frame: x across the plate (+x = EAF side), y up from the plate top surface, z along the plate from
// its front end (the end under the lens hood) toward the camera.

// ---- dovetail plate (William Optics, lens centred on it)
function PW()  = 105;     // plate width (known)
function PT()  = 8;       // ASK plate thickness
function PL()  = 200;     // ASK plate length

// ---- lens on the plate
function AH()  = 64;      // ASK lens axis height above the plate top (24 below the ring + 40 ring radius, assumed)
function RZ()  = 70;      // ASK plate front end to the focus ring front face
function RW()  = 30;      // focus ring width (known)
function RR()  = 40;      // focus ring radius (known)
function LENS_R() = 45;   // ASK lens body radius behind the ring (placeholder)
function HOOD_R() = 52;   // ASK hood radius at the front (placeholder)
function BZ()  = RZ() + RW() / 2;   // belt plane: centre of the saddle channel, along z

// ---- belt
function CD()  = 92;      // axis to shaft centre distance for the 360 mm loop (design value)

// ---- FocusCube v2 (Pegasus): body 56 x 63 x 39, 5 mm motor shaft, 4 x M3 bolts
function CUBE_X() = 56;   // body size across the plate (assumed orientation)
function CUBE_Y() = 63;   // body size up (assumed orientation)
function CUBE_D() = 39;   // body depth, from the shaft face toward the lens front
function MHX() = 42;      // ASK mounting hole spacing across (placeholder)
function MHY() = 42;      // ASK mounting hole spacing up (placeholder)
function MHD() = 3.2;     // M3 clearance
function SX()  = 0;       // ASK shaft centre offset from the face centre, across (+x)
function SY()  = 0;       // ASK shaft centre offset from the face centre, up (+y)
function SL()  = 30;      // ASK shaft length beyond the cube face
function SHAFT_D() = 5;   // motor shaft (Pegasus guide)
function CPL() = 20;      // ASK coupler length
function CPD() = 12;      // ASK coupler outside diameter
function PUL_H() = 17;    // ASK printed 20-tooth pulley total height
function PUL_BZ() = 12;   // ASK belt zone centre from the pulley end facing the cube
function PUL_D() = 19;    // ASK pulley flange diameter

// ---- sled (cube bolts straight to it)
function MT()  = 6;       // riser plate thickness
function FT()  = 6;       // foot thickness
function GAP() = 2;       // clearance between the riser back face and the coupler end
function HZ1() = 15;      // ASK plate hole / slot centre 1: z from the plate front end
function HX1() = 30;      // ASK plate hole / slot centre 1: x from the lens axis
function HZ2() = 40;      // ASK plate hole / slot centre 2
function HX2() = 30;      // ASK plate hole / slot centre 2
function BOLT_D() = 5.5;  // ASK plate thread diameter + clearance
function SLOT_L() = 24;   // sled slot length along x (tension travel is this minus the bolt)

// ---- guide scope shoe (other side, placeholder block)
function SHX() = -72;     // ASK shoe centre x from the lens axis
function SHY() = 30;      // ASK shoe seat height above the plate top
function SHW() = 30;      // ASK shoe width across
function SHL() = 50;      // ASK shoe length along z
function SHH() = 12;      // ASK shoe height

// derived: the cube face plane, the cube centre
function cube_cx() = CD() - SX();
function cube_cy() = AH() - SY();
// shaft face z: the belt plane minus coupler/pulley stack back from the riser
function z_face() = BZ() - PUL_BZ() - CPL() - GAP() - MT();
