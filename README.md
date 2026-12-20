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
| Figure of Merit | ≤ -172 dB |
| Output Load | 50 fF/node |
> These are the initial specifications set up for the design, prior to any improvements or optimizations.
### Baseline LC Oscillator
Prior to designing LC-VCO, i decided to build the LC oscillator ciruit first. Upon completion, the measured parameters proved quite promising.
#### Fundamental formula
The theoretical formula for calculating the oscillation frequency:

$$
f_{osc} = \frac{1}{2\pi\sqrt{L_{eq}C_{eq}}}
$$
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
####
### Final dimensions of MOSFETs
| Device | Model | W (µm) | L (µm) | Fingers |
|--------|-------|--------|--------|---------|
| M1, M2 | nfet_01v8 | 126 | 0.24 | 60 |
| M3 | nfet_01v8 | 120 | 0.6 | 50 |
| M6 | nfet_01v8 | 1 | 0.2 | 1 |
#### Symbol
##### With Cload
![Stmbol with Load capacitor](png/vco_cload.png)
 
### Methods I used
#### 1. Capacitor_&_Inductor impedance
##### Capacitor impedance simulation
I performed small-signal AC analysis at 2.44 GHz with an AC
amplitude of 1 V, sweeping the DC bias from -1.5 V to 1.5 V
in 10 mV steps.
![Capacitor Testbench](png/capa_tb.png)

From the simulated admittance, the capacitance and quality factor
can be estimated using the following two theoretical equations:

$$
C = \frac{\mathrm{Im}(Y)}{2\pi f}
$$

$$
Q_C = \frac{\mathrm{Im}(Y)}{\mathrm{Re}(Y)}
$$
##### Inductor impedance simulation
I performed small-signal AC analysis from 10 MHz to 3 GHz using
two AC voltage sources with an amplitude of 1 V each and a phase
difference of 180°.
![Inductor Testbench](png/ind_tb.png)

From the simulated differential impedance, the inductance and quality
factor can be estimated using the following two theoretical equations:

$$
L_{diff} = \frac{\mathrm{Im}(Z_{diff})}{2\pi f}
$$

$$
Q_L = \frac{\mathrm{Im}(Z_{diff})}{\mathrm{Re}(Z_{diff})}
$$
#### 2. Optimization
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
#### 3. Phase_noise analysis
I adopted the Impulse Sensitivity Function (ISF) approach based
on Hajimiri–Lee theory to estimate the phase noise of the LC-VCO.

The procedure involves extracting the ISF, characterizing individual
noise sources, and estimating the resulting phase noise at different
frequency offsets from the carrier.

***Simulation Reference:***
[RFIC Design with Open-Source Tools – Section 11.7](https://www.skillsurf.org/rfic-design/chapters/11-lc-vco/)
### Simulation results
#### 1. Simulation conditions

| Parameter | Value |
|-----------|-------|
| Technology | SKY130B 130 nm CMOS |
| Process Corner | TT |
| Supply Voltage | 0.8 V |
| Nominal Control Voltage | 0.65 V |
| Control Voltage Range | 0.1–1.2 V |
| Output Load | 50 fF/node |

#### 2. Transient analysis
##### Startup time

The theoretical approximation for the startup time:

$$
T_{startup} \approx \frac{2C_{eq}}{\frac{g_m}{2}-\frac{1}{R_p}}
\ln\left(\frac{V_{target}}{V_{initial}}\right)
$$

![Startup Behavior](png/vco_tstartup.png)

The differential output amplitude rises rapidly during startup,
reaching 90% of its steady-state value in approximately 38 ns,
well within the 50 ns design target.

The startup time across the control voltage range:

![Startup Time vs Vctrl](png/tstart_vctrl.png)

##### Steady-state waveform
![Steady-State Waveform](png/frq_tran.png)

##### Output voltage swing
![Differential Output Swing](png/v_pp.png)


| Parameter | Value |
|-----------|-------|
| V_pp MIN | ≈ 1.245 Vpp |
| V_pp MAX | ≈ 1.725 Vpp |
| Output swing variation | ≈ 0.48 V |

#### 3. Frequency Tuning characteristics
##### Frequency tuning range
The theoretical formula for calculating the frequency tuning range (FTR):

$$
FTR = \frac{2(f_{\max} - f_{\min})}{f_{\max} + f_{\min}} \times 100\%
$$

![Frequency Tuning Range](png/tuning_range.png)

| Parameter | Value |
|-----------|-------|
| $f_{MIN}$ | 2.40 GHz |
| $f_{MAX}$ | 2.67 GHz |
| $f_{center}$ | 2.535 GHz |
| FTR | 10.65% |
| $V_{ctrl}$ | 0.1–1.2 V |

I intentionally shifted the pre-layout tuning range toward higher
frequencies to compensate for the anticipated frequency drop caused
by additional parasitic capacitance after layout.

##### VCO gain

![VCO Gain](png/Kvco.png)

The theoretical formula for calculating the VCO gain:

$$
K_{VCO}(V_{ctrl}) = \frac{df_{osc}}{dV_{ctrl}}
$$

The average VCO gain over the entire tuning range:

$$
K_{VCO,avg} = \frac{f_{\max}-f_{\min}}{V_{ctrl,\max}-V_{ctrl,\min}}
$$

| Parameter | Value |
|-----------|-------|
| $K_{VCO,min}$ | ≈ 20 MHz/V |
| $K_{VCO,max}$ | ≈ 460 MHz/V |
| $K_{VCO,avg}$ | ≈ 245 MHz/V |
| $V_{ctrl}$ at $K_{VCO,max}$ | ≈ 0.5 V |

#### 4. Power consumption
The theoretical formula for calculating average power consumption:

$$
P_{avg} = \frac{1}{t_2-t_1}\int_{t_1}^{t_2} V_{DD}I_{supply}(t)\,dt
$$

For a constant DC supply voltage:

$$
P_{avg} = V_{DD}I_{avg}
$$

Based on simulations, the power consumption is approximately 497.3 µW at Vctrl = 0.65 V, including the bias branch (M6).

![Power vs Vctrl](png/power_vctrl.png)

Over the 0.1–1.2 V control range, the power stays between roughly 488.5 and 502 µW.

#### 5. Phase noise estimation
##### ISF extraction

![Impulse Sensitivity Function](png/isf.png)

The four curves represent the phase sensitivity to charge injection
at different locations in the LC-VCO:

- **hx_pc (Red):** Cross-coupled transistor.
- **ht_pc (Blue):** Tail current transistor.
- **hd_pc (Orange):** Differential LC tank.
- **hv_pc (Green):** Varactor.

The ISF was estimated through transient simulations using a
1.5 fC charge injection at 12 equally spaced phases over one
oscillation period, corresponding to a phase step of 30°.

##### White_&_flicker noise

| White Noise | Flicker Noise |
|:-----------:|:-------------:|
| ![](png/s_whitenoise.png) | ![](png/s_flicker.png) |

I used the frozen operating point method to estimate the white
and flicker noise of the cross-coupled and tail transistors.

At each sampled phase, the instantaneous terminal voltages were
extracted from the transient simulation and applied to replica
transistors for small-signal noise analysis.

For the varactors, I estimated the thermal noise using a fixed
equivalent parallel resistance of 3 kΩ at $V_{ctrl}=0.65$ V, and
neglecting its variation over the oscillation cycle.

For the inductor, the VCO coil has $R_p \approx 1.82\,\mathrm{k\Omega}$ and
$Q_L \approx 16.4$ at the nominal oscillation frequency.
***Reference:*** [RFIC Design with Open-Source Tools – Section 11.7](https://www.skillsurf.org/rfic-design/chapters/11-lc-vco/)

##### Individual phase noise contributions

![Phase Noise Contributions](png/phasenoise_part.png)

| Noise Source | PN @ 1 MHz (dBc/Hz) | Contribution (%) |
|:-------------|:-------------------:|:----------------:|
| Cross-coupled pair | -118.41 | 38.46 |
| Tail transistor | -117.21 | 50.75 |
| Inductor | -125.09 | 8.25 |
| Varactors | -130.23 | 2.53 |
| **Total** | **-114.26** | **100** |

The tail transistor and cross-coupled pair are the dominant
contributors to phase noise, accounting for approximately 89.21%
of the total noise power at a 1 MHz offset.

##### Total phase noise

![Total Phase Noise](png/total_phasenoise.png)

| Frequency Offset | Estimated PN (dBc/Hz) |
|:----------------:|:---------------------:|
| 10 kHz | ≈ -58 |
| 100 kHz | ≈ -87 |
| 1 MHz | -114.26 |
| 10 MHz | ≈ -136 |



##### Figure of Merit

The theoretical formula for calculating the oscillator figure of merit (FoM):

$$
FoM = \mathcal{L}(\Delta f) - 20\log_{10}\left(\frac{f_{osc}}{\Delta f}\right) + 10\log_{10}\left(\frac{P_{DC}}{1\,\mathrm{mW}}\right)
$$

At a 1 MHz frequency offset, with $f_{osc}$ = 2.587 GHz (nominal point at
$V_{ctrl}=0.65$ V) and $P_{DC}$ = 0.4973 mW, the estimated figure of merit is:

$$
FoM = -185.55\,\mathrm{dB}
$$

#### 6. Summary

The following table summarizes the pre-layout simulation results
and compares them with the initial design specifications.

| Parameter | Target | Pre-layout Result | Status |
|:----------|:------:|:-----------------:|:------:|
| $V_{DD}$ | 1.5 V | 0.8 V | Revised |
| $P_{DC}$ | ≤ 1.5 mW | 497.3 µW | Pass (remarkable) |
| $f_{center}$ | 2.45 GHz | ≈ 2.535 GHz | Shifted |
| Frequency Range | 2.35–2.55 GHz | 2.40–2.67 GHz | Shifted |
| FTR | ≥ 8.16% | ≈ 10.65% | Pass |
| $V_{ctrl}$ | 0.1–1.2 V | 0.1–1.2 V | Pass |
| $K_{VCO,avg}$ | 150–250 MHz/V | ≈ 245 MHz/V | Pass |
| $T_{startup}$ | ≤ 50 ns | ≈ 38 ns | Pass |
| PN @ 1 MHz | ≤ -105 dBc/Hz | -114.26 dBc/Hz | Pass* |
| FoM | ≤ -172 dB | -185.55 dB | Pass* |
| $C_{load}$ | 50 fF/node | 50 fF/node | Pass |

*Phase noise and FoM are estimated using the ISF-based method

