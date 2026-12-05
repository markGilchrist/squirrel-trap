# Pawl release for the upright tunnel (vertical hinge, 67.5 degree chain)

CAD: `squirrel_trap.scad` built with `VERT=true` (the export script does this). Nothing here has been printed or tried by hand.

## What changed from `PAWL_V2.md`
- **The 4 mm shift is done.** The hinge is at (-138, 16). Everything that hangs off it (idler, driver, pawl, ring) follows, because the model computes them from the hinge. The plates moved.
- **The chain is back at 67.5 degrees.** The 157.5 degree chain is dropped. The sector and driver teeth are the original sets (`[6:16]` and `[34..39, 0, 1]`), so the **first print's sector gear, idler and driver fit again**. `stl/gear_sector.stl` is the original tooth set. Only the ring and pawl need reprinting (the ring is unchanged from the v2 file you may already have printed).
- **Gear layer is 4 mm higher.** `ZG` is 59 (was 55). Plate A (z 55 to 58) sits on 4 mm standoffs over the top wall, so there is a 4 mm channel at z 51 to 55 for the cable.
- **Pawl release is a cable, not a push rod.** The old arm-A push is gone with the trip plate.

## Pawl
- Pivot at (-125, 59): on the tangent to the ring at the nose, 44.6 mm from the hinge, as in v2. It sits **over the idler gear** (the idler is at z 59 to 65, the pawl and ring at z 65 to 69), so nothing collides. The pivot is a **stub from the upper plate** that stops at the pawl (`pawl_stub.stl` on a 4 mm pin from plate B). A pin through plate A would cut through the idler.
- Nose, neck and arc are the v2 shapes. Nose clearance is 0.6 mm.
- **Tail:** 12 mm long on the far side of the pivot, with a 1.6 mm cable hole at the end and a 3.2 mm band hole part-way along. Tail end at (-132.1, 68.7). Lifting the pawl moves the tail along (-0.81, -0.59).
- **Cable post** at (-172.5, 39.3), 50 mm from the tail along that line (`cable_post.stl` on a 4 mm pin between plates A and B). **Band pin** at (-111.9, 83.4), 25 mm the other way (`band_pin.stl`). The post is 39.6 mm from the hinge, clear of the ring edge by 3.1 mm.
- **Safety bolt** at (-137.3, 64.9), 6.5 mm along the tail's path (a 4 mm bolt through plate B, down to z 70).

## Cable path
Lever arm hole (-100, 30, z 40) up through the slot to z 52.5. Along the channel under plate A to the cable post at (-172.5, 39.3). Up the post to the pawl layer (z 67). Across to the tail hole. Use 0.8 mm stainless wire or braided fishing line and a crimp or knot at each end. The channel path passes 35 mm from the hinge shaft and under the sector gear, which is above it.

## Numbers
| Item | Value |
|---|---|
| Pawl lift to clear the ring while re-arming (nose riding the teeth) | 3 degrees (swept at t = 20, 40 and 62 s) |
| Pawl lift to let the hammer fall past the steep faces | about 9 degrees (see `RESET.md`), 1.9 mm of tail travel, against about 2.8 mm available |
| Tail travel for 3 degrees | 0.6 mm (riding only; release needs about 1.9 mm) |
| Tail travel built in (the band hole and cable give about) | 2.5 mm |
| Dish travel | about 6 mm |
| Release sweep, ring fixed at the cocked angle | clear from -1 to 25 degrees of lift |

## Checks run (OpenSCAD volumes, mm3)
- Pawl at rest, cocked (t = 0 and 80 s): sector and pawl 0.1 (facet noise).
- Pawl at rest, ring turned (t = 20 and 62 s): sector and pawl 12.7. That is the nose riding the teeth, which is how a ratchet works: the band has to let it.
- Pawl lifted 12 degrees: no overlap with the sector at any time tested (0, 20, 62, 80 s).
- Pawl against the idler, idler axle, driver, cable post, band pin, safety bolt, cable and band: 0.0 at rest and lifted, at every time tested.
- Idler against driver: 1.0 at 62 s (a tooth tip touching at the start of the lift, as before).

## Not checked
- Cable friction round the post and the bend at the slot. A PTFE sleeve through the slot would help.
- The return band's pull. A light band means a hair trigger. Pick it with the sock of sand.
- Whether the nose rides over the teeth at lift speed without skipping teeth. This needs the first print, and the pawl jig (`pawl_jig.stl`: sector gear on the hinge rod, the pawl on its spacer, no idler) to try by hand.
- The cable and band holes in plates A and B. They are in the plate DXFs (cable post, band pin, pawl stub), but the plates have not been cut.
