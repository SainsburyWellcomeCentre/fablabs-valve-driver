# Release Notes

**Valve Driver PCB Version:** 1.1  
**Mechanical Assembly Version:** 1.0

[Open the design in the live viewer](https://sainsburywellcomecentre.github.io/fablabs-valve-driver/)

## 🛠️ Assembly Instructions

### BOM list

| Part Number                    | Description       | Quantity |
| ------------------------------ | ----------------- | -------- |
| Valve Driver PCBA              | PCB with Assembly | 1        |
| top cover for M5/pin header    | 3D printed part   | 1        |
| bottom cover for M5/pin header | 3D printed part   | 1        |

### Get the PCBA and 3D Prints

- **PCB Fabrication**: Download the Gerber and drill files from `PCB.zip/Fabrication/` and order from [JLCPCB](https://jlcpcb.com/) or your preferred manufacturer.
- **PCBA Assembly**: Use the pick-and-place file (`PCB.zip/Assembly/pick_and_place.csv`) and BOM (`PCB.zip/Assembly/BOM.csv`) for JLCPCB's assembly service. To assemble by hand, use `PCB.zip/Assembly/top view.png` and find each designator in the [live viewer](https://sainsburywellcomecentre.github.io/fablabs-valve-driver/#electronics).
- **3D Prints**: Print the top and bottom covers from `3DP.zip` using any FDM 3D printer (PLA/PETG recommended) or commercial 3D printing service.

For detailed ordering instructions, see the [FabLabs JLCPCB Tutorial](https://github.com/SainsburyWellcomeCentre/fablabs-documentation/blob/master/note/jlcpcb_ordering.md).

### PCB Fabrication parameters

| Parameter                  | Value       |
| -------------------------- | ----------- |
| Layer Count                | 2           |
| Dimensions                 | 22mm × 20mm |
| Delivery Format            | Single      |
| PCB Thickness              | 1.6 mm      |
| Material Type              | FR4 TG135   |
| Surface Finish             | ENIG        |
| Gold Thickness             | 2U"         |
| Outer Copper Weight        | 1oz         |
| Specify Stackup            | NO          |
| Impedance Control          | NO          |
| Via Covering               | Tented      |
| Min via hole size/diameter | 0.3mm       |
| Board Outline Tolerance    | ±0.2mm      |
| Mark on PCB                | Remove Mark |

### Assembly & Installation

Put the PCBA into the 3D-printed enclosure. The covers have two variants: one for M5 circular connectors and one for pin headers. Select the cover that matches your connector.

## 📁 Attachments

```text
├── 3DP.zip                         # 3D-printable enclosure files
│   ├── top cover.stl
│   ├── bottom cover.stl
│   ├── top cover-pin header.stl
│   └── bottom cover-pin header.stl
├── PCB.zip                         # PCB production files
│   ├── Fabrication/                # Gerber and drill files (ready for ordering)
│   ├── Assembly/
│   │   ├── pick_and_place.csv      # Pick & place locations
│   │   ├── BOM.csv                 # Bill of Materials
│   │   └── top view.png            # Assembled board
│   └── Drawing/
│       ├── valve driver.dxf        # Mechanical drawing (2D)
│       └── valve driver.step       # 3D model
├── Schematic.pdf                   # PCB schematic
└── Source code (zip)               # KiCad and SolidCraft source files
```

## 📜 License

The hardware design is licensed under [CERN-OHL-W-2.0](https://github.com/SainsburyWellcomeCentre/fablabs-valve-driver/blob/main/hardware/LICENSE).
