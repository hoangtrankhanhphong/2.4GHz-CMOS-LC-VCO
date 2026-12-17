# Design of a 2.4GHz Low-Power LC-VCO
Full flow design and layout of a 2.4 GHz Low-Power LC-VCO using CMOS technology
## Introduction
This project will implement an **LC-VCO** _(Inductor-Capacitor Voltage-Controlled Oscillator)_ in the Skywater SKY130B 130nm open-source CMOS PDK, using a fully open-source EDA flow. 
The objective is to design an oscillator circuit that meets the initial specifications. Subsequently, efforts will be made to upgrade the topologies to further improve and optimize those parameters.
### EDA tools used
1. xschem
2. ngspice
3. netgen
4. magic vlsi
## Preparing for LC_VCOs design
### Initial Specifications
| Parameter | Target |
|---|---|
| Supply Voltage | 1.5 V |
| Power Consumption | ≤ 1.5 mW |
| Center Frequency | 2.45 GHz |
| Frequency Range | 2.35–2.55 GHz |
| Frequency Tuning Range | ≥ 8.16% |
| Control Voltage | 0.1–1.2 V |
| Average Kvco | 150–250 MHz/V |
| Phase Noise @ 1 MHz | ≤ -105 dBc/Hz |
| Startup Time | ≤ 50 ns |
| Figure of Merit | ≥ 172 dB |
| Output Load | 50 fF/node |
> These are the initial specifications set up for the design, prior to any improvements or optimizations.
### Baseline LC Oscillator
Prior to designing LC-VCO, i decided to build the LC oscillator ciruit first. Upon completion, the measured parameters proved quite promising.
#### Schematic
![LC Oscillator](png/lc_oscillator.png)
#### Transfer
| Waveform | Startup Time |
| :---: | :---: |
| ![Waveform](png/freq_tran.png) | ![Startup time](png/startup_time.png) |
#### LCO's simulation results
| Parameter | Value |
|---|---|
| Supply Voltage |1.5 V &nbsp;&nbsp;&nbsp; |
| Power Consumption | ≤ 1.38 mW (excluded $P_{bias}$) |
| Center Frequency | 2.44 GHz |
| Startup Time | 40 ns |
| Output Load | 50 fF/node |

**Note:** The inductor quality factor is estimated as $Q_L = \frac{2\pi fL}{R_s} = \frac{2\pi \times 2.44\,\text{GHz} \times 2.8\,\text{nH}}{4\,\Omega}$, yielding approximately 10.7 at 2.44 GHz 


## Pre-layout design
### Post-optimality schematic
#### Schematic
![LC VCO](png/lc_vco.png)
This circuit is designed for a 0.8V supply, with the specific intent of optimizing power consumption while still meeting the intitial specifications.
#### Symbol
##### With Cload
![Stmbol with Load capacitor](png/vco_cload.png) 
### Methods I used
#### Capacitor_&_Inductor impedance
##### Capacitor impedance simulation
I performed small-signal AC analysis at 2.44 GHz with an AC
amplitude of 1 V, sweeping the DC bias from -1.5 V to 1.5 V
in 10 mV steps.
![Capacitor Testbench](png/capa_tb.png)

From the simulated admittance, the capacitance and quality factor
can be estimated using the following two theoretical equations:

$$
C = \frac{\operatorname{Im}(Y)}{2\pi f}
$$

$$
Q_C = \frac{\operatorname{Im}(Y)}{\operatorname{Re}(Y)}
$$
##### Inductor impedance simulation
I performed small-signal AC analysis from 10 MHz to 3 GHz using
two AC voltage sources with an amplitude of 1 V each and a phase
difference of 180°.
![Inductor Testbench](png/ind_tb.png)

From the simulated differential impedance, the inductance and quality
factor can be estimated using the following two theoretical equations:

$$
L_{diff} = \frac{\operatorname{Im}(Z_{diff})}{2\pi f}
$$

$$
Q_L = \frac{\operatorname{Im}(Z_{diff})}{\operatorname{Re}(Z_{diff})}
$$
#### Optimization
Based on initial hand calculations, I performed a coarse-to-fine
3D grid search to optimize transistor sizing.

The three design parameters were: $W_{CC}$, $L_{CC}$, $W_{tail}$

For each combination of these parameters, I performed a transient
simulation to evaluate three performance metrics: $T_{startup}$, $V_{pp}$, $P_{avg}$

I initially swept a broad range of transistor dimensions with
relatively large step sizes to identify promising regions.

Then I narrowed the search space and reduced the step sizes
to investigate the trade-offs among these metrics, prioritizing
low power consumption while maintaining sufficient output swing
and an acceptable startup time.
#### Phase_noise analysis
I adopted the Impulse Sensitivity Function (ISF) approach based
on Hajimiri–Lee theory to estimate the phase noise of the LC-VCO.

The procedure involves extracting the ISF, characterizing individual
noise sources, and estimating the resulting phase noise at different
frequency offsets from the carrier.

**Simulation Reference:**
[RFIC Design with Open-Source Tools – Section 11.7](https://www.skillsurf.org/rfic-design/chapters/11-lc-vco/)
### Simulation results

