# Proteus User Manual

## 1. Introduction

Proteus is an FPGA-based mathematical calculator implemented using Verilog HDL for the Digilent Basys 3 development board.

The calculator integrates mathematical expression processing, multiple numerical representations, dedicated arithmetic engines, matrix keypad input, seven-segment display output, LCD communication, and LED status indicators.

Unlike a conventional software calculator, Proteus performs mathematical operations through dedicated digital hardware implemented within an Artix-7 FPGA.

## 2. Hardware Requirements

| Component | Purpose |
|---|---|
| Digilent Basys 3 | FPGA development platform |
| Xilinx Artix-7 FPGA | Digital hardware execution |
| 4x4 Matrix Keypad | Numerical and mathematical expression entry |
| I2C-Compatible LCD | Expression, result, and error presentation |
| Four-Digit Seven-Segment Display | Numerical result presentation |
| Onboard LED Array | Numerical mode and operation indication |
| Signed Mode Switch | Signed and unsigned arithmetic selection |
| Reset Pushbutton | System initialization and recovery |

The external keypad and LCD require appropriate physical connections and electrical compatibility with the FPGA.

Physical pin assignments and electrical interface requirements must be established through the final board-specific constraint configuration before hardware deployment.

## 3. System Configuration

| Parameter | Configuration |
|---|---|
| FPGA Device | xc7a35tcpg236-1 |
| Intended System Clock | 100 MHz |
| Default Arithmetic Width | 8 bits |
| Default Fractional Width | 4 bits |
| Floating-Point Representation | IEEE 754 Binary16 |
| System Result Width | 32 bits |
| Expression Storage Width | 160 bits |
| Expression Token Width | 5 bits |
| Maximum Expression Tokens | 32 |
| Maximum Numerical Operands | 6 |
| Maximum Parenthesis Pairs | 3 |
| LCD Character Positions per Row | 20 |

## 4. Physical User Interface

### 4.1 Matrix Keypad

Proteus uses a sixteen-key matrix keypad arranged into four rows and four columns.

| Column 1 | Column 2 | Column 3 | Column 4 |
|:---:|:---:|:---:|:---:|
| 1 | 2 | 3 | A |
| 4 | 5 | 6 | B |
| 7 | 8 | 9 | C |
| * | 0 | # | D |

The keypad supports numerical entry, numerical mode selection, mathematical symbol entry, expression editing, cancellation, and evaluation.

The keypad scanning and debouncing circuits convert physical keypresses into digital input events.

Keys should be pressed individually and released before entering the next key.

### 4.2 Reset Pushbutton

The reset pushbutton initializes the calculator and returns the internal control circuitry to its initial operating state.

Reset can be used to recover from an interrupted calculation or an unexpected operating condition.

Following reset, the LCD interface must complete its initialization sequence before normal LCD communication becomes available.

### 4.3 Signed Mode Switch

The signed mode switch selects the interpretation of applicable integer and fixed-point arithmetic operands.

| Switch Value | Arithmetic Interpretation |
|---|---|
| 0 | Unsigned |
| 1 | Signed |

IEEE 754 binary16 operands contain their own sign representation.

The signed mode switch should be configured before entering an expression.

## 5. Numerical Modes

Proteus supports three numerical operating modes.

| Mode | Representation |
|---|---|
| Integer | Signed or unsigned binary integers |
| Fixed-Point | Scaled binary numerical representation |
| Floating-Point | IEEE 754 binary16 |

### 5.1 Integer Mode

Integer mode performs arithmetic on whole numbers.

With the default eight-bit arithmetic width, the basic operand representation ranges are:

| Interpretation | Minimum | Maximum |
|---|---:|---:|
| Unsigned Integer | 0 | 255 |
| Signed Integer | -128 | 127 |

Fractional numerical literals are not valid integer operands.

Individual arithmetic operations may produce results wider than the basic operand representation.

The operand representation range should therefore not be interpreted as the universal result range of every arithmetic operation.

### 5.2 Fixed-Point Mode

Fixed-point mode represents numerical values using an integer encoding with an implied binary point.

The default configuration uses eight arithmetic bits and four fractional bits.

The numerical resolution is:

    Resolution = 1 / 2^4
               = 0.0625

For an eight-bit fixed-point operand encoding with four fractional bits, the representation ranges are:

| Interpretation | Minimum | Maximum |
|---|---:|---:|
| Unsigned Fixed-Point | 0 | 15.9375 |
| Signed Fixed-Point | -8 | 7.9375 |

Examples of exactly representable values include:

| Decimal Value | Scaled Integer | Binary Encoding |
|---|---:|---|
| 0.0625 | 1 | 00000001 |
| 0.5 | 8 | 00001000 |
| 1.0 | 16 | 00010000 |
| 1.5 | 24 | 00011000 |
| 2.5 | 40 | 00101000 |
| 4.0 | 64 | 01000000 |

Fixed-point arithmetic is subject to finite numerical resolution and operation-specific result widths.

### 5.3 Floating-Point Mode

Floating-point mode uses the IEEE 754 binary16 numerical representation.

| Field | Width |
|---|---:|
| Sign | 1 bit |
| Exponent | 5 bits |
| Fraction | 10 bits |
| Total | 16 bits |

Binary16 supports positive and negative numerical values, normalized numbers, subnormal numbers, signed zero, infinity, and NaN representations.

The arithmetic engine incorporates dedicated floating-point processing hardware for numerical classification, normalization, rounding, and exceptional arithmetic conditions.

Floating-point results are subject to the precision and representable range of binary16.

Examples of binary16 encodings include:

| Decimal Value | Hexadecimal Encoding |
|---|---|
| 0.0 | 0000 |
| 0.5 | 3800 |
| 1.0 | 3C00 |
| 1.5 | 3E00 |
| 2.0 | 4000 |
| 2.5 | 4100 |
| 4.0 | 4400 |
| -1.0 | BC00 |

## 6. Numerical Mode Selection

The numerical mode is selected before mathematical expression entry.

| Key | Function |
|---|---|
| A | Select Floating-Point Mode |
| B | Select Fixed-Point Mode |
| # | Confirm the selected mode and proceed |

Integer mode is the default numerical mode following system initialization.

The selected numerical mode determines how numerical literals are converted and which arithmetic engine processes the expression.

The user should select the numerical mode and configure the signed mode switch before entering the expression.

## 7. Keypad Functions

### 7.1 Numerical Entry

The numerical keys from 0 through 9 enter decimal digits.

Multiple consecutive numerical digits are combined into a numerical literal.

For example:

    1 2 5

represents the numerical literal:

    125

### 7.2 Mathematical Symbol Entry

The D key acts as a mathematical symbol entry prefix.

Press D, release it, and then press the corresponding numerical key to enter the desired mathematical symbol.

| Key Sequence | Symbol | Function |
|---|:---:|---|
| D 0 | . | Decimal Point |
| D 1 | + | Addition |
| D 2 | - | Subtraction or Unary Negative |
| D 3 | * | Multiplication |
| D 4 | / | Division |
| D 5 | ( | Opening Parenthesis |
| D 6 | ) | Closing Parenthesis |
| D 7 | > | Greater-Than Comparison |
| D 8 | < | Less-Than Comparison |
| D 9 | sqrt | Square Root |

The D prefix is not itself stored as a mathematical expression token.

The subsequent numerical key determines the mathematical symbol entered into the expression buffer.

The square-root notation used in this manual is a textual representation of the square-root operation.

### 7.3 Expression Editing

| Key | Function |
|---|---|
| C | Remove the most recently entered expression token |
| * | Cancel the current expression |
| # | Submit the expression for evaluation |

The physical * key cancels expression entry.

Multiplication is entered using the D 3 key sequence.

These two functions must not be confused.

## 8. Mathematical Operations

The expression-entry interface supports the following mathematical operations.

| Operation | Mathematical Representation |
|---|---|
| Addition | A + B |
| Subtraction | A - B |
| Multiplication | A * B |
| Division | A / B |
| Greater-Than Comparison | A > B |
| Less-Than Comparison | A < B |
| Square Root | sqrt(A) |
| Unary Negation | -A |
| Parenthesized Expression | (Expression) |

The available arithmetic behavior depends on the selected numerical representation and the corresponding arithmetic engine.

The internal arithmetic engines also contain dedicated accumulation, running-product, and other arithmetic capabilities.

The presence of an internal arithmetic operation does not necessarily imply that the operation is directly accessible through the mathematical expression-entry interface.

## 9. Expression Processing

### 9.1 Expression Storage

Mathematical expressions are stored as sequences of five-bit tokens within a 160-bit expression buffer.

Each numerical digit, mathematical operator, decimal point, or parenthesis occupies an expression token.

The maximum expression capacity is 32 tokens.

The expression submission key and mathematical symbol prefix are control inputs rather than stored mathematical expression tokens.

### 9.2 Operator Precedence

Proteus evaluates mathematical expressions according to operator precedence rather than simply evaluating every operation from left to right.

For ordinary arithmetic expressions, the evaluation order is:

1. Parenthesized expressions.
2. Applicable unary operations.
3. Multiplication and division.
4. Addition and subtraction.

Parentheses can be used to explicitly specify the intended evaluation order.

Comparison operations are also supported by the expression evaluator.

### 9.3 Parenthesized Expressions

Parentheses allow mathematical subexpressions to be evaluated before surrounding operations.

For example:

    2 + 3 * 4 = 14

Whereas:

    (2 + 3) * 4 = 20

The expression-processing architecture supports up to three parenthesis pairs.

### 9.4 Expression Capacity

| Expression Resource | Maximum |
|---|---:|
| Expression Tokens | 32 |
| Numerical Operands | 6 |
| Parenthesis Pairs | 3 |

The maximum expression length refers to stored mathematical tokens rather than the total number of physical keypad presses.

For example, multiplication requires two physical keypresses but occupies one mathematical expression token.

Expressions must remain within all applicable capacity limits.

## 10. Basic Operating Procedure

The following procedure describes the intended calculator operation.

1. Initialize the FPGA calculator.
2. Allow the LCD initialization sequence to complete.
3. Configure the signed mode switch if applicable.
4. Select the desired numerical mode.
5. Confirm the numerical mode using the # key.
6. Enter the mathematical expression using numerical keys and mathematical symbol sequences.
7. Use the C key to correct an incorrectly entered token if necessary.
8. Press # to submit the expression.
9. Allow the arithmetic execution sequence to complete.
10. Observe the numerical result or error indication.

The user should allow the current calculation to complete before attempting to enter another expression.

If necessary, reset the calculator to return to a known initial operating state.

## 11. Worked Operating Examples

The following examples use spaces to distinguish individual physical keypresses.

Unless otherwise stated, the calculator is assumed to have already entered the appropriate expression-entry mode.

### 11.1 Integer Addition

Mathematical Expression:

    12 + 4

Keypad Sequence:

    1 2 D 1 4 #

Expected Result:

    16

Expected Hexadecimal Result:

    00000010

### 11.2 Integer Subtraction

Mathematical Expression:

    9 - 4

Keypad Sequence:

    9 D 2 4 #

Expected Result:

    5

### 11.3 Integer Multiplication

Mathematical Expression:

    6 * 7

Keypad Sequence:

    6 D 3 7 #

Expected Result:

    42

### 11.4 Integer Division

Mathematical Expression:

    8 / 2

Keypad Sequence:

    8 D 4 2 #

Expected Result:

    4

### 11.5 Operator Precedence

Mathematical Expression:

    2 + 3 * 4

Keypad Sequence:

    2 D 1 3 D 3 4 #

Expected Result:

    14

Multiplication is evaluated before addition.

### 11.6 Parenthesized Expression

Mathematical Expression:

    (2 + 3) * 4

Keypad Sequence:

    D 5 2 D 1 3 D 6 D 3 4 #

Expected Result:

    20

The parenthesized addition is evaluated before multiplication.

### 11.7 Nested Parentheses

Mathematical Expression:

    ((2 + 3) * 4)

Keypad Sequence:

    D 5 D 5 2 D 1 3 D 6 D 3 4 D 6 #

Expected Result:

    20

### 11.8 Signed Integer Arithmetic

Configure the signed mode switch for signed arithmetic.

Mathematical Expression:

    -7 + 2

Keypad Sequence:

    D 2 7 D 1 2 #

Expected Result:

    -5

Expected Eight-Bit Two's Complement Encoding:

    11111011

Expected Eight-Bit Hexadecimal Encoding:

    FB

### 11.9 Square Root

Mathematical Expression:

    sqrt(9)

Keypad Sequence:

    D 9 9 #

Expected Result:

    3

### 11.10 Greater-Than Comparison

Mathematical Expression:

    8 > 3

Keypad Sequence:

    8 D 7 3 #

Expected Result:

    1

A result of 1 represents a true comparison.

### 11.11 Less-Than Comparison

Mathematical Expression:

    2 < 1

Keypad Sequence:

    2 D 8 1 #

Expected Result:

    0

A result of 0 represents a false comparison.

### 11.12 Fixed-Point Addition

Select Fixed-Point Mode before entering the expression.

Mathematical Expression:

    1.5 + 2.5

Keypad Sequence:

    1 D 0 5 D 1 2 D 0 5 #

Expected Mathematical Result:

    4.0

Expected Scaled Integer Result:

    64

Expected Hexadecimal Result:

    00000040

The result is encoded using four fractional bits.

### 11.13 Floating-Point Addition

Select Floating-Point Mode before entering the expression.

Mathematical Expression:

    1.5 + 2.5

Keypad Sequence:

    1 D 0 5 D 1 2 D 0 5 #

Expected Mathematical Result:

    4.0

Expected Binary16 Encoding:

    0100010000000000

Expected Hexadecimal Encoding:

    4400

### 11.14 Expression Correction

Suppose the following expression has been entered:

    12 + 5

Press C to remove the final numerical digit.

Enter 4 instead and submit the expression.

Complete Keypad Sequence:

    1 2 D 1 5 C 4 #

Corrected Mathematical Expression:

    12 + 4

Expected Result:

    16

### 11.15 Expression Cancellation

Enter the following expression without submitting it:

    12 + 3

Keypad Sequence:

    1 2 D 1 3

Press the physical * key to cancel the expression.

The cancelled expression should not initiate arithmetic execution.

### 11.16 Maximum-Capacity Expression

Mathematical Expression:

    (000000000001+000000000002)+0003

Expression Composition:

| Token Category | Count |
|---|---:|
| Numerical Digits | 28 |
| Addition Operators | 2 |
| Opening Parentheses | 1 |
| Closing Parentheses | 1 |
| Total Tokens | 32 |

Expected Result:

    6

This expression exercises the complete 32-token expression storage capacity.

Leading zeros do not change the mathematical value of the numerical operands.

## 12. Display Operation

### 12.1 Seven-Segment Display

The onboard four-digit seven-segment display provides a numerical representation of the arithmetic result.

The display circuitry incorporates numerical formatting, digit selection, segment decoding, decimal-point control, and multiplexed display operation.

The physical display contains four digit positions and therefore cannot simultaneously present every digit of an arbitrary 32-bit result.

The displayed representation depends on the numerical mode and the implemented display formatting logic.

### 12.2 LCD Display

The external LCD provides textual information associated with mathematical expression entry and arithmetic execution.

The LCD communication architecture supports:

- Mathematical expression presentation.
- Arithmetic result presentation.
- Error indication.
- LCD initialization.
- Command transmission.
- Character transmission.

The LCD transaction coordinator processes twenty character positions per row.

The LCD communicates with the FPGA through the I2C interface.

### 12.3 Hexadecimal Result Representation

The LCD result interface can present arithmetic results using an eight-digit hexadecimal representation.

For example, the integer result 16 can be represented as:

    RESULT: 00000010

The displayed hexadecimal value represents the underlying digital arithmetic result.

The interpretation of that value depends on the selected numerical mode.

| Numerical Mode | Mathematical Result | Encoded Result |
|---|---:|---|
| Integer | 4 | 00000004 |
| Fixed-Point | 4.0 | 00000040 |
| Floating-Point | 4.0 | 00004400 |

Although the mathematical values are equivalent, their digital encodings are different.

### 12.4 LED Indicators

The onboard LED array provides visual information associated with numerical mode selection, arithmetic operation selection, and system status.

The ModeOperationIndicators module determines the LED output patterns.

The exact LED assignments are defined by the production RTL and the final board-specific constraint configuration.

## 13. Error Handling

Proteus incorporates error detection within the expression-processing and arithmetic subsystems.

### 13.1 Division by Zero

Mathematical Expression:

    8 / 0

Keypad Sequence:

    8 D 4 0 #

Expected Behavior:

    Arithmetic error indication

The system-level regression verifies division-by-zero error handling in integer mode.

### 13.2 Invalid Integer Representation

Mathematical Expression:

    1.5

Keypad Sequence:

    1 D 0 5 #

Expected Behavior in Integer Mode:

    Numerical encoding error indication

Integer mode does not accept fractional numerical operands.

Select Fixed-Point Mode or Floating-Point Mode when entering fractional values.

### 13.3 Unmatched Parentheses

Mathematical Expression:

    (2 + 3

Keypad Sequence:

    D 5 2 D 1 3 #

Expected Behavior:

    Expression error indication

The opening parenthesis does not have a corresponding closing parenthesis.

### 13.4 Expression Capacity Violations

Expressions must remain within the supported token, operand, and parenthesis capacities.

Expressions exceeding these limits are outside the documented operating capacity of the calculator.

The user should simplify or divide an excessively long expression into smaller expressions.

### 13.5 Error Recovery

If an error occurs:

1. Review the mathematical expression.
2. Confirm that the selected numerical mode is appropriate.
3. Verify that all parentheses are correctly matched.
4. Check that the numerical operands are representable.
5. Check for invalid arithmetic operations.
6. Reset the calculator if necessary.
7. Re-enter the corrected expression.

## 14. Troubleshooting

| Observed Condition | Possible Cause | Recommended Action |
|---|---|---|
| Keypress is not recognized | Key released too quickly or keypad connection issue | Press and release the key individually and inspect the keypad connections |
| Incorrect mathematical symbol | Incorrect D-prefix sequence | Review the mathematical symbol table |
| Expression disappears | Physical * key was pressed | Re-enter the expression and use D 3 for multiplication |
| Fractional operand produces an error | Integer mode is selected | Select Fixed-Point or Floating-Point Mode |
| Negative operand is not interpreted correctly | Signed mode configuration is inappropriate | Review the signed mode switch setting |
| Unexpected hexadecimal result | Result encoding differs from its decimal interpretation | Interpret the result according to the selected numerical mode |
| Expression produces an error | Invalid syntax or unmatched parentheses | Review and correct the expression |
| Division produces an error | Divisor is zero | Enter a valid nonzero divisor |
| LCD does not initialize | Communication, wiring, power, or initialization issue | Verify electrical compatibility, wiring, constraints, and LCD initialization |
| No visible hardware response | Missing or invalid FPGA configuration | Verify the final constraints and programmed bitstream |

The troubleshooting recommendations describe intended hardware operation and potential diagnostic actions.

They do not represent independently verified physical hardware observations.

## 15. Operational Limitations

Proteus is a finite-capacity digital arithmetic system.

The following limitations apply:

- Mathematical expressions are limited to 32 stored tokens.
- Expressions support a maximum of six numerical operands.
- Expressions support a maximum of three parenthesis pairs.
- Integer operands are subject to finite representation ranges.
- Fixed-point operands are subject to finite numerical resolution.
- Floating-point arithmetic is subject to binary16 precision and rounding.
- Arithmetic result widths depend on the implemented operation.
- The seven-segment display has a finite number of digit positions.
- The LCD interface processes twenty character positions per row.
- Internal arithmetic capabilities are not necessarily exposed through the keypad interface.
- Physical operation requires complete board-specific electrical and timing constraints.

Proteus is not intended to provide arbitrary-precision mathematical computation.

## 16. Behavioral Verification

The integrated calculator was exercised using the self-checking topModule_TB behavioral testbench.

| Verification Metric | Result |
|---|---:|
| Numbered Test Scenarios | 21 |
| Passed Verification Checks | 664 |
| Failed Verification Checks | 0 |
| Total Verification Checks | 664 |
| Check Success Rate | 100% |
| Behavioral Regression Status | PASSED |

The regression exercises:

- System reset and LCD initialization.
- Matrix keypad input.
- Integer arithmetic.
- Fixed-point arithmetic.
- Floating-point arithmetic.
- Mathematical operator precedence.
- Parenthesized expressions.
- Nested parentheses.
- Signed arithmetic.
- Square-root operations.
- Comparison operations.
- Division-by-zero error handling.
- Numerical encoding error handling.
- Expression syntax error handling.
- Expression cancellation.
- Expression correction.
- Maximum-capacity expression processing.
- Reset recovery.

The behavioral testbench uses simulated keypad input and modeled I2C acknowledgment behavior.

Successful behavioral verification does not independently establish physical keypad operation, complete LCD character correctness, electrical compatibility, or hardware timing closure.

## 17. Hardware Deployment Status

| Deployment Activity | Status |
|---|---|
| Production RTL Documentation | COMPLETED |
| System-Level Behavioral Verification | PASSED |
| System Architecture Documentation | COMPLETED |
| Archived Synthesis | COMPLETED |
| Archived Implementation | COMPLETED |
| Archived 25 MHz Timing Analysis | PASSED |
| Final Board-Specific Constraints | PENDING |
| Final Production RTL Synthesis | PENDING |
| Final 100 MHz Implementation | PENDING |
| Final 100 MHz Timing Closure | PENDING |
| Hardware-Ready Bitstream | PENDING |
| Physical Hardware Demonstration | PENDING |

The archived implementation reports provide an engineering baseline for the calculator architecture.

The archived timing results do not establish timing closure for the final production RTL at the intended 100 MHz operating frequency.

Physical deployment requires completion of the outstanding implementation and hardware verification activities.

## 18. Conclusion

Proteus demonstrates the integration of mathematical expression processing, numerical representation conversion, dedicated arithmetic datapaths, sequential control circuitry, and peripheral communication within an FPGA-based calculator architecture.

The calculator provides a unified expression-entry interface for integer, fixed-point, and floating-point arithmetic.

This manual documents the intended operating procedure and the behavior exercised through system-level simulation.

Final physical operation remains subject to board-specific constraint completion, implementation verification, bitstream generation, and hardware validation.
