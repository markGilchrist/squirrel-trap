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

## First proposal, withdrawn: over-centre band plus closing wedge on the ring
The over-centre band is fine (the band anchor goes on the nose side of the pivot, so the pawl snaps open past about 6 degrees). The closing wedge is not, on paper:
- **Opening is blocked.** To push the open pawl closed, the wedge has to sit outside the pawl arc. At the cocked position it is then 1 to 2 mm from the arc, and the pawl opens by about 5 mm at the nose end, so the pawl cannot open.
- **It cannot be one-way.** The wedge is fixed to the ring, so on the fall it sweeps back across the open pawl and pushes it shut onto the teeth, which is the failure this is meant to prevent.
- **Packaging.** Any tab that carries the wedge out to r = 50 or more sweeps through the pawl hub (r up to 50 at 73 degrees) and the tail (r = 53 at 83 degrees).
A kicker on the clockwork cam shaft has the same trouble: its arc would run through the pawl pivot.

## Proposed design now: hold-open latch released by the ring at the end of the lift
1. **Pawl** as now, with an open stop at about 12 degrees and the ordinary return band (no over-centre needed).
2. **Latch:** a small sprung hook on plate B that snaps over the pawl tail when the pawl is open past about 9 degrees and holds it there. The pawl stays open for the whole fall and the whole re-arm, so the nose never clicks over teeth.
3. **Release:** a flange on the top of the ring, in a thin layer above the pawl (z 69 to 71, over the pawl's top face), carries a pin that reaches the latch's release finger exactly as the hammer arrives at cocked. The latch lets go, the band seats the pawl in the valley, and the cable goes taut and pulls the bait dish back up. That is the reset.
4. **One-way by position:** at cocked the pin sits against the finger and holds the latch off. The first fraction of a degree of the fall moves it clear, and the latch snaps over the tail. On the fall the pin then moves away from the finger, so it only meets it again on the way back up.

Risks to check: the latch must catch the tail within a millisecond or so of the pin moving clear (the pawl takes roughly 8 ms to drop, an estimate); the flange layer is only about 2 mm thick and the safety bolt currently reaches down to z 70; a latch that misses leaves the pawl free to catch a tooth mid-fall.
