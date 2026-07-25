# PROJECT_STATE.md
## PipeCore-GDS | RTL-to-GDS VLSI Project
## ⚠️ PASTE THIS FILE AT THE TOP OF EVERY NEW AGENT CHAT SESSION

---

## PASTE INSTRUCTIONS FOR AGENT
When starting a new chat, paste this file first and say:
"This is our project state. Read it fully. Then continue guiding us from where we left off."

---

## PROJECT IDENTITY
- **Project Name:** PipeCore-GDS
- **Design:** 8-bit Pipelined ALU (2-stage, 8 operations)
- **PDK:** Sky130 (Google + SkyWater)
- **Tool Flow:** Yosys → OpenSTA → OpenLane 2 → KLayout
- **Install Method:** Nix (not Docker)
- **OpenLane Version:** 2.3.10
- **Target Role:** VLSI Physical Design
- **GitHub Repo URL:** https://github.com/akifmohamed/PipeCore-GDS

---

## CURRENT STATUS

### Overall Phase
```
CURRENT PHASE: Phase 8: Final Analysis ✓ COMPLETE
PHASE STATUS:  ALL PHASES COMPLETE — PROJECT FINISHED 🎉
NEXT PHASE:    None — ready for interviews!
```

### Person A Status
```
NAME/LAPTOP OS: Nandhika / Ubuntu 22.04 LTS (Dell Inspiron 15, i5)
LAST COMPLETED: Phase 8 — Final Analysis & Interview Prep
                - Phase 2: RTL Design (25/25 tests passing)
                - Phase 3: Synthesis (168 cells, 1,513.95 µm²)
                - Phase 4: STA (setup +6.55ns, hold -0.14ns)
                - Phase 8: Project summary created, interview Q&A prepared
CURRENT TASK:   COMPLETE — Ready for interviews
FILES PUSHED:   rtl/, synth/, timing/ to feature/rtl-synth-timing
```

### Person B Status
```
NAME/LAPTOP OS: Akif / Ubuntu 22.04 LTS (Acer Aspire, Ryzen 7 5700U, 16 GB RAM)
LAST COMPLETED: Phase 8 — Final Analysis & Documentation
                - Phase 5: Floorplan (Die 7,341 µm², Core 4,692 µm², Util 50.5%)
                - Phase 6: Placement + CTS (Skew ±0.505 ns, 26 hold-fix buffers)
                - Phase 7: Routing + GDS (DRC/LVS/Antenna clean, 0.465 mW)
                - Phase 8: SIGNOFF_SUMMARY, metrics, docs, README, PROJECT_STATE
CURRENT TASK:   COMPLETE — Ready for interviews
FILES PUSHED:   feature/pnr-gds (tag v1.0-tapeout)
```

---

## COMPLETED PHASES LOG

### Phase 1: Environment Setup — ✅ Complete (2026-07-21)
```
PERSON A: iverilog, GTKWave 3.3.104, Yosys 0.67+84, OpenSTA 2.0.17 (OSS CAD Suite), Sky130 .lib
PERSON B: Nix 2.6.0, OpenLane 2.3.10, KLayout 0.30.9, Sky130 PDK (smoke test passed), 8 GB swap
KEY: openlane --smoke-test ✓ | yosys smoke_and ✓
```

### Phase 2: RTL Design — ✅ Complete (2026-07-22)
```
KEY FILE: rtl/alu_pipeline.v  | Simulation: 25/25 tests passing | Waveform: dump.vcd
DESIGN: 8-bit, 2-stage pipeline (latency 2 cycles, 1 op/cycle), async reset, valid flag
OPS: ADD, SUB, AND, OR, XOR, NOT, SLL, SRL (opcode[2:0])
BRANCH: feature/rtl-synth-timing
```

### Phase 3: Synthesis — ✅ Complete (2026-07-23, Person A)
```
KEY FILE: synth/netlist/alu_pipeline_synth.v  | Tool: Yosys 0.67+84 (OSS CAD Suite)
CELL COUNT: 168 | AREA: 1,513.95 µm² | FLIP-FLOPS: 29 (725.70 µm², 47.93%) | COMB: 788.25 µm² (52.07%)
```

### Phase 4: Static Timing Analysis — ✅ Complete (2026-07-23, Person A)
```
KEY FILES: timing/constraints.sdc, timing/sta.tcl | Tool: OpenSTA 2.0.17
CLOCK: 10ns (100 MHz) | WORST SETUP: +6.55 ns ✓ | WORST HOLD: -0.14 ns ⚠️ (pre-CTS, fixed in PnR)
TNS: 0.00 | CLOCK SKEW: 0.00 ns (pre-CTS) | CRITICAL PATH: 2.87 ns (~348 MHz max)
NOTE: SDC had set_fix_hold — invalid in OpenROAD (PrimeTime-only); removed for the PnR run.
```

### Phase 5: Floorplan — ✅ Complete (2026-07-24, Person B)
```
RUN: pnr/runs/RUN_2026-07-24_11-27-10 (official, real SDC)
DIE AREA: 7,341.49 µm² (80.49 × 91.21 µm)
CORE AREA: 4,692 µm² (69.0 × 68.0 µm)
UTILIZATION: 50.5% (target 40%; rose after CTS + buffering + hold-fix)
ASPECT RATIO: 1.0 (core square)
NOTE: Die > Core — ~2,649 µm² margin ring holds PDN rings + I/O + keep-out.
```

### Phase 6: Placement and CTS — ✅ Complete (2026-07-24, Person B)
```
PLACEMENT DRC: Clean
CLOCK SKEW: ±0.505 ns (CTS balanced the clock tree)
HOLD FIX: 26 hold-fix buffers + 55 timing-repair buffers inserted automatically
INSTANCE COUNT: 300 stdcells (29 FFs, 111 combinational, + buffers/inverters, + 350 fillers, 67 taps)
NOTE: CTS + post-route fixed the −0.14 ns pre-CTS hold violation automatically.
```

### Phase 7: Routing and GDS — ✅ Complete (2026-07-24, Person B)
```
ROUTING DRC: Clean (0 violations) | WIRELENGTH: 3,745 µm
GDS FILE: deliverables/gds/alu_pipeline.gds (tag v1.0-tapeout)
VERIFICATION: Magic DRC 0 | LVS clean (circuits match) | Antenna 0 | slew/cap/fanout 0
POWER: 0.465 mW @100MHz (internal 0.338 + switching 0.127 + leakage 3.27 nW)
TIMING: Setup/hold 0 violations | worst setup slack +1.91 ns | worst hold slack +0.28 ns
NOTE: Tapeout-clean. Published to GitHub (feature/pnr-gds + tag v1.0-tapeout).
```

### Phase 8: Final Analysis — ✅ Complete (2026-07-25)
```
FINAL AREA: Core 4,692 µm² / Die 7,341 µm²
FINAL POWER: 0.465 mW @100MHz
README DONE: Yes (accurate: 8-bit, 2-stage)
SIGNOFF: deliverables/reports/SIGNOFF_SUMMARY.md
INTERVIEW PREP: 10 Q&A + deep questions prepared
PROJECT SUMMARY: docs/project_summary.md created
RESUME BULLET POINTS: Ready
STATUS: COMPLETE
```

---

## KEY VERIFIED RESULTS (memorize — interview-ready)

| Metric | Value |
|--------|-------|
| Design | 8-bit, 2-stage pipelined ALU, 8 ops |
| Die / Core area | 7,341 µm² / 4,692 µm² (69×68) |
| Utilization | 50.5% (target 40%) |
| Instance count | 300 stdcells |
| Wirelength | 3,745 µm |
| Total power @100MHz | 0.465 mW (leakage 3.27 nW) |
| Clock skew | ±0.505 ns |
| Setup / Hold | 0 violations (worst slack +1.91 / +0.28 ns) |
| DRC / LVS / Antenna | Clean |

---

## KNOWN ERRORS AND FIXES

| Error | Who | Fix |
|-------|-----|-----|
| KLayout 0.26.2 core-dump on Wayland | B | Official 0.30.9 .deb from klayout.org |
| Nix install: /nix not writable | B | `sudo chown -R akif /nix` |
| apt yosys 0.9 too old for Sky130 | A | OSS CAD Suite (Yosys 0.67+, OpenSTA 2.0.17) |
| sky130_fd_sc_hd.git 404 | A | `efabless/skywater-pdk-libs-sky130_fd_sc_hd.git` |
| Sky130 .lib not in OSS CAD Suite | A | wget from OpenROAD-flow-scripts repo |
| yosys synth.tcl invalid command | A | `yosys -s synth.tcl` (not `yosys synth.tcl`) |
| `report_worst_slack -min` invalid in OpenSTA 2.0.17 | A | `report_checks -path_delay min` |
| git commit landed on `main` not `feature/pnr-gds` | B | `git checkout feature/pnr-gds` first |
| `git merge main` → "unrelated histories" | B | Copy files with `git checkout <branch> -- <files>` |
| OpenLane 2 `PermissionError: not located any path readable` | B | Put RTL in `pnr/src/`, use `dir::src/alu_pipeline.v` |
| `DIODE_INSERTION_STRATEGY` deprecated in OL2 | B | Use `GRT_REPAIR_ANTENNAS: true` |
| `set_fix_hold` invalid command in OpenROAD STA | B | PrimeTime-only command. Removed — OpenLane fixes hold automatically |

---

## GIT RULES
```
Person A branch: feature/rtl-synth-timing
Person B branch: feature/pnr-gds   (HEAD ~25e6774, tag v1.0-tapeout)
Main branch:     main

⚠️ Branches have UNRELATED HISTORIES (split during an earlier re-clone).
   Cross-branch file sharing: `git checkout origin/<branch> -- <files>` (not pull/merge).
   Commit format: [PHASE][PERSON] short description
```

---

## STA DEEP DIVE (Phase 4 reference)

### Setup Timing Analysis (Max Delay Check)
```
Data must arrive BEFORE next clock edge.
Slack = Required - Arrival ≥ 0 → MET
Example: arrival 2.87 ns, required 9.42 ns → slack +6.55 ns
```

### Hold Timing Analysis (Min Delay Check)
```
Data must stay stable AFTER clock edge.
Pre-CTS hold violations are normal — fixed in PnR.
Example: arrival 0.33 ns, required 0.47 ns → slack −0.14 ns (fixed in PnR)
```

### Key Terms
| Term | Meaning |
|------|---------|
| **Cap** | Capacitive load seen by cell |
| **Slew** | Signal transition time (0→1) |
| **Delay** | Gate/wire delay of that stage |
| **Time** | Cumulative arrival time |
| **Skew** | Clock arrival difference at flops |
| **TNS** | Total Negative Slack (0 = no violations) |
| **WNS** | Worst Negative Slack |

---

## KEY LEARNINGS (Phases 1–8)

- **Phase 1:** PDK, tools, open-source EDA ecosystem
- **Phase 2:** RTL, pipelining, testbenches, simulation
- **Phase 3:** Synthesis, gate-level netlist, standard cells
- **Phase 4:** Setup/hold timing, slack, critical path, SDC
- **Phase 5:** Die vs core, utilization, PDN, aspect ratio
- **Phase 6:** Placement, CTS, clock skew, automatic hold-fixing
- **Phase 7:** Routing, DRC/LVS/Antenna, SPEF/SDF, GDS export
- **Phase 8:** Interview prep, project presentation, resume bullets

---

## NEXT SESSION INSTRUCTIONS

### PROJECT STATUS: ✅ COMPLETE (Phases 1–8)
```
WHAT'S DONE: Full RTL→GDSII, tapeout-clean, published (feature/pnr-gds + tag v1.0-tapeout)
             Interview prep complete (10 Q&A + deep questions)
             Project summary created (docs/project_summary.md)
             Resume bullet points ready
NEXT:        Mock interviews, apply for jobs, present to professors
```

---

## LAST UPDATED
```
Updated by:   Person A (Nandhika) + Person B (Akif)
Date & Time:  2026-07-25
Summary:      ✅ PROJECT COMPLETE — ALL 8 PHASES FINISHED
              Phase 1: Setup ✓ | Phase 2: RTL ✓ | Phase 3: Synthesis ✓ | Phase 4: STA ✓
              Phase 5: Floorplan ✓ | Phase 6: Placement+CTS ✓ | Phase 7: Routing+GDS ✓
              Phase 8: Final Analysis + Interview Prep ✓
              Ready for VLSI Physical Design interviews at Intel, TSMC, NVIDIA, Qualcomm!
```
