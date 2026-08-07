# PipeCore-GDS

PipeCore-GDS is a complete, open-source RTL-to-GDSII physical design implementation of an 8-bit, 2-stage pipelined ALU targeting the SkyWater Sky130 (130 nm) process. The design is taken from synthesizable Verilog RTL all the way to a manufacturable, signoff-clean GDSII layout using only free, open-source EDA tools.

The flow is orchestrated by [OpenLane 2](https://openlane2.readthedocs.io) and performs synthesis ([Yosys](https://yosyshq.net/yosys/)), static timing analysis ([OpenSTA](https://github.com/The-OpenROAD-Project/OpenSTA)), floorplanning, placement, clock-tree synthesis, and routing ([OpenROAD](https://theopenroadproject.org/)), followed by physical verification — DRC and LVS ([Magic](http://opencircuitdesign.com/magic/) / [Netgen](http://opencircuitdesign.com/netgen/)) — and GDS streaming and layout viewing ([KLayout](https://www.klayout.de/)). The final layout passes every signoff check with zero violations.

Physical design results, the full tool chain, and step-by-step reproduction instructions are described below. Detailed, verified signoff numbers are available in [`deliverables/reports/SIGNOFF_SUMMARY.md`](./deliverables/reports/SIGNOFF_SUMMARY.md).

## Table of Contents

- [Overview](#overview)
- [Physical Design Results](#physical-design-results)
- [Tool Flow](#tool-flow)
- [Repository Structure](#repository-structure)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Clone the Repository](#clone-the-repository)
  - [Run the Flow](#run-the-flow)
  - [View the Layout](#view-the-layout)
- [Documentation](#documentation)
- [Authors](#authors)
- [License](#license)

## Overview

The design is an 8-bit pipelined arithmetic logic unit written in synthesizable Verilog.

- **Datapath:** 8-bit inputs `a`, `b`; 8-bit `result`; 3-bit `opcode`
- **Pipeline:** 2 stages — Stage 1 registers the inputs and opcode; Stage 2 computes the result combinationally and registers it (latency = 2 cycles, throughput = 1 operation/cycle)
- **Operations** (`opcode[2:0]`): `ADD`, `SUB`, `AND`, `OR`, `XOR`, `NOT`, `SLL`, `SRL`
- **Interface:** asynchronous reset, `valid` output flag
- **Verification:** self-checking testbench, 25/25 directed tests passing

## Physical Design Results

Final results, extracted from the post-route signoff (`deliverables/reports/metrics.json`). All checks pass with zero violations.

| Metric | Value |
|--------|-------|
| Process | SkyWater Sky130A (130 nm) |
| Target clock | 100 MHz (10 ns period) |
| Die area | 7,341.49 µm² (80.49 × 91.21 µm) |
| Core area | 4,692 µm² (69.0 × 68.0 µm) |
| Utilization | 50.5 % |
| Standard cells | 300 |
| Wirelength | 3,745 µm |
| Clock skew | ±0.505 ns |
| Total power (@100 MHz) | 0.465 mW (internal 0.338 + switching 0.127 + leakage 3.27 nW) |
| Setup / hold violations | 0 / 0 |
| DRC / LVS / Antenna | Clean |

## Tool Flow

```
RTL (Verilog)
   │
   ▼
[ Synthesis ]        Yosys            → gate-level netlist (Sky130 cells)
   │
   ▼
[ Static Timing ]    OpenSTA          → setup/hold analysis with SDC constraints
   │
   ▼
[ Floorplan ]        OpenROAD         → die/core area, utilization, PDN
   │
   ▼
[ Placement ]        OpenROAD         → global + detailed placement
   │
   ▼
[ Clock Tree ]       OpenROAD (CTS)   → clock tree synthesis, skew minimization
   │
   ▼
[ Routing ]          OpenROAD         → global + detailed routing
   │
   ▼
[ Signoff ]          Magic / Netgen / OpenROAD / KLayout
                      DRC · LVS · Antenna · multi-corner STA · XOR
   │
   ▼
GDSII  (deliverables/gds/alu_pipeline.gds)
```

All stages run automatically inside OpenLane 2 via a single configuration file.

## Repository Structure

```
PipeCore-GDS/
├── rtl/                        # Verilog RTL source + testbench
├── synth/                      # Standalone Yosys synthesis (script + netlist)
├── timing/                     # Standalone OpenSTA run (SDC + reports)
├── pnr/
│   ├── config.json             # OpenLane 2 configuration
│   ├── constraints.sdc         # Timing constraints used for PnR
│   └── src/                    # RTL copy (OpenLane reads from the design dir)
├── deliverables/               # Curated tapeout package
│   ├── gds/alu_pipeline.gds    # Final GDSII layout
│   ├── def/  lef/  netlist/    # DEF, LEF, gate-level & powered netlists
│   ├── sdf/                    # Standard Delay Format (9 PVT corners)
│   ├── spef/                   # Parasitics (min/nom/max)
│   └── reports/                # metrics.json, metrics.csv, SIGNOFF_SUMMARY.md
├── docs/                       # Layout screenshots
└── README.md
```

> [!NOTE]
> OpenLane run intermediates (`pnr/runs/`) are git-ignored — they are large and fully regeneratable from `pnr/config.json`.

## Getting Started

### Prerequisites

- **OpenLane 2** — install via [Nix](https://openlane2.readthedocs.io/en/latest/getting_started/newcomers/index.html) or `pip`. Requires Python 3.8+.
- **SkyWater Sky130A PDK** — fetched automatically by OpenLane (via `volare`) on the first run; no manual setup required.
- **KLayout** (optional) — for viewing the GDSII. Install from [klayout.de](https://www.klayout.de/build.html).

### Clone the Repository

```bash
git clone https://github.com/akifmohamed/PipeCore-GDS.git
cd PipeCore-GDS
```

### Run the Flow

```bash
cd pnr
openlane config.json
```

This executes the entire flow — synthesis through signoff — and writes the results to `pnr/runs/<timestamp>/`. A curated copy of the final views is already provided under `deliverables/`.

> [!NOTE]
> OpenLane 2 enforces a "readable-paths" security policy: it only reads files that reside **inside the design directory**. For that reason the RTL is mirrored into `pnr/src/` and referenced as `dir::src/alu_pipeline.v` in `config.json`.

### View the Layout

Open the final GDSII in KLayout with the Sky130 technology file so the metal layers render with the correct colors:

```bash
klayout -nn $PDK_ROOT/sky130A/libs.tech/klayout/tech/sky130A.lyt \
        deliverables/gds/alu_pipeline.gds
```

## Documentation

- [`deliverables/reports/SIGNOFF_SUMMARY.md`](./deliverables/reports/SIGNOFF_SUMMARY.md) — full signoff report (area, timing, power, DRC/LVS/antenna)
- [`deliverables/reports/metrics.json`](./deliverables/reports/metrics.json) — machine-readable metrics
- `docs/` — layout screenshots

## Authors

- **Akif** — Physical design (floorplan, placement, CTS, routing, GDS, signoff)
- **Nandhika** — RTL design, synthesis, and static timing analysis

## License

This project is released for educational and portfolio use. Add a `LICENSE` file (e.g., MIT or Apache-2.0) to define terms for reuse.
