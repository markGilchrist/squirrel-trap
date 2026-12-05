# Bar catch and trigger, all inside the killing bar

Source: `vertical_catch.scad` (includes `vertical_hammer.scad`). Export with `./export_vh.sh` (files `stl/vc_*.stl`). Nothing here has been printed, and the catch has never held a load.

## Why
Coupling the trigger to the reset (ratchet ring, pawl, cable, hold-open latch) kept running into the same problem: the pawl has to stay out of the way for the whole fall. In `RESET.md` that led to a latch plus a one-way flipper. Keeping them apart removes the problem, and putting both the catch and the trigger inside the bar leaves nothing outside it but the striker pin. **The ring, pawl, cable post, return band, hold-open latch, bait lever, ears and trigger finger are not needed for step 1.** (The old bait lever is still in `vertical_hammer.scad` as a legacy part.)

## How it works
- **Catch inside the killing bar.** The bar is now 14 x 12 mm (was 10 x 8) and hollow in the middle. A sprung bolt slides radially in a cavity, with its nose poking out of the outer face. A 3 mm steel striker pin hangs from the top wall just outside the arms' sweep.
- **Cocked.** The steep face of the nose is 0.1 mm from the pin. If the bar moves, the pin stops it within 0.2 degrees.
- **Trigger, in the bar.** A 2 mm stem runs from the bolt, down the middle of the spring and out through a hole in the lid, to a bait tab 4.5 mm outside the bar's inner face (the side the animal reaches as it climbs). The bait goes on a wire or cord through the tab. A tug of 2.5 mm or more draws the nose in, clears the pin, and the hammer falls. The same slide is the catch and the trigger.
- **Reset.** Lifting the bar brings the pin onto the ramp side of the nose. The pin pushes the bolt in, passes, and the spring snaps it out behind the pin. That is the whole reset. The same works if the clockwork lifts the bar later.
- **Nothing to hold open.** The pin is fixed, so on the fall the bar just moves away from it.

## Numbers
| Item | Value |
|---|---|
| Bar section | 14 x 12 mm, 70 mm long. Two short 4 mm rods at the ends. The middle 34 mm is the cavity |
| Cavity | 6 x 9.5 mm in plan, z -9 to 5, closed on the inner face by a lid |
| Bolt | shoulder 5.2 x 2.5, nose 4 wide, tip 8.5 mm from the bar axis (outer face 6 mm), steep face on the holding side, ramp (about 42 degrees) on the arriving side |
| Bolt travel to release | 2.5 mm (the pin needs 2.1 to clear) |
| Spring behind the bolt | about 3.4 mm outside diameter, 5 mm long, light (about 0.5 to 1 N). Not chosen |
| Striker pin | 3 mm, at 60 mm from the hinge, 0.4 mm outside the arm tips' sweep |
| Stem and tab | stem 2 mm round, at 1 mm to the side of the bar axis; tab 6 x 2 x 8 mm with a 2.2 mm hole for the bait wire, 4.5 mm outside the inner face. Tab and stem are part of the bolt |

## Checks run (OpenSCAD volumes, mm3)
| Check | Result |
|---|---|
| Arms and bar against the striker pin, hammer angles -3.6, 0, 20, 40, 74.7, 80 | 0.0 |
| Bolt, stem and tab against the board, walls, roof, top wall, hinge foot and stop pins, hammer angles -3.6 to 80 | 0.0 |
| Bolt against the bar body | 0.0 |
| Arms and bar against walls, board, roof, top wall, same angles | 0.0 |
| Bolt out against the pin | 0.0 cocked, then 0.8 at -3.4, 8 at -3, 32 at -2, 46 at -1, 33 at 0, 11 at 1 (the pin is blocked), clear from 3 degrees |
| Bolt pushed in 2.5 mm against the pin, from -3.6 to 6 degrees | 0.0 (released, or riding over on the lift) |

## Not done or not known
- **Load.** The skein force is not chosen, so I don't know whether a printed nose on a 3 mm pin holds. Expect to need a steel nose insert, or a bigger pin.
- **Spring.** A spring that is too light means the nose may not snap out reliably. Too heavy means a stiff trigger. Tune with the sock of sand.
- **Bait and trigger force.** The trigger force is the spring plus friction (about 1 N guess). Whether a squirrel pulls a bait wire 2.5 mm is an untested guess, the same as for the bait dish. A squirrel could also be struck while brushing past rather than pulling.
- **Tab position.** The tab sticks out of the bar toward the animal. A bait on a wire there could be reached by something other than a squirrel (red squirrels, other species). Not designed.
- **Pin mount.** Hole in the top wall and a nut.
- **Lift end stop.** If the hand (or the clockwork) lifts past the cocked angle by more than about 3 mm the pin leaves the pocket. A stop at the cocked angle is needed.
- **Kill geometry.** The bar is 2 mm wider radially and 4 mm wider across. The gap to the board when closed has not been rechecked.
- Squirrels might get paws or claws in the cavity mouth. Not looked at.
