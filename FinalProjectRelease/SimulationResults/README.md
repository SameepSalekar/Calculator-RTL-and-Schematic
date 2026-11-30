# System-Level Simulation Results

## 1. Overview

This directory contains the behavioral simulation results of the
integrated Proteus FPGA calculator.

The simulation verifies the interaction between the matrix keypad
interface, expression-processing subsystem, arithmetic engines,
result management, and display communication controllers.

The verification was performed using the self-checking topModule_TB
testbench with topModule instantiated as the Device Under Test (DUT).

The simulation artifacts provide a record of the functional
verification of the integrated production RTL.

## 2. Simulation Configuration

| Parameter | Configuration |
|---|---|
| Simulation environment | Vivado XSim |
| Simulation type | Behavioral |
| Device Under Test | topModule |
| Simulation top | topModule_TB |
| Simulation clock frequency | 1 MHz |
| Simulation clock period | 1000 ns |
| Simulation resolution | 1 ps |
| Simulated duration | 12.373560 seconds |
| Numbered test scenarios | 21 |

The simulation operates at a reduced clock frequency to decrease
the number of simulated clock cycles required for keypad scanning,
debouncing, LCD initialization, and peripheral communication.

The intended production operating frequency remains 100 MHz.

## 3. Functional Verification Results

The system-level behavioral regression completed successfully
with zero failed verification checks.

| Verification metric | Result |
|---|---:|
| Numbered test scenarios | 21 |
| Passed verification checks | 664 |
| Failed verification checks | 0 |
| Total verification checks | 664 |
| Check success rate | 100% |
| Regression status | PASSED |

The final simulation console reported:

    ==================================================
    PROTEUS SYSTEM INTEGRATION VERIFICATION
    ==================================================
    Numbered Tests : 21
    Passed Checks  : 664
    Failed Checks  : 0
    SYSTEM INTEGRATION VERIFICATION PASSED
    ==================================================

The reported success rate represents the proportion of executed
verification checks that passed rather than exhaustive functional
coverage of the complete design.

## 4. Verification Scenarios

| Test | Verification scenario | Status |
|---:|---|---|
| 1 | Reset and initialization | PASS |
| 2 | Integer addition | PASS |
| 3 | Integer subtraction | PASS |
| 4 | Integer multiplication | PASS |
| 5 | Integer division | PASS |
| 6 | Operator precedence | PASS |
| 7 | Parenthesized expression | PASS |
| 8 | Nested parentheses | PASS |
| 9 | Signed integer arithmetic | PASS |
| 10 | Square root | PASS |
| 11 | Greater-than comparison | PASS |
| 12 | Less-than comparison | PASS |
| 13 | Fixed-point arithmetic | PASS |
| 14 | FP16 arithmetic | PASS |
| 15 | Division by zero | PASS |
| 16 | Integer encoding error | PASS |
| 17 | Unmatched parenthesis | PASS |
| 18 | Expression cancellation | PASS |
| 19 | Expression backspace | PASS |
| 20 | Maximum expression capacity | PASS |
| 21 | Reset recovery | PASS |

## 5. Numerical Result Verification

The following table records the observed and expected arithmetic
results reported by the system-level simulation.

All result values are represented in hexadecimal.

| Test | Verification scenario | Observed result | Expected result |
|---:|---|---|---|
| 2 | Integer addition | 00000010 | 00000010 |
| 3 | Integer subtraction | 00000005 | 00000005 |
| 4 | Integer multiplication | 0000002A | 0000002A |
| 5 | Integer division | 00000004 | 00000004 |
| 6 | Operator precedence | 0000000E | 0000000E |
| 7 | Parenthesized expression | 00000014 | 00000014 |
| 8 | Nested parentheses | 00000014 | 00000014 |
| 9 | Signed integer arithmetic | 000000FB | 000000FB |
| 10 | Square root | 00000003 | 00000003 |
| 11 | Greater-than comparison | 00000001 | 00000001 |
| 12 | Less-than comparison | 00000000 | 00000000 |
| 13 | Fixed-point arithmetic | 00000040 | 00000040 |
| 14 | FP16 arithmetic | 00004400 | 00004400 |
| 15 | Division by zero | 00000000 | 00000000 |
| 16 | Integer encoding error | 00000000 | 00000000 |
| 17 | Unmatched parenthesis | 00000000 | 00000000 |
| 19 | Expression backspace | 00000010 | 00000010 |
| 20 | Maximum expression capacity | 00000006 | 00000006 |
| 21 | Reset recovery | 00000009 | 00000009 |

All reported arithmetic results match their expected values.

For error-handling scenarios, the numerical result alone does
not establish successful verification. The corresponding
error and result-valid signals must also satisfy the testbench
verification conditions.

### 5.1 Numerical Representations

| Numerical representation | Mathematical result | Encoded result |
|---|---:|---|
| Unsigned integer | 16 | 0x00000010 |
| Signed integer | -5 | 0x000000FB |
| Fixed-point | 4.0 | 0x00000040 |
| IEEE 754 binary16 | 4.0 | 0x00004400 |

The signed integer result uses the eight-bit two's complement
representation of negative five.

The fixed-point result represents 4.0 using four fractional bits,
producing an encoded integer value of 64.

The floating-point result represents 4.0 using the IEEE 754
binary16 encoding.

## 6. Maximum Expression Capacity

The maximum-capacity verification scenario exercises the complete
32-token expression storage and evaluation path.

The tested expression is:

    (000000000001+000000000002)+0003

The leading zeros increase the expression length without changing
the mathematical values of the operands.

The expression is mathematically equivalent to:

    (1 + 2) + 3 = 6

| Parameter | Value |
|---|---|
| Expression token count | 32 |
| Expression token width | 5 bits |
| Expression storage width | 160 bits |
| Expected arithmetic result | 0x00000006 |
| Observed arithmetic result | 0x00000006 |
| Verification status | PASS |

The successful execution of this scenario verifies the interaction
between expression storage, token retrieval, numerical literal
conversion, operator sequencing, and arithmetic execution at the
maximum supported expression capacity.

## 7. Expression Token Addressing

The bit offset associated with an expression token is calculated
according to the following relationship:

    TokenBitOffset = TokenIndex * 5

For a 32-token expression, the final token begins at bit position
155 within the 160-bit expression buffer.

An eight-bit address calculation is therefore required to represent
the complete range of valid token offsets.

The production expression storage and retrieval logic incorporates
explicitly widened token-address calculations to prevent address
truncation.

The maximum-capacity regression scenario provides system-level
verification of the corrected expression-processing path.

## 8. Simulation Waveform Configuration

The waveform configuration is maintained in:

    topModule_TB_behav.wcfg

The configuration defines the selected simulation signals and
their presentation within the Vivado waveform viewer.

The recorded signals provide visibility into:

- Clock and reset behavior.
- Matrix keypad interactions.
- Numerical mode and operation selection.
- Arithmetic operands and results.
- Arithmetic completion and error signals.
- LCD initialization and I2C communication.
- Seven-segment display and LED outputs.
- Expression reference-model data.
- System event counters.
- Verification counters.
- Design and timing parameters.

The waveform configuration complements the waveform database
by preserving the presentation of the recorded simulation data.

## 9. Simulation Waveform Database

The original Vivado waveform database is:

    topModule_TB_behav.wdb

| Property | Value |
|---|---|
| Original file size | 145,705,555 bytes |
| Approximate original size | 138.96 MiB |
| Database format | Vivado WDB |
| Associated configuration | topModule_TB_behav.wcfg |

The waveform database contains the recorded signal transitions
generated during the system-level behavioral simulation.

Because the original database exceeds the GitHub browser upload
limit, it is intended to be distributed using lossless compression
and numbered archive volumes.

All archive volumes must be retained to reconstruct the complete
waveform database.

### 9.1 Database Reconstruction

1. Obtain every numbered archive volume.
2. Place all archive volumes within the same directory.
3. Open the first archive volume using 7-Zip.
4. Test the archive to verify its integrity.
5. Extract the original waveform database.
6. Confirm that the reconstructed database is named
   topModule_TB_behav.wdb.
7. Open the reconstructed database within Vivado.
8. Load the associated waveform configuration.

The waveform database contains the recorded simulation data,
while the waveform configuration defines its presentation.

## 10. Original Simulation Output

The original Vivado XSim console output is preserved in:

    simulate.log

The simulation log contains:

- Numbered verification scenarios.
- Observed arithmetic results.
- Expected arithmetic results.
- Final verification counters.
- Simulation termination information.
- Simulator memory and CPU usage information.

A separate engineering summary is maintained in:

    RegressionSummary.txt

The original simulation log remains the primary record of
the reported regression results.

## 11. Verification Scope and Limitations

The simulation establishes behavioral correctness for the
executed system-level verification scenarios.

The regression does not independently establish:

- Exhaustive arithmetic correctness.
- Complete IEEE 754 compliance.
- Independent I2C protocol compliance.
- Physical LCD operation.
- Physical seven-segment display operation.
- Post-implementation functional equivalence.
- Setup and hold timing closure at 100 MHz.
- Physical FPGA operation.

The testbench directly instantiates topModule rather than
the FPGA-level Basys3_top module.

Final board constraint verification, physical implementation,
bitstream generation, and hardware validation remain separate
engineering milestones.

## 12. Directory Contents

| File | Description |
|---|---|
| README.md | System-level simulation documentation |
| RegressionSummary.txt | Structured regression summary |
| simulate.log | Original Vivado XSim simulation output |
| topModule_TB_behav.wcfg | Simulation waveform configuration |
| Compressed WDB archive volumes | Recorded simulation waveform database |

The corresponding production RTL and self-checking testbench
are maintained separately within the final project release.

## 13. Development and Verification Environment

| Component | Configuration |
|---|---|
| Hardware description language | Verilog HDL |
| Development environment | Vivado 2026.1 |
| Simulator | Vivado XSim |
| Target FPGA family | Xilinx Artix-7 |
| Target FPGA device | xc7a35tcpg236-1 |
| Target development board | Digilent Basys 3 |
| Waveform database format | WDB |
| Waveform configuration format | WCFG |
