# Berkey Fill Controller

Automatic refilling of a [Big Berkey](https://www.berkeyfilters.com/) gravity
water filter from the mains water supply, with an ESP32 running
[ESPHome](https://esphome.io/) and Home Assistant.

A Big Berkey is two stacked stainless chambers. You pour water into the upper
chamber, it drips slowly through the filter elements, and clean water
collects in the lower chamber, which has a tap. This controller watches the
level in both chambers and refills the upper chamber from the mains whenever
the lower one runs low.

---

## How it works

* **Two level probes** (hydrostatic, RS-485 Modbus) measure the depth in
  each chamber.
* When the lower chamber is nearly empty, a **motorised ball valve** and a
  **backup solenoid valve** open and fill the upper chamber in one batch.
* The amount added is limited by the room left in the **lower** chamber,
  because everything added on top ends up there.
* Every fill stops at whichever comes first: the upper level reaching its
  target, the **flow sensor** counting the allowed volume, or a time limit.
* Filling is only allowed while Home Assistant says someone is home.

## How it fails safe

* **Fail closed in copper.** The relay's resting contact drives the valve
  shut. A crash, reboot, WiFi loss or power cut closes the water, with no
  software involved.
* **Float switch interlock.** A float in the lid supplies power to both relay
  coils. If water lifts it, the relays drop and the valves close, even with
  the ESP32 removed.
* **Two valves in series.** The solenoid shuts within a second of every stop
  while the slow ball valve closes behind it.
* **Stale data counts as no data.** A probe that stops answering ends the
  fill. Aborts latch until cleared by hand.

Details and reasoning: [docs/1-design.md](docs/1-design.md).

```mermaid
flowchart LR
    M[Mains] --> S[Shutoff] --> F[Flow sensor] --> V[Ball valve] --> SOL[Solenoid] --> R[Restrictor<br/>2 L/min] --> B[(Upper<br/>chamber)]
    B -. drips through filters .-> L[(Lower<br/>chamber)]
    C{{ESP32 board}} -. RS-485 .- B
    C -. RS-485 .- L
    F -. pulses .-> C
    C -- 24 V --> V
    C -- 24 V --> SOL
```

---

## Documentation

Read in this order to build one:

| | Document | Contents |
|---|---|---|
| 1 | [Design principles](docs/1-design.md) | Why it is built this way. Read before changing anything |
| 2 | [Hardware](docs/2-hardware.md) | Every part: probes, flow sensor, valves, float, power, fittings, mounting parts |
| 3 | [Carrier board](docs/3-carrier-board.md) | Circuit, connectors, parts list with LCSC numbers, assembly and tests |
| 4 | [Field wiring](docs/4-wiring.md) | Every cable, wire by wire |
| 5 | [Plumbing and mounting](docs/5-plumbing.md) | The water run, fittings, sealing, lid, probes and float |
| 6 | [Enclosure](docs/6-enclosure.md) | The printed box and how to build it |
| 7 | [ESPHome and Home Assistant](docs/7-esphome.md) | Every setting, every entity, the HA helper |
| 8 | [Commissioning](docs/8-commissioning.md) | Tests, calibration and level measurement, in order |
| 9 | [Troubleshooting](docs/9-troubleshooting.md) | Symptoms, causes and fixes |

## Repository

| Path | Contents |
|---|---|
| `waterfilter.yaml` | The ESPHome configuration |
| `docs/` | The documentation above |
| `hardware/pcb/` | Carrier board fabrication files |
| `hardware/enclosure/` | OpenSCAD source of the enclosure and a collision check |
| `history/` | Working notes from the build. Not for building from |

## In short: what you need

ESP32 DevKit (WROOM-32), the carrier board, a 24 V DC 8 A power supply, two
QDY30A-B level probes, a YF-B1-S flow sensor, a 24 V motorised ball valve, a
24 V DC normally closed solenoid that opens at 0 bar, a stainless float
switch, a manual shutoff, an adjustable 90° flow restrictor, 16 mm multilayer
pipe with KIWA certified fittings, a replacement lid for the Berkey, stainless
cable glands, and a printed enclosure. Full list in
[docs/2-hardware.md](docs/2-hardware.md).

---

## Safety

Water and electronics are a bad combination, and this project puts one next
to the other. The electronics box sits **above** the water, never below it,
and every cable entering it has a drip loop.

Nothing here runs at a voltage that can hurt you. Everything here runs at a
voltage that can flood a kitchen. Do not enable automatic filling until every
test in [docs/8-commissioning.md](docs/8-commissioning.md) passes.

## Disclaimer

Documentation of a personal project, shared because it may be useful. No
warranty of any kind. If you build something from this, you are responsible
for what it does, including what it does to your floor.

## License

See [LICENSE](LICENSE).
