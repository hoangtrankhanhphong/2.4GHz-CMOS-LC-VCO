# Design of a 2.4 GHz Low-Power LC-VCOs

## Introduction
This project implements the schematic design, pre-layout characterization, and PVT verification of a 2.4 GHz low-power LC-VCO in the SkyWater SKY130B 130 nm open-source CMOS PDK, using an open-source EDA flow (Xschem and ngspice). The work focuses on designing a low-power LC VCOs while still meeting target specifications.


### EDA tools used

- Xschem
- ngspice

## Design targets and baseline oscillator

### Initial spec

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

Prior to designing LC-VCO, i decided to build the LC oscillator to verify the theory

#### Fundamental formula

The theoretical formula for calculating the oscillation frequency:

$$
f_{osc} = \frac{1}{2\pi\sqrt{L_{eq}C_{eq}}}
$$

#### Schematic

![LC Oscillator](png/lc_oscillator.png)

#### Transient response

| Waveform | Startup Time |
| :---: | :---: |
| ![Waveform](png/freq_tran.png) | ![Startup time](png/startup_time.png) |

#### LCO's simulation results

| Parameter | Value |
|---|---|
| Supply Voltage |1.5 V &nbsp;&nbsp;&nbsp; |
| Power Consumption | 1.38 mW (excluding $P_{bias}$) |
| Center Frequency | 2.44 GHz |
| Output Load | 50 fF/node |

**Note:** The inductor quality factor is estimated as $Q_L = \frac{2\pi fL}{R_s} = \frac{2\pi \times 2.44\,\text{GHz} \times 2.8\,\text{nH}}{4\,\Omega}$, yielding approximately 10.7 at 2.44 GHz 

## Pre-layout design

### Optimized schematic

![LC VCO](png/lc_vco.png)

I reduced the supply voltage from 1.5 V to 0.8 V to lower power consumption. The summary compares the simulation results with the original specifications.

### Final dimensions of MOSFETs

| Device | Model | W (µm) | L (µm) | Fingers |
|--------|-------|--------|--------|---------|
| M1, M2 | nfet_01v8 | 126 | 0.24 | 60 |
| M3 | nfet_01v8 | 120 | 0.6 | 50 |
| M6 | nfet_01v8 | 1 | 0.2 | 1 |

#### Symbol

##### Testbench with output loads

![LC-VCO symbol with 50 fF per output](png/vco_cload.png)
 

### Methods I used

#### 1. Capacitor and inductor impedance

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

#### 3. Phase noise estimation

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
reaching 90% of its steady-state value in approximately 19.6 ns,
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

I chose a higher pre-layout tuning range to allow for a possible downward shift from layout parasitics. The magnitude of that shift remains unverified.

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

Based on simulations, the power consumption is approximately 491 µW at Vctrl = 0.65 V, including the bias branch (M6).

![Power vs Vctrl](png/power_vctrl.png)

Over the 0.1–1.2 V control range, the power stays between roughly 487.6 and 503.1 µW.

#### 5. Phase noise estimation

##### ISF extraction

![Impulse Sensitivity Function](png/isf.png)

The four curves show phase sensitivity to charge injection. I simulated the cross-coupled and tail responses directly and reconstructed the differential tank and varactor responses from them.

- **hx_pc (Red):** Cross-coupled transistor.
- **ht_pc (Blue):** Tail current transistor.
- **hd_pc (Orange):** Differential LC tank.
- **hv_pc (Green):** Varactor.

The ISF was estimated through transient simulations using a
1.5 fC charge injection at 12 equally spaced phases over one
oscillation period, corresponding to a phase step of 30°.

##### White and flicker noise

| White Noise | Flicker Noise |
|:-----------:|:-------------:|
| ![](png/s_whitenoise.png) | ![](png/s_flicker.png) |

I used the frozen operating point method to estimate the white
and flicker noise of the cross-coupled and tail transistors.

At each sampled phase, the instantaneous terminal voltages were
extracted from the transient simulation and applied to replica
transistors for small-signal noise analysis.

The noise testbench uses replicas with the same dimensions and finger counts as the corresponding core devices.

| Replica | Core device | W (µm) | L (µm) | Fingers |
|---|---|---:|---:|---:|
| M4 | M1 or M2 (cross-coupled pair) | 126 | 0.24 | 60 |
| M5 | M3 (tail) | 120 | 0.6 | 50 |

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
| Cross-coupled pair | -118.49 | 38.03 |
| Tail transistor | -117.21 | 51.11 |
| Inductor | -125.09 | 8.31 |
| Varactors | -130.23 | 2.55 |
| **Total** | **-114.29** | **100** |

The tail transistor and cross-coupled pair are the dominant
contributors to phase noise, accounting for approximately 89.14%
of the total noise power at a 1 MHz offset.

##### Total phase noise

![Total Phase Noise](png/total_phasenoise.png)

| Frequency Offset | Estimated PN (dBc/Hz) |
|:----------------:|:---------------------:|
| 10 kHz | ≈ -58 |
| 100 kHz | ≈ -87 |
| 1 MHz | -114.29 |
| 10 MHz | ≈ -136 |

##### Figure of Merit

The theoretical formula for calculating the oscillator figure of merit (FoM):

$$
FoM = \mathcal{L}(\Delta f) - 20\log_{10}\left(\frac{f_{osc}}{\Delta f}\right) + 10\log_{10}\left(\frac{P_{DC}}{1\,\mathrm{mW}}\right)
$$

At a 1 MHz frequency offset, with $f_{osc}$ = 2.587 GHz (nominal point at
$V_{ctrl}=0.65$ V) and $P_{DC}$ = 0.491 mW, the estimated figure of merit is:

$$
FoM = -185.64\,\mathrm{dB}
$$

#### 6. Summary

The following table summarizes the pre-layout simulation results
and compares them with the initial design specifications.

| Parameter | Target | Pre-layout Result | Status |
|:----------|:------:|:-----------------:|:------:|
| $V_{DD}$ | 1.5 V | 0.8 V | Fail* |
| $P_{DC}$ | ≤ 1.5 mW | 491 µW | Pass |
| Frequency Range | 2.35–2.55 GHz | 2.40–2.67 GHz | Fail* |
| FTR | ≥ 8.16% | ≈ 10.65% | Pass |
| $V_{ctrl}$ | 0.1–1.2 V | 0.1–1.2 V | Pass |
| $K_{VCO,avg}$ | 150–250 MHz/V | ≈ 245 MHz/V | Pass |
| $T_{startup}$ | ≤ 50 ns | ≈ 19.6 ns (18.3–22.5 ns over $V_{ctrl}$) | Pass |
| PN @ 1 MHz | ≤ -105 dBc/Hz | -114.29 dBc/Hz | Pass* |
| FoM | ≤ -172 dB | -185.64 dB | Pass* |
| $C_{load}$ | 50 fF/node | 50 fF/node | Pass |

\* *Phase noise and FoM are ISF-based estimates at the nominal operating point. The simulated tuning range includes 2.4 GHz at TT but misses the lower 50 MHz of the original 2.35–2.55 GHz target band.*

\* *Supply voltage: Reduced from the initial 1.5 V target to 0.8 V to lower power consumption (491 µW nominal, including bias).* 

\* *Frequency range: Intentionally shifted upward to 2.40–2.67 GHz to leave margin for unverified layout parasitics. At the pre-layout level, it covers 2.40 GHz but misses the lower 50 MHz of the original 2.35–2.55 GHz target band.*
#### 7. PVT verification

I ran a 135-point sweep across 5 process corners (TT, SS, FF, SF, FS), 3 supply voltages (0.72, 0.80, 0.88 V), 3 temperatures (-40, 27, 125 °C), and 3 control voltages (0.10, 0.65, 1.20 V) with a 10 µA / 100 ps differential kickoff pulse.

##### Overall status

| Subset | Corners | Points | OK (≤ 50 ns, ≤ 1.5 mW) | OK (> 50 ns) | CHECK_SETTLING | CHECK_OSC |
|:-------|:-------:|:------:|:----------------------:|:------------:|:--------------:|:---------:|
| $V_{DD}$ = 0.72 V | 15 | 45 | 18 | 6 | 6 | 15 |
| $V_{DD}$ = 0.80 V | 15 | 45 | 45 | 0 | 0 | 0 |
| $V_{DD}$ = 0.88 V | 15 | 45 | 45 | 0 | 0 | 0 |
| **Total** | **45** | **135** | **108** | **6** | **6** | **15** |

At corner level, 36/45 corners returned OK across all three $V_{ctrl}$ points, and 32/45 met $T_{startup}$ ≤ 50 ns and $P_{DC}$ ≤ 1.5 mW at all three points.

All CHECK_OSC, CHECK_SETTLING, and $T_{startup}$ > 50 ns flags occurred at $V_{DD}$ = 0.72 V. Every point at $V_{DD}$ = 0.80 V and 0.88 V passed within spec.

**Note:** The "OK" status only confirms that the automatic measurement was successfully performed at the 90 ns stop point; it does not guarantee full compliance with the specifications: error-free simulation , sustained oscillation ,reached steady-state operation , valid output power.
##### Parameter range

| Parameter | Valid OK points (114 pts) | $V_{DD}$ = 0.80 & 0.88 V (90 pts) |
|:----------|:-------------------------:|:---------------------------------:|
| $f_{osc}$ (GHz) | 2.307–2.719 | 2.315–2.719 |
| $V_{pp,diff}$ (V) | 0.465–2.439 | 0.768–2.439 |
| $P_{DC}$ (µW) | 147.6–942.5 | 304.4–942.5 |
| $T_{startup}$ (ns) | 12.72–59.56 | 12.72–38.53 |

##### $V_{DD}$ = 0.72 V corner breakdown ($V_{ctrl}$ = 0.10 V / 0.65 V / 1.20 V)

| Process | -40 °C | 27 °C | 125 °C |
|:-------:|:------:|:-----:|:------:|
| FS | Osc / Osc / Osc | Osc / Osc / Osc | Osc / Settle / >50 ns |
| SS | Osc / Osc / Osc | Osc / Settle / Settle | Settle / OK / OK |
| TT | Osc / Osc / Osc | Settle / OK / OK | >50 ns / OK / OK |
| FF | Osc / Settle / >50 ns | >50 ns / OK / OK | >50 ns / OK / OK |
| SF | >50 ns / OK / OK | OK / OK / OK | OK / OK / OK |


##### Key observations
- **Bias sensitivity to $V_{DD}$:** At TT / 27 °C / $V_{ctrl}$ = 0.65 V, power swings approximately 4.8x (187.9–903.5 µW) over ±10% supply variation, preventing startup at 0.72 V / -40 °C (FS, SS, TT).
- **Frequency overlap:** Across the 30 passing corners ($V_{DD}$ = 0.80 & 0.88 V), the common band is 2.487–2.568 GHz (≈ 81.0 MHz), with 15/30 corners missing 2.40 GHz on the low side.

For the complete 135-point dataset and summary log, see [results.csv](simulation/results.csv) and [summary.txt](simulation/summary.txt), generated by [pvt_sky130b.py](scripts/pvt_sky130b.py).


#### 8. Limitations and future work

- **Unoptimized finger count ($n_f$):** M1, M2 (W = 126 µm, $n_f$ = 60) and M3 (W = 120 µm, $n_f$ = 50) were sized through a 3D sweep of $W_{CC}$, $L_{CC}$, and $W_{tail}$ without optimizing the number of fingers. Optimizing $n_f$ helps reduce gate resistance ($R_g$), parasitic capacitance, and thermal noise contribution.
- **Bias sensitivity to supply and temperature:** The tail current comes from a diode-connected M6 fed from VDD through R1 and mirrored to M3 at a ratio of about 40. At 0.8 V, only about 0.1 V is left across R1, so a small shift in VDD combined with a temperature deviation changes the current a lot. This may also be why the circuit fails to start at some points at 0.72 V. The headroom could be increased by using an active resistor together with a PTAT/CTAT-balanced bias network.
- **Narrow frequency tuning range:** The 10.65% tuning range (2.40–2.67 GHz at TT) leaves only ≈ 81.0 MHz of common overlap across the 30 passing PVT corners ($V_{DD}$ = 0.80 & 0.88 V) and misses 2.40 GHz at 15/30 corners. Adding a switched-capacitor bank for coarse tuning alongside the varactors for fine tuning can widen coverage.
