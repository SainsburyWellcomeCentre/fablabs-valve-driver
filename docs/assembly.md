# Assembly

The enclosure comes in two versions. Choose the one that matches your connectors:

| M5 circular connectors | Pin headers |
| --- | --- |
| ![Valve driver with M5 connectors](images/assembled_M5.png) | ![Valve driver with pin headers](images/assembled_pin.png) |

## Parts

Get the files from the [latest release](https://github.com/SainsburyWellcomeCentre/fablabs-valve-driver/releases/latest).

| Part              | Quantity | M5 connector       | Pin header                    |
| ----------------- | -------- | ------------------ | ----------------------------- |
| Valve driver PCBA | 1        | `Fabrication.zip`  | `Fabrication.zip`             |
| Top cover         | 1        | `top cover.stl`    | `top cover-pin header.stl`    |
| Bottom cover      | 1        | `bottom cover.stl` | `bottom cover-pin header.stl` |

GitHub shows the spaces in these file names as dots.

To order the PCBA, also download `valve_driver_BOM.csv` and `valve_driver_pick_and_place.csv`, and follow the [JLCPCB ordering guide](https://github.com/SainsburyWellcomeCentre/fablabs-documentation/blob/master/note/jlcpcb_ordering.md). Print the covers in PLA or PETG.

## Steps

1. Check that both covers are for the same version, and that it matches the connectors on your board.
2. Put the PCBA into the enclosure.
3. Wire it up as shown in the [pin definitions](../README.md#pin-definitions).
