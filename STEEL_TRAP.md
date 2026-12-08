# All-steel trap (current design)

Source `vertical_steel.scad`, export `export_vm.sh`. Built on the hammer and shaft of `vertical_lift.scad` (`LIFT_TRAP.md`).

- HAMMER: one strip of 4 x 25 mm flat bent into a U (flat pattern `stl/vk_strap_flat.dxf`), pinned to the 6 mm shaft at two places. The lug is a welded block, 3 mm long.
- BASE (`vm_base`): one bent 3 mm sheet. A shelf under everything with the back plate bent up against the board (flat pattern `vm_base_flat.dxf`, bend line at y 6). Welded on: the 6 mm shaft, the stop pin, the anchor stud, two hinge uprights (3 mm plates), and the lug seat with its two legs.
- TRIP PLATE (`vm_plate`): one flat 3 mm sheet (`vm_plate_flat.dxf`), level with the floor, hinged at the roof end on a 3 mm pin through two ears. It has a notch in its edge. The notch wall is the catch wall.
- Set: the lug sits in the notch on the fixed seat, 1 mm below the plate top. The drive load goes into the notch wall.
- Fire: weight on the plate tips its free end down (8 deg, about 7 mm at the free end). The notch wall drops 1.5 mm, clears the lug, and the bar fires.
- Strike: the lug rides on the plate (hammer weight about 1.5 N, plus a light axial spring).
- Reset: turn the bar back until the lug reaches the notch and drops onto the seat.

Bought parts: 6 mm shaft (106 long), 3 mm hinge pin (46 long), collar or E-clip, light axial spring, plate return spring (compression, about 5 N, on the shelf under the plate at about y 33), drive spring or skein.
Up-stop for the plate (not modelled): a stop under the ear heels, or a screw head, so that the plate stops flush.

Collision checks (OpenSCAD intersections, 0.0 mm3): set, tripped at 8 deg, and the lug riding the plate from -2 to 74.7 deg.

Risks: friction at the notch wall sets the pad force (estimate about 5 N at the far end); plate return spring and up-stop to size; shaft welded to a 3 mm shelf (add a boss or sleeve); sheet clearances need real bend radii; the strike energy and the skein are still open.
