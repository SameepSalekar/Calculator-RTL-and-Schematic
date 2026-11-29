# Expression Token Index

## 1. Overview

The Expression Token Index is a data-position counter implemented within the ExpressionEvaluator module of the Proteus calculator.

Its primary responsibility is to track the current token position within an encoded mathematical expression. As the evaluator processes numerical operands, arithmetic operators, comparison operators, and parentheses, the counter advances through the expression in a controlled manner.

Unlike a continuously incrementing counter, the Expression Token Index advances only when an expression token has been consumed. It retains its current value during operand conversion, arithmetic execution, operator reduction, and other intermediate operations.

This implementation demonstrates the application of conditional counters in expression parsing, sequential data processing, and finite-state-machine-controlled digital systems.

## 2. RTL Architecture

The ExpressionEvaluator module uses a stack-based architecture to evaluate mathematical expressions while respecting operator precedence and parenthetical grouping.

The principal components associated with expression token processing are:

| Component | Description |
|---|---|
| HeldTokens | Stores the encoded mathematical expression. |
| HeldTokenCount | Stores the total number of tokens in the captured expression. |
| TokenIndex | Identifies the current token position. |
| TokenBitOffset | Calculates the starting bit position of the current token. |
| CurrentToken | Represents the token selected from the stored expression. |
| EndOfExpression | Indicates whether all expression tokens have been consumed. |
| LiteralBuffer | Stores the numerical tokens belonging to the current operand. |
| LiteralLength | Tracks the number of tokens accumulated for the current numerical operand. |
| ValueStack | Stores converted operands and intermediate arithmetic results. |
| OperatorStack | Stores arithmetic operators and opening parentheses awaiting processing. |
| CurrentState | Represents the current state of the expression evaluation controller. |

The ExpressionEvaluator module also instantiates the SequentialOperandEntry module, which converts numerical literals into their corresponding integer, fixed-point, or FP16 representations.

## 3. Counter Specifications

| Parameter | Specification |
|---|---|
| Counter name | TokenIndex |
| Counter classification | Data-position counter |
| Counter width | 6 bits |
| Initial value | 0 |
| Maximum expression capacity | 32 tokens |
| Valid token positions | 0 to 31 |
| Maximum terminal count | 32 |
| Token width | 5 bits |
| Expression storage width | 160 bits |
| Token address width | 8 bits |
| Maximum numerical literal length | 16 tokens |
| Maximum number of operands | 6 |
| Maximum number of parenthesis pairs | 3 |
| Increment amount | 1 |
| Counting direction | Upward |
| Clocking method | Positive-edge triggered |
| Reset method | Synchronous reset and Clear |
| Increment control | Expression evaluation state machine |

The six-bit counter accommodates both the thirty-two valid token positions and the terminal count of thirty-two.

The terminal count represents the position immediately following the final token rather than an additional stored token.

## 4. Counter Operation

### 4.1 Initialization

The TokenIndex register is initialized to zero when reset or Clear is asserted.

It is also initialized to zero when a new expression evaluation begins. At this point, the incoming expression and its token count are captured in HeldTokens and HeldTokenCount.

This ensures that each expression is processed independently from its first token.

### 4.2 Conditional Increment

The TokenIndex register advances under four distinct conditions.

| Increment condition | Description |
|---|---|
| Unary negative sign consumption | Advances when a subtraction token is interpreted as the negative sign of a numerical operand. |
| Operator insertion | Advances when an operator or opening parenthesis is accepted into the operator stack. |
| Closing parenthesis consumption | Advances when the corresponding parenthetical expression has been reduced and its opening parenthesis is removed from the operator stack. |
| Numerical token consumption | Advances when a digit or decimal-point token is appended to the numerical literal buffer. |

Each successful token consumption increments TokenIndex by exactly one.

The counter does not advance merely because the evaluator changes state. Its advancement is associated with the acceptance and processing of an expression token.

### 4.3 Counter Retention

The TokenIndex register retains its current value whenever no valid token consumption occurs.

Counter retention is particularly important during:

- Numerical operand conversion.
- Arithmetic-core availability delays.
- Arithmetic operation execution.
- Operator precedence reductions.
- Parenthetical expression reductions.
- Expression completion and error handling.

For example, when an incoming addition operator requires an existing multiplication operation to be evaluated first, the addition token remains at its current position until the multiplication reduction has completed.

This prevents tokens from being skipped during intermediate processing.

### 4.4 Terminal Count Detection

Expression completion is detected using the following comparison:

    assign EndOfExpression = (TokenIndex >= HeldTokenCount);

For a successfully processed expression, TokenIndex eventually becomes equal to HeldTokenCount.

Reaching this condition indicates that no additional input tokens remain. Any outstanding arithmetic operations must still be reduced before the evaluator can produce its final result.

Consequently, reaching the terminal count and completing expression evaluation are related but distinct events.

## 5. Token Address Generation

Each mathematical expression is stored as a sequence of five-bit tokens within a 160-bit register.

The starting bit position of an individual token is determined by multiplying its token index by five.

    TokenBitOffset = TokenIndex * 5

The corresponding token occupies five consecutive bits beginning at the calculated offset.

| TokenIndex | Starting bit position | Selected bits |
|---:|---:|---|
| 0 | 0 | [4:0] |
| 1 | 5 | [9:5] |
| 2 | 10 | [14:10] |
| 12 | 60 | [64:60] |
| 13 | 65 | [69:65] |
| 16 | 80 | [84:80] |
| 20 | 100 | [104:100] |
| 30 | 150 | [154:150] |
| 31 | 155 | [159:155] |

### 5.1 Address Width Correction

During maximum-length expression verification, incorrect token selection was observed when processing longer expressions.

The original token-selection expression performed the multiplication directly within the indexed part-select:

    assign CurrentToken = EndOfExpression ? 5'b00000 : HeldTokens[(TokenIndex * 3'b101) +: 5];

The original expression did not explicitly guarantee sufficient multiplication width for every token address.

Although TokenIndex requires only six bits, the calculated bit offset requires eight bits to represent all valid starting positions within the expression register.

The maximum valid starting position is:

    31 * 5 = 155

A six-bit unsigned value can represent only values from 0 to 63, whereas an eight-bit unsigned value can represent values from 0 to 255.

The corrected implementation explicitly defines an eight-bit intermediate address:

    wire [7:0] TokenBitOffset;

    assign TokenBitOffset = {2'b00, TokenIndex} * 8'b00000101;
    assign CurrentToken = EndOfExpression ? 5'b00000 : HeldTokens[TokenBitOffset +: 5];

The testbench token-packing and reference-selection calculations were also updated to use explicitly widened address expressions.

This correction preserves the original counter width, token storage capacity, state machine, and expression evaluation architecture while addressing the identified token-address width limitation.

## 6. Expression Evaluation Sequencing

The ExpressionEvaluator module coordinates token consumption through a finite state machine.

| State | Function |
|---|---|
| STATE_IDLE | Waits for a new expression evaluation request. |
| STATE_SCAN | Examines the current token and determines the required processing action. |
| STATE_NUMBER | Accumulates numerical tokens into the literal buffer. |
| STATE_CONVERT | Initiates numerical operand conversion. |
| STATE_WAIT_CONVERSION | Waits for the converted operand to become available. |
| STATE_ISSUE | Initiates the required arithmetic operation when the arithmetic core is available. |
| STATE_WAIT_CORE | Waits for arithmetic operation completion. |
| STATE_COMPLETE | Produces the final expression result and completion indication. |
| STATE_ERROR | Reports an invalid expression, conversion failure, or arithmetic failure. |

Token consumption occurs primarily in STATE_SCAN and STATE_NUMBER.

The remaining states perform intermediate operations without advancing the expression token counter.

This separation allows the evaluator to process expressions containing multiple operands and operators without requiring every token to be processed within a single clock cycle.

## 7. Functional Verification

A self-checking Verilog testbench is provided to verify the Expression Token Index and its interaction with the expression evaluation controller.

The testbench instantiates the actual ExpressionEvaluator module and its SequentialOperandEntry dependency.

A behavioral arithmetic-core model supplies arithmetic results, comparison flags, completion signals, and configurable error conditions. This allows the expression evaluation controller to be verified independently of the complete Proteus arithmetic subsystem.

### 7.1 Verification Scenarios

The testbench contains thirty-three numbered verification scenarios.

| Test | Verification scenario |
|---:|---|
| 1 | Reset and initialization |
| 2 | Single-digit operand |
| 3 | Multiple-digit operand |
| 4 | Addition |
| 5 | Subtraction |
| 6 | Multiplication |
| 7 | Division |
| 8 | Operator precedence |
| 9 | Parenthesized expression |
| 10 | Nested parentheses |
| 11 | Unary negative sign |
| 12 | Square root |
| 13 | Greater-than comparison |
| 14 | Less-than comparison |
| 15 | Fixed-point decimal operand |
| 16 | FP16 decimal operand |
| 17 | Maximum thirty-two-token expression |
| 18 | Empty expression rejection |
| 19 | Invalid token rejection |
| 20 | Unmatched parenthesis |
| 21 | Integer operand encoding error |
| 22 | Operand encoding overflow |
| 23 | Division by zero |
| 24 | Integer multiplication overflow |
| 25 | Excessive token count rejection |
| 26 | Arithmetic-core error |
| 27 | Arithmetic-core overflow |
| 28 | Counter stability during core availability delay |
| 29 | Reset during operand conversion |
| 30 | Recovery following reset |
| 31 | Clear during arithmetic reduction |
| 32 | Recovery following Clear |
| 33 | Consecutive expression evaluations |

The fixed-point and FP16 scenarios verify numerical literal conversion. The behavioral arithmetic-core model is primarily intended for integer arithmetic and expression sequencing verification rather than exhaustive fixed-point or floating-point arithmetic verification.

### 7.2 Counter Verification

The testbench maintains independent monitoring variables to track expected counter behavior and categorize token consumption events.

| Verification variable | Purpose |
|---|---|
| PreviousTokenIndex | Stores the counter value before the current clock transition. |
| ExpectedTokenIndex | Represents the expected counter value following the clock transition. |
| PreviousState | Stores the evaluator state before the clock transition. |
| IndexIncrementCount | Counts the total number of token index increments. |
| NegativeSignCount | Counts consumed unary negative signs. |
| OperatorPushCount | Counts operators and opening parentheses inserted into the operator stack. |
| CloseParenthesisCount | Counts consumed closing parentheses. |
| NumberTokenCount | Counts consumed digits and decimal points. |
| ConversionWaitCycles | Counts cycles spent waiting for numerical conversion. |
| CoreIssueWaitCycles | Counts cycles spent waiting for arithmetic-core availability. |
| CoreWaitCycles | Counts cycles spent waiting for arithmetic completion. |
| DoneCount | Counts expression completion events. |

The total number of token index increments is checked against the sum of the individual token consumption categories.

    IndexIncrementCount = NegativeSignCount
                        + OperatorPushCount
                        + CloseParenthesisCount
                        + NumberTokenCount

For successfully evaluated expressions, the final token index and total increment count are expected to equal the captured expression token count.

### 7.3 Maximum-Capacity Verification

The maximum-capacity verification scenario uses the following expression:

    (000000000001+000000000002)+0003

This expression contains thirty-two tokens distributed across three numerical operands, two addition operators, and one pair of parentheses.

| Verification parameter | Expected value |
|---|---:|
| Total expression tokens | 32 |
| Numerical tokens | 28 |
| Operator insertion events | 3 |
| Closing parenthesis events | 1 |
| Unary negative sign events | 0 |
| Total counter increments | 32 |
| Final TokenIndex | 32 |
| Arithmetic result | 6 |

This scenario exercises token selection throughout the complete 160-bit expression storage capacity and verifies the terminal count of the six-bit token index counter.

### 7.4 Verification Reporting

The testbench automatically records successful and unsuccessful verification checks using PassedChecks and FailedChecks.

A final verification summary is printed to the simulation console after all numbered scenarios have been executed.

The regression is considered successful when FailedChecks equals zero.

A simulation watchdog and expression completion timeout are included to detect unexpected stalls or incomplete expression evaluations.

## 8. Simulation Waveform

The simulation waveform configuration organizes the testbench signals into functional groups to simplify the analysis of expression evaluation and token index behavior.

The waveform configuration contains the following thirteen groups:

| Waveform group | Description |
|---|---|
| Clk and Reset | Clock, reset, and Clear signals. |
| Expression Evaluation Inputs | Encoded expression, token count, numerical mode, signed mode, and evaluation request. |
| Arithmetic Core Communication | Arithmetic operation requests, operands, results, status flags, and completion signals. |
| Expression Evaluation Outputs | Final result, result validity, completion, busy status, and error indications. |
| Verification Results | Successful checks, failed checks, and completion event counts. |
| Token Consumption Counters | Total counter increments and individual token consumption categories. |
| Operation Wait Cycle Counters | Numerical conversion, arithmetic availability, and arithmetic execution wait cycles. |
| Behavioral Arithmetic Core | Captured arithmetic requests, interpreted operands, calculated values, and model timing. |
| Error Injection and Core Availability | Configurable arithmetic errors, overflow conditions, and availability delays. |
| Expression Token Index Monitoring | Previous and expected token index values, previous state, and monitoring controls. |
| Design and Timing Parameters | Numerical widths, clock period, arithmetic model delay, and expression capacity limits. |
| State Definitions | Encoded expression evaluator state constants. |
| Token, Operation and Numerical Mode Definitions | Encoded mathematical tokens, arithmetic operations, and numerical representation modes. |

The waveform configuration provides a structured representation of the testbench-level signals and verification counters.

The expression token index behavior can be examined through the previous and expected index values, token consumption counters, operation wait cycle counters, and verification results.

The waveform database stores the recorded simulation activity, while the waveform configuration defines the organization and display settings of the selected signals.

## 9. Elaborated RTL Schematic

The elaborated RTL schematic provides a graphical representation of the ExpressionEvaluator architecture and its associated numerical operand conversion logic.

The schematic illustrates the relationship between the expression storage registers, token index counter, token address-generation logic, token-selection logic, state machine, operand stack, and operator stack.

The principal counter-related structures include:

- Six-bit token index register.
- Counter increment logic.
- Conditional register update logic.
- Reset and initialization logic.
- Eight-bit token address-generation logic.
- Indexed token-selection logic.
- Terminal count comparison logic.
- State-dependent token consumption control.

The elaborated design is used to examine the logical architecture of the RTL before technology-specific synthesis and physical implementation.

The schematic represents the complete ExpressionEvaluator module rather than an isolated counter circuit. This preserves the relationship between the token index counter and the expression evaluation logic that controls its operation.

## 10. Directory Contents

| File | Description |
|---|---|
| README.md | Documentation of the Expression Token Index architecture, operation, address generation, verification, and schematic. |
| ExpressionEvaluator.v | RTL implementation of the expression evaluation controller and token index counter. |
| SequentialOperandEntry.v | Numerical operand conversion module instantiated by ExpressionEvaluator. |
| ExpressionEvaluator_TB.v | Self-checking testbench containing thirty-three numbered verification scenarios. |
| ExpressionEvaluator_TB_behav.wcfg | Organized Vivado behavioral simulation waveform configuration. |
| ExpressionEvaluator_TB_behav.wdb | Recorded behavioral simulation waveform database. |
| schematic.sch | Elaborated RTL schematic of the expression evaluation architecture. |

## 11. Development and Verification Environment

| Component | Specification |
|---|---|
| Hardware description language | Verilog HDL |
| Development environment | AMD Vivado |
| Simulation environment | Vivado XSim |
| Target development board | Digilent Basys 3 |
| Target FPGA | Xilinx Artix-7 XC7A35T |
| Clock frequency | 100 MHz |
| Clock period | 10 ns |
| Design top module | ExpressionEvaluator |
| Simulation top module | ExpressionEvaluator_TB |
| RTL dependency | SequentialOperandEntry |
| Verification methodology | Self-checking behavioral simulation |
| Schematic representation | Elaborated RTL design |

The Expression Token Index demonstrates how a conditionally enabled counter can coordinate sequential data consumption within a more complex digital processing architecture.

Its integration with expression storage, address generation, operand conversion, stack operations, arithmetic handshaking, and finite state machine control illustrates the role of data-position counters in practical digital system design.
