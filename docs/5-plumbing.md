# 5. Plumbing and mounting

The water run from the mains to the Berkey, and how the probes, float and
inlet are fitted to the filter.

---

## The water run

```mermaid
flowchart LR
    M[Mains supply<br/>16×2 MLCP] --> S[Manual<br/>shutoff]
    S -->|≥100 mm| F[Flow sensor<br/>arrow with flow]
    F -->|40–60 mm| V[Motorised<br/>ball valve]
    V -->|40–60 mm| SOL[Backup solenoid<br/>coil up]
    SOL -->|40–60 mm| R[Restrictor 90°<br/>turns down]
    R -->|about 30 cm down| L[Loose hole in<br/>the Berkey lid]
```

* **Everything up to the restrictor is one straight horizontal line.** The
  solenoid must sit in a horizontal run with its coil pointing up; this order
  gives it that without bending the pipe.
* The restrictor's 90° body is the only turn. From there the pipe drops to
  the lid inlet. After each fill that short drop drains into the filter.
* The flow sensor and both valves sit at mains pressure. The flow sensor
  never drains, so it reads from the first second of a fill.

In this build the run sits on top of a kitchen cupboard beside the Berkey,
about 36 cm above the lid. Anything similar works, as long as the electronics
box ends up higher than the water.

## Spacing

Gaps are visible pipe, nut to nut. Cut length = gap + 2 × insertion depth
(push a fitting onto an offcut and mark the depth).

| Between | Gap | Why |
|---|---|---|
| Shutoff → flow sensor | 100 mm or more | A straight run in front of the turbine |
| Flow sensor → ball valve | 40 to 60 mm | Room for two spanners; keep the actuator clear of the sensor cable |
| Ball valve → solenoid | 40 to 60 mm | Actuator and coil must not fight for space |
| Solenoid → restrictor | 40 to 60 mm | Spanner room |
| Restrictor → lid | about 30 cm, vertical | |

* Leave 80 to 100 mm free above the solenoid coil to pull its plug off.
* Make one piece slightly longer than the minimum. Taking a component out
  means sliding pipe out of two fittings, and a chain of minimum length
  pieces will not give.
* Nothing that can drip may sit above the valve actuator (IP54) or the
  solenoid plug.
* The restrictor's adjustment screw must stay reachable.
* Lay the whole run out dry before cutting anything.

## Fittings

Every component thread is **G½ parallel (BSPP)**. A short piece of 16 × 2
MLCP joins every pair of components.

| Component | Its ends | Fittings |
|---|---|---|
| Manual shutoff | male, both | 1 female on the outlet (plus 1 on the inlet if the supply is MLCP) |
| Flow sensor | male, both | 2 female |
| Ball valve | female, both | 2 male |
| Solenoid | female, both | 2 male |
| Restrictor | female one side, male the other | 1 male + 1 female; check which side faces the flow arrow |

Total: **4 female + 5 male** (plus 1 female for an MLCP supply). This build
uses Sanivesk *meerlagen knel recht overgang 16 mm × ½"* from Gamma, KIWA
certified. Buy fittings with the KIWA mark on the fitting itself, or on the
manufacturer's page for that exact product.

### Sealing: Loctite 55

Use **Loctite 55 sealing cord on every thread**, no gaskets. The female ports
on these parts have no flat seat for a gasket, and the flow sensor's thread
is only about 9 mm long.

* Wind clockwise looking at the thread end, start at the second thread,
  cross hatched. Follow the pack's chart for ½" (around 10 to 15 wraps).
* A joint can be turned back up to about 45° after tightening without
  leaking. Use that to line up the flow arrows and get the solenoid coil
  upright.
* Fittings with a fixed thread: screw the fitting onto the component first,
  then insert the pipe and tighten the compression nut. Nothing twists the
  pipe.
* Cut pipe square with a pipe cutter and calibrate and deburr every end, so
  the fitting's O-ring is not cut.

### Before the solenoid goes in

There is no strainer in this design (Dutch tap water carries no sand). The
risk is debris from the installation itself. **Flush the new run into a
bucket with the ball valve open before fitting the solenoid.** Then
pressure test: everything dry at mains pressure with the valves closed, and
again with water running into a bucket.

---

## The Berkey: lid, probes, float, inlet

### The lid

Use a **replacement** lid (a 22 cm stainless pot cover fits the Big Berkey)
and drill it, so the original stays intact. Four holes:

| Hole | Size | Fitting | Sealed? |
|---|---|---|---|
| Upper probe | 17 to 18 mm | M16 stainless gland, EPDM washer both sides | Against dust; carries the probe's weight |
| Lower probe cable | 17 to 18 mm | M16 stainless gland, EPDM washer both sides | Against dust only; snug lightly, carries no weight |
| Water inlet | to suit the pipe, loose | none | **Deliberately not.** The gap vents air pushed out by the incoming water |
| Float switch | 10.5 mm | the float's own M10 thread, 1.5 mm EPDM washer both sides | By the float's O-ring |

* Drill thin stainless with a **step drill**, slow, with cutting oil and a
  wooden backing. Deburr both sides.
* Probe glands at least 40 mm apart, centre to centre.
* The inlet pipe must end **above** the maximum water line: an air gap
  between supply pipe and tank water.

### Mounting the probes

Both probes hang **vertically, tip down**, with the diaphragm (underside of
the head) **10 to 15 mm above the chamber floor**. Not lying down and not
resting on the floor: the diaphragm height is the zero point, and a tilted or
settling probe moves it.

**The vent capillary.** A thin air tube runs inside the probe cable and must
run upward to a dry end. Never route a probe cable downhill into a chamber.
And never crush it: tighten a gland until the cable will not slide by hand,
then stop, and check the reading still follows the water level.

**Upper probe:** hangs from its lid gland by its own cable. Mark the cable
where it enters the gland, so you can see at a glance whether it moved, and
leave coiled slack above the lid so the lid can be lifted off without pulling
the probe.

**Lower probe:** the upper chamber's floor covers the lower chamber, so the
lower probe's cable goes up through a **spare filter element hole** in that
floor, crosses the upper chamber and leaves through the second lid gland.

* This hole is **under water** after every fill. Unsealed, it lets
  unfiltered water bypass the filter. Seal it with an **M12 × 1.5 stainless
  gland** (on this Berkey the hole is 13.5 mm), the gland body and its O-ring
  on the **upper** side, the nut below, with an EPDM O-ring and flat washer.
* Order of assembly: probe in the lower chamber, cable up through the hole
  from below, gland fitted and tightened from above, upper chamber back on.
* Leave 30 to 40 cm of cable coiled in the lower chamber, so the upper
  chamber can be lifted off for cleaning without undoing the gland.
* Inside the upper chamber keep the cable slightly slack between the floor
  gland and the lid gland, never taut: a pull on the floor gland moves the
  lower probe's zero.

Only fill 2 or 3 element positions? Check that any **other** spare element
hole still has its blanking plug in. An open hole passes unfiltered water
straight through.

### Float switch

Screw it into the lid with a washer either side. It must trip **above** the
normal fill level and **below** the rim. If it trips during ordinary fills,
the fill target is too high (see `upper_full_cm` in
[7-esphome.md](7-esphome.md)).

### Materials in the chambers

Only 304 or 316 stainless, EPDM or silicone inside a chamber. No brass, zinc
plating or aluminium. Cheap pot lids may be 201 stainless, which can spot in
damp conditions; anything that sheds from it lands in the unfiltered chamber,
and the lid is cheap to replace.
