# Lift-to-release trap

Replaces the tooth-and-hole latch (`SNAP_TRAP.md`), which loaded a small plastic tooth in shear.

- The hammer slides on the hinge post as well as swinging. A compression spring above the hub pushes it down (about 8 N). A skein or spring (not yet modelled; a hook and an anchor peg are in place) drives the swing.
- A lug under the arm drops into a recess in the floor at the cocked angle. The catch wall is 2.5 x 6 mm and is part of the floor, so no pin carries the drive load.
- A rocker under the floor has the pad (flush with the floor, beside the hinge) at one end and the lifter, which is the bottom of the recess, at the other. Treading on the pad lifts the hammer about 3 mm, the lug clears the wall and the bar fires.
- After the strike the lug rides on the floor with the hub 2.5 mm up the post. Turn the bar back against the drive and the lug comes over the recess, the spring drops it in, and the trap is set.

STEEL HAMMER: one strip of 4 x 25 mm flat, profiled and bent into a U. The web is the killing bar (25 x 70) and the two legs are the arms, each with a 6.4 mm hole, so it is pinned to the 6 mm hinge shaft in two places. The lug is a welded block (or a tab bent down from the lower leg). Flat pattern: `stl/vk_strap_flat.dxf` (bend lines at y 54 and 124, no bend allowance added). A collar or E-clip on the shaft is the top seat of the spring.

Parts: `stl/vk_base.stl` (print upside down, floor face on the bed), `vk_hammer.stl` (reference shape for the steel part), `vk_rocker.stl`, `vk_shaft.stl` (6 mm rod, 98 long), `vk_collar.stl`. Source `vertical_lift.scad`, export `export_vk.sh`.
Bought parts: 3 mm pin about 40 long for the rocker (inserted from the back of the plate), compression spring over a 6 mm post (ID 7+, free length about 20), a small compression spring under the pad (about 1 N), and a drive spring or skein.

Collision checks (OpenSCAD intersections, 0.0 mm3): set, lifted at 3.1 mm with the pad pressed, and riding at 2.5 mm from -2 to 74.7 deg.

Open risks: friction at the catch wall (the drive load times about 0.3 has to be lifted, which sets the pad force); pad return spring not modelled; the base is a solid 18 mm block and would be cored for moulding; the post snap head and cap fit; the pin is a loose part.
