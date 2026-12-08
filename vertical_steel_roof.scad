// VARIANT of vertical_steel.scad: hinge at the roof end and a shallow (0.6 mm) catch. The force on the plate falls about 3x against the board-end hinge, and the movement stays small.
// All-steel lift-to-release trap for the vertical tunnel (millimetres). Sheet 3 mm, hammer 4 x 25 mm flat, 6 mm shaft. Built on vertical_lift.scad (same hammer, shaft and frame).
//   BASE    one bent sheet: back plate against the board, a shelf under everything, and two hinge uprights. Welded or riveted: shaft, stop pin, anchor stud.
//   PLATE   the trip plate, one flat sheet, hinged at the ROOF end (variant with a shallow catch) on a 3 mm pin, level with the floor. It has a notch in its edge. The notch wall is the catch wall.
//           The lug sits in the notch, 1 mm below the plate top, and the drive load goes into the notch wall.
//           Weight on the plate tips its free end down about 2 mm, the notch wall drops 1.5 mm below the lug, and the drive spring slams the bar shut.
//   The hammer turns on the shaft and does NOT slide: it sits between two collars. The lug is 1 mm proud of the plate top, so the PLATE gets out of its way.
//   After the strike the plate rises until it touches the lug and then rides on it (1 mm below flush under the lug). Turning the bar back, the lug reaches the notch
//   and the plate springs up behind it, so the notch wall is in front of the lug again. Set. No seat, no axial spring.
// World frame as vertical_hammer.scad: x across the tunnel, y out from the board, z up the shaft.
include <vertical_lift.scad>
part = "none";
$fn = 40;

T = 3;                                        // sheet thickness
LUG_Z = [-44.6, -42];                         // lug 2.6 mm long: only 0.6 mm of engagement in the notch wall
POCKET = [-7.0, 3.1];  POCKET_R = [LUG_R-4.7, LUG_R+4.7];
SHAFT_Z = [-57, 44];
RIDE = 1.0;
SH = [-57, -54];                              // shelf, just under the lowest the plate can go (the plate tips only a few mm)
Y_PV = 61;  Z_PV = -45.5;                     // plate hinge pin, along x, at the ROOF end
PL_X = [-146.5, -101.5];  PL_Y = [9.5, 58];   // plate
PL_ANG = 3.8;                                 // tipped by 3.8 deg: the notch wall drops 1.05 mm at its near edge, the board end of the plate about 3 mm, a paw at y 35 about 1.7 mm
module plate_at(p=0) translate([0,Y_PV,Z_PV]) rotate([p*PL_ANG,0,0]) translate([0,-Y_PV,-Z_PV]) children();
NOTCH_Y = [45.2, 54.7];
SEAT = [[-147,-137.6],[45.4,54.5]];

module m_base() {
  difference() {
    union() {
      translate([-150,6,SH[0]]) cube([58,58,T]);                                  // shelf
      translate([-150,6,SH[0]]) cube([58,T,13]);                                  // back plate, up to z -44 so the legs pass over it
      for (x=[-150,-106]) translate([x,58.5,SH[0]]) cube([T,3.8,14]);              // hinge uprights to z -43
    }
    for (x=[-118,-98]) translate([x,0,-50.5]) rotate([-90,0,0]) cylinder(d=5.5, h=20, $fn=16);   // screws through the board
    translate([HX,HY,SH[0]-1]) cylinder(d=POST_D, h=T+2);                                      // shaft hole (shaft is welded in)
    translate([-160,Y_PV,Z_PV]) rotate([0,90,0]) cylinder(d=3.2, h=70, $fn=16);                // hinge pin holes
  }
  translate([BOSS[0],BOSS[1],SH[1]-0.01]) cylinder(d=6, h=22);                    // stop pin, to z -32
  translate([ANCHOR[0],ANCHOR[1],SH[1]-0.01]) { cylinder(d=5, h=18); translate([0,0,16]) cylinder(d=8, h=2); }   // drive-spring stud, head at z -38..-36
}
module m_plate() difference() {
  union() {
    translate([PL_X[0],PL_Y[0],-47]) cube([PL_X[1]-PL_X[0], PL_Y[1]-PL_Y[0], T]);
    for (x=[[-146.5,-141],[-112,-107]]) translate([x[0],PL_Y[1]-0.01,-47]) cube([x[1]-x[0], 63.5-PL_Y[1]+0.01, T]);   // hinge ears, at the roof end
  }
  translate([-160,Y_PV,Z_PV]) rotate([0,90,0]) cylinder(d=3.2, h=70, $fn=16);                        // pin hole through the ears
  translate([HX,HY,-48]) cylinder(d=14, h=6);                                                         // clearance round the shaft and its collar
  arm_frame(PHI_END) translate([POCKET[0], POCKET_R[0], -48]) cube([POCKET[1]-POCKET[0], POCKET_R[1]-POCKET_R[0], 6]);   // notch for the lug
  translate([-150, NOTCH_Y[0], -48]) cube([13, NOTCH_Y[1]-NOTCH_Y[0], 6]);                           // and out to the edge
}
module collar_lo() difference() { translate([HX,HY,-44]) cylinder(d=11, h=2); translate([HX,HY,-45]) cylinder(d=6, h=4); }       // under the lower leg: the hammer sits on it
module collar_hi() difference() { translate([HX,HY,28]) cylinder(d=11, h=2); translate([HX,HY,27]) cylinder(d=6, h=4); }         // E-clip or pin above the upper leg
module m_pin() translate([-149.5,Y_PV,Z_PV]) rotate([0,90,0]) cylinder(d=3, h=46, $fn=16);

// flat patterns (2D). The plate is cut flat. The base is the shelf with the back plate unrolled behind it (bend line at y = 6); the two uprights are separate 3 mm pieces welded on.
module flat_plate() projection(cut=false) m_plate();
module flat_base() difference() {
  union() { translate([-150,6]) square([58,58]); translate([-150,6-13]) square([58,13]); }
  translate([HX,HY]) circle(d=POST_D);
  for (x=[-118,-98]) translate([x,6-6.5]) circle(d=5.5);
}
PHI = PHI_END;  H = 0;  P = 0;
if      (part=="mbase")   m_base();
else if (part=="mplate")  m_plate();
else if (part=="mflat_plate") flat_plate();
else if (part=="mflat_base")  flat_base();
else if (part=="mpin")    m_pin();
else if (part=="mhammer") p_hammer();
else if (part=="mshaft")  shaft();
else if (part=="mcollar_lo") collar_lo();
else if (part=="mcollar_hi") collar_hi();
else if (part=="mc_plate_collar") intersection() { plate_at(P) m_plate(); union() { collar_lo(); shaft(); } }
else if (part=="mc_hammer_collar") intersection() { hammer_w(PHI,H); union() { collar_lo(); collar_hi(); } }
else if (part=="mc_hammer_base")  intersection() { hammer_w(PHI,H); m_base(); }
else if (part=="mc_hammer_plate") intersection() { hammer_w(PHI,H); plate_at(P) m_plate(); }
else if (part=="mc_plate_base")   intersection() { plate_at(P) m_plate(); m_base(); }
else if (part=="mc_hammer_shaft") intersection() { hammer_w(PHI,H); shaft(); }
else if (part=="massembly") { color("seagreen") m_base(); color("gold") plate_at(P) m_plate(); color("slategray") hammer_w(PHI,H); color("grey") shaft(); color("grey") collar_lo(); color("grey") collar_hi(); color("grey") m_pin(); }
