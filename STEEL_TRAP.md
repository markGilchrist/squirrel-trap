# All-steel trap (current design)

Source `vertical_steel.scad`, export `export_vm.sh`. Built on the hammer and shaft of `vertical_lift.scad` (`LIFT_TRAP.md`).

- HAMMER: one strip of 4 x 25 mm flat bent into a U (flat pattern `stl/vk_strap_flat.dxf`), pinned to the 6 mm shaft at two places. The lug is a welded block, 3 mm long.
- BASE (`vm_base`): one bent 3 mm sheet. A shelf under everything with the back plate bent up against the board (flat pattern `vm_base_flat.dxf`, bend line at y 6). Welded on: the 6 mm shaft, the stop pin, the anchor stud, two hinge uprights (3 mm plates), and the lug seat with its two legs.
- TRIP PLATE (`vm_plate`): one flat 3 mm sheet (`vm_plate_flat.dxf`), level with the floor, hinged at the BOARD end on a 3 mm pin through two ears (pin at y 11.5). It has a notch in its edge. The notch wall is the catch wall.
- Set: the lug (3 mm block under the lower leg, 1 mm below the plate top) sits in the notch, and the drive load goes into the notch wall.
- Fire: weight on the plate tips its free end down by 2.3 deg, which is about 2 mm at the roof end. The notch wall drops 1.5 mm at its near edge, clears the lug, and the bar fires.
- The hammer does not slide. It turns on the shaft between a collar under the lower leg and an E-clip or pin above the upper leg. There is no axial spring and no lug seat.
- Strike and reset: the plate rises until it touches the lug and rides on it, about 1 mm below flush under the lug. Turn the bar back and when the lug reaches the notch the plate springs up behind it. Set.

Bought parts: 6 mm shaft (101 long), two 11 mm collars (`vm_collar_lo`, `vm_collar_hi`) or E-clips, 3 mm hinge pin (46 long), plate return spring (compression, about 5 N, on the shelf under the plate at about y 33), drive spring or skein.
Up-stop for the plate (not modelled): a stop under the ear heels, or a screw head, so that the plate stops flush.

Collision checks (OpenSCAD intersections, 0.0 mm3): set, tripped at 8 deg, and the lug riding the plate from -12.6 to 74.7 deg with the plate resting 1.05 mm below flush under the lug. Dropping the plate a little less than that gives a small overlap, so the check is live.

Risks: with the hinge at the board end the notch is about 40 mm from the hinge, so the wall friction is felt through a long lever. Estimate: about 10 N of friction x 40 mm plus the return spring, so roughly 10-15 N on the plate near the notch end and more nearer the hinge. That is much heavier than with the hinge at the roof end, and it scales with the drive strength. Ways to cut it: a lighter drive, a polished or lubricated notch wall, a lug further out, or a pad lever. Also: plate return spring and up-stop to size; shaft welded to a 3 mm shelf (add a boss or sleeve); real bend radii; the lug will wear the plate top, so use hardened or stainless for the plate; strike energy and skein still open.

Housing height: the shelf is now at z -57..-54 (was -62..-59), 5 mm shallower. The back plate is 13 mm high and the uprights 14 mm. The plate can tip about 7 deg before it meets the shelf, so the shelf is also its down-stop. Between the plate and the shelf there is about 7 mm for the return spring.
