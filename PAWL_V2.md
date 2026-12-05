# Pawl v2 for the vertical build

## What went wrong in print 1
The first pawl stuck. I could not see the print, so this is the cause the geometry shows, not a confirmed diagnosis. If your pawl failed differently (for example it skipped teeth), tell me.

The old pivot was at (-94, 39), 51.6 mm from the hinge at 31.5 degrees. The nose engaged the ring at 27 degrees. So the pivot was almost on the same radius as the nose, and the nose swung **along the ring** rather than away from it. I swept the pawl through its release arc against the fixed ring in 2D: it hit the ring at every angle from 3 to 20 degrees.

## What changed
| | v1 | v2 |
|---|---|---|
| Pivot | (-94, 39) | (-125, 55) (vertical build only) |
| Pivot-to-nose line | along the radius | square to the radius, so the ring load runs along the pawl and gives no torque to jam it |
| Steep face lean-back | 2.5 deg | 0 (a lean-back caught the nose between 2 and 5 deg of lift) |
| Nose clearance | 0.35 mm | 0.6 mm (0.35 caught the next tooth between 6 and 8 deg) |
| Valley position | 27 deg | 30.6 deg (cocked, the sector sits 3.6 deg past vertical; the old nose ignored this) |
| Body | straight tail | neck out to an arc 1 mm outside the tooth tips, then to the pivot; a flat foot at the old place so arm A still reaches it |

## Checks run (OpenSCAD intersections, volumes in mm3)
- Cocked (t = 0): sector and pawl 0.0, idler and pawl 0.0, idler and driver 0.0.
- Pawl lifted 12 degrees: sector and pawl 0.0 at t = 0, 0.3, 1, 20, 62 and 90 s.
- Release sweep (ring fixed, pawl turned anticlockwise 0 to 25 degrees): clear at every angle.
- Idler against driver shows 1.0 mm3 at t = 62 s, a tooth tip touching at the start of the lift. Not changed.
- With the pawl at rest on a ring that has already turned (t of 1 s or more), the nose overlaps the ramp by about 17 mm3. That is the nose riding the teeth, which the pawl spring has to allow. It is not a jam, but it is why the pawl needs a return spring that is light, not a stiff one.

## Untested
Printed fit, the foot's reach by arm A (unchanged position, not re-measured), the safety pin position (moved to just above the foot), and the return spring. The torsion spring's fixed leg hole moved to (-135, 63).

## Where the pawl is now
`openscad -D VERT=true` builds it; `img/vertical_rearm.png` shows the chain and the pawl at the cocked position.
