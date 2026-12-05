# Sensor and LoRaWAN spec: post-mounted trap

This spec is written against the existing `RemoteTrappingServer` (Ktor and ChirpStack). The aim is that the trap needs **no server change to work**, and gains richer reports through one new, optional uplink port.

Status: a proposal. Nothing here is built. The mechanism it senses is also untested, so treat the sensor positions as provisional until stages 1 to 5 of the README work.

## What the trap needs to report

| Event | Why it matters | How it is sensed |
|---|---|---|
| **Strike** (arms fell) | The main alert | Hall switch at the arm-stop end, magnet on a hammer arm |
| **Re-armed** (arms back up, pawl holding) | Trap is live again; the cycle worked | Hall switch at the cocked position, same magnet |
| **Stuck** (struck, but not re-armed within 150 s) | Jam, flat weight, or a carcass blocking the lift | Timer in firmware: strike seen, cocked not seen |
| **Plate pressed and released** | Distinguishes a kill from an empty fire; plate return means the carcass has fallen out | Hall switch and magnet on the trip shaft, or a micro-switch on arm B |
| **Cycle count** | Maintenance (bands, cord) and catch statistics | Counter in firmware, kept in flash |
| **Weight run-down** | The drive weight reaches the bottom: needs winding | Optional: a reed switch at the cord's low limit |
| **Tilt or fall** | The trap was knocked off the tree, or the strap failed | Accelerometer, wake on motion |
| **Battery** | Field life | Existing board battery read (already used by `FirmwareInfo`) |

Why this set: NZ AutoTraps found that predators remove carcasses (over 80 percent of small ones), so a camera or a "carcass found" check is unreliable. The plate and the strike and re-arm switches give a count without depending on the carcass being there.

## Sensors

- **Two hall switches** (latching or omnipolar, microamp class, such as the DRV5032 family) on plate A, one at the arm-stop position (arms down) and one at the cocked position, read by the sector gear's hammer arm magnet (a 3 x 1.5 mm neodymium disc glued into a pocket in one `hammer_arm`). Both are open-drain to an MCU wake pin, so the MCU sleeps between events.
- **A third hall switch** at the trip shaft with a magnet in `trip_arm_b` or the plate hub: plate pressed or at rest.
- **Accelerometer** (LIS2DW12 or similar) in wake-on-motion mode with a high threshold, so an arm strike (which will shake the trap) is ignored for about 3 s after a strike is logged.
- **Battery:** keep the board's existing battery sense, so `batteryRead` and `batteryDiode` flags stay valid.
- **Placement:** all switches go on the plate side away from the mechanism, so the gears and bands can't snag the wires. Seal the board in a small potted box on the outside of plate A.

Sensor positions need the model first: add magnet pockets and sensor mounts to `hammer_arm` and plate A once the hammer stage (2) works.

## State machine in the firmware

```
ARMED  -- arms fall (stop switch closes) -->  STRUCK   (uplink now: isSet=false, confirmed)
STRUCK -- cocked switch closes             -->  ARMED    (uplink: isSet=true)
STRUCK -- 150 s with no cocked switch      -->  STUCK    (uplink: error)
any    -- heartbeat timer (6 h)            -->  uplink current state with battery
any    -- tilt wake                        -->  uplink flag tilt
```

Debounce each switch for about 20 ms. After a strike, ignore the accelerometer for 3 s and the plate switch for 1 s.

## LoRaWAN design

- **Class A**, OTAA, EU868 (England). Adaptive data rate on, since the trap does not move.
- **Confirmed uplink** for strike, re-armed and stuck. Retry up to 3 times with back-off. **Unconfirmed** for heartbeats.
- **Airtime and duty cycle:** a 10-byte payload at SF12 is about 1.5 s. One cycle sends 2 to 3 uplinks. The 1 percent duty-cycle limit allows tens of cycles an hour, far above what a trap needs.
- **Up the tree:** the antenna goes at the top of the housing, away from the metal plates and the weight. Test the link margin before trusting a position. The server already tracks `linkMargin` and builds a coverage map from uplinks, so that data comes for free.
- **Battery life:** the sleeping current is dominated by the hall switches and accelerometer, a few microamps. A strike cycle costs about 5 to 10 mAs per uplink. A pair of AA lithium cells should last a season. Measure it.

## Mapping onto the existing server

What the server does now, from `ChirpstackRouting.kt` and `objects.kt`:

| Item | Existing behaviour |
|---|---|
| Default port, JSON codec object | `UpLinkEvent` with `payload.isSet`. `isSet=false` moves the trap to `Triggered` and calls `onTriggered`. `isSet=true` moves it to `Set` and calls `onTrapReset` |
| Port 20 (`SURVEY_F_PORT`) | Survey ping for the coverage map |
| Port 21 (`FIRMWARE_INFO_F_PORT`) | 4 bytes: major, minor, patch, flags (bit 0 diode, bit 1 battery sense) |
| Ports 0, 1, 2, 3, 8, 10 | Used by other devices; keep clear |
| RMD type | `Remoti`, `Lora`, `NBiot` in `RMDType` |

**Stage A: no server change.** The trap sends its normal state uplink on the default port with the codec reporting `isSet`:

- strike sends `isSet=false`
- re-armed sends `isSet=true`
- a stuck trap sends `isSet=false` again at 150 s (so the user sees it is still down), plus a flag on the new port below

This already gives you notifications for "squirrel caught" (Triggered) and "trap reset" (Set), the link margin, the battery, and the last-seen time, with the trap treated as a `Lora` device like your others.

**Stage B: one new port, 22, "cycle report"** (raw bytes, so it doesn't rely on a codec, like port 21):

| Byte | Field |
|---|---|
| 0 | Version (1) |
| 1 | Flags: bit 0 plate currently pressed, bit 1 stuck, bit 2 tilt, bit 3 weight low, bit 4 re-armed OK |
| 2 to 3 | Cycle count, unsigned, big-endian (lifetime) |
| 4 | Seconds from strike to re-armed, capped at 255 (0 if not yet) |
| 5 | Seconds the plate stayed pressed, capped at 255 |
| 6 | Battery, 0.1 V steps above 2.0 V |
| 7 | Tilt angle in degrees, 0 to 180 |

Sent after each re-arm or stuck report, and every 24 h. On the server, add a branch beside `FIRMWARE_INFO_F_PORT`: decode, and store it in a new table keyed by DevEUI and time. Your catch report code (`ReportRouting.kt`) could then show:

- a **kill count** from the cycle count;
- a **"plate pressed longer than 5 s"** flag, so a catch with weight in the trap can be told from an empty fire;
- **timing drift**, where the 100 s cycle time creeping up means the bands or cord need attention.

## Open questions for you

1. What fPort and codec do your existing trap boards use for the default state uplink, and is the codec in ChirpStack or on your side? I assumed `isSet` comes from a ChirpStack JS codec.
2. Should the trap be a new `RMDType`, or do you treat it as `Lora` with a model tag?
3. Do you already have a board (RAK, STM32WL or other) I should write the pin map for? Hall switches need a few GPIOs with wake capability.
4. Do you want the cycle report stored in Postgres next to `Historic trap updates`, or shown only on the trap page?
5. Is a stuck trap something you want alerting on every time, or only after repeats?

## Not covered yet

- Sensor and magnet pockets in the CAD.
- Firmware and the pin map.
- Enclosure, antenna position and weatherproofing.
- A test rig for the switches: a pair of reed or hall switches on the bench with the arms moved by hand is enough to prove the strike and re-armed logic.
