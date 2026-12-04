# Proteus: Final Project Release

## 1. Overview

Proteus is a synthesizable FPGA calculator integrating keypad-driven mathematical expressions, integer and fixed-point arithmetic, IEEE 754 binary16 arithmetic, and decimal display output. The production design targets the Digilent Basys 3 board and Artix-7 xc7a35tcpg236-1 FPGA using Vivado 2026.1.

## 2. Design specifications

| Parameter | Configuration |
|---|---|
| Synthesis top | Basys3_top |
| Integration module | topModule |
| Arithmetic width | 8 bits |
| Fixed-point fractional width | 4 bits |
| Floating-point format | Binary16 |
| Result bus | 32 bits |
| Expression storage | 160 bits |
| Expression capacity | 32 five-bit tokens |
| Numerical literals | Up to 6 |
| Parenthesis pairs | Up to 3 |
| LCD result buffer | 12 ASCII characters |
| Seven-segment display | Four digits |

## 3. Architecture and capabilities

MatrixKeypadScanner and KeypadDebouncer supply key events to UserInterfaceController. ExpressionEvaluator converts literals using SequentialOperandEntry, manages precedence and stacks, and issues reductions to ProteusArithmeticCore. The arithmetic core integrates integer, fixed-point and FP16 engines.

The keypad interface supports addition, subtraction, multiplication, division, square root, unary negation, comparisons and parentheses. Internal engines also implement accumulation and running-product capabilities that are not necessarily exposed through the keypad.

DecimalResultFormatter converts the final native result into decimal ASCII. The LCD coordinator presents the signed text; the internal seven-segment formatter presents the magnitude and LED15 indicates negative results. Comparison results display as Boolean 0 or 1 independently of numerical mode. Integer and fixed-point decimal formatting uses the low eight result bits. Excess fractional display digits are truncated; unsupported seven-segment formats produce EEEE.

## Engineering results

| Metric | Final result |
|---|---:|
| Production Verilog source files | 62 |
| Shared Verilog headers | 2 |
| Behavioral scenarios | 40 |
| Passing checks | 2097 |
| Failing checks | 0 |
| Implementation clock | 100 MHz |
| Worst setup slack | +0.161 ns |
| Worst hold slack | +0.014 ns |
| Worst pulse-width slack | +3.750 ns |
| Failing constrained timing endpoints | 0 |
| Post-placement LUTs | 6619 / 20800 (31.82%) |
| Post-placement registers | 3695 / 41600 (8.88%) |

The behavioral results are recorded in FinalProjectRelease/SimulationResults/RegressionSummary.txt. The December 3 implementation results are summarized in FinalProjectRelease/Reports/README.md; four original final Vivado reports have been transferred; eight baseline report files still need replacement. Timing closure applies to the specified constraints, not complete external I/O timing coverage.

## Release organization

| Directory or file | Purpose |
|---|---|
| RTL | Authoritative production RTL and shared headers |
| Testbenches | System-level self-checking verification |
| SimulationResults | Regression summary, log and waveform artifacts |
| SystemArchitecture | Architecture diagrams and PlantUML sources |
| Reports | Implementation documentation and archived reports |
| UserManual.md | Keypad operation and display behavior |
| ReleaseNotes.md | Production changes and verification status |

## Reproducing behavioral verification

Create a Vivado RTL project targeting xc7a35tcpg236-1. Add the 62 production Verilog files and make the two shared headers available on the include path. Set Basys3_top as synthesis top and topModule_TB as simulation top. Run the behavioral regression to completion and compare its summary with the recorded 40 scenarios and 2097 passing checks. Inspect the waveform archive using all matching volumes and the compatible Vivado version.

## Verification scope

Behavioral simulation uses a 1 MHz testbench clock and checks the exercised keypad, expression, arithmetic, decimal ASCII, LCD character transactions, seven-segment formatted digits and masks, and LED15 behavior. It is not exhaustive arithmetic or IEEE 754 certification, physical I2C verification or physical segment-pin decoding. Independent repository reproduction, final bitstream verification and physical board validation remain pending.

Updated PlantUML sources describe the production architecture and affected FSMs. Updated PNG exports have been rendered and committed; older differently named exports are historical. Standalone component development and verification records are retained.
