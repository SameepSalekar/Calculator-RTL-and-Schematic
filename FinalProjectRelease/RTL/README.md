
# Production RTL

## 1. Overview

This directory contains the production Register Transfer Level (RTL)
source files forming the integrated Proteus FPGA calculator.

The production source set consists of 62 Verilog design files and
two shared Verilog header files, providing a total of 64 production
source files.

The architecture integrates:

- Matrix keypad scanning and debouncing.
- Numerical mode and arithmetic operation selection.
- Multi-operand mathematical expression entry.
- Operator precedence and parenthesized expression evaluation.
- Integer, fixed-point and IEEE 754 binary16 arithmetic.
- Sequential arithmetic execution.
- Arithmetic request and result storage.
- Decimal result conversion.
- Four-digit seven-segment display formatting.
- I2C-based LCD communication.
- Numerical mode, operation and calculation status indicators.

The production architecture has successfully completed integrated
behavioral verification and routed implementation at 100 MHz.

## 2. Design Configuration

| Parameter | Configuration |
|---|---|
| Target board | Digilent Basys 3 |
| FPGA family | AMD Xilinx Artix-7 |
| FPGA device | xc7a35tcpg236-1 |
| Synthesis top | `Basys3_top` |
| System integration module | `topModule` |
| Hardware description language | Verilog HDL |
| Development environment | Vivado 2026.1 |
| Target clock frequency | 100 MHz |
| Target clock period | 10 ns |
| Integer width | 8 bits |
| Fixed-point width | 8 bits |
| Fractional bits | 4 |
| Floating-point representation | IEEE 754 binary16 |
| Arithmetic result width | 32 bits |
| Expression token width | 5 bits |
| Expression storage width | 160 bits |
| Maximum expression capacity | 32 tokens |
| Maximum expression operands | 6 |
| Maximum parenthesis pairs | 3 |
| Decimal result buffer | 96 bits |
| Decimal result character capacity | 12 ASCII characters |
| Seven-segment display | 4 digits |
| LCD interface | I2C |
| LCD row width | 20 characters |

## 3. Production Source Inventory

### 3.1 Source File Summary

| Source category | File count |
|---|---:|
| Verilog design files (.v) | 62 |
| Verilog header files (.vh) | 2 |
| Total production source files | 64 |

Simulation sources, implementation reports, board constraints and
historical development modules are not included in this count.

### 3.2 Verilog Module Inventory

The following table identifies the production source files,
their declared modules and direct module dependencies.

| Source file | Declared module | Direct dependencies |
|---|---|---|
| `Accumulator.v` | `Accumulator` | None |
| `ArithmeticErrorStatus.v` | `ArithmeticErrorStatus` | None |
| `ArithmeticExecutionController.v` | `ArithmeticExecutionController` | None |
| `ArithmeticRequestRegister.v` | `ArithmeticRequestRegister` | None |
| `ArithmeticResultRegister.v` | `ArithmeticResultRegister` | None |
| `ArithmeticStatusUnit.v` | `ArithmeticStatusUnit` | None |
| `Basys3_top.v` | `Basys3_top` | `topModule` |
| `CLA_AdderSubtractor.v` | `CLA_AdderSubtractor` | `ArithmeticStatusUnit` |
| `ClockResetManager.v` | `ClockResetManager` | None |
| `DecimalResultFormatter.v` | `DecimalResultFormatter` | None |
| `DivideByZeroDetector.v` | `DivideByZeroDetector` | None |
| `DividerController.v` | `DividerController` | None |
| `ExpressionEvaluator.v` | `ExpressionEvaluator` | `SequentialOperandEntry` |
| `FixedPointAccumulator.v` | `FixedPointAccumulator` | None |
| `FixedPointArithmeticEngine.v` | `FixedPointArithmeticEngine` | `CLA_AdderSubtractor`, `FixedPointAccumulator`, `FixedPointRunningProduct`, `IterativeIntegerRoot`, `ParameterizedDivider`, `RegisteredProduct`, `SequentialMultiplier`, `UnifiedComparator` |
| `FixedPointRunningProduct.v` | `FixedPointRunningProduct` | `SequentialMultiplier` |
| `FP16AddSubClocked.v` | `FP16AddSubClocked` | `FP16NormalizeClocked`, `FP16Packer`, `FP16RightShiftJam`, `FP16Rounder`, `FP16SpecialCaseResolver`, `FP16Unpacker` |
| `FP16ArithmeticEngine.v` | `FP16ArithmeticEngine` | `FP16AddSubClocked`, `FP16Comparator`, `FP16Divider`, `FP16RunningProduct`, `FP16SequentialMultiplier`, `FP16SquareRoot`, `FP16WideAccumulator` |
| `FP16Classifier.v` | `FP16Classifier` | None |
| `FP16Comparator.v` | `FP16Comparator` | `FP16Classifier` |
| `FP16Divider.v` | `FP16Divider` | `FP16NormalizeClocked`, `FP16Packer`, `FP16Rounder`, `FP16SpecialCaseResolver`, `FP16Unpacker` |
| `FP16LeadingZeroCounter.v` | `FP16LeadingZeroCounter` | None |
| `FP16NormalizeClocked.v` | `FP16NormalizeClocked` | None |
| `FP16Normalizer.v` | `FP16Normalizer` | `FP16LeadingZeroCounter`, `FP16RightShiftJam` |
| `FP16Packer.v` | `FP16Packer` | None |
| `FP16RightShiftJam.v` | `FP16RightShiftJam` | None |
| `FP16Rounder.v` | `FP16Rounder` | None |
| `FP16RunningProduct.v` | `FP16RunningProduct` | `FP16SequentialMultiplier` |
| `FP16SequentialMultiplier.v` | `FP16SequentialMultiplier` | `FP16Normalizer`, `FP16Packer`, `FP16Rounder`, `FP16SpecialCaseResolver`, `FP16Unpacker` |
| `FP16SpecialCaseResolver.v` | `FP16SpecialCaseResolver` | `FP16Classifier` |
| `FP16SquareRoot.v` | `FP16SquareRoot` | `FP16NormalizeClocked`, `FP16Packer`, `FP16Rounder`, `FP16SpecialCaseResolver`, `FP16Unpacker` |
| `FP16toFP32Converter.v` | `FP16toFP32Converter` | None |
| `FP16Unpacker.v` | `FP16Unpacker` | `FP16Classifier` |
| `FP16WideAccumulator.v` | `FP16WideAccumulator` | `FP32WideAccumulator` |
| `FP32AccumulatorAdder.v` | `FP32AccumulatorAdder` | None |
| `FP32WideAccumulator.v` | `FP32WideAccumulator` | `FP16toFP32Converter`, `FP32AccumulatorAdder` |
| `I2CController.v` | `I2CController` | None |
| `IntegerArithmeticEngine.v` | `IntegerArithmeticEngine` | `Accumulator`, `CLA_AdderSubtractor`, `IntegerRunningProduct`, `IntegerSquareRoot`, `MultiplyAccumulateUnit`, `ParameterizedDivider`, `RegisteredProduct`, `SequentialMultiplier`, `UnifiedComparator`, `WideAccumulator` |
| `IntegerRunningProduct.v` | `IntegerRunningProduct` | `SequentialMultiplier` |
| `IntegerSquareRoot.v` | `IntegerSquareRoot` | None |
| `IterativeIntegerRoot.v` | `IterativeIntegerRoot` | None |
| `KeypadDebouncer.v` | `KeypadDebouncer` | None |
| `LCDTransitionCoordinator.v` | `LCDTransactionCoordinator` | None |
| `MatrixKeypadScanner.v` | `MatrixKeypadScanner` | None |
| `ModeOperationIndicators.v` | `ModeOperationIndicators` | None |
| `MultiplierController.v` | `MultiplierController` | None |
| `MultiplierLatencyCounter.v` | `MultiplierLatencyCounter` | None |
| `MultiplyAccumulateUnit.v` | `MultiplyAccumulateUnit` | None |
| `ParameterizedDivider.v` | `ParameterizedDivider` | `DivideByZeroDetector`, `DividerController`, `UnsignedRestoringDivider` |
| `ProteusArithmeticCore.v` | `ProteusArithmeticCore` | `ArithmeticErrorStatus`, `ArithmeticExecutionController`, `ArithmeticRequestRegister`, `ArithmeticResultRegister`, `FixedPointArithmeticEngine`, `FP16ArithmeticEngine`, `IntegerArithmeticEngine` |
| `RegisteredProduct.v` | `RegisteredProduct` | None |
| `SequentialMultiplier.v` | `SequentialMultiplier` | `MultiplierController`, `MultiplierLatencyCounter`, `ShiftAddMultiplier` |
| `SequentialOperandEntry.v` | `SequentialOperandEntry` | None |
| `SevenSegmentDriver.v` | `SevenSegmentDriver` | None |
| `ShiftAddMultiplier.v` | `ShiftAddMultiplier` | None |
| `SingleBitComparator.v` | `SingleBitComparator` | None |
| `TextDisplayInterface.v` | `TextDisplayInterface` | None |
| `topModule.v` | `topModule` | `ClockResetManager`, `DecimalResultFormatter`, `ExpressionEvaluator`, `I2CController`, `KeypadDebouncer`, `LCDTransactionCoordinator`, `MatrixKeypadScanner`, `ModeOperationIndicators`, `ProteusArithmeticCore`, `SevenSegmentDriver`, `TextDisplayInterface`, `UserInterfaceController` |
| `UnifiedComparator.v` | `UnifiedComparator` | `SingleBitComparator` |
| `UnsignedRestoringDivider.v` | `UnsignedRestoringDivider` | None |
| `UserInterfaceController.v` | `UserInterfaceController` | None |
| `WideAccumulator.v` | `WideAccumulator` | None |

### 3.3 Shared Header Files

| Header file | Responsibility |
|---|---|
| `ArithmeticDefinitions.vh` | Shared arithmetic mode and operation definitions |
| `FP16Definitions.vh` | Shared floating-point definitions and constants |

The header files provide shared definitions used during Verilog
preprocessing. They do not represent independently instantiated
hardware modules.

## 4. System Integration Architecture

The production system is organized into interconnected functional
subsystems.

| Subsystem | Principal modules |
|---|---|
| Board-level integration | `Basys3_top`, `topModule` |
| Clock and reset management | `ClockResetManager` |
| Keypad input | `MatrixKeypadScanner`, `KeypadDebouncer` |
| User interface | `UserInterfaceController` |
| Expression processing | `ExpressionEvaluator`, `SequentialOperandEntry` |
| Arithmetic coordination | `ProteusArithmeticCore`, `ArithmeticExecutionController` |
| Arithmetic storage | `ArithmeticRequestRegister`, `ArithmeticResultRegister` |
| Integer arithmetic | `IntegerArithmeticEngine` |
| Fixed-point arithmetic | `FixedPointArithmeticEngine` |
| Floating-point arithmetic | `FP16ArithmeticEngine` |
| Arithmetic error handling | `ArithmeticErrorStatus`, `ArithmeticStatusUnit` |
| Decimal conversion | `DecimalResultFormatter` |
| Seven-segment presentation | `topModule`, `SevenSegmentDriver` |
| LCD presentation | `LCDTransactionCoordinator`, `TextDisplayInterface` |
| Serial communication | `I2CController` |
| Status indication | `ModeOperationIndicators` |

The system integration module coordinates expression entry,
arithmetic execution, numerical result conversion and peripheral
display transactions.

Arithmetic results remain in their native binary representations
until they are processed by the decimal result formatter.

## 5. Expression Processing

### 5.1 Expression Storage

Mathematical expressions are stored as five-bit tokens within a
160-bit expression buffer.

| Storage parameter | Value |
|---|---:|
| Token width | 5 bits |
| Expression buffer width | 160 bits |
| Maximum token count | 32 |
| Maximum operand count | 6 |
| Maximum parenthesis pairs | 3 |

The expression evaluator supports arithmetic precedence,
parenthesized expressions, nested parentheses, numerical literals
and comparison operations.

### 5.2 Token Addressing

Each token occupies a five-bit position within the expression
buffer.

The token bit offset is calculated as:

    TokenBitOffset = TokenIndex * 5

An explicitly widened eight-bit offset calculation prevents
truncation when addressing positions beyond bit 63.

| Token index | Starting bit | Ending bit |
|---:|---:|---:|
| 0 | 0 | 4 |
| 1 | 5 | 9 |
| 12 | 60 | 64 |
| 13 | 65 | 69 |
| 20 | 100 | 104 |
| 30 | 150 | 154 |
| 31 | 155 | 159 |

This addressing architecture supports all 32 expression tokens
without wrapping the calculated bit offset.

The maximum-capacity expression is included in the integrated
behavioral regression.

### 5.3 Comparison Result Classification

The expression evaluator provides the `ResultIsComparison` signal
to distinguish Boolean comparison results from ordinary numerical
arithmetic results.

This distinction is necessary because the binary representation
of Boolean true must not be interpreted as a fixed-point fraction
or a floating-point subnormal value.

| Result category | Interpretation |
|---|---|
| Integer arithmetic | Integer representation |
| Fixed-point arithmetic | Fixed-point representation |
| FP16 arithmetic | IEEE 754 binary16 representation |
| Comparison result | Boolean zero or one |

The comparison classification is forwarded to the decimal result
formatter to ensure consistent Boolean presentation across all
three numerical modes.

## 6. Arithmetic Architecture

### 6.1 Numerical Modes

| Numerical mode | Encoding | Representation |
|---|---|---|
| Integer | `2'b00` | 8-bit signed or unsigned integer |
| Fixed-point | `2'b01` | 8-bit fixed-point with four fractional bits |
| Floating-point | `2'b10` | IEEE 754 binary16 |
| Reserved | `2'b11` | Unsupported numerical mode |

The arithmetic core selects the appropriate arithmetic engine
according to the active numerical mode.

### 6.2 Arithmetic Operations

The arithmetic core provides hardware support for the following
operation categories, subject to the capabilities of the selected
numerical engine.

| Operation | Encoding |
|---|---|
| Addition | `4'b0000` |
| Subtraction | `4'b0001` |
| Comparison | `4'b0010` |
| Multiplication | `4'b0011` |
| Sequential multiplication | `4'b0100` |
| Accumulation | `4'b0101` |
| Wide accumulation | `4'b0110` |
| Multiply-accumulate | `4'b0111` |
| Division | `4'b1000` |
| Square root | `4'b1001` |
| Running product | `4'b1010` |

The arithmetic core supports operations beyond those directly
exposed through the mathematical expression interface.

### 6.3 Arithmetic Transaction Management

Arithmetic requests are stored and dispatched through dedicated
request, execution and result management modules.

The transaction architecture separates:

- Arithmetic request acceptance.
- Numerical mode selection.
- Operation dispatch.
- Arithmetic execution.
- Completion signaling.
- Result storage.
- Error and overflow reporting.

This separation allows arithmetic operations with different
execution latencies to operate within a common system interface.

## 7. Floating-Point Datapath

The floating-point arithmetic engine implements IEEE 754 binary16
arithmetic using specialized classification, unpacking,
normalization, rounding and packing modules.

| Functional stage | Principal module |
|---|---|
| Classification | `FP16Classifier` |
| Unpacking | `FP16Unpacker` |
| Special-case resolution | `FP16SpecialCaseResolver` |
| Addition and subtraction | `FP16AddSubClocked` |
| Sequential multiplication | `FP16SequentialMultiplier` |
| Division | `FP16Divider` |
| Square root | `FP16SquareRoot` |
| Comparison | `FP16Comparator` |
| Normalization | `FP16Normalizer`, `FP16NormalizeClocked` |
| Leading-zero detection | `FP16LeadingZeroCounter` |
| Right shift with sticky-bit generation | `FP16RightShiftJam` |
| Rounding | `FP16Rounder` |
| Result packing | `FP16Packer` |
| Running product | `FP16RunningProduct` |
| Wide accumulation | `FP16WideAccumulator` |
| FP16-to-FP32 conversion | `FP16toFP32Converter` |

### 7.1 Clocked Addition and Subtraction

The production floating-point engine uses `FP16AddSubClocked`
rather than the earlier `FP16AddSub` implementation.

The clocked architecture distributes floating-point processing
across sequential execution stages, reducing the amount of
combinational processing required within a single clock cycle.

### 7.2 Sequential Floating-Point Multiplication

The production `FP16SequentialMultiplier` separates significand
multiplication, normalization, rounding and packing into
individual execution stages.

| State | Responsibility |
|---|---|
| `STATE_IDLE` | Request acceptance and special-case handling |
| `STATE_MULTIPLY` | Iterative significand multiplication |
| `STATE_NORMALIZE` | Significand and exponent normalization |
| `STATE_ROUND` | Floating-point rounding |
| `STATE_PACK` | Result packing and completion signaling |

Intermediate normalization and rounding results are registered
between execution stages.

This architecture reduces long combinational paths while
preserving the sequential arithmetic transaction interface.

The production multiplier is exercised by the integrated
floating-point multiplication regression scenario.

## 8. Decimal Result Formatting

### 8.1 DecimalResultFormatter

The `DecimalResultFormatter` converts native binary arithmetic
results into human-readable decimal ASCII characters.

The formatter supports:

- Signed and unsigned integer conversion.
- Signed and unsigned fixed-point conversion.
- IEEE 754 binary16 conversion.
- Boolean comparison result conversion.
- Negative sign generation.
- Fractional decimal digit generation.
- Scientific notation for sufficiently small nonzero values.
- Floating-point special-value presentation.
- Arithmetic error presentation.

### 8.2 Module Interface

| Signal | Direction | Width | Responsibility |
|---|---|---:|---|
| `clk` | Input | 1 | System clock |
| `reset` | Input | 1 | Reset |
| `START` | Input | 1 | Conversion request |
| `ResultIn` | Input | 32 | Native binary arithmetic result |
| `NumericalMode` | Input | 2 | Numerical representation selection |
| `SignedMode` | Input | 1 | Signed integer or fixed-point interpretation |
| `ComparisonResult` | Input | 1 | Boolean result classification |
| `ResultError` | Input | 1 | Arithmetic error indication |
| `DecimalText` | Output | 96 | Formatted ASCII character buffer |
| `BUSY` | Output | 1 | Conversion in progress |
| `DONE` | Output | 1 | Conversion completion |

### 8.3 Conversion Architecture

The formatter converts finite numerical values into an internal
scaled magnitude representation before generating decimal
characters.

| Conversion stage | Responsibility |
|---|---|
| Request acceptance | Capture arithmetic result and associated metadata |
| Numerical decoding | Interpret integer, fixed-point or FP16 representation |
| Magnitude preparation | Generate scaled numerical magnitude |
| Binary-to-BCD conversion | Convert integer magnitude into decimal digits |
| Sign generation | Insert a negative sign when required |
| Integer digit generation | Generate significant integer digits |
| Fractional digit generation | Generate decimal fractional digits |
| Scientific notation | Format sufficiently small nonzero values |
| Completion | Publish the ASCII result and assert `DONE` |

The integer conversion uses sequential binary-to-BCD processing.

Fractional decimal digits are generated using iterative
multiplication by ten. The multiplication is implemented using
shift-and-add arithmetic.

Fractional output is limited by the supported precision and
available character positions. Excess fractional digits are
truncated rather than rounded by the display formatter.

### 8.4 ASCII Character Storage

The decimal result is stored in a 96-bit buffer containing
12 ASCII character positions.

| Character position | Bit range |
|---:|---|
| 0 | `[7:0]` |
| 1 | `[15:8]` |
| 2 | `[23:16]` |
| 3 | `[31:24]` |
| 4 | `[39:32]` |
| 5 | `[47:40]` |
| 6 | `[55:48]` |
| 7 | `[63:56]` |
| 8 | `[71:64]` |
| 9 | `[79:72]` |
| 10 | `[87:80]` |
| 11 | `[95:88]` |

The first visible character occupies the least significant
eight bits of the buffer.

Unused character positions are filled with ASCII spaces.

## 9. Display Architecture

### 9.1 Decimal Display Integration

The decimal result formatter provides a common numerical
presentation source for both the LCD and seven-segment display.

The display architecture separates arithmetic representation
from human-readable result presentation.

    Arithmetic Result
            |
            v
    DecimalResultFormatter
            |
            v
    Decimal ASCII Character Buffer
            |
            +---------------------------+
            |                           |
            v                           v
    LCDTransactionCoordinator     Seven-Segment Formatting
            |                           |
            v                           v
    TextDisplayInterface          SevenSegmentDriver
            |                           |
            v                           v
    I2CController                 Four-Digit Display
            |
            v
    LCD Display

### 9.2 LCD Result Presentation

The `LCDTransactionCoordinator` receives the completed decimal
ASCII buffer and coordinates its transmission through the
LCD text interface.

The result row contains an eight-character prefix followed by
the twelve-character decimal result buffer.

| LCD character positions | Content |
|---|---|
| 0 to 7 | `RESULT: ` |
| 8 to 19 | Decimal result characters |

The LCD preserves the negative sign and supported fractional
digits generated by the decimal result formatter.

### 9.3 Seven-Segment Result Presentation

The seven-segment formatting logic is implemented within
`topModule`.

The formatting logic processes the decimal ASCII buffer and
generates the digit values, decimal-point mask and digit-enable
mask required by `SevenSegmentDriver`.

| Signal | Width | Responsibility |
|---|---:|---|
| `FormattedDisplayData` | 16 | Four packed display digits |
| `FormattedDecimalPoints` | 4 | Decimal-point positions |
| `FormattedDigitEnable` | 4 | Enabled display positions |
| `NegativeResultIndicator` | 1 | Negative-result indication |

The negative sign does not consume a seven-segment digit position.

Negative results are presented as unsigned decimal magnitudes
on the four-digit display, while LED15 communicates the
negative sign.

Results exceeding the available integer digit capacity are
presented using the display error pattern.

Unsupported character representations, including scientific
notation and floating-point special-value strings, also use
the display error pattern.

### 9.4 Verified Display Examples

The following examples are covered by the integrated
behavioral regression.

| Mathematical expression | Numerical mode | LCD result | Seven-segment presentation | LED15 |
|---|---|---|---|---:|
| `12+4` | Integer | `16` | `16` | 0 |
| `-7+2` | Signed integer | `-5` | `5` | 1 |
| `100+23` | Integer | `123` | `123` | 0 |
| `2-125` | Signed integer | `-123` | `123` | 1 |
| `1.5+0.75` | Fixed-point | `2.25` | `2.25` | 0 |
| `1.5-3.75` | Signed fixed-point | `-2.25` | `2.25` | 1 |
| `0.0625+0` | Fixed-point | `0.0625` | `0.062` | 0 |
| `1.5+0.75` | FP16 | `2.25` | `2.25` | 0 |
| `1.5-3.75` | FP16 | `-2.25` | `2.25` | 1 |
| `1.5*2.5` | FP16 | `3.75` | `3.75` | 0 |
| `3/2` | FP16 | `1.5` | `1.5` | 0 |
| `1000+234` | FP16 | `1234` | `1234` | 0 |
| `0-1234` | FP16 | `-1234` | `1234` | 1 |
| `10000+0` | FP16 | `10000` | `EEEE` | 0 |
| `7-7` | Signed integer | `0` | `0` | 0 |
| `8/0` | Integer | `ERROR` | `EEEE` | 0 |

These examples describe the verified character-level LCD
transactions and internal seven-segment formatting outputs.

Physical display operation requires separate hardware validation.

## 10. LED Status Indicators

The `ModeOperationIndicators` module provides numerical mode,
arithmetic operation, calculation status and peripheral activity
indication.

| LED | Assigned function |
|---|---|
| LED0 | Integer mode |
| LED1 | Fixed-point mode |
| LED2 | Floating-point mode |
| LED3 | Addition |
| LED4 | Subtraction |
| LED5 | Multiplication |
| LED6 | Division |
| LED7 | Square root |
| LED8 | Calculation busy |
| LED9 | Calculation done |
| LED10 | Arithmetic error |
| LED11 | Arithmetic overflow |
| LED12 | Keypad activity |
| LED13 | Display activity |
| LED14 | Reserved |
| LED15 | Negative-result indication |

Operations without dedicated operation indicators leave the
corresponding operation indicator group inactive.

LED15 preserves the sign information when a negative result
is displayed as a magnitude on the seven-segment display.

LED1 remains exclusively assigned to fixed-point mode indication.

## 11. Functional Verification

### 11.1 System Integration Regression

The production RTL has been exercised using the integrated
`topModule_TB` behavioral testbench in Vivado XSim.

| Verification metric | Result |
|---|---:|
| Numbered test scenarios | 40 |
| Total verification checks | 2,097 |
| Passed checks | 2,097 |
| Failed checks | 0 |
| Check success rate | 100% |
| Regression status | PASSED |

The regression uses a 1 MHz simulation configuration to reduce
simulation runtime.

The production hardware implementation targets 100 MHz.

### 11.2 Verification Coverage

| Verification category | Status |
|---|---|
| Reset and initialization | Passed |
| Keypad scanning and debouncing | Passed |
| Numerical mode selection | Passed |
| Expression token packing | Passed |
| Integer arithmetic | Passed |
| Fixed-point arithmetic | Passed |
| FP16 arithmetic | Passed |
| Operator precedence | Passed |
| Parenthesized expressions | Passed |
| Nested parentheses | Passed |
| Signed arithmetic | Passed |
| Integer square root | Passed |
| Integer comparisons | Passed |
| Fixed-point comparisons | Passed |
| FP16 comparisons | Passed |
| Division-by-zero handling | Passed |
| Integer encoding error handling | Passed |
| Invalid expression handling | Passed |
| Expression cancellation | Passed |
| Expression backspace | Passed |
| Maximum expression capacity | Passed |
| Decimal ASCII conversion | Passed |
| Decimal conversion handshakes | Passed |
| LCD result character transactions | Passed |
| Seven-segment digit formatting | Passed |
| Decimal-point placement | Passed |
| Digit-enable mask generation | Passed |
| Negative sign preservation | Passed |
| LED15 negative-result indication | Passed |
| Seven-segment display capacity handling | Passed |
| FP16 sequential multiplication | Passed |
| FP16 division | Passed |
| Consecutive result transactions | Passed |
| Reset recovery | Passed |

### 11.3 Regression Evolution

| Verification metric | Previous regression | Final regression |
|---|---:|---:|
| Test scenarios | 21 | 40 |
| Total checks | 664 | 2,097 |
| Passed checks | 664 | 2,097 |
| Failed checks | 0 | 0 |
| Success rate | 100% | 100% |

| Regression improvement | Value |
|---|---:|
| Additional test scenarios | 19 |
| Additional passing checks | 1,433 |
| Increase in verification check count | 215.81% |
| Final check count relative to previous regression | 3.16x |

The expanded regression extends verification beyond native
binary arithmetic results to include decimal result conversion,
display formatting and peripheral transaction coordination.

The verification check count represents executed testbench
assertions and does not represent exhaustive functional coverage
of every possible numerical input.

### 11.4 Final Simulation Summary

    ==================================================
    PROTEUS SYSTEM INTEGRATION VERIFICATION
    ==================================================
    Numbered Tests : 40
    Passed Checks  : 2097
    Failed Checks  : 0
    Total Checks   : 2097
    SYSTEM INTEGRATION VERIFICATION PASSED
    ==================================================

## 12. Synthesis and Implementation

### 12.1 Implementation Configuration

| Implementation parameter | Configuration |
|---|---|
| Target FPGA | xc7a35tcpg236-1 |
| Implementation top | `Basys3_top` |
| Implementation tool | Vivado 2026.1 |
| Target clock frequency | 100 MHz |
| Target clock period | 10 ns |
| Implementation stage | Routed |

### 12.2 Timing Closure

The routed implementation satisfies the specified timing
constraints at the target clock frequency of 100 MHz.

| Timing metric | Routed result |
|---|---:|
| Worst Negative Slack (WNS) | +0.161 ns |
| Total Negative Slack (TNS) | 0.000 ns |
| Failing setup endpoints | 0 |
| Total setup endpoints | 10,401 |
| Worst Hold Slack (WHS) | +0.014 ns |
| Total Hold Slack (THS) | 0.000 ns |
| Failing hold endpoints | 0 |
| Total hold endpoints | 10,401 |
| Worst Pulse Width Slack (WPWS) | +3.750 ns |
| Total Pulse Width Slack (TPWS) | 0.000 ns |
| Failing pulse-width endpoints | 0 |
| Total pulse-width endpoints | 3,800 |
| Timing constraint status | MET |

The routed timing report states:

    All user specified timing constraints are met.

### 12.3 FPGA Resource Utilization

The placed implementation reports the following logic resource
utilization.

| FPGA resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 6,619 | 20,800 | 31.82% |
| Slice registers | 3,695 | 41,600 | 8.88% |

| Remaining resource capacity | Available resources |
|---|---:|
| Unused Slice LUTs | 14,181 |
| Unused Slice registers | 37,905 |

The implementation results establish that the integrated
production architecture fits within the reported logic resource
capacity of the target Artix-7 FPGA.

## 13. Vivado Project Integration

The production RTL can be imported into a Vivado project
targeting the Digilent Basys 3 FPGA.

### 13.1 Project Configuration

| Project setting | Configuration |
|---|---|
| Design sources | All 62 production Verilog design files |
| Shared headers | Both production Verilog header files |
| Synthesis top | `Basys3_top` |
| Simulation source | `topModule_TB.v` |
| Simulation top | `topModule_TB` |
| Simulator | Vivado XSim |
| Target device | xc7a35tcpg236-1 |
| Target clock frequency | 100 MHz |
| Development environment | Vivado 2026.1 |

### 13.2 Design Source Integration

1. Create a Vivado RTL project.
2. Select the Digilent Basys 3 target FPGA.
3. Import all 62 production Verilog design files.
4. Import both shared Verilog header files.
5. Configure the header include paths where required.
6. Set `Basys3_top` as the synthesis top.
7. Import the appropriate board constraint file.
8. Verify the production module hierarchy.
9. Run synthesis.
10. Run implementation.
11. Review the routed timing and utilization reports.

The appropriate board constraints must be supplied before
reproducing the hardware implementation.

### 13.3 Simulation Source Integration

1. Import `topModule_TB.v` as a simulation source.
2. Set `topModule_TB` as the simulation top.
3. Launch behavioral simulation.
4. Execute the complete simulation using the Tcl command:

       run all

5. Review the system integration regression summary.

Simulation sources must remain separate from synthesizable
production design sources.

## 14. Production Source Baseline

The production source inventory corresponds to the enabled
design sources of the final integrated Vivado project.

The final architecture incorporates:

- Corrected expression token addressing.
- Comparison result classification.
- Clocked floating-point addition and subtraction.
- Registered floating-point multiplication stages.
- Native binary-to-decimal result conversion.
- Shared decimal ASCII result presentation.
- Updated LCD result transaction coordination.
- Four-digit decimal seven-segment formatting.
- LED15 negative-result indication.
- Expanded system integration regression.
- Routed timing closure at 100 MHz.

The earlier `FP16AddSub.v` and `DisplayFormatter.v` implementations
are not included in the active production source set.

Historical development and optimization modules are maintained
separately from the final production RTL baseline.

## 15. Release Verification Status

| Engineering milestone | Status |
|---|---|
| Production source inventory | Complete |
| Integrated RTL elaboration | Complete |
| Expression token-addressing correction | Complete |
| Decimal result formatter integration | Complete |
| Floating-point datapath integration | Complete |
| LCD result formatting integration | Complete |
| Seven-segment decimal formatting integration | Complete |
| Negative-result indication integration | Complete |
| Integrated behavioral regression | Passed |
| Maximum expression capacity verification | Passed |
| Decimal display integration verification | Passed |
| System integration verification | 2,097 checks passed |
| Production synthesis | Complete |
| Production implementation | Complete |
| Routed setup timing | Passed |
| Routed hold timing | Passed |
| Routed pulse-width timing | Passed |
| Timing closure at 100 MHz | Achieved |
| Isolated repository source reproduction | Pending |
| Final bitstream generation verification | Not established |
| Physical FPGA board validation | Pending |

The behavioral regression establishes functional correctness
for the exercised system integration scenarios.

The routed implementation establishes timing closure for the
specified 100 MHz implementation constraints.

These results do not independently establish exhaustive
arithmetic correctness, physical peripheral operation or
successful deployment on the physical FPGA board.
