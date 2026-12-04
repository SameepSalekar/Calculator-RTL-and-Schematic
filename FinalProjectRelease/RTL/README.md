
# Production RTL

## 1. Overview

This directory contains the production Register Transfer Level (RTL)
implementation of the Proteus FPGA calculator.

The design integrates numerical input processing, expression evaluation,
arithmetic execution, result management, decimal result conversion,
error handling, and peripheral communication within a hierarchical
Verilog architecture.

The production source set consists of 62 Verilog module files and
two Verilog definition headers forming the design hierarchy rooted
at Basys3_top.

Development modules, alternative implementations, standalone experimental
designs, and simulation-only testbenches are excluded from this directory.

The production design has achieved post-route timing closure at
100 MHz on the Xilinx Artix-7 FPGA.

## 2. Design Configuration

| Parameter | Configuration |
|---|---|
| Hardware description language | Verilog HDL |
| Target development board | Digilent Basys 3 |
| FPGA family | Xilinx Artix-7 |
| FPGA device | xc7a35tcpg236-1 |
| Synthesis top | Bas3_top |
| System integration module | topModule |
| Production clock frequency | 100 MHz |
| Production clock period | 10 ns |
| Integer operand width | 8 bits |
| Fractional bits | 4 |
| Result width | 32 bits |
| Floating-point representation | IEEE 754 binary16 |
| Maximum expression capacity | 32 tokens |
| Expression token width | 5 bits |
| Expression storage width | 160 bits |
| Maximum operands per expression | 6 |
| Maximum parenthesis pairs | 3 |
| Decimal result storage width | 96 bits |
| Maximum decimal text length | 12 characters |
| Seven-segment display capacity | 4 digits |
| Result presentation | Decimal |

The production clock frequency is supported by the routed timing
results obtained from Vivado 2026.1.

All user-specified timing constraints are satisfied at the configured
100 MHz clock frequency.

## 3. RTL Architecture

The production architecture is organized around two principal modules.

### 3.1 Basys3_top

Basys3_top provides the FPGA-level integration boundary between the
calculator and the physical interfaces of the Basys 3 development board.

It instantiates topModule and establishes the production design
configuration.

### 3.2 topModule

topModule integrates the functional subsystems responsible for:

- Clock and reset management.
- Matrix keypad scanning.
- Keypress debouncing.
- Numerical mode selection.
- Expression entry and token storage.
- Expression evaluation.
- Arithmetic execution.
- Comparison-result identification.
- Decimal result conversion.
- Seven-segment decimal formatting.
- Seven-segment display control.
- LCD transaction coordination.
- I2C communication.
- Mode and operation indication.
- Negative-result indication.

The integrated architecture supports communication between the input,
processing, arithmetic, and output subsystems without requiring a
software processor for expression evaluation.

Arithmetic results remain in their native binary representations
until they are transferred to the decimal result formatting subsystem.

## 4. Production Module Inventory

The production RTL files are categorized according to their primary
functional responsibilities.

### 4.1 System Integration

| Source file | Responsibility |
|---|---|
| Basys3_top.v | FPGA-level integration |
| topModule.v | Calculator subsystem integration and decimal display coordination |
| ClockResetManager.v | Clock and reset management |

Total: 3 modules.

### 4.2 Keypad and Expression Processing

| Source file | Responsibility |
|---|---|
| MatrixKeypadScanner.v | Matrix keypad scanning |
| KeypadDebouncer.v | Keypress stabilization |
| UserInterfaceController.v | User interaction and expression entry |
| ExpressionEvaluator.v | Expression parsing, evaluation, and comparison-result identification |
| SequentialOperandEntry.v | Numerical literal conversion |

Total: 5 modules.

### 4.3 Arithmetic Control and Status

| Source file | Responsibility |
|---|---|
| ProteusArithmeticCore.v | Arithmetic subsystem integration |
| ArithmeticRequestRegister.v | Arithmetic request storage |
| ArithmeticExecutionController.v | Arithmetic execution sequencing |
| ArithmeticResultRegister.v | Arithmetic result storage |
| ArithmeticErrorStatus.v | Arithmetic error management |
| ArithmeticStatusUnit.v | Arithmetic status generation |

Total: 6 modules.

### 4.4 Integer Arithmetic

| Source file | Responsibility |
|---|---|
| IntegerArithmeticEngine.v | Integer arithmetic execution |
| IntegerRunningProduct.v | Sequential integer product accumulation |
| IntegerSquareRoot.v | Integer square-root calculation |
| Accumulator.v | Integer accumulation |
| WideAccumulator.v | Extended-width accumulation |
| MultiplyAccumulateUnit.v | Multiply-accumulate operations |

Total: 6 modules.

### 4.5 Fixed-Point Arithmetic

| Source file | Responsibility |
|---|---|
| FixedPointArithmeticEngine.v | Fixed-point arithmetic execution |
| FixedPointAccumulator.v | Fixed-point accumulation |
| FixedPointRunningProduct.v | Fixed-point product accumulation |
| IterativeIntegerRoot.v | Iterative square-root calculation |

Total: 4 modules.

### 4.6 Floating-Point Arithmetic

| Source file | Responsibility |
|---|---|
| FP16ArithmeticEngine.v | Floating-point arithmetic execution |
| FP16AddSubClocked.v | Clocked floating-point addition and subtraction |
| FP16Classifier.v | Floating-point operand classification |
| FP16Comparator.v | Floating-point comparison |
| FP16Divider.v | Floating-point division |
| FP16LeadingZeroCounter.v | Leading-zero detection |
| FP16NormalizeClocked.v | Clocked significand normalization |
| FP16Normalizer.v | Floating-point normalization |
| FP16Packer.v | Binary16 result construction |
| FP16RightShiftJam.v | Right shifting with sticky-bit generation |
| FP16Rounder.v | Floating-point rounding |
| FP16RunningProduct.v | Floating-point product accumulation |
| FP16SequentialMultiplier.v | Sequential multiplication with registered normalization, rounding, and packing stages |
| FP16SpecialCaseResolver.v | Floating-point special-case handling |
| FP16SquareRoot.v | Floating-point square-root calculation |
| FP16Unpacker.v | Binary16 field extraction |
| FP16WideAccumulator.v | Extended-precision floating-point accumulation |
| FP16toFP32Converter.v | Binary16 to binary32 conversion |
| FP32AccumulatorAdder.v | Binary32 accumulator addition |
| FP32WideAccumulator.v | Binary32 accumulation |

Total: 20 modules.

### 4.7 Shared Arithmetic Components

| Source file | Responsibility |
|---|---|
| CLA_AdderSubtractor.v | Carry-lookahead addition and subtraction |
| SingleBitComparator.v | Single-bit comparison |
| UnifiedComparator.v | Multibit comparison |
| RegisteredProduct.v | Registered multiplication |
| ShiftAddMultiplier.v | Shift-and-add multiplication |
| MultiplierController.v | Multiplication sequencing |
| MultiplierLatencyCounter.v | Multiplication progress tracking |
| SequentialMultiplier.v | Sequential multiplier integration |
| DivideByZeroDetector.v | Zero-divisor detection |
| DividerController.v | Division sequencing |
| ParameterizedDivider.v | Parameterized divider integration |
| UnsignedRestoringDivider.v | Unsigned restoring division |

Total: 12 modules.

### 4.8 Display and Peripheral Communication

| Source file | Responsibility |
|---|---|
| DecimalResultFormatter.v | Conversion of binary arithmetic results into decimal ASCII text |
| SevenSegmentDriver.v | Seven-segment display multiplexing, character decoding, and decimal-point control |
| LCDTransitionCoordinator.v | LCD transaction sequencing and decimal result presentation |
| TextDisplayInterface.v | LCD command and character transmission |
| I2CController.v | I2C communication |
| ModeOperationIndicators.v | Numerical mode, operation, and system status indication |

Total: 6 modules.

LCDTransitionCoordinator.v declares the module
LCDTransactionCoordinator. The original source filename is retained
to preserve consistency with the development project.

### 4.9 Shared Verilog Definition Headers

| Header file | Responsibility |
|---|---|
| ArithmeticDefinitions.vh | Shared arithmetic operation and numerical mode definitions |
| FP16Definitions.vh | Shared floating-point definitions and constants |

Total: 2 headers.

The header files provide shared compile-time definitions and do not
represent independently instantiated hardware modules.

### 4.10 Production Source Inventory Summary

| Functional category | Module count |
|---|---:|
| System Integration | 3 |
| Keypad and Expression Processing | 5 |
| Arithmetic Control and Status | 6 |
| Integer Arithmetic | 6 |
| Fixed-Point Arithmetic | 4 |
| Floating-Point Arithmetic | 20 |
| Shared Arithmetic Components | 12 |
| Display and Peripheral Communication | 6 |
| Total Verilog module files | 62 |

| Source classification | File count |
|---|---:|
| Verilog module files (.v) | 62 |
| Verilog definition headers (.vh) | 2 |
| Total production source files | 64 |

## 5. Principal Module Dependencies

The following table identifies the principal structural dependencies
within the production RTL architecture.

| Parent module | Directly instantiated modules |
|---|---|
| Basys3_top | topModule |
| topModule | ClockResetManager, MatrixKeypadScanner, KeypadDebouncer, UserInterfaceController, ExpressionEvaluator, ProteusArithmeticCore, DecimalResultFormatter, SevenSegmentDriver, LCDTransactionCoordinator, TextDisplayInterface, I2CController, ModeOperationIndicators |
| ExpressionEvaluator | SequentialOperandEntry |
| ProteusArithmeticCore | ArithmeticRequestRegister, ArithmeticExecutionController, ArithmeticResultRegister, ArithmeticErrorStatus, IntegerArithmeticEngine, FixedPointArithmeticEngine, FP16ArithmeticEngine |
| IntegerArithmeticEngine | Accumulator, CLA_AdderSubtractor, IntegerRunningProduct, IntegerSquareRoot, MultiplyAccumulateUnit, ParameterizedDivider, RegisteredProduct, SequentialMultiplier, UnifiedComparator, WideAccumulator |
| FixedPointArithmeticEngine | CLA_AdderSubtractor, FixedPointAccumulator, FixedPointRunningProduct, IterativeIntegerRoot, ParameterizedDivider, RegisteredProduct, SequentialMultiplier, UnifiedComparator |
| FP16ArithmeticEngine | FP16AddSubClocked, FP16Comparator, FP16Divider, FP16RunningProduct, FP16SequentialMultiplier, FP16SquareRoot, FP16WideAccumulator |
| SequentialMultiplier | MultiplierController, MultiplierLatencyCounter, ShiftAddMultiplier |
| ParameterizedDivider | DivideByZeroDetector, DividerController, UnsignedRestoringDivider |
| FP16WideAccumulator | FP32WideAccumulator |
| FP32WideAccumulator | FP16toFP32Converter, FP32AccumulatorAdder |

The complete structural architecture is documented separately using
hierarchical RTL block diagrams.

## 6. Numerical Representations

The arithmetic subsystem supports three numerical representations.

### 6.1 Integer Arithmetic

Integer arithmetic operates on binary-encoded operands and supports
signed and unsigned numerical configurations.

The integer datapath incorporates addition, subtraction, multiplication,
division, comparison, square-root calculation, accumulation, and
multiply-accumulate components.

### 6.2 Fixed-Point Arithmetic

Fixed-point arithmetic represents fractional numerical values using
an implicit binary-point position.

The configured fractional precision is four bits, providing a
fractional resolution of 0.0625.

The fixed-point datapath incorporates arithmetic execution,
accumulation, sequential multiplication, division, comparison,
and square-root calculation.

### 6.3 Floating-Point Arithmetic

Floating-point arithmetic uses the IEEE 754 binary16 representation.

The floating-point datapath incorporates operand classification,
field extraction, arithmetic execution, normalization, rounding,
special-case resolution, and result construction.

Binary32 components are incorporated into the extended-precision
floating-point accumulation architecture.

### 6.4 Comparison Results

Comparison operations produce Boolean numerical results rather than
ordinary integer, fixed-point, or floating-point arithmetic values.

The ExpressionEvaluator module provides comparison-result metadata
through the ResultIsComparison output.

This metadata is transferred to DecimalResultFormatter to ensure
that comparison results are presented as decimal zero or one,
independently of the selected numerical representation.

## 7. Expression Processing

The expression-processing subsystem converts debounced keypad events
into mathematical tokens stored within a 160-bit expression buffer.

Each token occupies five bits, allowing a maximum of 32 tokens.

The expression evaluator processes numerical literals, arithmetic
operators, comparison operators, and parenthesized expressions.

Numerical literals are converted into the selected numerical
representation before being submitted to the arithmetic subsystem.

Operator precedence and parenthesis handling are implemented using
value and operator stacks.

### 7.1 Token Address Generation

The bit offset associated with an expression token is calculated as:

    BitOffset = TokenIndex * 5

For a 32-token expression, the final token begins at bit position 155.

Consequently, an eight-bit address calculation is required to represent
the complete range of valid token offsets.

Both UserInterfaceController and ExpressionEvaluator incorporate
explicitly widened token-address calculations.

This prevents address truncation during expression storage and
retrieval.

The corrected addressing logic was verified through the maximum
expression capacity scenario in the system-level testbench.

### 7.2 Numerical Mode Preservation

The numerical representation and signed-mode configuration associated
with an expression are preserved for subsequent result conversion.

This allows the decimal formatting subsystem to interpret the
arithmetic result using the numerical configuration associated
with the submitted expression.

### 7.3 Comparison-Result Identification

The expression evaluator identifies comparison expressions and
communicates the corresponding result classification to the
decimal formatting subsystem.

This prevents Boolean results from being incorrectly interpreted
as fixed-point fractions or binary16 floating-point values.

## 8. Decimal Result Formatting

The production display architecture converts binary arithmetic results
into human-readable decimal representations.

The conversion process is performed after arithmetic execution and
does not modify the underlying arithmetic datapaths.

### 8.1 DecimalResultFormatter

DecimalResultFormatter accepts a 32-bit arithmetic result together
with numerical mode, signed-mode, comparison-result, and error
information.

The module produces a 96-bit ASCII character buffer capable of
representing up to 12 characters.

Its principal responsibilities include:

- Numerical representation decoding.
- Signed magnitude extraction.
- Integer magnitude conversion.
- Fixed-point fraction conversion.
- Binary16 floating-point conversion.
- Binary-to-BCD conversion.
- Decimal digit generation.
- Fractional digit generation.
- Leading-zero suppression.
- Negative-sign generation.
- Scientific notation for sufficiently small floating-point values.
- Comparison-result formatting.
- Special-value and error formatting.

The module uses sequential conversion logic to distribute the
formatting operation across multiple clock cycles.

### 8.2 Decimal Conversion Architecture

The numerical magnitude is represented internally using a 40-bit
scaled magnitude register.

| Register field | Width | Responsibility |
|---|---:|---|
| Integer magnitude | 16 bits | Whole-number representation |
| Fractional magnitude | 24 bits | Binary fractional representation |
| Combined scaled magnitude | 40 bits | Unified conversion representation |

The integer portion is converted into binary-coded decimal using
a sequential shift-and-add-three algorithm.

Fractional decimal digits are generated through repeated
multiplication of the binary fraction by ten.

The resulting decimal digits are converted into ASCII characters
and stored in the output text buffer.

The formatted representation is limited by the available character
capacity and configured fractional digit count. It is not an
unrestricted exact decimal expansion of every floating-point value.

### 8.3 Decimal Formatter Interface

| Signal | Width | Direction | Responsibility |
|---|---:|---|---|
| clk | 1 | Input | System clock |
| reset | 1 | Input | Formatter reset |
| START | 1 | Input | Conversion request |
| ResultIn | 32 | Input | Binary arithmetic result |
| NumericalMode | 2 | Input | Numerical representation selection |
| SignedMode | 1 | Input | Signed numerical configuration |
| ComparisonResult | 1 | Input | Boolean result identification |
| ResultError | 1 | Input | Arithmetic or encoding error |
| DecimalText | 96 | Output | Formatted decimal ASCII characters |
| BUSY | 1 | Output | Conversion in progress |
| DONE | 1 | Output | Conversion completion |

The START, BUSY, and DONE signals coordinate decimal conversion
with the system integration module.

### 8.4 LCD Result Presentation

The LCD transaction coordinator receives the formatted decimal
character buffer following conversion completion.

The LCD presents the formatted numerical result using the
RESULT: prefix.

Negative signs, decimal points, supported scientific notation,
and special-value text are retained in the LCD representation.

The LCD also provides live expression presentation during
expression entry.

### 8.5 Seven-Segment Result Presentation

The system integration module converts the formatted ASCII result
into the digit and decimal-point representation required by
SevenSegmentDriver.

The seven-segment display supports:

- Four decimal digits.
- Decimal-point placement.
- Leading blank positions.
- Negative-result magnitude presentation.
- Error indication for unsupported representations.

A leading negative sign is skipped during seven-segment formatting
and does not consume one of the four available digit positions.

The negative-result status is communicated separately through LED1.

Results containing more integer digits than the display can
represent, or unsupported characters such as scientific notation
markers, produce the seven-segment error indication.

Fractional digits beyond the available display capacity are omitted.

### 8.6 Expected Display Behavior

| Expression | LCD result | Seven-segment display | LED1 |
|---|---|---|---|
| 12 + 4 | 16 | 16 | OFF |
| 7 - 12 | -5 | 5 | ON |
| 1.5 + 2.5 | 4 | 4 | OFF |
| 1.5 - 3.75 | -2.25 | 2.25 | ON |
| 8 > 3 | 1 | 1 | OFF |
| 2 < 1 | 0 | 0 | OFF |
| 8 / 0 | ERROR | EEEE | OFF |

The examples assume the appropriate numerical and signed-mode
configuration for each expression.

These examples describe the intended display behavior of the
production architecture.

## 9. Floating-Point Timing Optimization

### 9.1 Clocked Addition and Subtraction

FP16AddSubClocked provides the clocked floating-point addition
and subtraction implementation used by the production
floating-point arithmetic engine.

The clocked architecture distributes arithmetic processing
across sequential operations rather than relying exclusively
on a single combinational datapath.

### 9.2 Sequential Floating-Point Multiplication

FP16SequentialMultiplier implements floating-point multiplication
using sequential significand multiplication and registered
result-processing stages.

The normal multiplication path incorporates:

- Operand classification and initialization.
- Sequential significand multiplication.
- Significand normalization.
- Floating-point rounding.
- Result packing.

Normalization, rounding, and packing are separated into
dedicated clocked stages to reduce combinational path depth.

The resulting architecture introduces additional processing
cycles while reducing the amount of combinational logic
required between sequential boundaries.

This architectural trade-off contributes to the production
design's ability to satisfy its 100 MHz timing constraints.

## 10. System-Level Functional Verification

The integrated production RTL was exercised using the self-checking
topModule_TB testbench.

The testbench interacts with the matrix keypad interface and provides
a behavioral acknowledgment model for LCD I2C communication.

The actual arithmetic engines and expression-processing modules
remain instantiated during simulation.

The verification scenarios include:

- Reset and initialization.
- Integer addition, subtraction, multiplication, and division.
- Operator precedence.
- Parenthesized and nested expressions.
- Signed integer arithmetic.
- Square-root calculation.
- Greater-than and less-than comparisons.
- Fixed-point arithmetic.
- Floating-point arithmetic.
- Division-by-zero handling.
- Numerical encoding errors.
- Unmatched parentheses.
- Expression cancellation.
- Expression backspace.
- Maximum expression capacity.
- Reset recovery.

### 10.1 Regression Results

| Verification metric | Result |
|---|---:|
| Test scenarios | 21 |
| Passed scenarios | 21 |
| Failed scenarios | 0 |
| Passed checks | 664 |
| Failed checks | 0 |
| Check success rate | 100% |
| Regression status | PASSED |

The maximum-capacity expression was successfully evaluated with the
expected arithmetic result of six.

The regression uses a 1 MHz simulation configuration to reduce
simulation runtime.

These results establish behavioral correctness for the exercised
scenarios.

The existing regression results do not independently establish
exhaustive verification of the decimal result formatter, LCD
decimal presentation, seven-segment decimal formatting, or
physical peripheral operation.

## 11. FPGA Implementation Results

The production RTL was synthesized and implemented using Vivado
2026.1 for the Xilinx Artix-7 xc7a35tcpg236-1 FPGA.

### 11.1 Resource Utilization

| FPGA resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 6,619 | 20,800 | 31.82% |
| Slice registers | 3,695 | 41,600 | 8.88% |

The utilization values correspond to the updated production
implementation incorporating the decimal result formatting
architecture.

### 11.2 Post-Route Timing Results

| Timing metric | Result |
|---|---:|
| Target clock frequency | 100 MHz |
| Target clock period | 10 ns |
| Worst Negative Slack (WNS) | +0.161 ns |
| Total Negative Slack (TNS) | 0.000 ns |
| Worst Hold Slack (WHS) | +0.014 ns |
| Total Hold Slack (THS) | 0.000 ns |
| Worst Pulse Width Slack (WPWS) | +3.750 ns |
| Total Pulse Width Slack (TPWS) | 0.000 ns |
| Failing setup endpoints | 0 |
| Failing hold endpoints | 0 |
| Failing pulse-width endpoints | 0 |
| Timing closure | ACHIEVED |

The routed timing report dated December 3, 2026 confirms that
all user-specified timing constraints are met.

The positive setup, hold, and pulse-width slack values establish
timing closure for the implemented design under the applied
constraints.

Timing closure does not independently establish physical
peripheral functionality or exhaustive external interface
timing verification.

## 12. Vivado Project Integration

The production RTL can be imported into a Vivado project targeting
the xc7a35tcpg236-1 FPGA.

The required configuration is:

| Project setting | Configuration |
|---|---|
| Verilog design sources | All 62 production Verilog module files |
| Verilog definition headers | ArithmeticDefinitions.vh and FP16Definitions.vh |
| Total production source files | 64 |
| Synthesis top | Basys3_top |
| Simulation source | topModule_TB.v |
| Simulation top | topModule_TB |
| Simulator | Vivado XSim |
| Development environment | Vivado 2026.1 |
| Target clock frequency | 100 MHz |
| Target clock period | 10 ns |

The Verilog definition headers must remain accessible to the
modules that reference their shared definitions.

Simulation sources must remain separate from synthesizable
production design sources.

The appropriate Basys 3 board constraints must be supplied
before implementation and bitstream generation.

## 13. Production Source Baseline

The production source files are preserved from the integrated
development project following the expression token-addressing
corrections, floating-point timing optimizations, and decimal
display integration.

### 13.1 Production Source Updates

| Source file | Production revision |
|---|---|
| DecimalResultFormatter.v | Decimal arithmetic result conversion |
| topModule.v | Decimal display integration and negative-sign handling |
| ExpressionEvaluator.v | Comparison-result metadata |
| LCDTransitionCoordinator.v | Decimal LCD result presentation |
| FP16SequentialMultiplier.v | Registered normalization, rounding, and packing |
| SevenSegmentDriver.v | Production display driver synchronization |
| FP16AddSubClocked.v | Clocked floating-point addition and subtraction |
| ArithmeticDefinitions.vh | Shared arithmetic definitions |
| FP16Definitions.vh | Shared floating-point definitions |

### 13.2 Superseded Implementations

| Previous source file | Production replacement |
|---|---|
| FP16AddSub.v | FP16AddSubClocked.v |
| DisplayFormatter.v | DecimalResultFormatter.v and topModule display formatting logic |

The superseded implementations are excluded from the active
production source directory.

Historical implementations and standalone optimization studies
are maintained separately from the production release.

This separation reduces unnecessary source dependencies and
establishes a clearly defined production RTL baseline.

## 14. Release Verification Status

| Engineering milestone | Status |
|---|---|
| Production RTL inventory | Complete |
| Production source synchronization | Complete |
| Expression token-addressing correction | Complete |
| Comparison-result metadata integration | Complete |
| Decimal result formatting integration | Complete |
| Seven-segment negative-sign handling | Complete |
| Integrated behavioral regression | Passed |
| Maximum expression capacity verification | Passed |
| Production synthesis | Complete |
| Production implementation | Complete |
| Timing closure at 100 MHz | Achieved |
| Setup timing verification | Passed |
| Hold timing verification | Passed |
| Pulse-width timing verification | Passed |
| Dedicated decimal display regression | Pending verification |
| Clean-project reproduction of release source set | Pending verification |
| Independent board constraint verification | Pending verification |
| Final bitstream verification | Pending confirmation |
| Physical hardware validation | Pending confirmation |

The production implementation satisfies its applied 100 MHz
timing constraints.

The existing behavioral regression and implementation reports
establish the documented functional and timing results for the
integrated development project.

Dedicated decimal display verification, clean-project
reproduction, and physical hardware validation remain separate
engineering verification milestones.
