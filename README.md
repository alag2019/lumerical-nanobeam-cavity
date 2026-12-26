# Lumerical FDTD: nanobeam cavity

Build a photonic-crystal nanobeam cavity with tapered holes and scan its length for the highest Q and Purcell factor.

![Output of the example](example.png)

## Background

A row of holes in a thin beam reflects light. Shrinking the holes gradually towards the middle traps a mode with little leakage, which is useful for coupling to single emitters.

## Requirements

- Ansys Lumerical FDTD for the simulation (used in 2017; exact release not recorded). MATLAB for geometry and result tables.
- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

`run_example` in MATLAB draws the holes and writes `holes.csv`. In Lumerical FDTD run `run_cavity_sweep.lsf`, then `collect_results('.')` in MATLAB.

## Files

| File | Content |
|---|---|
| `collect_results.m` | Table of cavity length, best Q, its wavelength and peak Purcell factor. |
| `example.png` | figure made by the example |
| `holes.csv` | table made by the example |
| `nanobeam_holes.m` | Hole positions and radii of a tapered nanobeam cavity. |
| `run_cavity_sweep.lsf` | Lumerical FDTD: Q and Purcell factor of a SiN nanobeam cavity versus cavity length. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |
| `original/` | original scripts, kept unchanged for reference |

## Functions: inputs and outputs

```text
t = collect_results(folder)
  COLLECT_RESULTS  Table of cavity length, best Q, its wavelength and peak Purcell factor.

h = nanobeam_holes(p)
  NANOBEAM_HOLES  Hole positions and radii of a tapered nanobeam cavity.
     p.a period and p.r radius of the mirror, p.a0 and p.r0 at the cavity centre,
     p.L clear length between the two inner holes' edges, p.nT taper holes, p.nM mirrors
     h.x (ascending, symmetric), h.r
     Radii rise linearly from r0 over nT holes, periods from a0 to a.
```

## Checks

Symmetry, periods and radii of the holes; result collector with synthetic files. The Lumerical script could not be run here (no licence); the original is in `original`. No simulated Q values are included.

## Limits

The symmetry settings select one family of modes (Ey, centred field maximum). High Q needs a longer simulation time.

## Origin

- Author: G. Alagappan
- Original codes: 2017-10-13
- Cleaned, documented and tested as far as stated above in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2017-10-13; rewritten or packaged in December 2026.

## Please cite

If you use this code in your work, please cite:

- G. Alagappan, L. A. Krivitsky, and C. E. Png, "Purcell Enhancement of Light Emission in Nanodiamond Using a Trenched Nanobeam Cavity", J. Opt. 22, 025401 (2020). https://doi.org/10.1088/2040-8986/ab66cd

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.

The scripts were written for Ansys Lumerical, which needs its own commercial licence.
