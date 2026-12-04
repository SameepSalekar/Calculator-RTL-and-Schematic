# Proteus Release Notes

## 1. Release overview

This release consolidates the production FPGA calculator RTL, system-level verification and implementation documentation for the Digilent Basys 3 Artix-7 target.

## 2. Production changes

| Area | Change |
|---|---|
| Expression processing | Corrected token addressing across the 160-bit buffer; added ResultIsComparison metadata |
| Decimal result conversion | Added DecimalResultFormatter with a twelve-character ASCII buffer |
| Seven-segment display | Added three-state decimal formatting inside topModule |
| LCD | Snapshot decimal result text and write a 20-character result row |
| LED indicators | LED15 indicates valid negative results |
| FP16 addition and subtraction | Use FP16AddSubClocked |
| FP16 multiplication | Separate normalization, rounding and packing stages |
| Source organization | 62 active Verilog files and two shared headers |

The expression interface supports up to 32 tokens, six numerical literals and three parenthesis pairs, with precedence-aware arithmetic and optional top-level comparison.

## 3. Regression evolution

| Metric | Earlier baseline | Final |
|---|---:|---:|
| Scenarios | 21 | 40 |
| Passing checks | 664 | 2097 |
| Failed checks | 0 | 0 |

The expanded regression adds decimal presentation, negative results, fractional display capacity, FP16 multiplication and division, comparison formatting and consecutive calculations.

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

## Verification scope

Behavioral simulation uses a 1 MHz testbench clock and checks the exercised keypad, expression, arithmetic, decimal ASCII, LCD character transactions, seven-segment formatted digits and masks, and LED15 behavior. It is not exhaustive arithmetic or IEEE 754 certification, physical I2C verification or physical segment-pin decoding. Independent repository reproduction, final bitstream verification and physical board validation remain pending.

Updated PlantUML sources describe the production architecture and affected FSMs. Updated PNG exports have been rendered and committed; older differently named exports are historical. Standalone component development and verification records are retained.
