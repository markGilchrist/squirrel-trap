// Hammer, bar and trip for the VERTICAL tunnel with a VERTICAL hinge (millimetres).
// Same model frame as squirrel_trap.scad: x across the tunnel, y out from the kill board (board face y = 0, roof y = 100), z along the tunnel
// (z is up on the post; the entrance is at the bottom, z = -255, and the closed top wall is z 45..51, with the gear layer above it at z 55).
// The hammer hinge shaft is vertical at (HX, HY). The two arms sweep in a horizontal plane and the bar, which is vertical, pins the animal against the kill board.
// Render one part with  -D 'part="name"'  or run export_vh.sh.   part = "check" prints nothing but is used by the sweep script.

part = "assembly";
$fn  = 40;

// ---- tunnel (inside faces) ----
TX0 = -150;  TX1 = -62;                 // inside faces in x (walls 6 mm thick, outer faces -156 and -56)
TY0 = 6;     TY1 = 94;                  // inside faces in y (board and roof)
ZTOP = 45;                              // underside of the closed top wall

// ---- hammer ----
HX = -138;  HY = 16;                    // hinge shaft (6 mm rod, vertical). HY is 16, not 12: the arm hub (radius 9) must clear the board by 1 mm as it turns. The main model needs the whole hinge, chain and pawl moved +4 in y.
LA = 52;                                // arm length, hinge to bar axis
PHI_C = 74.7;  PHI_END = -3.6;          // closed and cocked angles, deg from +y towards +x (same as the main model)
ARM_W = 12;  ARM_T = 6;                 // arm width and thickness
ARM_Z = [[-42,-36], [22,28]];           // lower and upper arm, z ranges
BAR_Z = [-42, 28];                      // bar length 70, passes through both arm tips
BAR_W = 10;  BAR_D = 8;                 // bar section: tangential x radial
ROD_D = 4;                              // 4 mm steel rod through the bar and both arm tips

// ---- stop pins (where the arms land when closed) ----
PIN_D = 8;  PIN_R = 40;
PIN_LAT = ARM_W/2 + PIN_D/2 + 0.6;                           // pin centre sits this far to the side of the closed arm's centre line (0.6 mm gap)
PHI_PIN = PHI_C + atan(PIN_LAT/PIN_R);
PIN_XY = [HX + sqrt(PIN_R*PIN_R+PIN_LAT*PIN_LAT)*sin(PHI_PIN), HY + sqrt(PIN_R*PIN_R+PIN_LAT*PIN_LAT)*cos(PHI_PIN)];

// ---- bait lever (the trip) ----
BL_X = -100;                            // lever sits at this x, 6 mm wide
BL_PIV = [14, 40];                      // pivot in (y, z): 4 mm pin along x
BL_CUP = [48, 37];                      // bait dish centre in (y, z)
BL_CABLE_Y = 30;                        // the cable goes up from a hole in the arm at this y, through a slot in the top wall (3 x 10 mm at x -100, y 25..35)
SLOT = [[BL_X-1.5,25],[3,10]];          // slot in the top wall: x0,y0 and size

module grub() rotate([0,90,0]) cylinder(d=2.9, h=14, $fn=16);   // along +x from the hub centre

// 2D arm in the plane, pointing along +y, hinge at the origin
module arm2d() difference() {
  hull() { intersection() { circle(r=9); translate([-9,-5.5]) square([18,30]); }   // hub, flattened on the board side so it clears the board by 0.5 mm
          translate([0,LA]) circle(r=ARM_W/2); }
  circle(d=6.4);
  translate([0,LA]) circle(d=ROD_D+0.4, $fn=24);
}
module p_vh_arm() difference() {                          // print flat; make 2 (lower and upper are identical)
  linear_extrude(ARM_T) arm2d();
  translate([0,0,ARM_T/2]) grub();                        // M3 grub screw onto the hinge shaft
}
module p_vh_bar() difference() {                          // print on its side; 4 mm rod through the hole
  translate([-BAR_W/2,-BAR_D/2,0]) cube([BAR_W,BAR_D,BAR_Z[1]-BAR_Z[0]]);
  translate([0,0,-1]) cylinder(d=ROD_D+0.3, h=BAR_Z[1]-BAR_Z[0]+2, $fn=24);
}
module p_vh_pin() difference() {                          // M4 x 30 bolt through the hole; two of these
  cylinder(d=PIN_D, h=13);
  translate([0,0,-1]) cylinder(d=4.4, h=15, $fn=20);
}
module p_vh_foot() difference() {                         // hinge foot: plate in the corner under the lower arm, flange screwed to the board
  union() {
    translate([TX0,TY0,-50]) cube([49,24,6]);             // plate z -50..-44 (49 long so the closed bar's bumper clears it), 2 mm below the lower arm
    translate([-124,TY0,-50]) cube([32,3,20]);             // flange against the board face, x -124..-92, clear of the arm hub
  }
  translate([HX,HY,-52]) cylinder(d=6.4, h=10);           // shaft bearing
  translate([PIN_XY[0],PIN_XY[1],-46]) cylinder(d=4.4, h=8, $fn=20);   // stop pin bolt
  for (x=[-118,-98]) translate([x,0,-37]) rotate([-90,0,0]) cylinder(d=3.4, h=20, $fn=16);   // M3 through the board
}
// bait lever: profile in (y, z), 6 mm wide in x. Pivot at BL_PIV, dish arm out to BL_CUP, tail up through a slot in the top wall.
module p_vh_baitlever() difference() {
  union() {
    translate([-3,0,0]) rotate([90,0,90]) linear_extrude(6) union() {                 // x -3..3, local (y,z)
      hull() { translate(BL_PIV) circle(r=6); translate([BL_CUP[0]-8,BL_CUP[1]-3]) square([4,6]); }   // arm to the dish
    }
    translate([0,BL_CUP[0],BL_CUP[1]-3]) cylinder(d=26, h=3);                          // dish floor
    translate([0,BL_CUP[0],BL_CUP[1]]) difference() { cylinder(d=26, h=3); translate([0,0,-1]) cylinder(d=20, h=5); }   // rim
  }
  translate([-5,BL_PIV[0],BL_PIV[1]]) rotate([0,90,0]) cylinder(d=4.4, h=10, $fn=20);   // pivot pin
  translate([0,BL_CABLE_Y,BL_PIV[1]-5]) cylinder(d=1.6, h=14, $fn=12);               // cable hole, vertical, through the arm
}
module p_vh_baitears() difference() {                     // two ears hung from the top wall that carry the lever pin; the lever sits between them
  for (x=[BL_X-7.5, BL_X+3.5]) translate([x,BL_PIV[0]-8,BL_PIV[1]-8]) cube([4,16,ZTOP-(BL_PIV[1]-8)]);
  translate([BL_X-12,BL_PIV[0],BL_PIV[1]]) rotate([0,90,0]) cylinder(d=4.4, h=24, $fn=20);
}
// ---- keep-outs for the checks ----
module walls() {
  translate([-160,-10,-260]) cube([10,120,320]);                 // -x wall
  translate([-62,-10,-260]) cube([10,120,320]);                  // +x wall
  translate([-160,-10,-260]) cube([110,16,320]);                 // board
  translate([-160,94,-260]) cube([110,16,320]);                  // roof
  translate([-160,-10,ZTOP]) cube([110,120,6]);                  // top wall
}

// ---- world placement ----
module arm_at(phi, zr) translate([HX,HY,zr[0]]) rotate(-phi) p_vh_arm();
module bar_at(phi) translate([HX + LA*sin(phi), HY + LA*cos(phi), BAR_Z[0]]) rotate(-phi) p_vh_bar();
module hammer(phi) { for (z=ARM_Z) arm_at(phi, z); bar_at(phi); }
module pins() {
  translate([PIN_XY[0],PIN_XY[1],ZTOP-13]) p_vh_pin();
  translate([PIN_XY[0],PIN_XY[1],-44]) p_vh_pin();
}
module lever(a=0) translate([BL_X,BL_PIV[0],BL_PIV[1]]) rotate([a,0,0]) translate([0,-BL_PIV[0],-BL_PIV[1]]) p_vh_baitlever();
module p_vh_baitears_w() p_vh_baitears();
module shaft() translate([HX,HY,-50]) cylinder(d=6, h=120);

PHI = 0;  PHI_B = PHI_END;  // for the check part
if      (part=="arm")        p_vh_arm();
else if (part=="bar")        p_vh_bar();
else if (part=="pin")        p_vh_pin();
else if (part=="foot")       p_vh_foot();
else if (part=="baitlever")  p_vh_baitlever();
else if (part=="baitears")   p_vh_baitears();
else if (part=="hammer")     hammer(PHI);
else if (part=="walls")      walls();
else if (part=="pins")       pins();
else if (part=="lever")      lever(0);
else if (part=="chk_walls") intersection() { hammer(PHI); walls(); }
else if (part=="chk_pins")  intersection() { hammer(PHI); pins(); }
else if (part=="chk_foot")  intersection() { hammer(PHI); p_vh_foot(); }
else if (part=="chk_lever") intersection() { hammer(PHI); union() { lever(0); translate([0,0,0]) p_vh_baitears_w(); } }
else if (part=="assembly") {
  color("orangered") hammer(PHI_C);
  color("gray") shaft();
  color("peru") pins();
  color("seagreen") translate([0,0,0]) p_vh_foot();
  color("gold") lever(0);
  color("khaki") p_vh_baitears();
  color("silver",0.3) walls();
}
