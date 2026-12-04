
# System-Level Simulation Results

## 1. Overview

This directory contains the behavioral simulation results of the
integrated Proteus FPGA calculator.

The simulation verifies the interaction between the matrix keypad
interface, expression-processing subsystem, arithmetic engines,
result management, decimal conversion and display communication
controllers.

The verification was performed using the self-checking
topModule_TB testbench with topModule instantiated as the
Device Under Test (DUT).

The simulation artifacts provide a record of the functional
verification of the integrated production RTL.

## 2. Simulation Configuration

| **Parameter** | **Configuration** |
|---|---|
| Simulation environment | Vivado XSim |
| Vivado version | 2026.1 |
| Simulation type | Behavioral |
| Device Under Test | topModule |
| Simulation top | topModule_TB |
| Simulation clock frequency | 1 MHz |
| Simulation clock period | 1000 ns |
| Simulation resolution | 1 ps |
| Production clock frequency | 100 MHz |
| Simulated duration | 26.363876 seconds |
| Numbered test scenarios | 40 |

The simulation operates at a reduced clock frequency to decrease
the number of simulated clock cycles required for keypad scanning,
debouncing, LCD initialization and peripheral communication.

The production operating frequency remains 100 MHz.

## 3. Functional Verification Results

The final system-level behavioral regression completed successfully
with zero failed verification checks.

| **Verification metric** | **Result** |
|---|---:|
| Numbered test scenarios | 40 |
| Passed verification checks | 2,097 |
| Failed verification checks | 0 |
| Total verification checks | 2,097 |
| Check success rate | 100% |
| Regression status | **PASSED** |

The final simulation console reported:

```
==================================================
PROTEUS SYSTEM INTEGRATION VERIFICATION
==================================================
Numbered Tests : 40
Passed Checks  : 2097
Failed Checks  : 0
Total Checks   : 2097
SYSTEM INTEGRATION VERIFICATION PASSED
==================================================
```

The reported success rate represents the proportion of executed
verification checks that passed rather than exhaustive functional
coverage of the complete design.

### 3.1 Regression Evolution

| **Verification metric** | **Previous regression** | **Final regression** |
|---|---:|---:|
| Numbered test scenarios | 21 | 40 |
| Passed verification checks | 664 | 2,097 |
| Failed verification checks | 0 | 0 |
| Total verification checks | 664 | 2,097 |
| Check success rate | 100% | 100% |
| Simulated duration | 12.373560 s | 26.363876 s |

| **Improvement metric** | **Result** |
|---|---:|
| Additional test scenarios | 19 |
| Additional passing checks | 1,433 |
| Increase in scenario count | 90.48% |
| Increase in verification check count | 215.81% |
| Relative verification check count | 3.16× |

The expanded regression retains the original arithmetic and
expression-processing scenarios while introducing additional
verification of decimal result conversion, display formatting,
comparison classification and consecutive result transactions.

## 4. Verification Scenarios

### 4.1 Core System Integration Scenarios

| **Test** | **Verification scenario** | **Status** |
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

### 4.2 Extended Verification Scenarios

The remaining 19 scenarios extend the verification of numerical
representations and result presentation.

The extended verification includes:

- Three-digit integer results.
- Negative integer magnitudes.
- Positive and negative fixed-point fractions.
- Fractional display capacity.
- Positive and negative FP16 fractions.
- FP16 sequential multiplication.
- FP16 division.
- Fixed-point comparison results.
- FP16 comparison results.
- Four-digit numerical results.
- Negative three-digit and four-digit magnitudes.
- Seven-segment integer capacity limitations.
- Zero result presentation.
- Consecutive negative and positive results.

All extended scenarios completed without failed verification
checks.

The original simulation log preserves the numbered scenario
headings and their associated verification output.

## 5. Numerical Result Verification

The simulation verifies arithmetic results according to their
native binary representations.

The following table records representative numerical results
from the system-level regression.

| **Verification scenario** | **Observed result (hexadecimal)** | **Expected result (hexadecimal)** |
|---|---|---|
| Integer addition | 00000010 | 00000010 |
| Integer subtraction | 00000005 | 00000005 |
| Integer multiplication | 0000002A | 0000002A |
| Integer division | 00000004 | 00000004 |
| Operator precedence | 0000000E | 0000000E |
| Parenthesized expression | 00000014 | 00000014 |
| Nested parentheses | 00000014 | 00000014 |
| Signed integer arithmetic | 000000FB | 000000FB |
| Integer square root | 00000003 | 00000003 |
| Greater-than comparison | 00000001 | 00000001 |
| Less-than comparison | 00000000 | 00000000 |
| Fixed-point arithmetic | 00000040 | 00000040 |
| FP16 arithmetic | 00004400 | 00004400 |
| Maximum expression capacity | 00000006 | 00000006 |
| Reset recovery | 00000009 | 00000009 |

For error-handling scenarios, the numerical result alone does
not establish successful verification.

The corresponding error and result-valid signals must also
satisfy the testbench verification conditions.

### 5.1 Numerical Representations

| **Numerical representation** | **Mathematical result** | **Encoded result (hexadecimal)** |
|---|---:|---|
| Unsigned integer | 16 | 00000010 |
| Signed integer | -5 | 000000FB |
| Fixed-point | 4 | 00000040 |
| IEEE 754 binary16 | 4 | 00004400 |

The signed integer result uses the eight-bit two's complement
representation of negative five.

The fixed-point result represents 4 using four fractional bits,
producing an encoded integer value of 64.

The floating-point result represents 4 using the IEEE 754
binary16 encoding.

## 6. Decimal Result Verification

The expanded simulation verifies both native arithmetic results
and their corresponding decimal ASCII representations.

The production DecimalResultFormatter generates a 96-bit
character buffer containing twelve ASCII character positions.

### 6.1 Verified Decimal Representations

| **Numerical representation** | **Native result (hexadecimal)** | **Decimal result** |
|---|---|---:|
| Unsigned integer | 0000007B | 123 |
| Signed integer | 00000085 | -123 |
| Fixed-point | 00000024 | 2.25 |
| Signed fixed-point | 000000DC | -2.25 |
| Fixed-point | 00000001 | 0.0625 |
| FP16 | 00004080 | 2.25 |
| FP16 | 0000C080 | -2.25 |
| FP16 | 00004380 | 3.75 |
| FP16 | 00003E00 | 1.5 |
| FP16 | 000064D2 | 1234 |
| FP16 | 0000E1FC | -766 |
| FP16 | 000070E2 | 10000 |
| FP16 | 0000E4D2 | -1234 |

The verification checks the generated decimal characters
against independently constructed expected ASCII buffers.

### 6.2 Comparison Result Verification

Comparison results are presented as Boolean values independently
of the selected numerical representation.

| **Numerical mode** | **Comparison outcome** | **Decimal result** |
|---|---|---:|
| Integer | True | 1 |
| Integer | False | 0 |
| Fixed-point | True | 1 |
| Fixed-point | False | 0 |
| FP16 | True | 1 |
| FP16 | False | 0 |

The comparison classification prevents Boolean true from being
interpreted as a fixed-point fraction or a floating-point
subnormal value.

## 7. Display Verification

### 7.1 LCD Result Presentation

The testbench captures result characters accepted by the
production LCD text interface.

The expected result row consists of an eight-character prefix
followed by the twelve-character decimal result buffer.

Representative result rows include:

| **Decimal result** | **LCD result row** |
|---:|---|
| 123 | RESULT: 123 |
| -123 | RESULT: -123 |
| 2.25 | RESULT: 2.25 |
| -2.25 | RESULT: -2.25 |
| 0.0625 | RESULT: 0.0625 |
| 1234 | RESULT: 1234 |
| -1234 | RESULT: -1234 |
| Arithmetic error | RESULT: ERROR |

Trailing padding spaces are omitted from these examples.

The simulation verifies character ordering, numerical content,
negative signs, decimal points and result transaction counts.

### 7.2 Seven-Segment Formatting

The simulation verifies the internal formatted digit values,
decimal-point masks and digit-enable masks supplied to the
production seven-segment driver.

| **Decimal result** | **LCD presentation** | **Seven-segment presentation** | **LED15** |
|---|---|---:|---:|
| 16 | 16 | 16 | 0 |
| -5 | -5 | 5 | 1 |
| 123 | 123 | 123 | 0 |
| -123 | -123 | 123 | 1 |
| 2.25 | 2.25 | 2.25 | 0 |
| -2.25 | -2.25 | 2.25 | 1 |
| 0.0625 | 0.0625 | 0.062 | 0 |
| 3.75 | 3.75 | 3.75 | 0 |
| 1.5 | 1.5 | 1.5 | 0 |
| 1234 | 1234 | 1234 | 0 |
| -766 | -766 | 766 | 1 |
| 10000 | 10000 | EEEE | 0 |
| -1234 | -1234 | 1234 | 1 |
| 0 | 0 | 0 | 0 |
| ERROR | ERROR | EEEE | 0 |

The seven-segment display presents negative results as numerical
magnitudes without consuming a digit position for the sign.

LED15 communicates the negative sign while the LCD preserves
the complete supported decimal representation.

### 7.3 Display Capacity Verification

| **Verification condition** | **Expected behavior** |
|---|---|
| Fractional digit capacity exceeded | Excess fractional digits are truncated |
| Integer digit capacity exceeded | Seven-segment error pattern EEEE |
| Negative numerical result | LED15 asserted |
| Nonnegative numerical result | LED15 deasserted |
| Arithmetic error | Error presentation |

Display capacity limitations do not modify the native arithmetic
result.

### 7.4 Consecutive Result Verification

The final regression scenario verifies consecutive negative
and positive results without resetting the Device Under Test
between calculations.

| **Verification condition** | **First result** | **Second result** |
|---|---|---|
| Native result (hexadecimal) | 00000085 | 00000005 |
| Decimal result | -123 | 5 |
| Seven-segment data (hexadecimal) | 0123 | 0005 |
| Decimal-point mask (binary) | 0000 | 0000 |
| Digit-enable mask (binary) | 0111 | 0001 |
| LED15 | 1 | 0 |

The simulation confirms that the negative-result indication
is cleared when the subsequent positive result is presented.

## 8. Maximum Expression Capacity

The maximum-capacity verification scenario exercises the
complete 32-token expression storage and evaluation path.

The tested expression is:

**(000000000001+000000000002)+0003**

The leading zeros increase the expression length without
changing the mathematical values of the operands.

The expression is mathematically equivalent to:

**(1 + 2) + 3 = 6**

| **Parameter** | **Value** |
|---|---|
| Expression token count | 32 |
| Expression token width | 5 bits |
| Expression storage width | 160 bits |
| Expected arithmetic result (hexadecimal) | 00000006 |
| Observed arithmetic result (hexadecimal) | 00000006 |
| Verification status | PASS |

The successful execution of this scenario verifies the
interaction between expression storage, token retrieval,
numerical literal conversion, operator sequencing and
arithmetic execution at the maximum supported expression
capacity.

## 9. Expression Token Addressing

The bit offset associated with an expression token is
calculated according to the following relationship:

**Token Bit Offset = Token Index × 5**

For a 32-token expression, the final token begins at bit
position 155 within the 160-bit expression buffer.

An eight-bit address calculation is therefore required
to represent the complete range of valid token offsets.

| **Token index** | **Starting bit** | **Ending bit** |
|---:|---:|---:|
| 0 | 0 | 4 |
| 1 | 5 | 9 |
| 12 | 60 | 64 |
| 13 | 65 | 69 |
| 20 | 100 | 104 |
| 30 | 150 | 154 |
| 31 | 155 | 159 |

The production expression storage and retrieval logic
incorporates explicitly widened token-address calculations
to prevent address truncation.

The maximum-capacity regression scenario provides system-level
verification of the corrected expression-processing path.

## 10. Simulation Execution Statistics

The final simulation log records the following execution
statistics.

| **Simulation metric** | **Result** |
|---|---:|
| Simulation completion time | 26,363,876 µs |
| Simulated duration | 26.363876 s |
| Simulator CPU usage | 62,734 ms |
| Simulator CPU time | 62.734 s |
| Reported simulation memory usage | 29,924 KB |
| Reported peak simulation memory usage | 29,924 KB |
| Termination mechanism | $finish |

### 10.1 Simulation Execution Comparison

| **Metric** | **Previous regression** | **Final regression** |
|---|---:|---:|
| Simulated duration | 12.373560 s | 26.363876 s |
| Simulator CPU time | 16.327 s | 62.734 s |
| Reported peak simulation memory usage | 29,300 KB | 29,924 KB |

The simulated duration represents elapsed time within the
behavioral simulation.

Simulator CPU time represents the CPU usage reported by
the XSim simulation kernel.

These values do not represent the execution latency of the
physical calculator operating at 100 MHz.

## 11. Simulation Waveform Configuration

The waveform configuration is maintained in
**topModule_TB_behav.wcfg**.

The configuration defines the selected simulation signals
and their presentation within the Vivado waveform viewer.

| **Property** | **Value** |
|---|---|
| Configuration format | Vivado WCFG |
| Configuration file size | 16,929 bytes |
| Associated waveform database | topModule_TB_behav.wdb |

The configuration provides visibility into selected system
signals associated with:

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

Additional recorded signals can be selected from the
simulation hierarchy when inspecting the waveform database.

The waveform configuration complements the waveform database
by preserving the presentation of selected simulation data.

## 12. Simulation Waveform Database

The original Vivado waveform database is
**topModule_TB_behav.wdb**.

### 12.1 Waveform Database Properties

| **Property** | **Value** |
|---|---|
| Original file size | 308,578,308 bytes |
| Approximate original size | 294.28 MiB |
| Database format | Vivado WDB |
| Associated configuration | topModule_TB_behav.wcfg |
| Numbered test scenarios | 40 |
| Simulated duration | 26.363876 seconds |

The waveform database contains the recorded signal transitions
generated during the final system-level behavioral simulation.

### 12.2 Waveform Database Evolution

| **Property** | **Previous database** | **Final database** |
|---|---:|---:|
| Original file size | 145,705,555 bytes | 308,578,308 bytes |
| Approximate size | 138.96 MiB | 294.28 MiB |
| Test scenarios | 21 | 40 |
| Verification checks | 664 | 2,097 |

The expanded regression produces a larger waveform database
due to the increased number of verification scenarios and
longer simulated duration.

### 12.3 Archive Distribution

The original waveform database exceeds the GitHub browser
upload limit.

The database is therefore intended to be distributed using
lossless compression and numbered archive volumes.

| **Archive volume** | **Naming convention** |
|---|---|
| First volume | topModule_TB_behav.7z.001 |
| Second volume | topModule_TB_behav.7z.002 |
| Third volume, if required | topModule_TB_behav.7z.003 |
| Subsequent volumes | Sequentially numbered |

The complete set of archive volumes must be retained to
reconstruct the original waveform database.

The archive volumes are not independently usable waveform
databases.

### 12.4 Database Reconstruction

1. Obtain every numbered archive volume.
2. Place all archive volumes within the same directory.
3. Open the first archive volume using 7-Zip.
4. Test the archive to verify its integrity.
5. Extract the original waveform database.
6. Confirm that the reconstructed database is named
   topModule_TB_behav.wdb.
7. Confirm that the extracted file size is 308,578,308 bytes.
8. Open the reconstructed waveform database within Vivado.
9. Load the associated waveform configuration.

The waveform database contains the recorded simulation data,
while the waveform configuration defines its presentation.

## 13. Original Simulation Output

The original Vivado XSim console output is preserved in
**simulate.log**.

| **Property** | **Value** |
|---|---|
| File size | 9,386 bytes |
| Simulation environment | Vivado XSim |
| Numbered test scenarios | 40 |
| Verification checks | 2,097 |
| Failed checks | 0 |

The simulation log contains:

- Numbered verification scenarios.
- Observed arithmetic results.
- Expected arithmetic results.
- Decimal ASCII result representations.
- Seven-segment packed digit values.
- Decimal-point masks.
- Digit-enable masks.
- LED15 negative-result status.
- Final verification counters.
- Simulation termination information.
- Simulator memory and CPU usage information.

A separate engineering summary is maintained in
**RegressionSummary.txt**.

The original simulation log remains the primary record
of the reported regression results.

The engineering summary organizes the reported verification
results into a more accessible technical reference.

## 14. Simulation Reproduction

The system-level behavioral regression can be reproduced
using the production RTL and the corresponding self-checking
testbench.

| **Project setting** | **Configuration** |
|---|---|
| FPGA device | xc7a35tcpg236-1 |
| Production design files | 62 Verilog files |
| Shared header files | 2 Verilog headers |
| Synthesis top | Basys3_top |
| Simulation source | topModule_TB.v |
| Simulation top | topModule_TB |
| Simulation type | Behavioral |

### 14.1 Execution Procedure

1. Create or open the Vivado project.
2. Import the production Verilog design files.
3. Import the shared Verilog header files.
4. Configure the required header include paths.
5. Import topModule_TB.v as a simulation source.
6. Set topModule_TB as the simulation top.
7. Launch behavioral simulation.
8. Execute the following command in the Tcl console:

   ```tcl
   run all
   ```

9. Inspect the final simulation output.
10. Confirm that all 40 scenarios completed.
11. Confirm that 2,097 verification checks passed.
12. Confirm that the failed-check count is zero.
13. Save the simulation waveform configuration.
14. Preserve the generated waveform database and simulation log.

Simulator CPU usage, memory usage and waveform database size
may vary with the execution environment and signal recording
configuration.

## 15. Verification Scope and Limitations

The simulation establishes behavioral correctness for the
executed system-level verification scenarios.

The regression verifies:

- Integrated keypad and expression-processing behavior.
- Native arithmetic result representations.
- Arithmetic error and encoding error handling.
- Decimal result conversion.
- Comparison result classification.
- LCD character transactions.
- Internal seven-segment formatting.
- Negative-result indication.
- Consecutive result transactions.

The regression does not independently establish:

- Exhaustive arithmetic correctness.
- Complete IEEE 754 compliance.
- Exhaustive decimal conversion coverage.
- Independent I2C protocol compliance.
- Physical LCD operation.
- Independent verification of every seven-segment output waveform.
- Post-implementation functional equivalence.
- Physical FPGA operation.

The testbench directly instantiates topModule rather than
the FPGA-level Basys3_top module.

The behavioral simulation operates at 1 MHz.

Production timing closure at 100 MHz is established separately
through the routed implementation reports.

Physical FPGA board validation remains a separate engineering
milestone.

## 16. Directory Contents

| **File** | **Description** |
|---|---|
| README.md | System-level simulation documentation |
| RegressionSummary.txt | Structured regression summary |
| simulate.log | Original Vivado XSim simulation output |
| topModule_TB_behav.wcfg | Simulation waveform configuration |
| topModule_TB_behav.7z.* | Numbered waveform database archive volumes |

The corresponding production RTL and self-checking testbench
are maintained separately within the final project release.

## 17. Development and Verification Environment

| **Component** | **Configuration** |
|---|---|
| Hardware description language | Verilog HDL |
| Development environment | Vivado 2026.1 |
| Simulator | Vivado XSim |
| Target FPGA family | AMD Xilinx Artix-7 |
| Target FPGA device | xc7a35tcpg236-1 |
| Target development board | Digilent Basys 3 |
| Waveform database format | WDB |
| Waveform configuration format | WCFG |
| Waveform archive format | 7-Zip |

## 18. Final Verification Status

| **Verification milestone** | **Status** |
|---|---|
| Integrated behavioral simulation | Complete |
| Original system integration scenarios | Passed |
| Extended numerical verification | Passed |
| Decimal result verification | Passed |
| LCD character transaction verification | Passed |
| Seven-segment formatting verification | Passed |
| LED15 negative-result verification | Passed |
| Maximum expression capacity verification | Passed |
| Consecutive result verification | Passed |
| Total verification checks | 2,097 |
| Failed verification checks | 0 |
| Regression status | **PASSED** |
| Production timing closure at 100 MHz | Achieved separately |
| Physical FPGA board validation | Pending |

The simulation artifacts preserve the functional verification
record of the final integrated Proteus production architecture.
