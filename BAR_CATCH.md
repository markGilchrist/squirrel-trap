# Self-resetting bar catch and trigger plate, all inside the killing bar

Source: `vertical_catch.scad` (includes `vertical_hammer.scad`). Export with `./export_vh.sh` (files `stl/vc_bar2.stl`, `vc_slider.stl`, `vc_striker.stl`). Nothing here has been printed, and the catch has never held a load.

## What it is
Step 1 is a trap that **re-sets itself when the killing bar is lifted**. Trigger and reset are separate from any ratchet. Everything is in the bar except the striker pin. The ring, pawl, cable, hold-open latch, bait lever and finger from earlier versions are not needed (`RESET.md` records why they were dropped).

- **One spring-loaded slider** runs across the bar, at right angles to the bar's length. It has two parts at different heights.
  - **Pressure pad, upper part.** A 10 x 18 mm plate that stands 2.5 mm proud of the bar's inner face, the side the animal climbs towards.
  - **Nose, lower part.** A hook on the same slider that grips a fixed 3 mm steel pin.
- **Cocked.** The nose's steep face is about 0.1 mm from the pin, so the pin stops the bar within 0.2 degrees of the fall.
- **Triggered.** An animal presses the pad in 2.5 mm. The slider moves, the nose clears the pin, and the hammer falls.
- **Reset.** Lifting the bar brings the pin onto the nose's ramp. The pin presses the slider in (and the pad with it), passes, and the spring pushes the slider out behind the pin. That is the whole reset. It works the same whether a hand or the clockwork lifts the bar.
- **Why different heights.** An earlier version put the pad above the nose on the same level, and the pad overhang jammed against the pin, because the pin moves in a curve in the bar's frame. At different heights the pad and the pin never meet.

## Numbers
| Item | Value |
|---|---|
| Bar section | 14 x 12 mm, 70 mm long (was 10 x 8). Two short 4 mm rods at the ends, z -44 to -28 and 12 to 30. The middle (z -27 to 11) is the slider cavity |
| Slider | web 4 mm wide, 38 mm tall, travels 2.5 mm. Spring behind the web, about 3.4 mm outside diameter, 5 mm long, light (about 0.5 to 1 N). Not chosen |
| Pad | 10 x 18 mm, z -9 to 9, y 2.5 mm proud of the inner face |
| Nose | z -26 to -14, tip 2.5 mm proud of the inner face, ramp (about 35 degrees) on the arriving side, steep face on the holding side. The pin needs 2.1 mm of slider travel to clear it |
| Striker pin | 3 mm steel, z -34 to -12, at 44 mm from the hinge, 0.4 mm clear of the bar face. A stub from the left wall carries it at z -34 to -30 |

## Checks run (OpenSCAD volumes, mm3)
| Check | Result |
|---|---|
| Arms and bar against the striker pin and stub, hammer angles -3.6, 0, 20, 40, 60, 74.7, 80 | 0.0 |
| Arms and bar against walls, board, roof, top wall, same angles | 0.0 |
| Slider against the bar body, same angles | 0.0 |
| Slider (with pad and nose) against walls, hinge foot and stop pins, same angles | 0.0 |
| Slider out against the pin | 0.0 cocked, then 0.2 at -3.4, 5 at -3, 42 at -1, 54 at 0, 48 at 1, 18 at 3, 5 at 4, clear from 6 degrees. The pin is blocked as the bar falls |
| Slider pressed in 2.1 or 2.5 mm against the pin, -3.6 to 8 degrees | 0.0: pressing the pad frees the bar, and the ramp clears it on the lift |

## Not done or not known
- **Pad area and plate action.** A 10 x 18 mm pad is small. Whether a squirrel's paw presses it with enough force and in the right place is untested. A larger plate (hinged, linked to the slider) can replace it later.
- **Bait.** On the far side of the bar so the animal has to pass it. Not designed, and the user has said it is not needed now.
- **Trigger force.** Spring plus friction, about 1 N guess. It must not fire from the animal brushing past or from wind.
- **Holding load.** The skein force is not chosen, so I don't know whether a printed nose on a 3 mm pin holds. It may need a steel nose insert.
- **Spring.** A spring that is too light may not snap the nose out reliably after the ride-over.
- **Retention.** The slider is held in only by the cavity walls and the spring; there is no retainer for the rest position. Needs a stop or a lid.
- **Wall thickness.** The outer wall behind the spring is 1 mm and the walls beside the pad window are 1.2 mm. Print solid and test.
- **Lift end stop.** If the hand lifts past the cocked angle by more than about 3 mm the pin leaves the nose. A stop at the cocked angle is needed.
- **Kill geometry.** The bar is 2 mm wider radially and 4 mm wider across, with a pad sticking out. The gap to the board when closed has not been rechecked.
- **Pin mount.** The stub is shown from the left wall only as a placeholder.

## Head-on trigger: bumper and tread rod

The animal climbs the post, so its head arrives along the tunnel from below. The first idea, a hinged plate on the bar face, was pushed from the side and was dropped.

- **Bumper:** a 14 × 5.7 mm plate (bar frame x −7..7, y −12..−6.3, z −49..−47) under the bar's lower end, facing down the tunnel. It is 5 mm below the lower arm.
- **Tread rod:** 2 × 1.8 mm, z −49..14, sliding up the right-hand edge of the bar (x 5.2..7.2, y −10.5..−8.7), clear of the pin, the stub and the pad. One guide block on the bar face (z 12..16) holds it. The lower arm has a notch (`vc_arm_lo.stl`) so the rod passes through it.
- **Wedge head:** at the top of the rod, with a 45° face that meets a 45° ramp cut on the lower front corner of the slider's pad. A head strike lifts the rod 2.5 mm, the ramp pushes the pad (slider) in 2.5 mm, and the pin is released. The release needs 2.1 mm.
- **Reset:** the slider spring pushes the pad out, and the ramp pushes the wedge and rod back down. The rod has no spring of its own.
- Rod stroke 2.5 mm leaves 0.5 mm between the bumper and the end of the 4 mm steel rod below the bar.
- The hinge foot plate was shortened from 58 to 49 mm so the closed bar's bumper clears it.
- Parts: `vc_tread.stl` (bumper, rod and head in one piece), `vc_arm_lo.stl`, `vc_bar2.stl` (now with the guide block), `vc_slider.stl` (pad ramp).

Collision checks (`c_tread_hammer`, `c_tread_slider`, `c_tread_world`, plus slider and hammer against the walls and pin) are 0.0 mm³ at bar angles −3.6, 0, 20, 40, 60, 74.7 and 80° with the rod raised 0, 1.2 and 2.5 mm. With the tread rod raised 2.5 mm and the slider at 0, the overlap is 41.9 mm³, so the wedge does push the pad.

**Untested:**
- Whether a squirrel's head hits a 14 mm bumper squarely, and the force needed to raise the rod (spring and friction).
- A 2 × 1.8 mm rod printed in PLA or PETG may flex or break under a hard blow. A steel wire rod may be needed.
- The animal can reach past the bumper at its sides.

## Floor trigger: plate on the kill board

The animal must also be able to trigger the trap by pressing a bar on the floor of the tunnel (the kill board face, y 6). It works through the same bumper.

- **Floor plate:** 78 × 60 mm × 2 mm, x −143.9..−66, z −112..−52, lying on the board and hinged along its lower edge (axis along x at y 7.8, z −112). At rest it stands 3.3 mm proud at its free edge (3.13°). Pressing it anywhere flattens it onto the board. `vc_floor.stl`.
- **Hinge:** a 2 mm steel pin through a 3.6 mm knuckle and two ears (`vc_floorears.stl`, screwed to the board).
- **Strut:** 5 × 8 mm, part of the plate, rising 52 mm from the hinge along the left wall (x −149.4..−144.4) to the height of the bumper. Pressing the plate moves the strut tip 2.8 mm up the tunnel.
- **Push rod:** 2 mm steel wire (`vc_pushrod.stl` is for length only), z −108.2..−49.3, resting on the strut tip, guided by two blocks on the left wall (`vc_rodguides.stl`). Its top stops 0.3 mm below the bumper, so the 2.8 mm lift gives the 2.5 mm stroke that the rod needs. The release needs 2.1 mm.
- **Reset:** gravity acts down the tunnel, so the tread rod, push rod and strut all rest on each other and return when the pad is released. When the bar is lifted, the bumper passes 0.3 mm over the top of the push rod.
- Collision checks (`c_floor_world`, `c_floor_hammer`, `c_floor_tread`, `c_rod_world`) are 0.0 mm³ at bar angles −3.6, 0, 20, 40, 60, 74.7 and 80°, plate rest and pressed.

**Untested:**
- The press force needed to move the plate (the plate has no spring; the slider spring returns it through the chain).
- The effective margin is small: 2.8 mm of lift gives about 2.4 mm after the 0.3 mm gap and the 0.1 mm lag at the strut, against 2.1 mm needed. It needs a bench test, and it may need a longer strut.
- The strut and push rod stand along the left wall in the animal's way.
- The animal's feet pull on the board rather than press it, so how much force it puts on the plate is a guess.
- The Bar Assembly animation does not yet include these parts, because they mount on the board and wall rather than on the bar.
