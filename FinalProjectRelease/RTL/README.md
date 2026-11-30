# Production RTL

## 1. Overview

This directory contains the production Register Transfer Level (RTL)
implementation of the Proteus FPGA calculator.

The design integrates numerical input processing, expression evaluation,
arithmetic execution, result management, error handling, and peripheral
communication within a hierarchical Verilog architecture.

The production source set consists of 62 Verilog modules forming the
design hierarchy rooted at Basys3_top.

Development modules, alternative implementations, standalone experimental
designs, and simulation-only testbenches are excluded from this directory.

## 2. Design Configuration

| Parameter | Configuration |
|---|---|
| Hardware description language | Verilog HDL |
| Target development board | Digilent Basys 3 |
| FPGA family | Xilinx Artix-7 |
| FPGA device | xc7a35tcpg236-1 |
| Synthesis top | Basys3_top |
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

The production clock frequency represents the intended operating
configuration. Final timing closure at this frequency remains subject
to implementation verification.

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
- Result formatting.
- Seven-segment display control.
- LCD transaction coordination.
- I2C communication.
- Mode and operation indication.

The integrated architecture supports communication between the input,
processing, arithmetic, and output subsystems without requiring a
software processor for expression evaluation.

## 4. Production Module Inventory

The production RTL files are categorized according to their primary
functional responsibilities.

### 4.1 System Integration

| Source file | Responsibility |
|---|---|
| Basys3_top.v | FPGA-level integration |
| topModule.v | Calculator subsystem integration |
| ClockResetManager.v | Clock and reset management |

Total: 3 modules.

### 4.2 Keypad and Expression Processing

| Source file | Responsibility |
|---|---|
| MatrixKeypadScanner.v | Matrix keypad scanning |
| KeypadDebouncer.v | Keypress stabilization |
| UserInterfaceController.v | User interaction and expression entry |
| ExpressionEvaluator.v | Expression parsing and evaluation |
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
| FP16SequentialMultiplier.v | Sequential floating-point multiplication |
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
| DisplayFormatter.v | Display data formatting |
| SevenSegmentDriver.v | Seven-segment display multiplexing |
| LCDTransitionCoordinator.v | LCD transaction sequencing |
| TextDisplayInterface.v | LCD command and character transmission |
| I2CController.v | I2C communication |
| ModeOperationIndicators.v | Numerical mode and operation indication |

Total: 6 modules.

LCDTransitionCoordinator.v declares the module
LCDTransactionCoordinator. The original source filename is retained
to preserve consistency with the development project.

### 4.9 Module Inventory Summary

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
| Total | 62 |

## 5. Principal Module Dependencies

The following table identifies the direct dependencies of the
principal integration modules.

| Parent module | Directly instantiated modules |
|---|---|
| Basys3_top | topModule |
| topModule | ClockResetManager, MatrixKeypadScanner, KeypadDebouncer, UserInterfaceController, ExpressionEvaluator, ProteusArithmeticCore, DisplayFormatter, SevenSegmentDriver, LCDTransactionCoordinator, TextDisplayInterface, I2CController, ModeOperationIndicators |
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

The configured fractional precision is four bits.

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

## 8. System-Level Functional Verification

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

### 8.1 Regression Results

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
scenarios. They do not establish exhaustive functional correctness,
physical peripheral operation, or timing closure at 100 MHz.

## 9. Vivado Project Integration

The production RTL can be imported into a Vivado project targeting
the xc7a35tcpg236-1 FPGA.

The required configuration is:

| Project setting | Configuration |
|---|---|
| Design sources | All 62 production Verilog files |
| Synthesis top | Basys3_top |
| Simulation source | topModule_TB.v |
| Simulation top | topModule_TB |
| Simulator | Vivado XSim |
| Development environment | Vivado 2026.1 |

Simulation sources must remain separate from synthesizable production
design sources.

The appropriate board constraints must be supplied before final
implementation and bitstream generation.

## 10. Production Source Baseline

The production source files are preserved from the integrated
development project following the expression token-addressing
corrections.

The source set was selected according to the module dependencies
reachable from Basys3_top.

Modules outside the production hierarchy are retained in the original
development project but are excluded from this release directory.

This separation reduces unnecessary source dependencies and
establishes a clearly defined production RTL baseline.

## 11. Release Verification Status

| Engineering milestone | Status |
|---|---|
| Production RTL inventory | Complete |
| Production module dependency inspection | Complete |
| Integrated behavioral regression | Passed |
| Maximum expression capacity verification | Passed |
| Clean-project compilation of release source set | Pending |
| Final board constraint verification | Pending |
| Final synthesis and implementation | Pending |
| Timing closure at 100 MHz | Pending |
| Final bitstream generation | Pending |
| Physical hardware validation | Pending |

The existing behavioral regression was performed using the integrated
development project.

A fresh compilation and implementation of the isolated production
source set are required before establishing the final hardware release.
