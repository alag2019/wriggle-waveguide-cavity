# Wriggle waveguide cavity

Design a strip waveguide whose two side walls have different periods, estimate its cavity resonance, and export it to Lumerical.

![Output of the example](example.png)

## Background

When the upper wall of a waveguide has the period A and the lower wall the slightly longer period A R/(R-1), the corrugation of the width beats along the guide. With opposite phase of the walls the beat vanishes in the centre and light is trapped there. The tool draws the shape, estimates the spectrum with thin slices of the effective index, finds the quality factor, and writes a script for a full simulation. A grating with linearly growing corrugation (chirp) is included. In `moire-waveguide-designer` both walls carry both periods and stay mirror-symmetric; here each wall has its own period.

## Requirements

Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

Optional: Ansys Lumerical FDTD to run the exported script.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

## Files

| File | Content |
|---|---|
| `bragg_wavelength.m` | Centre (um) of the stop band: 2*period*index = wavelength, mean wall period. |
| `find_resonance.m` | Narrowest transmission peak inside a stop band, by repeated zooming. |
| `strip_index.m` | Effective index of the fundamental TE-like mode of a strip (effective index method). |
| `wriggle_shape.m` | Outline of a strip waveguide whose two side walls carry different periods. |
| `wriggle_spectrum.m` | Quick one-dimensional estimate of transmission T and reflection R. |
| `write_fdtd_script.m` | Lumerical FDTD script for the full three-dimensional quality factor. |
| `run_example.m` | Example that draws the figure above |
| `test_tool.m` | Checks; prints PASS |
| `wriggle_R41.lsf` | Lumerical script written by the example |
| `original/` | Original scripts, for reference |

`original/create_wBragg_loop_pl_save_loop_Q3.lsf` is the original Lumerical script. It loads result files of earlier runs that are not included.

## Functions: inputs and outputs

```text
l0 = bragg_wavelength(p,o)
   Centre (um) of the stop band: 2*period*index = wavelength, mean wall period.
      p as in wriggle_shape, o as in wriggle_spectrum

[l0,Q,Tm] = find_resonance(s,range,o)
   Narrowest transmission peak inside a stop band, by repeated zooming.
      range [min max] wavelength (um) inside the stop band. l0 peak (um), Q = l0/FWHM, Tm height

n = strip_index(width,h,lam,nc,ncl)
   Effective index of the fundamental TE-like mode of a strip (effective index method).
      width (um, vector), h height, lam wavelength (um, scalar), nc core and ncl cladding index

s = wriggle_shape(p)
   Outline of a strip waveguide whose two side walls carry different periods.
      Lengths in um. p.w mean width, p.A period of the upper wall, p.R integer: the lower wall has
      the period A*R/(R-1), so the pattern repeats after R*A; p.e1 wall modulation (amplitude 2*e1)
      p.cells number of repeats (length = cells*R*A), p.phase phase of the lower wall (rad, 0):
      0 puts the strongest corrugation in the centre, pi puts the node there (cavity)
      p.type 'wriggle' (default) or 'chirp': symmetric walls, width = w + es*x*sin(2*pi*x/A)
      with p.es slope (dimensionless). s.x, s.up, s.low wall lines, s.width, s.xy closed polygon

[T,R] = wriggle_spectrum(s,lam,o)
   Quick one-dimensional estimate of transmission T and reflection R.
      s from wriggle_shape, lam wavelengths (um), o.h height (0.22), o.nc (3.45), o.ncl (1.45)
      The guide is cut into thin slices, each with the effective index of its local width.
      Side-wall scattering, bending of the axis and out-of-plane loss are not included.

write_fdtd_script(file,s,lam0,dlam,o)
   Lumerical FDTD script for the full three-dimensional quality factor.
      file name (.lsf), s from wriggle_shape, lam0 centre and dlam span of the dipole (um)
      o.h height (0.22), o.nc (3.45), o.ncl (1.45), o.time simulation time (fs, 16000)
      The script draws the guide, places a dipole and a Qanalysis group and saves the project.
```

## Checks

`test_tool.m` checks: Wall formula and repeat length, slab mode equation, full transmission of a straight guide, energy conservation, stop band, and growing quality factor with length.

## Limits

The one-dimensional estimate leaves out scattering loss, so its quality factors are upper limits. The exported script follows the original but was not run for this release, because Lumerical was not available. NaN means that no clear peak was found.

## Origin

- Author: G. Alagappan
- Original codes: 2017-10-09 to 2023-08-21
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2017-10-09 to 2023-08-21; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- G. Alagappan and C. E. Png, "Dense and Sharp Resonance Peaks in Stretched Moiré Waveguides", Phys. Rev. A 110, 033516 (2024). https://doi.org/10.1103/PhysRevA.110.033516

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.

The scripts were written for Ansys Lumerical, which needs its own commercial licence.
