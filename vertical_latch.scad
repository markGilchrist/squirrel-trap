// Self-resetting HUB LATCH for the vertical tunnel, with a trip pad in the floor (millimetres).
// The catch sits at the hammer hinge, not in the bar. A 3 mm steel pin stands up from a hinged lever set into the foot plate (the floor of the trap),
// and its top enters a blind hole in the underside of the lower arm's hub, which holds the bar cocked. The far end of the lever is a pad, almost flush
// with the floor and beside the hinge. An animal stepping on it presses the lever down about 2.5 mm at the pin, the pin leaves the hole and the bar falls.
// RESET: after the fall the hub's flat underside presses the pin (and the pad) down. When the bar is lifted back to the cocked angle the hole comes
// round over the pin and the spring pushes it up into the hole again. No other part is needed: it works the same whether a hand or the clockwork lifts the bar.
// World frame as vertical_hammer.scad (x across the tunnel, y out from the board, z up the post). The bar is the plain 10 x 8 bar again.
include <vertical_hammer.scad>
part = "none";
LP_D = 3;                                          // steel dowel pin
LP_R = 6;  LP_ANG = -40;                           // hole position in the arm: radius from the hinge and angle in the arm's own frame (0 = along its +x, which is where the grub screw is)
LP_HOLE_D = 3.4;  LP_HOLE_DEPTH = 2.0;             // blind hole in the arm's underside (z -42 up to -40)
LP_TOUCH = 0.19;                                   // the hole is turned 0.19 mm past the pin (the hole has 0.2 mm radial slack) so it holds with no play at the cocked angle
function arm_loc(r, a) = [r*cos(a), r*sin(a)];     // point in the arm's frame
LOC = arm_loc(LP_R, LP_ANG);
// pin position in the world when the arm is cocked (the hole is then nearly concentric with the pin)
LP_PW = [HX + LOC[0]*cos(-PHI_END) - LOC[1]*sin(-PHI_END), HY + LOC[0]*sin(-PHI_END) + LOC[1]*cos(-PHI_END)];

// ---- lever in the floor ----
LV_Z = [-47, -44];                                 // lever 3 mm thick, top flush with the floor (z -44) at rest
LV_AX = [-147.8, -46];                             // hinge axis along y: x, z (a 0.8 mm printed flexure neck, or a 2 mm pin through lugs)
LV_BEAM = [[-147.4, -134.3], [8, 12.6]];           // beam from the hinge to the pin, clear of the 6 mm hinge shaft at (-138, 16)
LV_HEAD = [[-134.3, -128], [8, 15]];               // widened under the pin
LV_PAD  = [[-128, -116], [8, 27]];                 // pad: 12 x 19 mm, outside the circle swept by the hub
LV_STROKE = 2.5;                                   // pin travel when the pad is pressed to its stop (the release needs 2.0)
LV_ANG = atan(LV_STROKE / (LP_PW[0] - LV_AX[0]));  // lever angle at the stop
POCKET = [[-148.6, -115], [7.9, 27.1], [-53.5, -44]]; // pocket in the foot plate that the lever lies in (x, y, z)
module p_vh_floor2() difference() {                 // foot plate thickened to 11 mm so the lever can swing down inside it
  union() { p_vh_foot(); translate([TX0,TY0,-55]) cube([49,24,5.01]); }
  translate([POCKET[0][0],POCKET[1][0],POCKET[2][0]]) cube([POCKET[0][1]-POCKET[0][0],POCKET[1][1]-POCKET[1][0],POCKET[2][1]-POCKET[2][0]+1]);
  translate([-121,17,POCKET[2][0]-0.01]) cylinder(d=4.4, h=0.8, $fn=20);                // spring seat: a 0.8 mm recess in the pocket floor
}
module p_vh_lever() {                               // print flat. The flexure neck is only 0.8 mm thick: print it with the layers running along the beam
  difference() {
    union() {
      translate([LV_BEAM[0][0],LV_BEAM[1][0],LV_Z[0]]) cube([LV_BEAM[0][1]-LV_BEAM[0][0],LV_BEAM[1][1]-LV_BEAM[1][0],LV_Z[1]-LV_Z[0]]);
      translate([LV_HEAD[0][0],LV_HEAD[1][0],LV_Z[0]]) cube([LV_HEAD[0][1]-LV_HEAD[0][0],LV_HEAD[1][1]-LV_HEAD[1][0],LV_Z[1]-LV_Z[0]]);
      translate([LV_PAD[0][0],LV_PAD[1][0],LV_Z[0]]) cube([LV_PAD[0][1]-LV_PAD[0][0],LV_PAD[1][1]-LV_PAD[1][0],LV_Z[1]-LV_Z[0]]);
      translate([-148.8,LV_BEAM[1][0],LV_AX[1]-0.4]) cube([1.4,LV_BEAM[1][1]-LV_BEAM[1][0],0.8]);   // flexure neck to the plate's wall
    }
    translate([LP_PW[0],LP_PW[1],LV_Z[0]+1]) cylinder(d=LP_D-0.1, h=5, $fn=20);    // press-fit hole for the pin
    translate([-121,17,LV_Z[0]-1]) cylinder(d=3, h=1.5, $fn=16);                  // spring locator
  }
}
module p_vh_lpin() translate([LP_PW[0],LP_PW[1],-45]) cylinder(d=LP_D, h=5, $fn=20);   // 3 x 5 mm dowel, top at z -40
module p_vh_arm_lo2() difference() {                // lower arm with the blind hole, the hole turned past the pin
  p_vh_arm();
  rotate(-LP_TOUCH/LP_R*180/PI) translate([LOC[0],LOC[1],-0.01]) cylinder(d=LP_HOLE_D, h=LP_HOLE_DEPTH+0.01, $fn=24);
}

// ---- placement ----
module lever_at(p=0) translate([LV_AX[0],0,LV_AX[1]]) rotate([0,p*LV_ANG,0]) translate([-LV_AX[0],0,-LV_AX[1]]) children();   // p = 1: pad pressed to its stop
module hammer3(phi) { translate([HX,HY,ARM_Z[0][0]]) rotate(-phi) p_vh_arm_lo2(); arm_at(phi, ARM_Z[1]); bar_at(phi); }
module pin_at(p=0) lever_at(p) p_vh_lpin();
module lev_at(p=0)  lever_at(p) p_vh_lever();

PHI = 0;  P = 0;
if      (part=="arm_lo")  p_vh_arm_lo2();
else if (part=="floor2")  p_vh_floor2();
else if (part=="lvr")     p_vh_lever();
else if (part=="lpin")    p_vh_lpin();
else if (part=="floor_lever") union() { p_vh_floor2(); p_vh_lever(); }   // one print: the lever hangs from the plate by its flexure neck
else if (part=="c_hammer_pin")   intersection() { hammer3(PHI); pin_at(P); }
else if (part=="c_hammer_lever") intersection() { hammer3(PHI); lev_at(P); }
else if (part=="c_lever_floor")  intersection() { union() { lev_at(P); pin_at(P); } union() { p_vh_floor2(); shaft(); walls(); } }
else if (part=="c_hammer_floor") intersection() { hammer3(PHI); p_vh_floor2(); }
else if (part=="c_hammer_walls") intersection() { hammer3(PHI); walls(); }
else if (part=="assembly") {
  color("orangered") hammer3(PHI_END);
  color("seagreen") p_vh_floor2();
  color("gold") lev_at(0);
  color("silver") pin_at(0);
  color("gray") shaft();
}
