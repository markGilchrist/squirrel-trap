// Bar catch for the VERTICAL tunnel: the hammer is held cocked by a sprung bolt inside the killing bar, hooked on a fixed steel pin. (millimetres)
// The trigger is a separate finger that pushes the bolt in. Lifting the bar (by hand now, by the clockwork later) rides the bolt over the pin and it snaps in by itself.
// Same frame as vertical_hammer.scad. Render one part with -D 'part="name"'.
include <vertical_hammer.scad>
part = "none";   // overrides the include's default

BW = 14;  BD = 12;                            // bar section v2: tangential x radial (was 10 x 8, to leave room for the bolt)
CAV_X = [-4, 2];  CAV_R = [-6, 3.5];  CAV_Z = [-9, 5];     // cavity (bolt, spring, lid)
MOUTH_X = [-3.2, 1.2];                        // slot in the outer wall
BOLT_Z = [-8, 4];
NOSE_TIP = 8.5;                               // nose tip, radial distance from the bar axis (outer face is at 6)
EXT_MAX = 2.5;                                // how far the trigger pushes the bolt in
PIN_D = 3;  PIN_XR = [2.6, 7.9];              // striker pin centre in the bar frame (tangential, radial)
PIN_Z = [-10, 46];
FING_R = [9, 11];  FING_X = [-1.5, 0.5];  FING_Z = [-8, 42];

module p_vh_bar2() difference() {                                  // print on its side
  translate([-BW/2,-BD/2,BAR_Z[0]]) cube([BW,BD,BAR_Z[1]-BAR_Z[0]]);
  for (z=[[-44,-28],[12,30]]) translate([0,0,z[0]]) cylinder(d=ROD_D+0.3, h=z[1]-z[0], $fn=24);   // two short rods, the middle is the cavity
  translate([CAV_X[0],CAV_R[0],CAV_Z[0]]) cube([CAV_X[1]-CAV_X[0],CAV_R[1]-CAV_R[0],CAV_Z[1]-CAV_Z[0]]);
  translate([MOUTH_X[0],CAV_R[1]-0.1,BOLT_Z[0]-0.2]) cube([MOUTH_X[1]-MOUTH_X[0],BD/2-CAV_R[1]+0.3,BOLT_Z[1]-BOLT_Z[0]+0.4]);
}
module p_vh_lid() translate([CAV_X[0]-0.2,CAV_R[0],CAV_Z[0]-0.2]) cube([CAV_X[1]-CAV_X[0]+0.4,2,CAV_Z[1]-CAV_Z[0]+0.4]);   // closes the cavity, glued or taped on the inner face
module p_vh_bolt() {                                               // print flat; spring 3.4 mm outside diameter, about 5 mm long, behind it
  translate([0,0,BOLT_Z[0]]) linear_extrude(BOLT_Z[1]-BOLT_Z[0]) union() {
    translate([-3.6,1]) square([5.2,2.5]);                         // shoulder, stops against the mouth
    polygon([[-3,3.5],[1,3.5],[1,NOSE_TIP],[-0.2,NOSE_TIP],[-3,6.0]]);   // nose: ramp on the arriving side, steep face on the holding side
  }
}
module p_vh_striker() translate([0,0,PIN_Z[0]]) cylinder(d=PIN_D, h=PIN_Z[1]-PIN_Z[0], $fn=20);   // M3 steel bolt shank or dowel, held by the top wall
module p_vh_finger() translate([FING_X[0],FING_R[0],FING_Z[0]]) cube([FING_X[1]-FING_X[0],FING_R[1]-FING_R[0],FING_Z[1]-FING_Z[0]]);   // trigger finger (a plate hanging from a pivot above)

// ---- placement
module bar2_at(phi) translate([HX + LA*sin(phi), HY + LA*cos(phi), 0]) rotate(-phi) children();
module hammer2(phi) { for (z=ARM_Z) arm_at(phi, z); bar2_at(phi) p_vh_bar2(); }
module bolt_at(phi, ext=0) bar2_at(phi) translate([0,-ext,0]) p_vh_bolt();
module striker() bar2_at(PHI_END) translate([PIN_XR[0],PIN_XR[1],0]) p_vh_striker();
module finger() bar2_at(PHI_END) p_vh_finger();

PHI = 0;  EXT = 0;
if      (part=="bar2")      p_vh_bar2();
else if (part=="lid")       p_vh_lid();
else if (part=="bolt")      p_vh_bolt();
else if (part=="striker")   p_vh_striker();
else if (part=="finger")    p_vh_finger();
else if (part=="c_hammer_pin")  intersection() { hammer2(PHI); striker(); }
else if (part=="c_bolt_pin")    intersection() { bolt_at(PHI,EXT); striker(); }
else if (part=="c_hammer_fing") intersection() { hammer2(PHI); finger(); }
else if (part=="c_bolt_fing")   intersection() { bolt_at(PHI,EXT); finger(); }
else if (part=="c_hammer_walls") intersection() { hammer2(PHI); walls(); }
else if (part=="assembly") {
  color("orangered") hammer2(PHI_END);
  color("gold") bolt_at(PHI_END);
  color("silver") striker();
  color("seagreen") finger();
}
