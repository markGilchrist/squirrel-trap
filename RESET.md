# Reset when the hammer is lifted: first findings

Status: analysis only. Nothing here is modelled in the CAD, printed or tested.

## The problem
The ring has 10 teeth over 90 degrees and the hammer falls 78 degrees, so the steep tooth faces sweep past the pawl nose in the blocking direction for the whole fall. The cable lifts the pawl only while the animal tugs, and the return band drops it as soon as the tug stops. If the pawl drops back during the fall, the nose can catch a tooth and leave the bar half closed (a non-lethal strike). Rough estimate: the pawl is back in about 10 ms, and the first tooth arrives after about 35 ms. These times are estimates, not measurements.

## Sweep result (2D overlap of pawl and ring, `VERT=true`, pawl lifted anticlockwise, ring turned by the fall angle)
| Pawl lift | Overlap with the ring at some fall angle |
|---|---|
| 0 to 3 degrees | yes, up to 4.5 mm2 |
| 6 degrees | mostly clear, 0.3 mm2 at 2 degrees of fall |
| 9 degrees or more | none, at every fall angle tested (0, 2, 4, 8, 12, 20, 40, 60, 78) |

So **releasing the hammer needs about 9 degrees of pawl lift, not 3**. The 3 degrees in `PAWL_RELEASE.md` is enough for the nose to ride over the teeth while re-arming, not to let the hammer fall. Nine degrees is about 1.9 mm of tail travel (12 mm tail). The lever gives about 2.8 mm, so the margin is about 0.9 mm, not the 2.2 mm that note implied.

## Why a lobe on the ring does not work
Idea: a raised rim on the ring lifts the pawl and holds it clear for the whole fall. It fails on geometry. Any point of the pawl sits over ring angle (its space angle + 3.6 + fall angle). The pawl body spans about 40 degrees and the ring ends at 108, so by the end of the fall nothing of the ring is under the pawl except the nose itself. A lobe can only hold the pawl for the first part of the fall.

## Proposed design: over-centre latch plus a closing wedge
1. **Over-centre return band.** Move the band anchor so the band's line of action crosses the pawl pivot at about 5 degrees of lift. Below that the band pulls the pawl onto the ring. Above it, the band pulls it open against a stop at about 12 degrees. A tug past 5 degrees snaps the pawl fully open and it stays open whether or not the animal keeps pulling. No timing is involved.
2. **Pawl stays open for the fall and the whole re-arm.** The nose never clicks over teeth, which also removes the nose-skipping risk.
3. **Closing wedge on the ring.** A thin ramp fixed to the ring, outside the pawl arc, reaches the open pawl near the end of the lift and pushes it back past the 5 degree centre. The band then seats it in the valley, and the hammer settles on it using the 3.6 degree overshoot already built in. This is the "reset when the hammer is lifted" event. The cable goes taut again at the same moment and pulls the bait dish back up.

## Still to settle
- Band anchor position and band force for the over-centre point. A weak band means a hair trigger. Tune with the sock of sand, not an animal.
- Wedge angle and radius, and a check that the wedge clears the arc at rest and during the fall.
- Open stop for the pawl at about 12 degrees, and the cable then has to stay slack enough not to hold it.
- Safety: the safety bolt must still block the tail when the pawl is closed. Check it does not also jam the open position.
