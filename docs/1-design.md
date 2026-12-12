# 1. Design principles and decisions

This page explains **why** the controller is built the way it is. Read it
before changing anything: most choices exist to keep a kitchen dry when
something fails.

---

## The problem

A Big Berkey is two stacked stainless chambers. Water poured into the upper
chamber drips through the filter elements into the lower chamber, from which
you tap clean water. Gravity filtering is slow: roughly 220 to 440 mL per
minute, depending on how many elements are fitted. Somebody has to keep the
upper chamber topped up.

This controller does that from the mains water supply. A mains tap can push
several litres per minute into a chamber that holds about 7.6 L, so the
design is mostly about **never overfilling**.

| Chamber | Volume | Diameter | 1 cm of depth |
|---|---|---|---|
| Upper | about 7.6 L | 21.6 cm | about 290 mL with 2 elements (measured; the elements take space) |
| Lower | about 8.5 L | 21.6 cm | 366 mL |

---

## Principle 1: batch fill, bounded by the lower chamber

The controller does not trickle water in. It waits until the lower chamber
is nearly empty, fills the upper chamber in one go, then waits again.

The key fact: **everything added to the upper chamber ends up in the lower
chamber.** So the volume you may add is limited by the room left in the
**lower** chamber, not by the room left in the upper one:

```
allowed mL = (lower_full − lower_now − safety_margin) × lower mL per cm
           − upper_now × upper mL per cm
```

and never more than the room left in the upper chamber
(`upper_full − upper_now − upper_margin`). Both levels come from the probes.
The sum is done in millilitres because a centimetre holds less in the upper
chamber (the elements stand in it) than in the lower; the result is shown
as centimetres of upper level ("Allowed addition").

## Principle 2: fail closed, in copper

If the ESP32 crashes, reboots, loses WiFi or runs buggy firmware, the valve
must close. This is done by wiring, not by code:

* The motorised ball valve has an OPEN wire and a CLOSE wire. It has no
  spring; it stays wherever it was last driven.
* Relay K1's **normally closed** contact feeds the CLOSE wire. A relay with
  no power is therefore already driving the valve shut.
* Opening needs **two** relays on: K1 (feeds the open side) and K2 (in series
  with the OPEN wire). K2 is off at rest, so one welded contact cannot open
  the valve while idle.
* Pull-down resistors hold both relay drivers off while the ESP32 boots.

> **The easiest way to break this design** is to swap the OPEN and CLOSE
> wires. Everything still works on the bench, and the valve now sits open
> every time the system fails. Check it with the board unpowered: the CLOSE
> terminal must connect to the 24 V side through K1.

## Principle 3: a float switch that needs no software

A float switch in the upper chamber's lid is the last line of defence. Its
normally closed contact **is the power supply for both relay coils**. When
water lifts the float, both coils lose power, K1 falls back to its normally
closed contact and the valve is driven shut. The ESP32 plays no part, and it
works with the ESP32 removed from its socket.

Two tempting alternatives are wrong:

* **Float in the valve's OPEN wire:** this only stops driving the valve. It
  freezes where it is, possibly open.
* **Float in the relay COM feed:** kills both contacts, same freeze.

The ESP32 only *reads* the float (GPIO33) so it can refuse to start a new fill
and report the trip.

## Principle 4: a second valve that stops the flow fast

The ball valve takes 10 to 15 seconds to travel. At 2 L/min that is about
500 mL after the decision to stop. A **normally closed solenoid valve** sits
directly after the ball valve and is wired in parallel with the ball valve's
OPEN wire:

* It opens with every fill and shuts within a second of every stop, while the
  ball valve closes dry behind it. Overshoot drops to a few millilitres.
* A float trip or power loss drops it too.
* It sits **after** the ball valve, so at rest the ball valve (the proven
  seal) holds mains pressure and the solenoid holds none.

Accepted trade-off: with two valves in series, the leak check only notices
when **both** pass. Once a year, lift the solenoid's wire from the board and
run a fill to test the ball valve alone.

## Principle 5: three independent stops, plus the float

Every fill ends at whichever comes first:

| Stop | Needs | Kind |
|---|---|---|
| 1. Upper level reaches its target | the upper probe | normal stop |
| 2. Flow meter counts the allowed volume | the flow sensor | normal stop |
| 3. Time limit, sized per fill | nothing | **abort** (stops 1 and 2 both failed) |
| 4. Float switch | nothing, not even the ESP32 | hardware interlock |

The time limit is `allowed litres / expected flow × 60 × 1.3 + 20 s`, capped
at 300 s. A fixed timeout long enough for a full fill would let a full fill
through on top of an already full chamber, so it would protect nothing.

## Principle 6: stale data is worse than no data

A probe that stops answering leaves its last value on screen, and that value
looks plausible. The firmware therefore tracks when each probe last answered
and treats anything older than 60 s as missing.

**Aborts latch.** These end a fill and block new ones until cleared by hand:

* permission withdrawn, or the Home Assistant API connection lost
* either probe stale
* upper level implausible (far below where the fill started)
* no flow 25 s after opening (valve or supply problem)
* flow above 4 L/min for 5 s (restrictor drifted open)
* flow while both valves are closed (a valve is passing)
* float tripped
* time limit reached

**A reboot mid fill is an abort, never a resume.**

## Principle 7: permission from Home Assistant

Filling is only allowed while a Home Assistant `input_boolean` is on,
typically driven by "someone is home". Unknown, unavailable, HA restarting
and API disconnected all count as "no". A WiFi drop therefore stops a fill.
That is intended: nobody should be filling a water tank unattended over a
broken link.

## Principle 8: the flow sensor before the valves, the restrictor last

```
mains → shutoff → flow sensor → ball valve → solenoid → restrictor (90°) → lid inlet
```

* **Flow sensor first.** A turbine sensor needs water pressure to read well.
  Before the valves it is always full and pressurised, so it reads from the
  first second of a fill, and any flow while the valves are closed means a
  valve is passing.
* **Restrictor last**, set to about 2 L/min. It limits the overshoot while the
  ball valve travels. Its 90° body turns the run down towards the lid.
* **Everything up to the restrictor in one horizontal line**, because the
  solenoid must sit in a horizontal run with its coil upright.
* **Consequence:** with the restrictor after the solenoid, there is almost no
  pressure drop across the solenoid while filling. The solenoid **must** open
  at 0 bar (direct or semi direct acting). A pilot operated solenoid will not
  stay open here.

## Principle 9: drinking water materials

Everything wetted is 304 stainless, EPDM, NBR or silicone, except the pipe
fittings, which are brass with a KIWA drinking water certification.

* Nickel plated brass is commonly sold as "stainless". A magnet will not tell
  them apart. **Scratch a hidden spot inside a thread:** brass shows yellow.
* Uncertified brass is rejected: these parts sit upstream of drinking water.

## Principle 10: one board, clean cables

Everything electrical sits on one carrier board in one printed box. Field
cables enter and land in screw terminals; there are no junctions inside the
box other than on the board. The electronics box sits **above** the water,
never below, with a drip loop in every cable.

---

## Decisions at a glance

| Decision | Chosen | Rejected, and why |
|---|---|---|
| Level sensing | Two hydrostatic RS-485 probes on one Modbus bus | A second, separate bus per probe: more parts, and the shared bus works |
| Transceiver | THVD1406 at 3.3 V, auto direction | MAX485 at 5 V: needs a divider and an extra pull-up, caused a long debugging session |
| Valve | Motorised ball valve, stainless body, 24 V, 8 Nm | A modulating valve: over engineering |
| Fast stop | NC solenoid after the ball valve | Nothing: overshoot of about 500 mL per fill |
| Supply | One 24 V rail, buck to 5 V on the board | Separate 12 V and 24 V supplies |
| Relays | On the board, MOSFET driven | A relay module: 3.3 V drive into its opto inputs is marginal |
| Fuses | Resettable PTC fuses on the board | Inline fuse holders |
| Sealing threads | Loctite 55 on every thread | Flat gaskets: the ports have no flat seat |
| Strainer | None | Dutch tap water carries no sand; flush the new run instead |
| Enclosure | Printed snap fit box, no screws | Bought IP65 box: too big, extra wiring inside |
| Firmware | ESPHome, all fill logic on the device | |

Not in this build, on purpose: a floor leak sensor (planned for a version 2,
on spare GPIOs).
