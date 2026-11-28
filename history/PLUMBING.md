# Plumbing — Berkey fill controller

> **Built 22 Nov 2026** as in "The run (8 Nov 2026)" below, Sanivesk
> fittings, Loctite 55. The backup solenoid in the run fails under mains
> pressure and is being replaced by a 0 bar type (see `ASSEMBLY.md`).
> The fitting shortlist further down is kept as history.

Water side only. Electrical parts are in `BOM.md`. Updated
**16 Oct 2026**: restrictor and backup solenoid arrived, run reordered
around the 90° restrictor, gasket sealing chosen for every joint,
fitting shortlist below. **Updated 28 Oct 2026: the backup solenoid
must sit in a horizontal pipe run with its coil upright** (its manual),
so the run gets a horizontal stretch after the ball valve. **Updated
31 Oct 2026: the restrictor is female on one side and male on the
other (both G½, checked), not female both sides. Fitting count is now
4 female + 5 male; Gamma shopping list below.** **Updated 31 Oct
2026 (evening): sealing switched from gaskets to Loctite 55 on every
threaded joint**, see Sealing. **Updated 8 Nov 2026: run reordered,
restrictor moves to the end; everything horizontal until the
restrictor's 90° body turns down. Spacing added.**

---

## The run (8 Nov 2026)

supply (Uponor 16 × 2 MLCP) → manual shutoff (male/male) → flow sensor
(arrow with the flow) → motorised ball valve → **backup solenoid, coil
up** → **adjustable restrictor, 90° body** (turns the run down) → about
30 cm vertical → Berkey lid inlet

**Everything up to the restrictor sits in one horizontal line.** That is
why this order was chosen: the solenoid gets its horizontal run without
any bends in the pipe, and the restrictor's own 90° body makes the only
turn.

**Pipe between every component**, 16 × 2 MLCP. No component screws
directly into the next. All component threads are **G½ (parallel,
BSPP)**:

| Component | Ends | Fittings needed |
|---|---|---|
| Manual shutoff | male, both sides | 1 female (outlet). Inlet: 1 more if the supply side is MLCP too |
| Flow sensor YF-B1-S | male, both sides, flat face | 2 female |
| Ball valve, stainless body | female, both sides | 2 male |
| Backup solenoid | female, both sides | 2 male |
| Restrictor, 90° | **female one side, male the other** (31 Oct) | 1 male + 1 female. Check which side faces the flow arrow: that decides which fitting goes where |

**Total: 4 female + 5 male**, plus one female if the shutoff inlet is
also MLCP. Unchanged by the reorder. Sealing is Loctite 55 on the
thread, so parallel or tapered male threads no longer matter.

### Spacing (8 Nov)

Gaps are visible pipe, nut to nut. Cut length = gap + 2 × insertion
depth (push a fitting onto an offcut and mark the depth before cutting).

| Between | Gap | Why |
|---|---|---|
| Shutoff → flow sensor | 100 mm or more | Straight run in front of the turbine |
| Flow sensor → ball valve | 40 to 60 mm | Two spanners; actuator sits off axis, keep it clear of the sensor cable |
| Ball valve → solenoid | 40 to 60 mm | Actuator and coil must not fight for the same space |
| Solenoid → restrictor | 40 to 60 mm | Spanner room |
| Restrictor → lid | about 30 cm vertical | |

* **80 to 100 mm free above the solenoid coil** for the DIN plug and to
  pull it off.
* **Don't make every piece minimum length.** Taking one component out
  means loosening two nuts and sliding the pipe out of the fitting
  bodies, about 20 mm of axial give. A dead straight chain of short
  pieces will not give; one slightly longer piece helps.
* **Nothing that can drip above the ball valve actuator or the DIN
  plug.** The actuator is IP54, not waterproof.
* **Restrictor adjustment screw stays reachable** above the lid.
* Lay the whole run out dry on the closet top before cutting.

### Backup solenoid: horizontal run, coil up (28 Oct)

From the solenoid's manual (Acarps, section 2.1): "the valve must be
installed in horizontal pipe runs. Solenoid valve coil keep in a
vertical position." It is direct acting: the plunger seals partly by
its own weight, and fitted any other way it can stick or not close
fully.

* Since 8 Nov it sits in the horizontal line itself, no pipe bends
  needed. **Coil pointing straight up**, arrow with the flow.
* The manual also says: not where splashing water or leakage can
  reach it. Keep the coil and DIN plug clear of anything that can drip.
* **Bench test it the same way**, coil up, or a sluggish close on the
  bench says nothing.
* If a bend is ever needed: 16 × 2 MLCP bends by hand with the outer
  spring, radius at least about 80 mm (5 × D), at least about 30 mm
  straight before each fitting.

### Restrictor at the end (8 Nov, replaces 16 Oct "before the flow sensor")

* Flow sensor, ball valve and solenoid all sit at line pressure, so the
  sensor stays full and the turbine gets the pressure it needs.
* The sensor now has a straight run from the shutoff instead of sitting
  right after the 90° elbow, which is better for the K factor.
* The 30 cm drop after the restrictor drains into the Berkey after each
  fill, so no standing water there.
* **Side effect:** after the valves close, the few mL between the
  solenoid and the restrictor drip through. The flow sensor is upstream
  of the valves so it should not count it, but **give the leak check a
  short grace period after close** (a second or two) and confirm in the
  wet tests.
* Calibrate the K factor with everything in its final position, at the
  restrictor setting you will actually run.

### No strainer (decided 28 Oct)

The solenoid's manual recommends an 80 to 100 mesh filter in front of
the valve against a jammed plunger. **Not fitted:** Dutch drinking
water carries no sand. The remaining risk is debris from the
installation itself (pipe shavings, gasket bits), so **flush the run
into a bucket, with the motorised valve open, before the solenoid goes
in.**

---

## Sealing: Loctite 55 on the thread (decided 31 Oct)

**Replaces the 16 Oct gasket plan.** Gasket sealing needs a proper
seat or face and matching thread lengths, and these parts do not have
them (measured 31 Oct):

* Female ports: about 15 mm of thread, about 19 mm bore. Fitting a
  Sanivesk male, it **jams on the end of the female thread** before its
  end face reaches the bottom step, so a gasket at the bottom is never
  squeezed.
* The **solenoid ports have no flat step** inside at all.
* The **flow sensor** has only about 9 mm of thread against about
  16 mm depth in the Sanivesk female.

So: **Loctite 55 on every male into female joint**, no gaskets
anywhere. Do not combine with a gasket.

* Wind clockwise looking at the thread end, start at the second
  thread, cross hatched; wraps per the pack chart for ½" (around 10 to
  15).
* Can be turned back up to about 45° after tightening without leaking:
  use that to line up flow arrows and the solenoid coil (upright).
* Drinking water approvals (DVGW, WRAS); check the pack for KIWA.
* On disassembly: strip the old cord, rewind.
* A compression fitting with a **fixed** thread is fine: screw the
  body onto the device first, then insert the pipe and tighten the
  compression nut. Nothing twists the pipe.

---

## Rule for buying fittings

**KIWA on the fitting itself, or on the manufacturer's page for that
exact product.** Not on a brochure for a related range. Webshop specs
proved inconsistent on 16 Oct.

---

## Fitting shortlist (16 Oct)

### First choice since 20 Oct: Sanivesk meerlagen knel (Gamma)

**Promoted 20 Oct:** klima.pt quoted 2 to 6 weeks for the RTM parts.
RTM via klima.pt drops to fallback.

#### Gamma shopping list (31 Oct)

Singles and 3 packs are separate products on gamma.nl, so the earlier
"3 stuks vs Aantal stuks: 1" question is settled. 3 packs are cheaper
per piece.

| Buy | Gamma nr | Gives |
|---|---|---|
| 1× Sanivesk Meerlagen Knel Recht Overgang 16mm × 1/2"M **3 stuks** | 205114 | 3 M |
| 2× Sanivesk Meerlagen Knel Recht Overgang 16mm × 1/2"M (single) | 205113 | 2 M |
| 1× Sanivesk Meerlagen Knel Recht Overgang 16mm × 1/2"F **3 stuks** | 205118 | 3 F |
| 2× Sanivesk Meerlagen Knel Recht Overgang 16mm × 1/2"F (single) | 205115 | 2 F (second one for the shutoff inlet) |
| 1× Sanivesk Buigveer Meerlagen **Buiten** 16mm | 205232 | bending spring, found in store 31 Oct (inner spring 205222 has poor reviews) |
| Loctite 55 thread sealing cord | any | all threaded joints |

**Returned or not used:** all gaskets bought in store (Sanivesk HD
18 × 12 fibre, 23 × 30 rings); the Hornbach KÖRO 18 × 11 fibre and
21 × 30 × 3 rubber rings looked at are not needed either. Gaskets were
dropped for Loctite 55 (see Sealing).

**Pipe work:** bend before fitting the compression fittings on both
ends, so the outer spring can come off. Cut square with a pipe cutter
and calibrate/deburr every end (16 mm kalibreerder) so the fitting's
O‑ring is not cut.

Prices seen 31 Oct: single M €6.49, single F €6.69, spring €17.99.
Pack prices (€18.49 M, €16.99 F) are from 16 Oct; check the shelf.
Alternative: 2 packs of each and keep the spares, about €9 more.

**In store checklist:**

1. KIWA stamp on the fitting body
2. Fits **16 × 2.0** pipe: bring an offcut and test it

#### Original note

**Second choice if RTM pricing or availability is bad (decided 16 Oct).
Preferred over Henco because it is easy to get locally.** With the gasket
plan: Sanivesk **female** (16 × 1/2"F, Gamma 205118) on every joint, with
the Uni-C nipples 1013894 in the female ports, same as with RTM. Check in
store that the female version has a flat bottom for a gasket.

Full range checked on sanivesk.com (16 Oct): for 16x2 × 1/2" there is a
**Schroefbus (knel × binnendraad)**, a Puntstuk (knel × buitendraad), a
Knie (knel × binnendraad), Sok and Knie (knel × knel), and their own
Meerlagen Sleutel 16 to 20 mm. **No wartel version.** Sanivesk route:
**10× Schroefbus 16x2 × 1/2"** + 6× Uni-C nipple 1013894 (5 + spare,
updated 31 Oct) + EPDM gaskets. The fixed female body is fine on a
compression fitting: screw it on with its gasket first, then insert the
pipe and tighten the nut.

**KIWA verified 16 Oct** on the manufacturer's own page (sanivesk.com,
Meerlagen Puntstuk knel x buitendraad 16x2 x 1/2"M): keurmerk KIWA,
toepassing CV and drinkwater, brass, nickel plated. No certificate
number given; a KIWA mark on the fitting body is the final check.
Thread type (parallel or tapered) not stated. Third choice: **Henco S
series (knel)**; check KIWA and swivel nut variants per product.

### Preferred since 16 Oct evening: all Uponor, from klima.pt

Bb prefers RTM for ease of work. Uponor RTM fixed threads are always
tapered (R/Rp); only the **swivel nut** is parallel G with a flat
gasket. So every joint becomes a swivel nut, with a parallel nipple in
each female port.

| Part | Uponor nr | Qty | Price at klima.pt (excl. VAT) | Where |
|---|---|---|---|---|
| RTM swivel nut 16 × ½"SN | 1057375 | 10 (9 + shutoff inlet or spare) | €8.96 | every joint |
| Uni-C male union ½"MT × ½"MT, **G½ cylindrical both ends**, hex shoulders take the gasket | 1013894 | 6 (5 + spare, updated 31 Oct) | €2.15 | restrictor female side, ball valve, solenoid ports |
| Flat gasket ½" EPDM, drinking water | local or klima.pt | 20 | | 5 at the nipples, 9 replacing the fibre washers, spares |

1013894 on Uponor NL's own page: G½ cylindrical both ends, filed under
hot and cold water supply, with KOMO certificates K11673-15 (MLC
fittings), K12747-21 (MLC system) and K87886-08 (Uni Pipe PLUS system)
plus the drinking water (TW) leak test and flushing reports. Accepted as
drinking water suitable (16 Oct). klima.pt does not quote (reply 20 Oct): order through the webshop, shipping is calculated at checkout.

### Fallbacks, in order

| Option | Detail |
|---|---|
| **Uponor RTM swivel nut 16 × ½"SN, 1057375** | KIWA, flat gasket included, confirmed the correct part (Van Walraven 683938, about **€25** each, too expensive). **klima.pt** lists it at **€8.96 excl. VAT**, about €11 incl. 23 % PT VAT. Stock "under confirmation", 1 to 15 working days, shipping to NL by quote. Registered company (CLIMARENEW Lda, Vila do Conde). Several good experiences on Tweakers GoT ("Airco bestellen in het buitenland", May to Aug 2024): quote by mail to geral@klima.pt, same day reply, Adyen payment link, delivered to NL in about 2 weeks. Those were pallet orders (about €290 shipping); a small parcel should be far less, but get the quote first. Pay by credit card |
| **15 mm copper between components** | Bonfix messing schroefkoppeling **vertind** knel 15 mm × 1/2" binnendraad (997345, about €4.69, KIWA and GASTEC QA). Prefer a **wartel** version for the gasket seal. One transition at the supply: Uponor RTM 16‑15CU (1048603) |
| **KIWA stainless flex hoses**, G½ female swivel both ends | Onto male ends or nipples. Cuts the MLCP fittings to one or two |

### Rejected

| Part | Why |
|---|---|
| Bonfix **alu-knel** (1204969 male, 1205810 female, about €3.56 to €4.25) | Webshop: "geen keurmerk voor drinkwater". Bonfix's own page claims no drinking water approval and warns about dezincification from standing water, which batch fill does. Their KIWA certificate (K97762/01) covers **Alu-pers**, the press system, not alu-knel |
| Bonfix Alu-pers | KIWA, but tapered threads only and needs a press tool. Body CW617N, up to 2.2 % lead |
| Generic unbranded MLCP knel | No certification |
| Uponor RTM male adapter 16‑R½"MT | Tapered R into parallel G, thread seal only. Superseded by the gasket decision |
| Strainer in front of the solenoid (28 Oct) | Recommended by its manual; not needed with Dutch drinking water. Flush the new run instead |

---

## Restrictor

**Arrived 16 Oct.** 90° needle valve body, **female G½ on one side,
male G½ on the other** (corrected 31 Oct; earlier noted as female both
ends). Since 8 Nov the last component before the lid.

> **The restrictor is not a nice-to-have.** At the current unrestricted
> estimate of **~7.5 L/min**, about **1.9 litres** arrives after the stop
> decision, roughly 5 cm of depth. At 2 L/min it is about 500 mL.
>
> **That 7.5 L/min is an estimate, not a measurement.** Record the real
> unrestricted rate in the K-factor session.
>
> **Set it to 2 L/min** by watching litres per minute in Home Assistant,
> in the same session that calibrates the flow sensor K-factor against a
> kitchen scale. Record the handle position. **Keep the adjustment screw
> reachable once mounted.** Do not run a fill unrestricted even once.
>
> Calibrate the K-factor at the rate you will actually run, not at full
> bore. Start value 990 pulses/L. 2 L/min is the bottom edge of the
> sensor's ±3 % band; if the runs scatter, 2.5 L/min is inside it for
> about 125 mL more overshoot.

On arrival, still to do: **scratch test** inside a port (plated brass
shows yellow), check the **flow arrow**, confirm G not NPT.

## Backup solenoid

**22 Nov: fails under mains pressure, being replaced.** Any replacement
must open at 0 bar (direct or semi-direct), because the restrictor
after it leaves almost no pressure drop across it while filling.

**Arrived 16 Oct.** Female G½ both ends. Electrical spec, wiring and
the full arrival checklist are in `BOM.md`, "Backup solenoid". Water
side: **horizontal run, coil up** (see "The run"), **scratch test**
inside a port, **flow arrow** with the flow (a diaphragm valve fitted
backwards can leak through when closed). Its manual: 2W type, water
0 to 1 MPa differential, 5 to 80 °C medium.
