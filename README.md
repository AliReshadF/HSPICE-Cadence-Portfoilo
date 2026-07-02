# FinFET FET (20nm) - Performance and Power Comparasion of 2-Inputs CMOS XOR using HSPICE
This project presents the HSPICE implementation of same circuit in 20nm FinFET technology. The objective is to comparasion power and performance.

## Project Overview

This project investigates the implementation of a **2-input XOR gate** using different FinFET technologies in HSPICE. Three architectures are implemented and compared to evaluate the trade-offs between circuit complexity, propagation delay, dynamic power consumption, static power dissipation, and Power-Delay Product (PDP).

### Implemented Designs

- **Tri-Gate FinFET XOR (TG)**
  - Conventional 8-transistor implementation using tied gates.

- **Independent-Gate FinFET XOR (IG)**
  - Compact 4-transistor implementation exploiting independent gate control.

- **Low-Power Independent-Gate XOR**
  - 8-transistor implementation optimized for minimum leakage power using bias voltages.

The simulations include all possible input transitions, transient analysis, delay measurement, dynamic power analysis, static power evaluation, and PDP comparison.

## Design Flow

```mermaid
flowchart LR

A[Technology Model]

A --> B[Define Device Parameters]

B --> C[Select XOR Architecture]

C --> D1[Tri-Gate XOR]
C --> D2[Independent-Gate XOR]
C --> D3[Low-Power IG XOR]

D1 --> E[Build HSPICE Netlist]
D2 --> E
D3 --> E

E --> F[Generate Input Stimuli]

F --> G[Transient Simulation]

G --> H[Propagation Delay]

G --> I[Dynamic Power]

G --> J[Output Verification]

F --> K[DC / Low Frequency Simulation]

K --> L[Leakage Current]

L --> M[Static Power]

H --> N[Performance Comparison]
I --> N
M --> N

N --> O[Result Analysis]
```

## Circuit Structure

```mermaid
flowchart TD

A[Input Signals]

A --> B[Tri-Gate XOR]

A --> C[Independent-Gate XOR]

A --> D[Low-Power IG XOR]

B --> E[Transient Analysis]

C --> E

D --> E

E --> F[Propagation Delay]

E --> G[Average Dynamic Power]

E --> H[Power Delay Product]

E --> I[Static Power]

F --> J[Architecture Comparison]

G --> J

H --> J

I --> J
```
# Results

|  | Highest delay | Average Power| PDP| Average static power|
|---------|--------|--------|--------|--------|
| Tri-Gate | 10.662 ps | 1.0576 nw | 1.1277e-020 | 2.9039nw|
| Independent gate | 26.215 ps | 4.7492 nw | 1.2450e-019| 3.8911nw|
| Low-Power Independent gate | 27.582 ps | 4.7492 nw | 6.8697e-019| 0.16818 nw|


## Sumple Hspice and Cadence Layout Comparasion Project Overview

This project evaluates the impact of physical layout parasitics on CMOS circuit performance in a **65nm technology** by comparing schematic-level HSPICE simulations with Cadence post-layout simulations.

The objective is to quantify how parasitic resistance and capacitance introduced during layout affect propagation delay, power consumption, and overall circuit performance.

### Implemented Design Flow

- CMOS circuit design using Cadence Virtuoso
- Schematic-level HSPICE simulation
- Physical layout implementation
- DRC verification
- LVS verification
- Parasitic extraction (PEX)
- Post-layout simulation
- Performance comparison

The results demonstrate the differences between ideal transistor-level simulations and realistic fabricated layouts.

## Design Flow

```mermaid
flowchart LR

A[Design Specification]

A --> B[Cadence Schematic Capture]

B --> C[Functional Verification]

C --> D[HSPICE Schematic Simulation]

D --> E[Generate Reference Results]

B --> F[Physical Layout Design]

F --> G[DRC Verification]

G --> H[LVS Verification]

H --> I[Parasitic Extraction PEX]

I --> J[Post-Layout Netlist]

J --> K[HSPICE Post-Layout Simulation]

K --> L[Delay Analysis]

K --> M[Power Analysis]

L --> N[Performance Comparison]

M --> N

E --> N

N --> O[Impact of Layout Parasitics]
```

## Circuit Structure

```mermaid
flowchart TD

A[CMOS Circuit]

A --> B[Schematic Design]

A --> C[Physical Layout]

B --> D[Ideal Netlist]

C --> E[Extracted Netlist]

D --> F[HSPICE Simulation]

E --> G[Post-Layout Simulation]

F --> H[Delay]

F --> I[Dynamic Power]

G --> J[Delay]

G --> K[Dynamic Power]

H --> L[Performance Comparison]

I --> L

J --> L

K --> L
```


## Results
|  | Nand gate in HSPICE | Nand gate with parasitic elements (pex)|
|---------|--------| --------|
| tpd | 28.9346 ps | 46.4505 ps |
| Average Power | 759.5045 nw  |  1.2336 uw|
| PDP | 21.9759a | 57.3005a | 
| Static Power | 129.5324 nw | 197.0811 | 

## Layout In Cadence
<img width="1017" height="691" alt="image" src="https://github.com/user-attachments/assets/44eb5be6-8178-409a-8b3d-45d26c5f090c" />







# Planar FET (90nm) - CMOS Interconnect Delay Optimization using HSPICE

This project presents the HSPICE implementation of interconnect delay optimization in a 90nm CMOS technology. The objective is to minimize propagation delay and evaluate power consumption by inserting optimized inverter repeaters along a long RC interconnect.

The design is based on Logical Effort theory and is verified through HSPICE transient simulations.

---

## Project Overview

The simulation includes:

- 90nm CMOS technology library
- CMOS inverter subcircuits
- Multi-stage buffer chain
- RC wire π-model
- Repeater insertion
- Delay optimization
- Average power measurement
- Power-Delay Product (PDP) evaluation

---

## Design Flow

```mermaid
flowchart TD

A[Input Pulse Source] --> B[Driver Inverter]

B --> C[Buffer Chain Generated by Logical Effort]

C --> D[Repeater 1]

D --> E[RC Wire Segment]

E --> F[Repeater 2]

F --> G[RC Wire Segment]

G --> H[Output Load]

H --> I[Transient Simulation]

I --> J[Propagation Delay]

I --> K[Average Power]

I --> L[Power Delay Product]
```

---

## Circuit Structure

```text
Input
   │
   ▼
Driver Inverter
   │
   ▼
Buffer Chain
   │
   ▼
Repeater
   │
   ▼
RC Wire Segment
   │
   ▼
Repeater
   │
   ▼
RC Wire Segment
   │
   ▼
Output Load
```

---

## Results
|  | With repeater |
|---------|--------|
| tpd | 184.6336p ps |
| Average Power | 372.7988 uw  | 
| PDP | 68.8312f | 

---
