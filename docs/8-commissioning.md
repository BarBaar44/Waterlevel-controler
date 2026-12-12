# 8. Commissioning

From an assembled board to automatic filling, in order. Keep **Enable
filling off** until the last step. Start after the board's power tests in
[3-carrier-board.md](3-carrier-board.md#assembling-the-board).

You need: the Home Assistant helper from [7-esphome.md](7-esphome.md), a short
wire bridge for J5, a multimeter, a stopwatch, a bucket and a kitchen scale.

---

## Stage 1: dry bench tests

Valve and solenoid on the bench, not plumbed. Float replaced by a wire bridge
in J5 unless stated.

"Fill now" does nothing unless **Enable filling** and the Home Assistant
helper are both on. Switch them on for tests 12 and 13 only, and off again
afterwards.

| # | Test | Expect |
|---|---|---|
| 1 | Flash, boot | Clean boot log, device in Home Assistant |
| 2 | J5 empty | Float reads tripped; relays cannot switch on. This is the interlock, not a fault |
| 3 | Bridge J5. Switch "Valve open circuit enable" (K2), then "Valve open command" (K1) | Each relay clicks; 24 V appears on J9 OPEN only with both on |
| 4 | Power cycle with both switches off | No relay movement at any time |
| 5 | Probes connected, in air | Both answer every 5 s, both read about 0 cm |
| 6 | Probe in a bucket | Its reading follows the depth |
| 7 | Blow through the flow sensor | "Flow total pulses" climbs |
| 8 | Valve and solenoid on J9. At rest after power on | Valve drives closed, solenoid off, its LED off |
| 9 | Open (K2, then K1) | Valve opens; time it (about 11 s here). Solenoid clicks, LED on |
| 10 | K1 off | Valve closes, same time. Solenoid drops at once |
| 11 | Open, then pull the J5 bridge | Both relays drop, solenoid shuts, valve closes, "float tripped" shown, abort latched |
| 12 | Clear the latch. "Fill now" with no water | Abort "no flow with valve open" after about 25 s |
| 13 | "Fill now" with a probe unplugged | Refused: probe data stale |
| 14 | Open, then pull the power plug | Solenoid shuts. On power return the valve drives closed |
| 15 | Hold both relays on for 5 minutes | F2 and F3 stay cold. Solenoid coil warm, not hot |

If a relay never clicks, check the ESP32 socket pins for dry joints first
([9-troubleshooting.md](9-troubleshooting.md)).

If your valve's travel differs from 11 to 15 s, adjust `no_flow_grace_ms` and
`valve_travel_hold` so both stay well above it.

## Stage 2: install

1. Plumb the run and flush it before fitting the solenoid
   ([5-plumbing.md](5-plumbing.md)).
2. Pressure test: all joints dry with the valves closed, and with water
   running into a bucket.
3. Mount the probes, the float and the lid.
4. Final field wiring with ferrules ([4-wiring.md](4-wiring.md)).

## Stage 3: set the restrictor and calibrate the flow sensor

The config has a **calibration mode** that works with filling disabled and
without the probes. Point the outlet pipe into a bucket on a **tared** kitchen
scale.

1. Set "Calibration run time" (default 30 s). Watch the bucket size: fully
   open (5.75 L/min on the author's build), 30 s plus valve travel is about
   4 L.
2. Press **Calibration run**. The valve opens, the controller waits
   `cal_settle` (15 s) for the opening travel, times the window, then closes.
3. When "Calibration active" goes off, weigh **all** the water and enter the
   grams in "Calibration water weight" (1 g = 1 mL).
4. Read:
   * **Calibration pulses per litre**: the K factor of this run.
   * **Calibration steady flow**: L/min during the timed window only.

The order:

1. One run with the restrictor **fully open**: note the unrestricted flow.
2. Close the restrictor step by step, one run each, until steady flow reads
   about **2.0 L/min**. Note the screw position.
3. Three runs of **60 s** at that setting. Average the K factor.
4. Put the average K into `pulses_per_litre` and the steady flow into
   `expected_flow_lpm`. Reflash.

Weigh on a scale with 1 g resolution. A bathroom scale's 0.1 kg steps put
several percent of scatter on K for a 3.5 L run. With a small kitchen
scale, pour the bucket out and weigh it in portions, writing each down.
Enter the weight after the run: starting a run resets it to 0. The
restrictor can also be set in one longer run: close it slowly while
watching "Flow rate", then mark its position.

If the K values scatter a lot at 2.0 L/min, 2.5 L/min sits more comfortably
inside the sensor's accurate range, at the cost of about 125 mL more
overshoot.

## Stage 4: measure the chamber levels

Use "Fill now" with **Enable filling** on, watching it the whole time, or
pour by hand.

1. **Lower empty:** with the lower chamber drained, note the lower probe
   reading. Set `fill_below_cm` a little above it.
2. **Upper at the float:** fill until the float trips and stops the fill.
   Note the upper probe reading. Set `upper_full_cm` below it.
3. **Lower full:** let the water drip through until the lower chamber is
   full, or as full as you dare. If you cannot see into it, let it overflow
   once on purpose, with a towel ready, and note the highest reading. Set
   `lower_full_cm` at least 0.5 cm below the overflow.
4. Reflash.

These change with the number of filter elements, and whenever a probe is
remounted.

## Stage 5: safety tests with water

All of these must pass before automatic filling.

| Test | Expect |
|---|---|
| Normal fill to its stop | Stops at the target; **no** "flow with valve closed" afterwards |
| Turn the HA helper off mid fill | Valve closes, abort latched |
| **Pull the power plug mid fill** | Flow stops at once (solenoid). No software runs in this test |
| Lift the float mid fill | Valve drives **closed** (not merely stops), solenoid shuts |
| Reboot the ESP32 with valves wired | No movement |
| Lift the lid off | Neither probe reading moves (enough slack above the lid) |
| Measure the current at the barrel jack during a fill | About 0.8 to 1 A. F2 not hot |
| Time the valve close under pressure | Still well below `valve_travel_hold` |

## Stage 6: switch on

Turn **Enable filling** on. Clear any abort latch. From now on the
controller fills by itself whenever the lower chamber drops below
`fill_below_cm` and the helper says someone is home.

**Enable filling is off again after every flash.** Switch it back on after
an update.

---

## Maintenance

* **Yearly:** lift the solenoid's + wire from J9 OPEN and run one fill. The
  leak check then tests the ball valve on its own. Refit afterwards.
* **After changing filter elements or remounting a probe:** repeat stage 4.
* **After any abort:** read the reason in the log before clearing the latch.
