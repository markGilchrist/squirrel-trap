# Compact layout: gears in a box the size of the tunnel, and a tree base

Decisions (from the design discussion):
- **Power:** a spring barrel instead of the hanging weight (no free drop, works on a leaning or swaying trunk).
- **Re-arm gears:** stay on the +z side at the top of the trap (the "head", about 25 mm wider than the tunnel). The slow clockwork train goes in an in-line box above.
- **Tree side:** a separate base plate the trap stands off.

Status: layout study. The base plate and the re-arm chain rotation are modelled; the box, spring barrel and the rest of the train are **not designed yet**. The main model is unchanged (`BETA` still 67.5), so the printed test parts stay valid.

## The footprint

The tunnel is 102 mm across (z) and about 100 mm deep (y, from the board at 0 to the roof at 100). The box above it has the same section, so the whole trap is a slim column against the trunk.

## What does not fit now

| Item | Size | Problem |
|---|---|---|
| Frame plates | 270 x 315 mm | Beside the tunnel, not in a 100 mm strip |
| `gear_Gd` 90T at module 1.5 | 138 mm across | Wider than the box |
| `gear_pc_Gc` 72T at module 1.5 | 111 mm across | Wider than the box |
| Driver gear at the old angle | centre y 109, tip y 140 | 40 mm outside the roof line |
| Sector gear disc | reaches y -19 | Below the board. Trim the disc to the teeth, ring and hub |

## 1. Re-arm chain rotated to 157.5 degrees (modelled, collision-checked)

Turning the sector, idler and driver chain from 67.5 to 157.5 degrees puts the idler and driver in the box above the hinge and keeps them inside y -3..100:

| Gear | Old centre (x, y) | New centre (x, y) | New y range |
|---|---|---|---|
| Sector (hinge) | -138, 12 | -138, 12 | trim to the teeth |
| Idler | -117.9, 60.5 | -186.5, 32.1 | 8.8 to 55.3 |
| Driver (cam shaft) | -97.8, 109.0 | -235.0, 52.2 | 20.7 to 83.7 |

157.5 is 90 degrees more than 67.5, a whole 10 teeth at the 9 degree tooth pitch, so the first tooth still meets the idler at the start of the lift and the timing is unchanged. The tooth sets move by 10 teeth: `S_TEETH=[16:26]` and `D_TEETH=[4:11]` (the driver's first and last teeth are now relieved from the set itself).

Overlap check, sector x idler and idler x driver, at 21 times from 62 s to 90 s: **0.0 mm³** everywhere, except 0.1 mm³ at 86 s, which is what the old layout also gives at the end of the lift.

Try it: `openscad -D VERT=true -D BETA=157.5 -D 'S_TEETH=[16:26]' -D 'D_TEETH=[4,5,6,7,8,9,10,11]' squirrel_trap.scad`. This moves the cam shaft, so the rest of the model (stop disc, plunger, plates) is not yet consistent in that build.

Reuse: the idler is unchanged. The **driver** teeth set is the same 8 teeth, so the printed driver can be reused by turning it on the cam shaft (and setting the stop disc to match). The **sector gear** must be reprinted with the new teeth.

![chain](img/compact_rearm.png)

## 2. Tree base plate (modelled)

`dxf/base_plate_2d.dxf`: 360 x 130 mm ply or acrylic with four M3 holes matching the pilots on the -z wall, four pairs of 25 mm strap slots, and four holes for screwing to a post. Fit four 10 mm `standoff` parts between the wall and the plate so the shaft ends clear it. On a round trunk, add two 20 mm battens on the tree face so the plate touches in two lines and does not rock.

## 3. Still to design

- **Spring barrel** in the box. The cam shaft needs about 0.08 N·m with the 1 N test bands. Barrel, ratchet and a winding square. Run time depends on the barrel-to-cam ratio and the spring's turns.
- **Module 1 train** for the escapement stages (72T becomes 74 mm across). Re-check tooth strength; at 0.08 N·m the cam-shaft pinion tooth load goes from about 7 N to 11 N.
- **Stop disc and plunger** follow the cam shaft up into the box, so **push rod B has to reach about 145 mm** instead of the current short link. Options: a long rod on guides along the +z wall, or a separate stop shaft near the trip shaft driven from the cam shaft.
- **Head and box frame:** two plates replacing A, B and D, and wall attachments for the box.
- **Antenna and electronics** go at the top of the box (see `SENSORS.md`).

## Update: the 157.5 degree chain is now the default for the vertical build
`squirrel_trap.scad` now sets `BETA`, `S_TEETH`, `D_TEETH` and `PAWL_P` from `VERT`: `VERT=true` gives the 157.5 degree chain, the new sector teeth and the v2 pawl (see `PAWL_V2.md`); `VERT=false` is unchanged. `export_stls.sh` already builds with `VERT=true`, so `stl/` and `dxf/` are regenerated. The idler and driver prints are unchanged. The sector gear and ring need reprinting. The plates move because the cam shaft moved.

Not yet consistent in this build: the stop disc, plunger, escapement train and push rod B (they follow the cam shaft), and the world assembly (still the horizontal test rig).

## Superseded
The 157.5 degree chain above is no longer used. The upright tunnel with a vertical hinge goes back to 67.5 degrees with the gears flat on top of the housing. See `PAWL_RELEASE.md`.
