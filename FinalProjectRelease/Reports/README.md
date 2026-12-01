# Proteus Engineering Reports

## 1. Overview

This directory contains the synthesis, implementation, timing, power, resource utilization, and design rule reports generated for the Proteus FPGA calculator using Vivado.

The reports document the translation of synthesizable Verilog RTL into FPGA logic resources, physical placement, programmable routing, timing analysis, and estimated power consumption.

The original Vivado-generated reports are preserved without modification to maintain the integrity of the engineering results.

## 2. Design Configuration

| Parameter | Configuration |
|---|---|
| Development board | Digilent Basys 3 |
| FPGA family | Xilinx Artix-7 |
| FPGA device | xc7a35tcpg236-1 |
| Speed grade | -1 |
| Development environment | Vivado 2026.1 |
| Synthesis top | Basys3_top |
| Report generation date | November 29, 2026 |
| Archived clock frequency | 25 MHz |
| Archived clock period | 40.000 ns |
| Intended operating frequency | 100 MHz |
| Intended clock period | 10.000 ns |
| Implementation state | Fully routed |

The archived reports correspond to an earlier implementation configuration using a 25 MHz timing constraint.

These reports provide an engineering baseline for resource utilization, physical implementation, timing behavior, and estimated power consumption. They do not establish timing closure for the final production RTL at 100 MHz.

## 3. Synthesis Analysis

Synthesis translates the Verilog RTL into a technology-mapped netlist consisting of FPGA-specific logic elements, registers, carry-chain resources, multiplexers, memory resources, and clocking primitives.

### 3.1 Post-Synthesis Resource Utilization

| Resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 6307 | 20800 | 30.32% |
| LUTs as Logic | 6255 | 20800 | 30.07% |
| LUTs as Memory | 52 | 9600 | 0.54% |
| Distributed RAM LUTs | 52 | 9600 | 0.54% |
| Slice Registers | 2963 | 41600 | 7.12% |
| Flip-Flops | 2963 | 41600 | 7.12% |
| Latches | 0 | 41600 | 0.00% |
| F7 Multiplexers | 115 | 16300 | 0.71% |
| F8 Multiplexers | 10 | 8150 | 0.12% |
| CARRY4 Primitives | 329 | 8150 | 4.04% |
| Block RAM Tiles | 0 | 50 | 0.00% |
| DSP Blocks | 0 | 90 | 0.00% |
| Bonded IOBs | 41 | 106 | 38.68% |
| BUFGCTRL | 1 | 32 | 3.13% |

### 3.2 Logic Resource Distribution

The synthesized architecture primarily utilizes LUT-based combinational logic and flip-flop-based sequential logic.

The 329 CARRY4 primitives provide dedicated carry-chain resources for arithmetic operations, including addition, subtraction, comparison, and other arithmetic computations.

The absence of inferred latches indicates that the archived synthesized netlist implements its storage elements using flip-flops rather than level-sensitive latches.

### 3.3 Memory Resource Utilization

The synthesized design utilizes 52 LUTs as distributed RAM.

No dedicated block RAM resources are utilized in the archived implementation.

### 3.4 DSP Resource Utilization

No dedicated DSP blocks are utilized in the archived synthesized design.

The arithmetic architecture is implemented using general-purpose FPGA logic resources, carry chains, registers, and associated routing resources.

This resource distribution does not independently establish that a LUT-based implementation is more efficient than an equivalent DSP-based implementation.

## 4. Implementation Analysis

Implementation transforms the synthesized netlist into a physically placed and routed FPGA design.

The implementation process includes logic optimization, placement, physical optimization, and routing.

### 4.1 Post-Placement Resource Utilization

| Resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 6236 | 20800 | 29.98% |
| LUTs as Logic | 6184 | 20800 | 29.73% |
| LUTs as Memory | 52 | 9600 | 0.54% |
| Slice Registers | 2963 | 41600 | 7.12% |
| Occupied Slices | 1944 | 8150 | 23.85% |
| CARRY4 Primitives | 329 | 8150 | 4.04% |
| F7 Multiplexers | 115 | 16300 | 0.71% |
| F8 Multiplexers | 10 | 8150 | 0.12% |
| Block RAM Tiles | 0 | 50 | 0.00% |
| DSP Blocks | 0 | 90 | 0.00% |
| Bonded IOBs | 41 | 106 | 38.68% |
| BUFGCTRL | 1 | 32 | 3.13% |

### 4.2 Physical Slice Distribution

| Slice Type | Occupied |
|---|---:|
| SLICEL | 1321 |
| SLICEM | 623 |
| Total Occupied Slices | 1944 |

SLICEL resources provide general-purpose combinational and sequential logic.

SLICEM resources additionally support distributed memory and shift-register configurations.

The presence of occupied SLICEM resources does not imply that every occupied SLICEM is configured as distributed memory.

### 4.3 Synthesis and Placement Comparison

| Resource | Post-Synthesis | Post-Placement | Change |
|---|---:|---:|---:|
| Slice LUTs | 6307 | 6236 | -71 |
| LUTs as Logic | 6255 | 6184 | -71 |
| LUTs as Memory | 52 | 52 | 0 |
| Slice Registers | 2963 | 2963 | 0 |
| CARRY4 Primitives | 329 | 329 | 0 |
| F7 Multiplexers | 115 | 115 | 0 |
| F8 Multiplexers | 10 | 10 | 0 |
| DSP Blocks | 0 | 0 | 0 |
| Block RAM Tiles | 0 | 0 | 0 |

The reported LUT count decreases by 71 between synthesis and placement, corresponding to an approximate reduction of 1.13%.

The register count, distributed memory utilization, and carry-chain resource count remain unchanged.

The difference represents the cumulative effect of implementation-stage optimization and resource packing reflected in the two reports.

### 4.4 Control Set Analysis

| Metric | Count |
|---|---:|
| Total Control Sets | 168 |
| Minimum Number of Control Sets | 168 |
| Additional Control Sets from Synthesis Replication | 0 |
| Additional Control Sets from Physical Synthesis Replication | 0 |
| Unused Register Locations in Slices Containing Registers | 565 |

A control set represents a combination of clock, clock-enable, and set/reset control signals associated with sequential storage elements.

Control set diversity influences the ability of the implementation tools to pack registers into shared FPGA slices.

### 4.5 Routing Analysis

| Routing Metric | Count |
|---|---:|
| Total Logical Nets | 11645 |
| Nets Not Requiring Routing | 3658 |
| Internally Routed Nets | 3623 |
| Nets Without Loads | 35 |
| Routable Nets | 7987 |
| Fully Routed Nets | 7987 |
| Nets with Routing Errors | 0 |
| Routable Net Completion | 100% |

All routable nets were successfully routed in the archived implementation.

Successful routing establishes physical connectivity within the implemented FPGA design but does not independently establish functional correctness, complete timing coverage, or physical board compatibility.

### 4.6 Clock Resource Utilization

| Clock Resource | Used | Available |
|---|---:|---:|
| BUFGCTRL | 1 | 32 |
| BUFH | 0 | 72 |
| BUFIO | 0 | 20 |
| BUFMR | 0 | 10 |
| BUFR | 0 | 20 |
| MMCM | 0 | 5 |
| PLL | 0 | 5 |

The archived implementation utilizes one global clock buffer.

No dedicated MMCM or PLL resources are utilized.

## 5. Timing Analysis

Static timing analysis evaluates signal propagation through the implemented FPGA design against the specified timing constraints.

The archived routed timing report uses a clock period of 40.000 ns, corresponding to a clock frequency of 25 MHz.

### 5.1 Clock Configuration

| Parameter | Value |
|---|---|
| Clock Name | clk |
| Clock Period | 40.000 ns |
| Clock Frequency | 25 MHz |
| Rising Edge | 0.000 ns |
| Falling Edge | 20.000 ns |
| Duty Cycle | 50% |

### 5.2 Setup Timing

| Metric | Result |
|---|---:|
| Worst Negative Slack (WNS) | +22.783 ns |
| Total Negative Slack (TNS) | 0.000 ns |
| Failing Setup Endpoints | 0 |
| Total Setup Endpoints | 8227 |

The positive worst setup slack indicates that the analyzed setup timing paths satisfy the archived clock constraint.

No setup timing violations are reported for the constrained endpoints.

### 5.3 Hold Timing

| Metric | Result |
|---|---:|
| Worst Hold Slack (WHS) | +0.034 ns |
| Total Hold Slack (THS) | 0.000 ns |
| Failing Hold Endpoints | 0 |
| Total Hold Endpoints | 8227 |

The positive worst hold slack indicates that the analyzed hold timing paths satisfy their timing requirements.

No hold timing violations are reported for the constrained endpoints.

### 5.4 Pulse Width Timing

| Metric | Result |
|---|---:|
| Worst Pulse Width Slack (WPWS) | +18.750 ns |
| Total Pulse Width Slack (TPWS) | 0.000 ns |
| Failing Pulse Width Endpoints | 0 |
| Total Pulse Width Endpoints | 3068 |

No pulse width timing violations are reported.

### 5.5 Timing Constraint Coverage

| Timing Check | Reported Count |
|---|---:|
| Register or Latch Pins Without Clocks | 0 |
| Register or Latch Pins with Constant Clocks | 0 |
| Unconstrained Internal Endpoints | 0 |
| Input Ports Without Input Delay | 7 |
| Ports Without Output Delay | 31 |
| Register or Latch Pins with Multiple Clocks | 0 |
| Combinational Loops | 0 |
| Latch Loops | 0 |

Although the analyzed internal timing paths satisfy the archived clock constraint, external input and output timing constraints remain incomplete.

The routed methodology report separately identifies 40 TIMING-18 warnings associated with missing input or output delay constraints.

The methodology warning count and the check_timing port counts are separate report metrics and should not be treated as interchangeable.

### 5.6 Timing Closure Status

| Timing Requirement | Status |
|---|---|
| Archived 25 MHz Setup Timing | PASSED |
| Archived 25 MHz Hold Timing | PASSED |
| Archived Pulse Width Timing | PASSED |
| Complete External I/O Timing Coverage | INCOMPLETE |
| Final 100 MHz Timing Closure | NOT ESTABLISHED |

The archived timing report states that all user-specified timing constraints are met.

This result applies only to the constraints present in the archived implementation.

A new synthesis and implementation run using the final production RTL and the intended 10.000 ns clock period is required to establish timing closure at 100 MHz.

## 6. Power Analysis

The routed power report estimates FPGA on-chip power consumption using the implemented netlist, device characterization models, clock constraints, environmental assumptions, and available switching activity information.

### 6.1 Estimated Power Consumption

| Power Component | Estimated Power |
|---|---:|
| Device Static Power | 0.070 W |
| Dynamic Power | 0.010 W |
| Total On-Chip Power | 0.080 W |

### 6.2 Power Distribution

| Power Component | Percentage of Total |
|---|---:|
| Device Static Power | 87.50% |
| Dynamic Power | 12.50% |

Device static power represents power consumption associated with the FPGA device independently of normal logic switching activity.

Dynamic power represents power consumption associated with switching activity in logic, registers, clock networks, routing resources, and input/output circuitry.

The percentages are calculated from the rounded power values provided by Vivado.

### 6.3 Thermal and Environmental Configuration

| Parameter | Reported Value |
|---|---|
| Device Grade | Commercial |
| Process Model | Typical |
| Ambient Temperature | 25.0 degrees Celsius |
| Estimated Junction Temperature | 25.4 degrees Celsius |
| Effective Thermal Resistance | 5.0 degrees Celsius per Watt |
| Reported Maximum Ambient Temperature | 84.6 degrees Celsius |
| Design Power Budget | Unspecified |

These thermal values are model-based estimates rather than measurements obtained from physical hardware.

### 6.4 Power Estimation Confidence

| Estimation Component | Confidence |
|---|---|
| Design Implementation State | High |
| Clock Node Activity | High |
| I/O Node Activity | Low |
| Internal Node Activity | Medium |
| Device Models | High |
| Overall Confidence | Low |

The archived power report does not incorporate a simulation activity file.

More than 75% of input activity specifications are missing, and less than 25% of internal node activity is user-specified.

Consequently, the estimated total on-chip power of 80 mW should be interpreted as a preliminary engineering estimate.

The reported power consumption does not represent measured FPGA board power, external peripheral power, or validated power consumption at the intended 100 MHz operating frequency.

## 7. Design Rule and Methodology Analysis

Design rule checks evaluate the implemented FPGA design against device-specific implementation requirements.

Methodology checks identify design practices, timing constraint deficiencies, and potential implementation concerns.

### 7.1 Design Rule Checks

| Rule | Severity | Description | Checks |
|---|---|---|---:|
| NSTD-1 | Critical Warning | Unspecified I/O Standard | 1 |
| UCIO-1 | Critical Warning | Unconstrained Logical Port | 1 |
| CFGBVS-1 | Warning | Missing Configuration Voltage Properties | 1 |
| Total | | | 3 |

The optimized and routed design rule reports identify the same three unresolved checks.

### 7.2 Physical I/O Constraint Status

| Constraint Metric | Count |
|---|---:|
| Total Logical Ports | 41 |
| Ports Without User-Assigned I/O Standards | 41 |
| Ports Without User-Assigned Physical Locations | 41 |

The archived implementation does not contain complete board-specific physical pin assignments or I/O standard definitions.

The required configuration voltage properties are also unspecified.

These issues must be resolved before generating a hardware-ready bitstream.

### 7.3 Methodology Checks

| Rule | Severity | Description | Checks |
|---|---|---|---:|
| SYNTH-9 | Warning | Small Multiplier | 22 |
| TIMING-18 | Warning | Missing Input or Output Delay | 40 |
| Total | | | 62 |

The SYNTH-9 warnings identify small multipliers implemented using LUT-based logic rather than dedicated DSP resources.

These warnings do not independently establish incorrect arithmetic behavior.

The TIMING-18 warnings identify incomplete external timing constraints that require further engineering review.

### 7.4 Bus Skew Analysis

The archived bus skew report indicates that no bus skew constraints are defined.

Consequently, the report does not establish compliance with any explicitly specified bus skew requirement.

## 8. Report Inventory

| Report | Engineering Purpose |
|---|---|
| Basys3_top_utilization_synth.rpt | Post-synthesis FPGA resource utilization |
| Basys3_top_utilization_placed.rpt | Post-placement FPGA resource utilization |
| Basys3_top_control_sets_placed.rpt | Sequential logic control set distribution |
| Basys3_top_io_placed.rpt | Implemented input/output resource information |
| Basys3_top_route_status.rpt | Routing completion and routing error analysis |
| Basys3_top_clock_utilization_routed.rpt | Clock network and clock resource utilization |
| Basys3_top_timing_summary_routed.rpt | Setup, hold, pulse width, and timing constraint analysis |
| Basys3_top_power_routed.rpt | Estimated power consumption and thermal analysis |
| Basys3_top_drc_opted.rpt | Design rule checks following logic optimization |
| Basys3_top_drc_routed.rpt | Design rule checks following routing |
| Basys3_top_methodology_drc_routed.rpt | Implementation methodology and constraint warnings |
| Basys3_top_bus_skew_routed.rpt | Bus skew constraint analysis |

The reports are maintained in their original Vivado-generated report format.

## 9. Engineering Observations

### 9.1 Resource Efficiency

The archived implementation utilizes approximately 30% of the available FPGA LUT resources and approximately 7% of the available registers.

The design occupies 1944 of the 8150 available FPGA slices.

These results indicate that the archived implementation fits within the target FPGA's reported logic and storage resource capacities.

### 9.2 Arithmetic Architecture

The arithmetic architecture utilizes LUT-based logic, dedicated carry-chain primitives, sequential arithmetic units, and register-based storage.

The archived implementation does not utilize dedicated DSP blocks or block RAM tiles.

### 9.3 Implementation Completion

All 7987 routable nets were successfully routed without reported routing errors.

The implemented design satisfies its archived 25 MHz setup, hold, and pulse width timing requirements.

### 9.4 Power Estimation

The estimated total on-chip power is 80 mW, with static power accounting for the majority of the reported consumption.

The low confidence level and incomplete switching activity information limit the conclusions that can be drawn from this estimate.

### 9.5 Remaining Engineering Requirements

Final hardware deployment requires:

- Complete board-specific physical pin assignments.
- Appropriate I/O standard definitions.
- Configuration voltage property definitions.
- Review and completion of external timing constraints.
- Synthesis using the final production RTL.
- Implementation using the intended 100 MHz clock constraint.
- Setup and hold timing verification.
- Updated power estimation using representative switching activity.
- Final design rule verification.
- Bitstream generation.
- Physical FPGA and peripheral validation.

## 10. Engineering Verification Status

| Engineering Activity | Status |
|---|---|
| Archived RTL Synthesis | COMPLETED |
| Archived Logic Optimization | COMPLETED |
| Archived Placement | COMPLETED |
| Archived Routing | COMPLETED |
| Archived 25 MHz Timing Analysis | PASSED |
| Archived Power Estimation | COMPLETED |
| Complete Physical I/O Constraints | PENDING |
| Complete External Timing Constraints | PENDING |
| Final Production RTL Synthesis | PENDING |
| Final 100 MHz Implementation | PENDING |
| Final 100 MHz Timing Closure | PENDING |
| Hardware-Ready Bitstream Generation | PENDING |
| Physical Hardware Validation | PENDING |

## 11. Scope and Limitations

The engineering reports document an archived synthesis and implementation run of the Proteus calculator.

The resource utilization, timing, routing, and power figures are extracted from the original Vivado-generated reports.

The archived implementation predates the final corrected production RTL configuration and should therefore be treated as an engineering baseline rather than final release certification.

Successful synthesis and routing do not independently establish complete functional correctness or hardware readiness.

The archived timing results do not establish timing closure at 100 MHz.

The archived power results are preliminary estimates rather than physical measurements.

Final implementation, constraint verification, bitstream generation, and physical hardware validation remain separate engineering activities.
