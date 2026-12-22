# FabLabs Valve Driver

![GitHub release](https://img.shields.io/github/v/release/SainsburyWellcomeCentre/fablabs-valve-driver.svg)

Compact solenoid valve driver board with TTL control.

This board accepts a 3.3–5V TTL logic input and drives solenoid valves from a 5–40V supply. It is intended for lab automation and fluid-control applications that require a simple, robust valve driver with flexible connector options.

<table>
  <tr>
    <td><img src="docs/images/assembled_M5.png" alt="M5 Connector" width="300"/></td>
    <td><img src="docs/images/assembled_pin.png" alt="Pin Header" width="300"/></td>
  </tr>
</table>

## 🌐 View Online

[![Open the live viewer](https://img.shields.io/badge/Open_the_live_viewer-0b5cad?style=for-the-badge)](https://sainsburywellcomecentre.github.io/fablabs-valve-driver/)

Explore the design in your browser, with nothing to install:

- [Mechanical](https://sainsburywellcomecentre.github.io/fablabs-valve-driver/#mechanical): interactive 3D model of the assembly
- [Electronics](https://sainsburywellcomecentre.github.io/fablabs-valve-driver/#electronics): schematic, PCB and BOM

## Electrical Specifications

- **Logic Input Voltage**: 3.3–5V TTL (0V low, 3.3–5V high)
- **Driver Output Voltage**: 5–40V (follows power supply voltage)
- **Maximum Load Current**: 1.5A
- **Logic Input Impedance**: 10kΩ
- **Response Time**: <1ms (typical MOSFET switching)
- **Connector options:** M5 circular connector or pin-header options available for logic input and power

## Pin Definitions

<table>
  <tr>
    <td><img src="docs/images/M5_connector.png" alt="M5 Connector Pinout" width="300"/></td>
    <td><img src="docs/images/pin_header.png" alt="Pin Header Pinout" width="300"/></td>
    <td><img src="docs/images/screw_terminal.png" alt="Screw Terminal Pinout" width="300"/></td>
  </tr>
</table>

## Build your own

Check out the **[latest release](https://github.com/SainsburyWellcomeCentre/fablabs-valve-driver/releases/latest)** for complete production files and instructions to build your own valve driver.

## 💻 Software Requirements

To open and edit the source design files:

- **Electronics** ([hardware/eCAD](hardware/eCAD)): [KiCad 10](https://www.kicad.org/download/) or newer
- **Mechanical** ([hardware/mCAD](hardware/mCAD)): [SolidCraft](https://solidcraft.io/)

## 🚀 Making a release

1. Update the version numbers in [.github/release-notes.md](.github/release-notes.md) and push to `main`.
2. Tag that commit and push the tag:

   ```sh
   git tag v1.1.1
   git push origin v1.1.1
   ```

GitHub Actions then exports the production files from the KiCad and SolidCraft sources and publishes the release. The release notes combine this project's [.github/release-notes.md](.github/release-notes.md), the [shared FabLabs template](https://github.com/SainsburyWellcomeCentre/fablabs-documentation/tree/master/templates) and fabrication parameters read from the KiCad board. Use a tag with a hyphen, such as `v1.1.1-rc1`, for a trial run: it is published as a pre-release and does not replace the latest release.

## 📜 License

| Files                                                  | License                            |
| ------------------------------------------------------ | ---------------------------------- |
| [hardware](hardware): electronic and mechanical design | [CERN-OHL-W-2.0](hardware/LICENSE) |
| Everything else                                        | [BSD 3-Clause](LICENSE)            |

You may use, study, modify, make and sell the hardware. If you share the design, a modified version or products made from it, the CERN license requires you to:

- **Keep the notices**: retain the copyright and license notices, and state what you changed.
- **Share the source**: make the complete source of this design, including your changes, available under the same license.

A larger product that includes this design can use other terms for its own separate parts.

> This is only a summary. The linked license files contain the full legal text.

## 📧 Contact

- **Author**: [Sainsbury Wellcome Centre FabLabs](https://www.sainsburywellcome.org/content/fablab)
- **Email**: [swc.fablabs@ucl.ac.uk](mailto:swc.fablabs@ucl.ac.uk)
- **Website**: [FabLabs](https://sainsburywellcomecentre.github.io/fablabs-documentation/#fablabs-valve-driver)
