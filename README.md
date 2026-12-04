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

The enclosure was designed in Onshape and can be viewed or edited to your liking using the linked CAD files.

## Software

The interface is being developed in **Python with Qt/QML**, with a desktop emulator for testing before deployment to the Raspberry Pi. The intended experience includes music, lyric display, light effects, a dashboard and productivity features.

See [Program Files/README.md](Program%20Files/README.md) for the current software files and setup information.

## Project progress

| Phase | Status |
| --- | --- |
| Requirements and initial hardware concept | Complete |
| Enclosure CAD | Designed; physical fit to be tested |
| PCB layout | Designed; revisions under review |
| PCB fabrication and assembly | Pending verification / manufacturer confirmation |
| Software development | In progress |
| Hardware integration and testing | Not yet completed |
| Fabricate submission | In preparation |

## Open-source project

This project file is intended to be open-source and built as a Hack Club Fabricate project and are shared so others can learn from the design, follow its development, and build it themselves. See [LICENSE](LICENSE) for the repository's license terms.
