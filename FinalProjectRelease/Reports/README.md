# Proteus Engineering Reports

## 1. Report provenance

The December 3 bus skew, optimized DRC, routed DRC and route status reports have been transferred from the original archive. The remaining eight report files are the November 29 baseline until replaced. The final results below were extracted from the December 3 archive. Do not interpret older report files as evidence of the newer implementation.

## 2. Final implementation configuration

| Parameter | Configuration |
|---|---|
| Development board | Digilent Basys 3 |
| FPGA | xc7a35tcpg236-1 |
| Tool | Vivado 2026.1 |
| Top | Basys3_top |
| Clock | sys_clk_pin |
| Clock period | 10.000 ns |
| Clock frequency | 100 MHz |
| Timing report date | December 3, 2026, 20:02:23 |
| Implementation | Routed |

## 3. Post-placement resource utilization

| Resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 6619 | 20800 | 31.82% |
| Slice registers | 3695 | 41600 | 8.88% |

The final synthesis report also records zero DSP blocks and zero block RAM tiles.

## 4. Routing and timing

| Metric | Result |
|---|---:|
| Logical nets | 12925 |
| Routable nets | 8890 |
| Fully routed nets | 8890 |
| Nets with routing errors | 0 |

| Timing check | Worst slack (ns) | Total violation (ns) | Failing endpoints | Total endpoints |
|---|---:|---:|---:|---:|
| Setup | +0.161 | 0.000 | 0 | 10401 |
| Hold | +0.014 | 0.000 | 0 | 10401 |
| Pulse width | +3.750 | 0.000 | 0 | 3800 |

The final routed timing report states that all user-specified timing constraints are met. This establishes timing closure for the specified 100 MHz constraints, not complete external interface timing coverage.

## 5. Design rules and methodology

The final routed DRC report records zero checks found. The methodology report records 22 SYNTH-9 small-multiplier warnings and 41 TIMING-18 missing input or output delay warnings. No bus skew constraints are defined.

## 6. Estimated power

The final routed power report estimates total on-chip power at 0.119 W with low confidence. This is a model-based estimate, not a physical board measurement.

## 7. Report inventory

| Report | Purpose |
|---|---|
| Basys3_top_utilization_synth.rpt | Synthesis utilization |
| Basys3_top_utilization_placed.rpt | Placement utilization |
| Basys3_top_control_sets_placed.rpt | Control sets |
| Basys3_top_io_placed.rpt | I/O placement |
| Basys3_top_route_status.rpt | Routing completion |
| Basys3_top_clock_utilization_routed.rpt | Clock resources |
| Basys3_top_timing_summary_routed.rpt | Static timing |
| Basys3_top_power_routed.rpt | Estimated power |
| Basys3_top_drc_opted.rpt | Optimized design rules |
| Basys3_top_drc_routed.rpt | Routed design rules |
| Basys3_top_methodology_drc_routed.rpt | Methodology checks |
| Basys3_top_bus_skew_routed.rpt | Bus skew |

## 8. Verification limitations

The December 3 reports document successful synthesis, placement, routing and timing analysis. External timing coverage remains incomplete. Hardware-ready bitstream verification, independent reproduction from the repository and physical FPGA/peripheral validation have not been established by this documentation. Original Vivado reports must be preserved without manual editing.
