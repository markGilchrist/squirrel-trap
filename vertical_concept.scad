// CONCEPT ONLY: the v7 mechanism turned on its end for a tree/post mount (not printable, collisions not checked).
// The tunnel axis is vertical, entrance at the bottom, bait and hinge at the top. The animal climbs up the tunnel; the arms and bar fall DOWN
// against the kill board (the old floor); when the bar lifts, the carcass falls out of the open bottom. No tilting floor, floor cam, hanger or rocker.
include <squirrel_trap.scad>
POSE   = -1;          // -1 cocked, 0.5 just struck, 40 held shut, 74 mid-lift
TRAIN  = true;        // show plates and gear train
SIDE_ALPHA = 1;       // wall opacity (lower it to see inside)
UPRIGHT = true;       // stand the model up for rendering (OpenSCAD's z is up)
module v_board()  color("burlywood") translate([-150,-6,-45]) cube([300,6,90]);          // kill board replaces the floor
module v_trip()   { color("crimson") translate([-132,0,-22]) cube([34,4,44]);               // trip plate the animal steps on, near the bait
                    color("crimson") hull() { translate([-115,2,0]) sphere(d=4,$fn=12); translate([PAWL_P[0]+PAWL_TAIL,PAWL_P[1],62]) sphere(d=4,$fn=12); } }  // link to the pawl tail
module v_stop(t)  { Th = t<=0 ? 0 : RATE*t;                                               // stop disc and plunger moved to the clockwork side
                    translate([CAM[0],CAM[1],130]) rotate(Th) p_stop_disc();
                    translate([CAM[0],CAM[1]+23+plungerUp(t),130]) p_plunger();
                    translate([CAM[0],CAM[1]+58,130]) p_plunger_guide();
                    translate([CAM[0],CAM[1],40]) cylinder(d=6,h=100,$fn=20); }
module v_squirrel() color("dimgray",0.6) { translate([-60,40,0]) scale([1.8,0.65,0.7]) sphere(r=30,$fn=24);     // body
                    translate([-112,30,0]) scale([1.1,0.8,0.7]) sphere(r=18,$fn=24); }                          // head under the bait
module concept(t=POSE) {
  color("silver",SIDE_ALPHA)    w_walls();
  color("lightblue",SIDE_ALPHA) w_roof();
  v_board(); v_trip();
  color("orangered") w_hammer(t);
  color("peru")      w_posts();
  color("goldenrod") w_regear(t);
  color("slategray") v_stop(t);
  if (TRAIN) { color("goldenrod") w_gears(t); color("lightgray",0.35) { translate([0,0,51]) plate("A"); translate([0,0,67]) plate("B"); translate([0,0,121]) plate("D"); } }
  color("dimgray") for (p=ROD_HOLES) translate([p[0],p[1],51]) cylinder(d=6,h=73,$fn=16);
  v_squirrel();
}
// tunnel axis vertical (entrance down), post behind the -z wall
module assembly_vertical() {
  rotate([0,0,-90]) concept();
  color("sienna") translate([47,-300,-115]) rotate([-90,0,0]) cylinder(d=110,h=700,$fn=48);   // tree or post
}
if (UPRIGHT) rotate([90,0,0]) assembly_vertical(); else assembly_vertical();
