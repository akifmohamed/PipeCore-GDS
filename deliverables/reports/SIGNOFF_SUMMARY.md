# alu_pipeline — Signoff Summary

**Design:** 8-bit pipelined ALU — 2-stage pipeline, 8 operations (ADD, SUB, AND, OR, XOR, NOT, SLL, SRL)
**PDK:** SkyWater sky130A · **Flow:** OpenLane 2 · **Clock:** 100 MHz (10 ns), real SDC

## Physical (verified)
| Metric | Value |
|---|---|
| Die area | 7,341.49 µm² (80.49 × 91.21) |
| Core area | 4,692 µm² (69.0 × 68.0) |
| Instance area | 2,371.02 µm² |
| Utilization | 50.5% (rose from 40% target after CTS + buffering + hold-fix) |
| Instance count | 300 stdcells |
| Wirelength | 3,745 µm |
| Aspect ratio | 1.0 (core square) |

## Cell mix (verified)
29 flip-flops · 26 hold-fix buffers · 55 timing-repair buffers · 6 CTS clock buffers · 111 combinational cells
(+ 350 fillers, 67 tap cells)

## Timing (all PASS)
| Metric | Value | Status |
|---|---|---|
| Worst setup slack | +1.91 ns (margin) | ✅ |
| Worst hold slack | +0.28 ns (margin) | ✅ |
| Setup TNS / WNS | 0 / 0 | ✅ 0 violations |
| Hold TNS / WNS | 0 / 0 | ✅ 0 violations |
| Clock skew | ±0.505 ns | ✅ |

## Power @100 MHz (verified)
Total **0.465 mW** (internal 0.338 + switching 0.127 + leakage 3.27 nW)

## Physical verification (all CLEAN)
Magic DRC 0 · LVS clean (circuits match) · Antenna 0 · Max slew/cap/fanout 0

**Tapeout-clean.** All signoff checks pass with positive margin.
