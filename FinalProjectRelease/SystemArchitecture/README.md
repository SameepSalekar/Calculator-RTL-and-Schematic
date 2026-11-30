# Proteus System Architecture

## 1. Overview

This directory documents the hierarchical hardware architecture of the Proteus FPGA calculator.

The architecture is implemented using synthesizable Verilog HDL and integrates expression processing, numerical representation conversion, arithmetic execution, peripheral communication, and display management within a single FPGA design.

The architectural diagrams illustrate the structural relationships between production RTL modules, their hierarchical organization, and their associated data and control interfaces.

## 2. Hardware Configuration

| Parameter | Configuration |
|---|---|
| Development board | Digilent Basys 3 |
| FPGA family | Xilinx Artix-7 |
| FPGA device | xc7a35tcpg236-1 |
| Hardware description language | Verilog HDL |
| Development environment | Vivado 2026.1 |
| FPGA-level top module | Basys3_top |
| System integration module | topModule |
| Intended operating frequency | 100 MHz |
| Production RTL modules | 62 |
| Default arithmetic width | 8 bits |
| Default fractional width | 4 bits |
| System result width | 32 bits |
| Expression storage width | 160 bits |
| Maximum expression length | 32 tokens |
| Expression token width | 5 bits |
| Maximum operands | 6 |
| Maximum parenthesis pairs | 3 |

## 3. Architectural Organization

The Proteus architecture is divided into the following functional subsystems.

| Subsystem | Principal responsibility |
|---|---|
| Board-Level Integration | FPGA peripheral interface mapping |
| Clock and Reset Management | System timing and reset distribution |
| Matrix Keypad Interface | Physical keypad scanning and debouncing |
| User Interface | Numerical mode selection and expression entry |
| Expression Processing | Token decoding, operand conversion, and expression evaluation |
| Arithmetic Control | Request management, execution sequencing, and result capture |
| Integer Datapath | Signed and unsigned integer arithmetic |
| Fixed-Point Datapath | Scaled numerical arithmetic |
| Floating-Point Datapath | IEEE 754 binary16 arithmetic |
| Display Architecture | Seven-segment, LCD, I2C, and LED communication |

## 4. Architectural Hierarchy

### 4.1 Board-Level Integration

Basys3_top is the FPGA-level wrapper responsible for connecting the physical board interfaces to the integrated calculator.

The wrapper establishes the interface between the internal calculator architecture and the external FPGA peripherals.

### 4.2 System Integration

The topModule module integrates the principal functional subsystems of the calculator.

It coordinates keypad input, expression entry, arithmetic execution, result management, display formatting, and peripheral communication.

### 4.3 Expression Processing

ExpressionEvaluator processes mathematical expressions, manages operator precedence, converts numerical literals, and issues arithmetic requests to ProteusArithmeticCore.

### 4.4 Arithmetic Core

ProteusArithmeticCore coordinates arithmetic request capture, numerical mode selection, execution sequencing, result capture, and arithmetic status management.

The integer, fixed-point, and floating-point arithmetic engines implement the corresponding numerical operations.

## 5. Numerical Datapaths

### 5.1 Integer Datapath

The integer arithmetic engine supports signed and unsigned integer operations through dedicated arithmetic units.

The datapath incorporates:

- Addition and subtraction.
- Signed and unsigned comparison.
- Registered multiplication.
- Sequential multiplication.
- Division.
- Integer square root.
- Accumulation.
- Wide accumulation.
- Multiply-accumulate operations.
- Running-product operations.

### 5.2 Fixed-Point Datapath

The fixed-point arithmetic engine performs arithmetic using parameterized numerical and fractional widths.

The datapath incorporates:

- Fixed-point addition and subtraction.
- Fixed-point multiplication and division.
- Numerical scaling.
- Fixed-point comparison.
- Iterative square root.
- Fixed-point accumulation.
- Running-product operations.

### 5.3 Floating-Point Datapath

The floating-point arithmetic engine operates on IEEE 754 binary16 numerical representations.

The datapath incorporates:

- Floating-point addition and subtraction.
- Sequential floating-point multiplication.
- Floating-point division.
- Floating-point square root.
- Floating-point comparison.
- Running-product operations.
- Wide accumulation.
- Binary16-to-binary32 conversion.
- Floating-point classification.
- Normalization and rounding.
- Special-case resolution.

The floating-point architecture manages numerical representations and exceptional arithmetic conditions through dedicated processing modules.

## 6. Expression Processing Architecture

Mathematical expressions are stored as sequences of five-bit tokens within a 160-bit expression buffer.

The expression-processing subsystem supports:

- Numerical literal entry.
- Expression token storage.
- Numerical representation conversion.
- Operator precedence.
- Parenthesized expressions.
- Unary operations.
- Expression editing and cancellation.
- Arithmetic request sequencing.
- Expression error detection.

The expression evaluator communicates with the arithmetic core through dedicated request, result, and status interfaces.

The architecture supports expressions containing up to 32 tokens, six operands, and three parenthesis pairs.

## 7. Display Architecture

### 7.1 Seven-Segment Display

The seven-segment display path incorporates numerical result formatting, digit selection, decimal-point control, and multiplexed display operation.

### 7.2 LCD Communication

The LCD communication architecture incorporates transaction coordination, character transmission, initialization sequencing, execution delays, and I2C communication.

The subsystem provides textual representations of mathematical expressions, arithmetic results, and error conditions.

### 7.3 LED Indicators

The LED indicators provide visual information concerning numerical mode selection, arithmetic operation selection, and system activity.

## 8. Architectural Diagrams

| Diagram | Description |
|---|---|
| SystemArchitecture.png | Overall hierarchical calculator architecture |
| Basys3_top.png | FPGA-level peripheral interface mapping |
| topModule.png | Integrated system module interconnections |
| ExpressionProcessing.png | Expression storage, conversion, and evaluation architecture |
| ProteusArithmeticCore.png | Arithmetic request, execution, and result architecture |
| IntegerDatapath.png | Integer arithmetic engine structure |
| FixedPointDatapath.png | Fixed-point arithmetic engine structure |
| FP16Datapath.png | Floating-point arithmetic engine structure |
| DisplayArchitecture.png | Seven-segment, LCD, I2C, and LED architecture |

The architectural diagrams are generated using PlantUML and maintained in Portable Network Graphics (PNG) format.

The PNG format provides lossless image compression and preserves the visual clarity of architectural illustrations at their exported resolution.

## 9. Diagram Conventions

The architectural diagrams follow a consistent structural representation.

| Representation | Meaning |
|---|---|
| Outer module boundary | Parent RTL module |
| Nested rectangular block | Instantiated RTL module or identified internal functional block |
| Directed connection | Signal propagation |
| Bidirectional connection | Bidirectional interface |
| Solid blue connection | Principal data or interface path |
| Dashed connection | Selected control or status path |
| Signal label | Associated signal or interface name |
| Interface annotation | Description of grouped signal connections |
| Verilog-style bit range | Signal or bus width |

The diagrams emphasize functional organization and principal module interconnections rather than exhaustive signal-level connectivity.

Related signals may be grouped into a single architectural interface to improve readability and reduce unnecessary connection crossings.

Clock, reset, and secondary status connections may be omitted from subsystem-level illustrations to preserve readability.

The production Verilog RTL remains the authoritative definition of module interfaces, signal widths, parameters, and interconnections.

## 10. Architectural Verification

The integrated calculator architecture was exercised using the self-checking topModule_TB behavioral testbench.

| Verification metric | Result |
|---|---:|
| Numbered test scenarios | 21 |
| Passed verification checks | 664 |
| Failed verification checks | 0 |
| Total verification checks | 664 |
| Check success rate | 100% |
| Behavioral regression status | PASSED |

The regression verifies the exercised interactions between keypad entry, expression processing, numerical conversion, arithmetic execution, error handling, and peripheral communication.

The maximum-capacity expression scenario verifies successful expression storage and evaluation across the complete 32-token expression buffer.

## 11. Scope and Limitations

The architectural diagrams represent the logical organization of the production RTL.

They are intended to explain module hierarchy, functional decomposition, data propagation, and control relationships.

The diagrams do not represent:

- Individual FPGA logic elements.
- Technology-mapped netlists.
- Physical placement.
- Programmable routing resources.
- Post-implementation timing paths.
- Physical FPGA interconnections.

The architectural documentation does not independently establish timing closure at 100 MHz or successful physical hardware operation.

Final synthesis, implementation, timing analysis, and hardware validation remain separate engineering verification activities.
