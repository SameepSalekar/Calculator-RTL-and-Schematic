# Proteus: Final Project Release

## 1. Overview

Proteus is a hardware-based scientific calculator implemented in Verilog HDL and designed for the Digilent Basys 3 FPGA development board.

The project integrates numerical input processing, mathematical expression evaluation, multiple arithmetic representations, sequential and combinational datapaths, finite state machines, and peripheral communication within a unified digital hardware architecture.

Mathematical expressions are processed directly through dedicated RTL circuitry without relying on a software processor.

This directory establishes the documented production RTL release of Proteus and consolidates its synthesizable Verilog modules, system-level verification, structural architecture, engineering reports, and operating instructions.

## 2. Principal Features

- Signed and unsigned integer arithmetic.
- Fixed-point arithmetic with configurable fractional precision.
- IEEE 754 binary16 floating-point arithmetic.
- Stack-based mathematical expression evaluation.
- Mathematical operator precedence and parenthesis handling.
- Support for expressions containing up to 32 tokens.
- Support for up to six numerical operands.
- Support for up to three parenthesis pairs.
- Sequential multiplication, division, and square-root computation.
- Accumulation and multiply-accumulate datapaths.
- Running-product arithmetic hardware.
- Binary16-to-binary32 numerical conversion.
- Extended-precision accumulation.
- Numerical encoding and arithmetic error handling.
- Matrix keypad scanning and debouncing.
- Expression editing and cancellation.
- Seven-segment display control.
- LCD expression and result presentation.
- LCD communication through an I2C interface.
- Numerical mode and operation indication.

The internal arithmetic architecture incorporates additional computational capabilities that are not necessarily exposed directly through the mathematical expression-entry interface.

## 3. Hardware and Design Specifications

| Parameter | Specification |
|---|---|
| Development Board | Digilent Basys 3 |
| FPGA Family | Xilinx Artix-7 |
| FPGA Device | xc7a35tcpg236-1 |
| Hardware Description Language | Verilog HDL |
| Development Environment | Vivado 2026.1 |
| Synthesis Top | Basys3_top |
| System Integration Module | topModule |
| Intended Operating Frequency | 100 MHz |
| Intended Clock Period | 10.000 ns |
| Production RTL Modules | 62 |
| Default Arithmetic Width | 8 bits |
| Fixed-Point Fractional Bits | 4 |
| Fixed-Point Numerical Resolution | 0.0625 |
| Floating-Point Representation | IEEE 754 Binary16 |
| System Result Width | 32 bits |
| Expression Storage Width | 160 bits |
| Expression Token Width | 5 bits |
| Maximum Expression Capacity | 32 tokens |
| Maximum Numerical Operands | 6 |
| Maximum Parenthesis Pairs | 3 |
| Keypad Configuration | 4-by-4 Matrix |
| Seven-Segment Display | Four Digits |
| LCD Character Positions per Row | 20 |
| LCD Communication Protocol | I2C |
| LED Output Width | 16 bits |

## 4. System Architecture

The Proteus architecture is organized into eight principal functional categories.

| Subsystem | Responsibility | RTL Modules |
|---|---|---:|
| System Integration | FPGA-level integration, clock and reset management | 3 |
| Keypad and Expression Processing | User input, token storage, numerical conversion, and expression evaluation | 5 |
| Arithmetic Control and Status | Request management, execution sequencing, result handling, and error management | 6 |
| Integer Arithmetic | Signed and unsigned integer computation | 6 |
| Fixed-Point Arithmetic | Fractional numerical computation and numerical scaling | 4 |
| Floating-Point Arithmetic | Binary16 arithmetic and extended-precision accumulation | 20 |
| Shared Arithmetic Components | Addition, subtraction, comparison, multiplication, and division | 12 |
| Display and Peripheral Communication | Result formatting, display control, and I2C communication | 6 |
| Total | Production RTL Hierarchy | 62 |

The production architecture follows a hierarchical RTL design methodology in which specialized hardware modules are integrated through dedicated control and datapath interfaces.

### 4.1 System Integration

Basys3_top establishes the FPGA-level interface between the integrated calculator and the external hardware peripherals.

The topModule module integrates the keypad interface, expression-processing architecture, arithmetic core, display circuitry, and peripheral communication modules.

### 4.2 Expression Processing

The expression-processing architecture converts keypad interactions into mathematical tokens stored within a 160-bit expression buffer.

ExpressionEvaluator processes numerical literals, mathematical operators, operator precedence, and parenthesized subexpressions.

Numerical operands are converted into the representation required by the selected arithmetic mode.

The expression evaluator issues arithmetic requests to ProteusArithmeticCore and manages the intermediate results required for multi-operand expression evaluation.

### 4.3 Arithmetic Architecture

ProteusArithmeticCore coordinates arithmetic request capture, execution sequencing, numerical mode selection, arithmetic result capture, and error management.

Dedicated integer, fixed-point, and floating-point arithmetic engines implement the corresponding numerical operations.

The arithmetic architecture incorporates combinational arithmetic units, sequential computation units, register-based storage, dedicated control circuitry, and operation-specific result selection.

### 4.4 Peripheral Architecture

The peripheral architecture integrates:

- Matrix keypad scanning and debouncing.
- Numerical result formatting.
- Seven-segment display multiplexing.
- LCD initialization and transaction sequencing.
- LCD character index management.
- LCD execution delay management.
- I2C bit and communication phase sequencing.
- Numerical mode and operation indication.

### 4.5 Architectural Diagrams

The SystemArchitecture directory contains eight architectural diagrams.

| Diagram | Description |
|---|---|
| SystemArchitecture.png | Overall hierarchical calculator architecture |
| Basys3_top.png | FPGA-level peripheral interface mapping |
| ExpressionProcessing.png | Expression storage, conversion, and evaluation architecture |
| ProteusArithmeticCore.png | Arithmetic request, execution, and result architecture |
| IntegerDatapath.png | Integer arithmetic engine structure |
| FixedPointDatapath.png | Fixed-point arithmetic engine structure |
| FP16Datapath.png | Floating-point arithmetic engine structure |
| DisplayArchitecture.png | Seven-segment, LCD, I2C, and LED architecture |

The diagrams illustrate principal module relationships, functional organization, and data propagation rather than exhaustive signal-level or physical FPGA connectivity.

## 5. Numerical Capabilities

Proteus incorporates three principal numerical representations.

| Numerical Mode | Representation |
|---|---|
| Integer | Signed and unsigned binary integers |
| Fixed-Point | Parameterized scaled binary representation |
| Floating-Point | IEEE 754 Binary16 |

The expression-entry interface supports the following mathematical operations.

| Operation | Mathematical Representation |
|---|---|
| Addition | A + B |
| Subtraction | A - B |
| Multiplication | A * B |
| Division | A / B |
| Greater-Than Comparison | A > B |
| Less-Than Comparison | A < B |
| Square Root | sqrt(A) |
| Unary Negation | -A |
| Parenthesized Expression | (Expression) |

The internal arithmetic engines additionally incorporate accumulation, wide accumulation, multiply-accumulate, running-product, numerical conversion, and other operation-specific hardware.

Numerical behavior is subject to the representation range, precision, rounding behavior, and result width of the selected arithmetic mode.

## 6. System-Level Functional Verification

The integrated calculator was exercised using a self-checking Verilog testbench that stimulates the production system integration RTL through simulated matrix keypad interactions.

The verification process includes mathematical expression entry, numerical mode selection, arithmetic execution, operator precedence, parenthesis handling, error detection, expression editing, and reset recovery.

### 6.1 Verification Environment

| Parameter | Configuration |
|---|---|
| Testbench | topModule_TB.v |
| Device Under Test | topModule |
| Simulation Environment | Vivado Behavioral Simulation |
| Simulation Clock Frequency | 1 MHz |
| Simulation Clock Period | 1000 ns |
| Arithmetic Width | 8 bits |
| Fractional Width | 4 bits |
| Result Width | 32 bits |
| Keypad Interface | Behavioral Matrix Keypad Model |
| LCD Communication | Modeled I2C Acknowledgment |

The behavioral simulation uses a reduced clock frequency for the testbench configuration.

This simulation configuration does not replace the intended production operating frequency of 100 MHz.

### 6.2 Regression Results

| Verification Metric | Result |
|---|---:|
| Numbered Test Scenarios | 21 |
| Passed Scenarios | 21 |
| Failed Scenarios | 0 |
| Passed Verification Checks | 664 |
| Failed Verification Checks | 0 |
| Total Verification Checks | 664 |
| Check Success Rate | 100% |
| System Integration Regression | PASSED |

The recorded system-level regression concludes with the following summary:

    ==================================================
    PROTEUS SYSTEM INTEGRATION VERIFICATION
    ==================================================
    Numbered Tests : 21
    Passed Checks  : 664
    Failed Checks  : 0
    SYSTEM INTEGRATION VERIFICATION PASSED
    ==================================================

### 6.3 Verification Coverage

| Test | Verification Scenario | Status |
|---:|---|---|
| 1 | System Reset and LCD Initialization | PASSED |
| 2 | Integer Addition | PASSED |
| 3 | Integer Subtraction | PASSED |
| 4 | Integer Multiplication | PASSED |
| 5 | Integer Division | PASSED |
| 6 | Operator Precedence | PASSED |
| 7 | Parenthesized Expression | PASSED |
| 8 | Nested Parenthesized Expression | PASSED |
| 9 | Signed Integer Arithmetic | PASSED |
| 10 | Square-Root Operation | PASSED |
| 11 | Greater-Than Comparison | PASSED |
| 12 | Less-Than Comparison | PASSED |
| 13 | Fixed-Point Addition | PASSED |
| 14 | Floating-Point Addition | PASSED |
| 15 | Division-by-Zero Error Handling | PASSED |
| 16 | Numerical Encoding Error Handling | PASSED |
| 17 | Unmatched Parenthesis Error Handling | PASSED |
| 18 | Expression Cancellation | PASSED |
| 19 | Expression Correction | PASSED |
| 20 | Maximum-Capacity Expression | PASSED |
| 21 | Reset Recovery | PASSED |

### 6.4 Maximum Expression Capacity

The complete 32-token expression storage and evaluation path was successfully exercised during system-level verification.

The verification process identified token-address width limitations in the expression storage and retrieval logic.

The affected production modules were:

- UserInterfaceController.v
- ExpressionEvaluator.v

The corrected implementations explicitly widen the token-address calculation to preserve valid bit offsets across the complete 160-bit expression buffer.

The maximum-capacity regression evaluates the following mathematical expression:

    (000000000001+000000000002)+0003

| Token Category | Count |
|---|---:|
| Numerical Digits | 28 |
| Addition Operators | 2 |
| Opening Parentheses | 1 |
| Closing Parentheses | 1 |
| Total Tokens | 32 |

Expected Mathematical Result:

    6

The corrected production RTL successfully evaluated the maximum-capacity expression without reducing its supported expression length.

### 6.5 Regression Improvement

| Verification Metric | Initial Regression | Corrected Regression |
|---|---:|---:|
| Numbered Test Scenarios | 21 | 21 |
| Passed Verification Checks | 641 | 664 |
| Failed Verification Checks | 23 | 0 |
| Total Verification Checks | 664 | 664 |
| Check Success Rate | 96.54% | 100.00% |
| Regression Status | FAILED | PASSED |

The corrected regression resolves the failures associated with the maximum-capacity expression scenario.

The reported check success rate applies to the executed verification checks rather than exhaustive functional coverage.

## 7. Archived Engineering Results

The Reports directory preserves the original Vivado-generated reports from an earlier synthesis and implementation run.

The archived implementation uses a 25 MHz clock constraint and predates the final corrected production RTL configuration.

The engineering results provide a baseline for FPGA resource utilization, implementation, timing analysis, and estimated power consumption.

### 7.1 FPGA Resource Utilization

| Resource | Post-Synthesis | Post-Placement |
|---|---:|---:|
| Slice LUTs | 6307 | 6236 |
| LUTs as Logic | 6255 | 6184 |
| LUTs as Memory | 52 | 52 |
| Slice Registers | 2963 | 2963 |
| CARRY4 Primitives | 329 | 329 |
| DSP Blocks | 0 | 0 |
| Block RAM Tiles | 0 | 0 |

### 7.2 Post-Placement Resource Distribution

| Resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 6236 | 20800 | 29.98% |
| Slice Registers | 2963 | 41600 | 7.12% |
| Occupied Slices | 1944 | 8150 | 23.85% |
| CARRY4 Primitives | 329 | 8150 | 4.04% |
| Bonded IOBs | 41 | 106 | 38.68% |
| Global Clock Buffers | 1 | 32 | 3.13% |
| DSP Blocks | 0 | 90 | 0.00% |
| Block RAM Tiles | 0 | 50 | 0.00% |

The archived implementation utilizes approximately 30% of the available LUT resources and approximately 7% of the available registers.

The reported LUT count decreases by 71 between synthesis and placement, corresponding to an approximate reduction of 1.13%.

The archived implementation does not utilize dedicated DSP blocks or block RAM tiles.

### 7.3 Routing Results

| Routing Metric | Result |
|---|---:|
| Total Logical Nets | 11645 |
| Routable Nets | 7987 |
| Fully Routed Nets | 7987 |
| Nets with Routing Errors | 0 |
| Routable Net Completion | 100% |

All routable nets were successfully routed in the archived implementation.

### 7.4 Timing Analysis

| Timing Metric | Result |
|---|---:|
| Archived Clock Frequency | 25 MHz |
| Archived Clock Period | 40.000 ns |
| Worst Negative Slack | +22.783 ns |
| Total Negative Slack | 0.000 ns |
| Failing Setup Endpoints | 0 |
| Worst Hold Slack | +0.034 ns |
| Total Hold Slack | 0.000 ns |
| Failing Hold Endpoints | 0 |
| Worst Pulse Width Slack | +18.750 ns |

The archived implementation satisfies its analyzed setup, hold, and pulse width timing requirements.

External input and output timing constraint coverage remains incomplete.

The archived timing results do not establish timing closure for the final production RTL at the intended 100 MHz operating frequency.

### 7.5 Power Estimation

| Power Component | Estimated Power |
|---|---:|
| Device Static Power | 70 mW |
| Dynamic Power | 10 mW |
| Total On-Chip Power | 80 mW |
| Overall Estimation Confidence | Low |

The archived power estimate is based on the implemented netlist, device models, clock constraints, and available switching activity information.

The reported power consumption represents a preliminary engineering estimate rather than measured hardware power consumption.

### 7.6 Design Rule and Methodology Status

The archived engineering reports identify unresolved design rule checks associated with:

- Unspecified I/O standards.
- Unconstrained logical ports.
- Missing configuration voltage properties.

The methodology reports additionally identify LUT-based small multipliers and incomplete external timing constraints.

These issues require engineering review before final hardware deployment.

### 7.7 Clock Configuration Distinction

| Configuration | Frequency | Clock Period | Status |
|---|---:|---:|---|
| System-Level Behavioral Simulation | 1 MHz | 1000 ns | PASSED |
| Archived FPGA Implementation | 25 MHz | 40 ns | Timing Constraints Met |
| Intended Production Implementation | 100 MHz | 10 ns | PENDING |

These configurations represent separate engineering and verification environments.

Successful behavioral simulation does not establish physical timing closure.

Successful archived timing analysis at 25 MHz does not establish timing closure at 100 MHz.

## 8. Release Directory Organization

The final release is organized according to the following documentation and engineering structure.

| Directory or File | Purpose |
|---|---|
| README.md | Production release overview and engineering summary |
| RTL | Synthesizable production Verilog modules |
| Testbenches | System-level functional verification |
| SimulationResults | Regression results and simulation waveforms |
| SystemArchitecture | Structural RTL diagrams and architecture documentation |
| Reports | Synthesis, implementation, timing, power, and design rule reports |
| UserManual.md | Calculator operation and usage instructions |
| ReleaseNotes.md | Release achievements, RTL corrections, verification results, and engineering limitations |

### 8.1 Release Directory Structure

    FinalProjectRelease/
    |
    |-- README.md
    |
    |-- RTL/
    |   |-- README.md
    |   `-- 62 production Verilog source files
    |
    |-- Testbenches/
    |   |-- README.md
    |   `-- topModule_TB.v
    |
    |-- SimulationResults/
    |   |-- README.md
    |   |-- RegressionSummary.txt
    |   |-- simulate.log
    |   |-- topModule_TB_behav.wcfg
    |   |-- topModule_TB_behav.7z.001
    |   |-- topModule_TB_behav.7z.002
    |   |-- topModule_TB_behav.7z.003
    |   `-- topModule_TB_behav.7z.004
    |
    |-- SystemArchitecture/
    |   |-- README.md
    |   |-- SystemArchitecture.png
    |   |-- Basys3_top.png
    |   |-- ExpressionProcessing.png
    |   |-- ProteusArithmeticCore.png
    |   |-- IntegerDatapath.png
    |   |-- FixedPointDatapath.png
    |   |-- FP16Datapath.png
    |   `-- DisplayArchitecture.png
    |
    |-- Reports/
    |   |-- README.md
    |   |-- Basys3_top_utilization_synth.rpt
    |   |-- Basys3_top_utilization_placed.rpt
    |   |-- Basys3_top_control_sets_placed.rpt
    |   |-- Basys3_top_io_placed.rpt
    |   |-- Basys3_top_route_status.rpt
    |   |-- Basys3_top_clock_utilization_routed.rpt
    |   |-- Basys3_top_timing_summary_routed.rpt
    |   |-- Basys3_top_power_routed.rpt
    |   |-- Basys3_top_drc_opted.rpt
    |   |-- Basys3_top_drc_routed.rpt
    |   |-- Basys3_top_methodology_drc_routed.rpt
    |   `-- Basys3_top_bus_skew_routed.rpt
    |
    |-- UserManual.md
    |
    `-- ReleaseNotes.md

### 8.2 Release File Inventory

| Directory or File | File Count |
|---|---:|
| Main README.md | 1 |
| RTL | 63 |
| Testbenches | 2 |
| SimulationResults | 8 |
| SystemArchitecture | 9 |
| Reports | 13 |
| UserManual.md | 1 |
| ReleaseNotes.md | 1 |
| Total | 98 |

The production release consolidates the RTL source files and their supporting engineering documentation without duplicating unnecessary intermediate Vivado-generated project files.

## 9. Reproducing the Behavioral Verification

The released RTL and system-level testbench provide the source files required to reconstruct the documented behavioral simulation environment.

The general reproduction procedure is:

1. Create a Vivado RTL project.
2. Select the xc7a35tcpg236-1 FPGA device.
3. Add the 62 production Verilog source files from the RTL directory.
4. Set Basys3_top as the synthesis top module.
5. Add topModule_TB.v as a simulation source.
6. Set topModule_TB as the simulation top module.
7. Launch behavioral simulation.
8. Allow the complete system-level regression to execute.
9. Inspect the simulation console for the final verification summary.
10. Compare the resulting verification counts against RegressionSummary.txt.

The documented reference regression contains 21 numbered test scenarios, 664 passed verification checks, and zero failed verification checks.

### 9.1 Recorded Waveform Inspection

The SimulationResults directory preserves the original waveform configuration and compressed waveform database.

The waveform database is divided into four archive volumes to accommodate repository file-size requirements.

All four archive volumes are required to reconstruct the original waveform database.

The extracted waveform database and its associated waveform configuration can be inspected using the compatible Vivado simulation environment.

Recorded waveform inspection and execution of a new behavioral regression are separate verification activities.

## 10. Engineering Verification Status

| Engineering Milestone | Status |
|---|---|
| Integrated Production RTL | COMPLETED |
| Production RTL Organization | COMPLETED |
| Expression Token-Addressing Correction | COMPLETED |
| System-Level Behavioral Simulation | PASSED |
| Maximum Expression Capacity Verification | PASSED |
| Simulation Waveform Generation | COMPLETED |
| System Architecture Documentation | COMPLETED |
| Archived Synthesis | COMPLETED |
| Archived Implementation | COMPLETED |
| Archived 25 MHz Timing Analysis | PASSED |
| Archived Power Estimation | COMPLETED |
| Engineering Report Documentation | COMPLETED |
| User Manual | COMPLETED |
| Release Notes | COMPLETED |
| Final Board-Specific Constraints | PENDING |
| Final External Timing Constraint Verification | PENDING |
| Final Synthesis of Corrected RTL | PENDING |
| Final Implementation at 100 MHz | PENDING |
| Setup and Hold Timing Closure at 100 MHz | PENDING |
| Updated Power Estimation | PENDING |
| Final Bitstream Generation | PENDING |
| Physical Hardware Validation | PENDING |

The archived synthesis and implementation reports represent an earlier engineering baseline and must not be interpreted as final implementation results for the corrected production RTL.

## 11. Deferred Hardware Deliverables

The following hardware deployment deliverables are intentionally excluded from the current documented RTL release.

| Deferred Deliverable | Purpose |
|---|---|
| Constraints | Final FPGA pin assignments, electrical configuration, and timing constraints |
| Bitstream | Final FPGA programming file |
| HardwareDemonstration | Physical calculator operation and hardware verification |

These deliverables require completion of the remaining implementation and physical hardware validation activities.

The absence of these deliverables does not invalidate the recorded behavioral verification results.

However, the current release must not be interpreted as a fully validated physical FPGA calculator.

## 12. Verification Scope and Limitations

Successful behavioral simulation establishes functional correctness for the exercised verification scenarios.

It does not independently establish:

- Exhaustive arithmetic correctness.
- Exhaustive mathematical expression coverage.
- Complete IEEE 754 compliance.
- Complete LCD character presentation correctness.
- Physical matrix keypad operation.
- Physical I2C communication reliability.
- Electrical compatibility with external peripherals.
- Post-implementation functional correctness.
- Timing closure at the intended operating frequency.
- Successful physical FPGA operation.

The archived engineering reports establish resource utilization, implementation, timing, and power estimation results for an earlier design configuration.

The reported power consumption is an estimate with a low overall confidence level.

The production RTL remains subject to final synthesis, implementation, timing analysis, and physical hardware verification.

## 13. Release Objective

The objective of this release is to establish a documented and behaviorally verified FPGA calculator RTL milestone.

The release consolidates digital system design, arithmetic architecture, numerical representation, mathematical expression processing, hardware description, verification methodology, resource analysis, and archived physical implementation results into a unified engineering project.

The production design contains 62 Verilog modules and is supported by a successful system-level regression consisting of 21 numbered test scenarios and 664 verification checks without reported failures.

The accompanying architectural diagrams, simulation results, engineering reports, user manual, and release notes document the organization, operation, verification, and limitations of the calculator.

Final implementation at 100 MHz, hardware-ready bitstream generation, and physical FPGA validation remain subsequent engineering milestones.
