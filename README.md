# FLOW — A Smarter Desktop Companion

FLOW is an open-source desktop companion built around a **Raspberry Pi 3 B+**, a **5-inch capacitive touchscreen**, a custom PCB and a 3D-printed enclosure. It combines music, synchronized lyrics, environmental monitoring and everyday desk tools in one customizable device.

Designed for **Hack Club Fabricate**, FLOW is a work in progress: the enclosure and PCB have been designed, while manufacturing, assembly, software integration and physical testing are still in progress.

![FLOW enclosure design](image.png)

## What FLOW aims to do

| Area | Planned features |
| --- | --- |
| **Music** | Spotify integration, synchronized lyrics, album art, playback controls and Bluetooth speaker support |
| **Environment** | Temperature, humidity, ambient light and VOC-based air-quality monitoring |
| **Desk tools** | Clock, alarms, timers, stopwatch and customizable home dashboard |
| **Hardware** | 5-inch capacitive touchscreen, integrated speaker, custom Pi HAT and automatic brightness adjustment |

Features listed here are **planned or under development**, not a claim that they have all been hardware-tested.

## Explore the project

| Folder / file | What's inside |
| --- | --- |
| [PCB](PCB/README.md) | **Latest and archived PCB revisions**, EasyEDA source, Gerbers, BOM and assembly notes |
| [CAD Assembly Files](CAD%20Assembly%20Files) | STEP assembly, printable STL and public Onshape model |
| [Program Files](Program%20Files/README.md) | Python/Qt interface, backend, assets and setup guidance |
| [JOURNAL.md](JOURNAL.md) | Design decisions, iterations and progress notes |
| [BOM](BOM) | General project bill-of-materials notes (the **PCB assembly BOM** lives in the PCB folder) |

**Onshape CAD:** [View the FLOW enclosure design](https://cad.onshape.com/documents/a19923de93e3a9ce58d0ade5/w/db23f46e2ba1acf90eaa3629/e/1d0bf7d095fbe5013d2740b2)

## Hardware design

The custom **two-layer Raspberry Pi HAT** is intended to keep the sensors and speaker connection on one compact board instead of relying on loose wiring.

The PCB includes an **SHT40 temperature/humidity sensor**, **VEML7700 ambient-light sensor**, **SGP40 air-quality sensor**, and **MAX98357A I²S amplifier**. A bottom-mounted 40-pin female connector connects the HAT to the Raspberry Pi.

The [PCB folder](PCB/README.md) has the PCB design files and remaining pre-manufacturing checks. **Do not treat the current files as fully validated production designs.**

<img width="1106" height="936" alt="image" src="https://github.com/user-attachments/assets/e9b22636-1c78-4117-847e-b7aaa70afc78" />
<img width="1653" height="1016" alt="image" src="https://github.com/user-attachments/assets/2ef43060-33db-4948-bd5a-b4b320984c47" />

The enclosure was designed in Onshape and can be viewed or edited to your liking using the linked CAD files.

## Software

The interface is being developed in **Python with Qt/QML**, with a desktop emulator for testing before deployment to the Raspberry Pi. The intended experience includes music, lyric display, light effects, a dashboard and productivity features.

See [Program Files/README.md](Program%20Files/README.md) for the current software files and setup information.

## Project progress

| Phase | Status |
| --- | --- |
| Requirements and initial hardware concept | Complete |
| Enclosure CAD | Complete |
| PCB layout | Complete |
| PCB fabrication and assembly | Pending verification / manufacturer confirmation |
| Software development | In progress |
| Hardware integration and testing | Not yet completed |
| Fabricate submission | In preparation |

## Open-source project

This project file is intended to be open-source and built as a Hack Club Fabricate project and are shared so others can learn from the design, follow its development, and build it themselves. See [LICENSE](LICENSE) for the repository's license terms.


## Bill of Materials

All costs are in AUD. The custom PCB cost includes fabrication, components, and assembly by PCBWay.

| Item | Link | Cost (AUD) | Model/Make | Purpose | Quantity |
|---|---|---:|---|---|---:|
| Raspberry Pi 3 B+ 1GB | [DigiKey](https://www.digikey.com.au/en/products/detail/raspberry-pi/SC0073/8571724) | $64.99 | SC0073 | Control and OS | 1 |
| 5" 800×480 Touchscreen | [Core Electronics](https://core-electronics.com.au/5inch-capacitive-ips-touch-display-for-raspberry-pi-800480-dsi-interface-low-power.html) | $69.95 | WS-21973 | Display | 1 |
| 32GB Micro SD Card | [Amazon](https://www.amazon.com.au/dp/B0H8DB9QJK) | $16.99 | MAXBY | Storage | 1 |
| 8Ω 2W Miniature Speaker | [DigiKey](https://www.digikey.com.au/en/products/detail/same-sky-formerly-cui-devices/CMS-28528N-L152/6137734) | $7.44 | C3310931 | Sound | 1 |
| JST Connectors for Speaker | [Amazon](https://www.amazon.com.au/dp/B0CP1Y2R6T) | $9.99 | RUITEXUN | Sound | 1 |
| DSI Ribbon Cable | [Amazon](https://www.amazon.com.au/dp/B0FH6ZCB12) | $14.12 | Uxcell | Display | 1 |
| M2.5 Screws and Standoffs | [Amazon](https://www.amazon.com.au/dp/B0FWKV2F2B) | $13.87 | Cryfokt | Fastener | 1 |
| Double Sided Tape | [Amazon](https://www.amazon.com.au/dp/B077M3P7KX) | $3.40 | Sellotape | Fastener | 1 |
| Custom Assembled PCB | [PCBWay](https://www.pcbway.com/) | $51.46 | FLOW r1.2 | PCB | 1 |
| 3D-printed FLOW Enclosure | [CAD files](CAD%20Assembly%20Files) | N/A | Onshape STL | Structure | 1 |
| Shipping (all suppliers) | — | $19.85 | — | Shipping | 1 |
| Rubber Padding (Optional) | [Amazon](https://www.amazon.com.au/dp/B00V7UD8ZQ) | $6.65 | Scotch | Structure | 1 |
| **Required subtotal** | | **$272.06** | | | |
| **Optional extras** | | **$6.65** | | | |
| **Total including options** | | **$278.71** | | | |
