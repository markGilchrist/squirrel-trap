# Hub latch with a floor trip pad (vertical tunnel)

Replaces the bar catch (`BAR_CATCH.md`, `vertical_catch.scad`), which is kept for reference. The bar is the plain 10 × 8 bar again. Source: `vertical_latch.scad`; run `export_vl.sh` for the STLs (`stl/vl_*.stl`).

## How it works

- **Hold:** a 3 mm steel dowel pin stands up from a hinged lever set into the foot plate (the floor). Its top (z −42 to −40) fits a blind hole, 3.4 mm across and 2.0 mm deep, in the underside of the lower arm's hub. The hole is at radius 6 mm from the hinge shaft, at −40° in the arm's own frame, clear of the grub screw, the shaft hole and the rim. It is turned 0.19 mm past the pin, so the arm is held with no play at the cocked angle (−3.6°).
- **Trigger:** the lever is 3 mm thick, with its top flush with the floor (z −44). It is hinged at its left end on a thin printed flexure (axis along y at x −147.8) and carries the pin 14.6 mm from the hinge. Its far end is a 12 × 19 mm pad (x −128..−116, y 8..27) beside the hub, outside the circle the hub sweeps. An animal stepping on the pad presses the lever down. At its stop (9.5°) the pin has moved 2.5 mm, and the release needs 2.0 mm, so the pin leaves the hole and the bar falls.
- **Reset:** after the fall, the flat underside of the hub holds the pin (and the pad) down. When the bar is lifted to the cocked angle, the hole comes round over the pin and a spring under the pad pushes it up into the hole. This works the same whether a hand or the clockwork lifts the bar.
- **Floor:** the foot plate is thickened to 11 mm (z −55..−44) with a pocket for the lever and a seat for the pad spring (4.4 mm bore at x −121, y 17). The lever's beam passes the 6 mm hinge shaft at (−138, 16) on its board side.

## Collision checks (OpenSCAD intersection volumes)

| Check | Result |
|---|---|
| Hammer (arms and bar) against the pin at the cocked angle, pin at rest or pressed | 0.0 mm³ |
| Hammer against the pin at −2, 0, 20 and 74.7° with the pin at rest | 0.6, 1.8, 12.3 and 13.9 mm³: expected, the hub underside presses it down |
| Hammer against the pin, pin pressed, at −2, 0, 20 and 74.7° | 0.0 |
| Hammer against the lever and the floor, −3.6 to 80°, lever at rest or pressed | 0.0 |
| Hammer against the walls, same angles | 0.0 |
| Lever and pin against the floor plate, the shaft and the walls, at rest or pressed | 0.0 |

## Untested, and risks

- **Hold load:** the pin is held by the hub at radius 6 mm, so the force on it is about 8.7 times the pull at the bar (52 / 6). A 3.4 × 2.0 mm bearing area in the printed arm is small (a rough limit of about 30 N at the bar, if the plastic bears 40 MPa). The skein force has not been chosen. The pin is steel, but the arm's hole is plastic and may need a steel insert.
- **Flexure hinge:** the 0.8 mm printed neck must bend about 9.5° many times. It may fatigue; a 2 mm pin through lugs is the fallback. The floor and lever are meant to print as one piece, so the neck touches the plate wall (the check ignores the neck's 0.7 mm³ overlap).
- **Force needed:** the pad has no spring calculated. Pin friction, the spring under the pad and the weight of the squirrel are untested. Whether the squirrel actually steps on a 12 × 19 mm pad beside the hinge is unknown.
- **Pin tilt:** the pin leans 9.5° as the lever goes down; it needs about 0.2 mm of play in the hole.
- **Overshoot:** a hand lift past the cocked angle would carry the hole past the pin, which then rests under the arm's flat face. The clockwork must stop at −3.6°.
- **Pocket floor:** the lever pocket now stops 1.5 mm above the plate bottom (it went right through before).
- **Foot plate:** it is 11 mm thick, so the lower arm and bar sit 5 mm higher than the original plate if the whole assembly is not lowered.
