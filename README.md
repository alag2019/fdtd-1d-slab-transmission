# 1D FDTD transmission of dielectric slabs

Obtain the transmission spectrum of a row of dielectric slabs from a single time-domain run.

![Output of the example](example.png)

## Background

The finite-difference time-domain method steps Maxwell's equations on a staggered grid. A short pulse contains many frequencies, so dividing the Fourier transforms of the transmitted and reference pulses gives the whole spectrum at once. This small code is also useful for learning FDTD.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

The example compares the FDTD spectrum of an n = 3.5 slab with the exact Airy formula.

## Files

| File | Content |
|---|---|
| `example.png` | figure made by the example |
| `fdtd_transmission.m` | 1D FDTD transmission spectrum of dielectric slabs in vacuum. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
[f,T,x,epsr] = fdtd_transmission(slabs,p)
  FDTD_TRANSMISSION  1D FDTD transmission spectrum of dielectric slabs in vacuum.
     slabs  [x_start, x_end, index] one row per slab (any length unit)
     p.length domain (default 5), p.dx cell (0.005), p.steps time steps (10*N)
     p.source, p.detector positions (0.75 and length-1)
     f = 1/lambda in the same length unit, T = power transmission
     Two runs are made (empty and with slabs); T is the ratio of their spectra.
```

## Checks

Airy formula within 0.03; an empty domain transmits exactly 1; no gain appears in a two-slab filter.

## Limits

Normal incidence, lossless and dispersion-free slabs. Use at least 20 grid cells per wavelength inside the material.

## Origin

- Author: G. Alagappan
- Original codes: 2015-03-04
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2015-03-04; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- G. Alagappan and C. E. Png, "Broadband Slow Light in One-Dimensional Logically Combined Photonic Crystals", Nanoscale 7, 1333 (2015). https://doi.org/10.1039/c4nr05810k

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
