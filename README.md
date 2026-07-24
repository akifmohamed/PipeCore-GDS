# PipeCore-GDS — 8-bit Pipelined ALU · RTL → GDSII in Sky130

A complete open-source digital-backend flow: an **8-bit, 2-stage pipelined ALU** taken from Verilog RTL all the way to a **tapeout-clean GDSII** layout, using **SkyWater sky130A** and **OpenLane 2**.

## Design
- **8-bit datapath** — inputs `a`, `b`; output `result`; all `[7:0]`; 3-bit `opcode`
- **2-stage pipeline** — Stage 1 registers inputs/opcode; Stage 2 computes & registers the result (latency 2 cycles, 1 op/cycle)
- **8 operations**: ADD, SUB, AND, OR, XOR, NOT, SLL, SRL
- Asynchronous reset; `valid` output flag

## Headline results (verified from metrics.json)
| Metric | Value |
|---|---|
| Die / Core area | 7,341 µm² / 4,692 µm² (69×68) |
| Utilization | 50.5% (target 40%; grew after CTS + buffering) |
| Total power @100 MHz | 0.465 mW |
| Clock skew | ±0.505 ns |
| Setup / Hold | 0 violations (TNS 0) |
| DRC / LVS / Antenna | Clean |

Full details: `deliverables/reports/SIGNOFF_SUMMARY.md`.

## Layout
- `rtl/` Verilog source (Person A) · `syn/`,`sta/` standalone reference (Person A)
- `pnr/` OpenLane config + SDC + `src/` RTL copy (`pnr/runs/` gitignored)
- `deliverables/` GDS, DEF, LEF, netlists, SDF (9 corners), SPEF, metrics, signoff
- `docs/` layout screenshots

## Tools
OpenLane 2.3.10 · Yosys · OpenROAD · OpenSTA · Magic · Netgen · KLayout · Sky130A

---
*ECE final-year project. Physical design (Person B): Akif · RTL/Synth/STA (Person A): Nandhika*
