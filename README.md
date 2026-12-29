click here to view model online https://3dviewer.net/#model=https://raw.githubusercontent.com/alphaslider/Roland-p6-case-3d-model/main/roland_p6_case.stl

# Roland P-6 Creative Sampler — 2-Piece 3D Case

Parametric **OpenSCAD** design for a 2-piece studio tray and slip-over travel lid built around the official **Roland P-6** dimensions (**188 × 106 × 37 mm**).

## Contents
- `roland_p6_case.scad` — Parametric source file (tray + slip-over lid with `P-6` lettering)
- `roland_p6_case.stl` — Exported mesh for inspection and slicing

## Dimensions & Fit
| Part / Spec | Measurement | Notes |
| :--- | :--- | :--- |
| P-6 nominal footprint | `188.0 × 106.0 × 37.0 mm` | Official specs (includes knobs & feet) |
| Tray inner pocket | `189.2 × 107.2 mm` | `0.6 mm` clearance per side |
| Tray outer footprint | `194.0 × 112.0 × 28.9 mm` | `2.4 mm` walls & base |
| I/O cutouts | `11.0 mm` sill | Clears rear `USB-C`/`MIDI`/`POWER` & front `SYNC`/`MIX` |
| Lid inner cavity | `194.7 × 112.7 mm` | `0.35 mm` slip fit over tray walls |
| Lid outer footprint | `198.7 × 116.7 × 30.2 mm` | `38.5 mm` internal height (`1.5 mm` knob gap) |

## Setup & Export (ChromeOS Crostini)
1. Open the terminal in `~/editor-v28/pro`.
2. Install OpenSCAD if it is not already installed:
   ```bash
   sudo apt update && sudo apt install -y openscad
