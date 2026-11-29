// Clockwork self-resetting squirrel trap, printable TEST RIG (millimetres).
// Pick what to render with  -D 'part="name"'  (see PART LIST at the bottom) or use export_stls.sh.
// Coordinates match the web model (x along the tunnel, entrance at +x; y up; z across), model cm x 10.

part      = "assembly";
$fn       = 48;

// ---- test-rig switches -------------------------------------------------------------------
TEST      = true;     // rubber-band strike + finger-safe bar stop. false = bar closes fully (do not print yet)
STOP_GAP  = 25;       // mm the bar stops above the floor in TEST mode (nothing can be crushed below this)

// ---- gears -------------------------------------------------------------------------------
M         = 1.5;      // module (mm). 1.5 prints well on a 0.4 nozzle
PA        = 20;       // pressure angle
BL        = 0.25;     // backlash allowance per mesh (mm); raise if gears bind
BORE      = 4.4;      // 4 mm rod / bolt axles
SBORE     = 6.4;      // 6 mm rod: cam shaft and kill-bar shaft
GT        = 6;        // gear thickness

// ---- timeline (s). The 20 s lift keeps peak torque down. Cam profiles are generated from these ----
CYC       = 100;
T_DWELL   = 60;       // bar stays shut
T_LIFT    = 20;       // bar lifts and strike spring is re-cocked
T_TILT    = 4;        // floor tilts
T_HOLD    = 4;        // floor held tilted while carcass leaves
T_RET     = 6;        // floor returns
RATE      = 360/CYC;  // cam shaft degrees per second

// ---- layout (from the web model) -----------------------------------------------------------
CAM  = [-105, 230];   // cam shaft
SH   = [-80, 116];    // kill-bar shaft
LA   = 96;  LC = 50;  // bar arm length, crank length
HINGE_X = -150;  FL = 300;  IW = 90;  // floor hinge x, floor length, inside width
TAB  = [45, 3];  LR = 303;            // floor lever point (s,h) and hanger length

function smooth(u) = u<=0 ? 0 : (u>=1 ? 1 : 0.5-0.5*cos(180*u));
tl0 = T_DWELL;  tl1 = tl0+T_LIFT;
tt0 = tl1;  tt1 = tt0+T_TILT;  tt2 = tt1+T_HOLD;  tt3 = tt2+T_RET;
function barAlpha(t)  = t<tl0 ? -90 : (t<tl1 ? -90+90*smooth((t-tl0)/T_LIFT) : 0);
function floorAng(t)  = t<tt0 ? 0 : (t<tt1 ? 40*smooth((t-tt0)/T_TILT) : (t<tt2 ? 40 : (t<tt3 ? 40*(1-smooth((t-tt2)/T_RET)) : 0)));
function plateX(s,h,th) = HINGE_X + s*cos(th) + h*sin(th);
function plateY(s,h,th) = -s*sin(th) + h*cos(th);
function rollerY(t)   = plateY(TAB[0],TAB[1],floorAng(t)) + sqrt(LR*LR - pow(plateX(TAB[0],TAB[1],floorAng(t))-CAM[0],2));
function camR1(t)     = rollerY(t) - CAM[1] - 6;                       // floor cam (follower on top)
function camR2(t)     = t<tl0 ? 34 : (t<tl1 ? 84+50*sin(barAlpha(t)) :  // kill-bar cam (follower underneath)
                        (t<tl1+2 ? 84 : (t<tl1+6 ? 84-50*smooth((t-tl1-2)/4) : 34)));

// ---- involute spur gear ----------------------------------------------------------------------
function inv(a) = tan(a) - a*PI/180;
function rot(p,a) = [p[0]*cos(a)-p[1]*sin(a), p[0]*sin(a)+p[1]*cos(a)];
function fl_th(r,rp,rb,T) = 90/T - (inv(acos(rb/r)) - inv(acos(rb/rp)))*180/PI - BL*90/(PI*rp);
function tooth(T) = let(rp=M*T/2, rb=rp*cos(PA), ra=rp+M, rr=rp-1.25*M, r0=max(rb,rr+0.01), n=6,
    th0=fl_th(r0,rp,rb,T),
    Lp=[for(i=[0:n]) let(r=r0+(ra-r0)*i/n, th=fl_th(r,rp,rb,T)) [r*cos(-th), r*sin(-th)]],
    Rp=[for(i=[n:-1:0]) let(r=r0+(ra-r0)*i/n, th=fl_th(r,rp,rb,T)) [r*cos(th), r*sin(th)]])
    concat([[rr*cos(-th0), rr*sin(-th0)]], Lp, Rp, [[rr*cos(th0), rr*sin(th0)]]);
module gear2d(T, bore=BORE) {
  rp = M*T/2;
  difference() {
    polygon([for(i=[0:T-1]) for(p=tooth(T)) rot(p, i*360/T)]);
    circle(d=bore, $fn=32);
    if (T>=48) for (k=[0:4]) rotate(k*72+18) translate([rp*0.56,0]) circle(r=rp*0.2, $fn=24);
  }
}
module gear(T, bore=BORE, th=GT) linear_extrude(th) gear2d(T, bore);
// small gear at z=0 and big gear 8 mm above it, joined by a sleeve (they turn together)
module compound(Ts, Tb, bore=BORE, sleeve=10) {
  gear(Ts, bore);
  translate([0,0,8]) gear(Tb, bore);
  difference() { cylinder(d=sleeve, h=14); translate([0,0,-1]) cylinder(d=bore, h=16, $fn=32); }
}
function meshoff(TA,offA,TB,phi) = phi+180-(180-TA*(phi-offA))/TB;
function meshpos(p,TA,TB,phi) = [p[0]+(TA+TB)*M/2*cos(phi), p[1]+(TA+TB)*M/2*sin(phi)];
// train layout (same as the web model)
P_GD = meshpos(CAM,15,90,15);
P_P1 = meshpos(CAM,72,18,150);
P_P2 = meshpos(P_P1,60,15,60);
P_P3 = meshpos(P_P2,60,12,0);
OFF_GD = meshoff(15,0,90,15);
OFF_P1 = meshoff(72,0,18,150);
OFF_P2 = meshoff(60,OFF_P1,15,60);
OFF_P3 = meshoff(60,OFF_P2,12,0);
R_ESC = 22;  ESC_N = 15;
ANCH  = [P_P3[0], P_P3[1] + R_ESC + 16];     // anchor pivot, 16 mm above the escape wheel top

// ---- parts: gear train ---------------------------------------------------------------------------
module p_pc_Gc()      compound(15, 72, SBORE, 14);
module p_p1_G1()      compound(18, 60);
module p_p2_G2()      compound(15, 60);
module p_p3_esc() {                              // 12T pinion + ratchet-type escape wheel
  gear(12);
  translate([0,0,8]) linear_extrude(GT) difference() {
    polygon([for(i=[0:ESC_N-1]) each [rot([R_ESC-5,0], i*360/ESC_N), rot([R_ESC,0], i*360/ESC_N+2)]]);
    circle(d=BORE,$fn=32);
    for (k=[0:4]) rotate(k*72+18) translate([9,0]) circle(r=3,$fn=20);
  }
  difference() { cylinder(d=10, h=14); translate([0,0,-1]) cylinder(d=BORE,h=16,$fn=32); }
}
module p_anchor() {                              // concept anchor with a nut pocket for a tuning mass
  linear_extrude(GT) difference() {
    union() {
      polygon([[-14,-21],[-9,-25],[-2,-8],[2,-8],[9,-25],[14,-21],[8,-4],[5,18],[-5,18],[-8,-4]]);
      translate([0,18]) circle(r=9);
    }
    circle(d=BORE,$fn=32);
    translate([0,18]) circle(d=8.2,$fn=6);        // M5 nut pocket: add nuts to slow the beat
  }
}
module p_Gd_drum() {                             // 90T gear + drum + 10 mm hex arbor for a socket / drill adaptor
  gear(90, 10);
  difference() {
    translate([0,0,GT+1]) cylinder(r=35, h=26);
    translate([0,0,GT]) for (k=[0:5]) rotate(k*60) translate([20,0,2]) cylinder(r=6,h=30);
  }
  translate([0,0,GT+27]) cylinder(d=10/cos(30), h=74, $fn=6);   // hex, 10 mm across flats
}

// ---- parts: cams, stop disc, pawl -------------------------------------------------------------------
module grub(h) { // M3 grub-screw hole with nut trap, pointing along +y from the hub axis
  translate([0,0,h/2]) rotate([-90,0,0]) { cylinder(d=3.2,h=20,$fn=16); translate([0,0,6]) rotate(0) cylinder(d=6.4,h=2.6,$fn=6); }
}
module cam_profile(top) {
  polygon([for (k=[0:239]) let(th=k*1.5, a=(top?90:270)-th, r=top?camR1(th/RATE):camR2(th/RATE)) [r*cos(a), r*sin(a)]]);
}
module p_cam_kill() {
  difference() {
    union() { linear_extrude(12) cam_profile(false); cylinder(d=16, h=20); }
    translate([0,0,-1]) cylinder(d=SBORE,h=24);
    translate([0,0,16]) rotate([0,0,0]) grub(0);
  }
}
module p_cam_floor() {
  difference() {
    union() { linear_extrude(10) cam_profile(true); cylinder(d=16, h=18); }
    translate([0,0,-1]) cylinder(d=SBORE,h=22);
    translate([0,0,14]) grub(0);
  }
}
module p_stop_disc() {
  difference() {
    union() {
      linear_extrude(6) polygon([for (a=[0:3:357]) let(dd=abs(a-90), r=dd<7?23:(dd<11?23+(dd-7)*7/4:30)) [r*cos(a), r*sin(a)]]);
      cylinder(d=16,h=14);
    }
    translate([0,0,-1]) cylinder(d=SBORE,h=18);
    translate([0,0,10]) grub(0);
  }
}
module p_pawl() {                                // plunger rides in a slot in the mid plate
  difference() { translate([-4,0,0]) cube([8,26,6]); translate([0,22,-1]) cylinder(d=3.2,h=8,$fn=16); }
}

// ---- parts: tunnel ----------------------------------------------------------------------------------
module wall_profile() { translate([-156,2]) square([306,98]); }
module p_wall_a() {                              // rear half of a side wall, half-thickness lap joint over x -3..15 (print two)
  difference() {
    linear_extrude(6) intersection() { wall_profile(); translate([-156,-20]) square([171,140]); }
    translate([-3,0,3]) cube([18,200,4]);        // rebate (top half)
    for (y=[20,80]) translate([6,y,-1]) cylinder(d=3.4,h=8,$fn=16);   // M3 lap bolts
  }
  translate([-150,-2,0]) difference() { cylinder(d=14,h=6); translate([0,0,-1]) cylinder(d=BORE,h=8,$fn=32); } // hinge lug
}
module p_wall_b() {
  difference() {
    linear_extrude(6) intersection() { wall_profile(); translate([-3,-20]) square([153,140]); }
    translate([-3,0,-1]) cube([18,200,4]);       // rebate (bottom half)
    for (y=[20,80]) translate([6,y,-1]) cylinder(d=3.4,h=8,$fn=16);
  }
}
module p_rear_wall()  { cube([6,98,102]); }                       // sits at x -156..-150
module p_roof_rear()  { cube([66,6,102]); }                       // x -156..-90
module p_roof_front() { cube([124,6,102]); }                      // x 26..150
module p_floor_a() {                                              // rear half; lap + hinge knuckles; fits tilting between the walls
  difference() {
    union() {
      cube([150,5,152]);
      for (z=[8,64,120]) translate([0,0,z]) rotate([0,0,0]) cylinder(d=10,h=24,$fn=32);
    }
    translate([140,-1,-1]) cube([11,3.5,154]);
    translate([0,0,-1]) cylinder(d=BORE,h=154,$fn=32);
  }
}
module p_floor_b() { difference() { cube([160,5,152]); translate([-1,2.5,-1]) cube([11,4,154]); } }   // overlaps floor_a by 10 mm at x=140
module p_treadle() { cube([50,3.5,60]); }
module p_band_post() { difference() { union(){ cube([20,10,14]); translate([10,0,0]) cylinder(d=14,h=14); } translate([10,0,-1]) cylinder(d=4,h=16,$fn=16);} }

// ---- parts: bar, crank, yoke, sear ---------------------------------------------------------------------
module p_bar_arm() {                             // print two. Length LA from the shaft to the bar tip
  difference() {
    hull() { circle(d=16); translate([LA,0]) circle(d=12); }
    circle(d=SBORE);
    translate([LA,0]) circle(d=4.2,$fn=24);
  }
}
module p_bar_arm3d() linear_extrude(6) p_bar_arm();
module p_kill_bar() { cube([IW-8, 9, 9]); translate([0,0,0]) {} }   // 4 mm rod through the arms' bar holes in a real build
module p_crank() {                               // crank on the kill-bar shaft, plus the rubber-band lever (TEST)
  linear_extrude(6) difference() {
    union() {
      hull() { circle(d=18); translate([-LC,0]) circle(d=10); }
      if (TEST) hull() { circle(d=16); translate([40,0]) circle(d=8); }
    }
    circle(d=SBORE);
    translate([-LC,0]) circle(d=4.2,$fn=24);
    if (TEST) translate([40,0]) circle(d=3.4,$fn=16);
  }
}
module p_yoke() {                                // slot window the crank pin slides in, roller stub on top
  difference() {
    union() {
      translate([-140,-11.5,0]) cube([64,5,5]);
      translate([-140,6.5,0]) cube([64,5,5]);
      translate([-143,-11.5,0]) cube([5,28,5]);
      translate([-108,11.5,0]) cube([6,18,5]);          // stem up to the roller
    }
    translate([-105,26,-1]) cylinder(d=4.2,h=8,$fn=24); // roller axle
  }
}
module p_sear() { difference(){ cube([16,10,32]); translate([8,-1,28]) rotate([-90,0,0]) cylinder(d=3.4,h=12,$fn=16);} }
module p_stop_block() { cube([16,20,8]); }          // finger-safe bar stop, bolts to the inside of each wall (TEST)

// ---- frame plates ---------------------------------------------------------------------------------------
module plate_outline() { translate([-220,100]) square([270,285]); }
module plate_holes(kind) {
  // kind: "back", "mid", "front"
  translate(CAM) circle(d=SBORE);
  translate(SH) circle(d=SBORE);
  if (kind!="back") { translate(P_GD) circle(d=BORE+1); }
  if (kind!="back") { translate(P_P1) circle(d=BORE); translate(P_P2) circle(d=BORE); translate(P_P3) circle(d=BORE); translate(ANCH) circle(d=BORE); }
  for (p=[[-210,108],[40,108],[-210,375],[40,375],[-85,375]]) translate(p) circle(d=6.4,$fn=24);   // M6 spacer rods
}
module plate(kind) { linear_extrude(3) difference() { offset(r=6) offset(delta=-6) plate_outline(); plate_holes(kind); } }

// ---- assembly (preview) ------------------------------------------------------------------------------------
module at(p, z, rz=0) translate([p[0],p[1],z]) rotate([0,0,rz]) children();
module assembly(t=0) {
  Th = t<=0 ? 0 : RATE*t;
  al = barAlpha(t);
  color("silver") {
    for (s=[-1,1]) translate([0,0,s*45 + (s>0?0:-6)]) p_wall_a();
    for (s=[-1,1]) translate([0,0,s*45 + (s>0?0:-6)]) p_wall_b();
  }
  color("lightblue") { translate([-156,0,-51]) p_rear_wall(); translate([-156,94,-51]) p_roof_rear(); translate([26,94,-51]) p_roof_front(); }
  color("teal") translate([HINGE_X,0,-76]) rotate([0,0,-floorAng(t)]) { p_floor_a(); translate([140,0,0]) p_floor_b(); translate([20,5,46]) p_treadle(); }
  color("orangered") translate([SH[0],SH[1],0]) rotate([0,0,al]) {
    for (s=[-1,1]) translate([0,0,s*41-3]) p_arm_asm();
    translate([LA-4,-4,-IW/2+4]) p_kill_bar();
    translate([0,0,-3]) rotate([0,0,180]) mirror([1,0,0]) p_crank_asm();
  }
  color("goldenrod") {
    at(CAM,40,Th) translate([0,0,0]) p_pc_Gc();
    at(P_GD,40,OFF_GD-Th*15/90) p_Gd_drum();
    at(P_P1,48,OFF_P1-Th*4) p_p1_G1();
    at(P_P2,56,OFF_P2+Th*16) p_p2_G2();
    at(P_P3,64,OFF_P3-Th*80) p_p3_esc();
  }
  color("slategray") { at(ANCH,72) p_anchor(); }
  color("steelblue") { at(CAM,-6,Th+0) p_cam_kill(); at(CAM,-70,Th) p_cam_floor(); at(CAM,20,Th) p_stop_disc(); }
  color("lightgray", 0.4) { translate([0,0,-82]) plate("back"); translate([0,0,34]) plate("mid"); translate([0,0,88]) plate("front"); }
}
module p_arm_asm() linear_extrude(6) p_bar_arm();
module p_crank_asm() linear_extrude(6) p_crank2d();
module p_crank2d() {
  difference() {
    union() { hull() { circle(d=18); translate([-LC,0]) circle(d=10); } if (TEST) hull() { circle(d=16); translate([40,0]) circle(d=8); } }
    circle(d=SBORE); translate([-LC,0]) circle(d=4.2,$fn=24);
  }
}

// ---- PART LIST (print orientation) -------------------------------------------------------------------------------
if (part=="assembly")        assembly(0);
else if (part=="assembly_lift") assembly(T_DWELL+T_LIFT/2);
else if (part=="gear_pc_Gc")  p_pc_Gc();
else if (part=="gear_p1_G1")  p_p1_G1();
else if (part=="gear_p2_G2")  p_p2_G2();
else if (part=="gear_p3_esc") p_p3_esc();
else if (part=="anchor")      p_anchor();
else if (part=="gear_Gd_drum") p_Gd_drum();
else if (part=="cam_kill")    p_cam_kill();
else if (part=="cam_floor")   p_cam_floor();
else if (part=="stop_disc")   p_stop_disc();
else if (part=="pawl")        p_pawl();
else if (part=="wall_a")      p_wall_a();
else if (part=="wall_b")      p_wall_b();
else if (part=="rear_wall")   p_rear_wall();
else if (part=="roof_rear")   p_roof_rear();
else if (part=="roof_front")  p_roof_front();
else if (part=="floor_a")     p_floor_a();
else if (part=="floor_b")     p_floor_b();
else if (part=="treadle")     p_treadle();
else if (part=="band_post")   p_band_post();
else if (part=="bar_arm")     p_arm_asm();
else if (part=="kill_bar")    p_kill_bar();
else if (part=="crank")       p_crank_asm();
else if (part=="yoke")        p_yoke();
else if (part=="sear")        p_sear();
else if (part=="stop_block")  p_stop_block();
else if (part=="plate_back")  plate("back");
else if (part=="plate_mid")   plate("mid");
else if (part=="plate_front") plate("front");
else if (part=="plate_back_2d")  projection() plate("back");
else if (part=="plate_mid_2d")   projection() plate("mid");
else if (part=="plate_front_2d") projection() plate("front");
