# PROTEUS | FPGA Calculator

Proteus is a Verilog RTL calculator targeting the Digilent Basys 3 Artix-7 FPGA. The repository documents the development of reusable arithmetic hardware, sequential control, numerical representation, expression evaluation and integrated peripheral interfaces, from standalone Logisim and RTL studies to the production calculator.

## Project highlights

- Integer, fixed-point and IEEE 754 binary16 arithmetic engines.
- Keypad-driven expression evaluation with operator precedence, parentheses and comparisons.
- Up to 32 expression tokens, six numerical literals and three parenthesis pairs.
- Decimal ASCII result conversion, LCD transactions, four-digit seven-segment formatting and negative-result indication.
- Self-checking system integration regression and FPGA implementation analysis.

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

## Repository organization

FinalProjectRelease is the authoritative production implementation, including RTL, system testbench, simulation results, architecture documentation, reports, user manual and release notes.

FiniteStateMachine documents controller behavior. Counters and the standalone arithmetic and schematic directories preserve development and verification studies. Historical source copies and waveforms are not necessarily identical to the final production implementation.

## Verification scope

Behavioral simulation uses a 1 MHz testbench clock and checks the exercised keypad, expression, arithmetic, decimal ASCII, LCD character transactions, seven-segment formatted digits and masks, and LED15 behavior. It is not exhaustive arithmetic or IEEE 754 certification, physical I2C verification or physical segment-pin decoding. Independent repository reproduction, final bitstream verification and physical board validation remain pending.

Updated PlantUML sources describe the production architecture and affected FSMs. Updated PNG exports have been rendered and committed; older differently named exports are historical. Standalone component development and verification records are retained.
