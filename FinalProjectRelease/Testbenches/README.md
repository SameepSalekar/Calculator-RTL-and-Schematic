
# System-Level Testbench

## 1. Overview

This directory contains the self-checking system-level testbench
developed to verify the integrated Proteus FPGA calculator.

Unlike individual module testbenches, the system-level testbench
evaluates the interaction between the input interface, expression
processing subsystem, arithmetic engines, result management,
decimal conversion and peripheral communication interfaces.

The testbench instantiates `topModule` as the Device Under Test
(DUT) and exercises the actual production RTL through simulated
matrix keypad interactions.

The verification process does not replace the arithmetic engines,
expression evaluator or decimal result formatter with behavioral
arithmetic models.

The final system-level regression consists of 40 numbered test
scenarios and 2,097 successful verification checks.

## 2. Simulation Configuration

| Parameter | Configuration |
|---|---|
| Testbench module | `topModule_TB` |
| Device Under Test | `topModule` |
| DUT instance | `DUT` |
| Hardware description language | Verilog HDL |
| Simulation environment | Vivado XSim |
| Vivado version | 2026.1 |
| Simulation clock frequency | 1 MHz |
| Simulation clock period | 1000 ns |
| Simulation timescale | 1 ns / 1 ps |
| Production clock frequency | 100 MHz |
| Integer operand width | 8 bits |
| Fractional bits | 4 |
| Result width | 32 bits |
| Expression token width | 5 bits |
| Expression storage width | 160 bits |
| Maximum expression capacity | 32 tokens |
| Decimal character buffer | 96 bits |
| Decimal character capacity | 12 characters |
| LCD result row width | 160 bits |
| LCD result row capacity | 20 characters |
| Seven-segment display capacity | 4 digits |
| Keypress duration | 30 ms |
| Key release duration | 30 ms |
| Operation timeout | 500 ms |
| Simulation watchdog | 120 seconds |

The simulation clock frequency is reduced from the production
frequency of 100 MHz to 1 MHz.

The clock-frequency parameter is propagated to the Device Under
Test so that parameterized timing mechanisms operate consistently
with the simulation configuration.

This configuration reduces the number of simulated clock cycles
required for keypad scanning, debouncing, LCD initialization and
peripheral communication.

## 3. Verification Architecture

The testbench consists of ten principal verification components.

| Component | Responsibility |
|---|---|
| Clock and reset generation | Establishes simulation timing and initial conditions |
| Behavioral matrix keypad | Simulates physical keypad interactions |
| LCD acknowledgment model | Supplies I2C acknowledgments |
| Expression reference model | Independently constructs expected expression tokens |
| Arithmetic result verification | Compares native arithmetic results against expected encodings |
| Decimal ASCII reference model | Constructs expected decimal character buffers |
| LCD character transaction monitoring | Captures result characters accepted by the LCD text interface |
| Seven-segment formatting verification | Verifies packed digits, decimal points and enabled positions |
| System event monitoring | Captures arithmetic, conversion and peripheral events |
| Self-checking verification | Compares observed behavior against expected behavior |

The verification architecture exercises the complete production
path from keypad input to arithmetic result presentation.

    Behavioral Matrix Keypad
               |
               v
    Production Keypad Interface
               |
               v
    Expression Processing
               |
               v
    Arithmetic Execution
               |
               v
    Native Binary Result
               |
               v
    Decimal Result Formatter
               |
               v
    Decimal ASCII Buffer
               |
               +----------------------+----------------------+
               |                      |                      |
               v                      v                      v
    LCD Character Interface    Seven-Segment Formatting    LED15
               |                      |                      |
               v                      v                      v
    Character Verification     Digit and Mask Checks     Sign Check

## 4. Behavioral Matrix Keypad Model

The behavioral keypad model represents a 4-by-4 matrix keypad.

The keypad is organized according to the following arrangement:

| Row | Column 0 | Column 1 | Column 2 | Column 3 |
|---|---|---|---|---|
| 0 | 1 | 2 | 3 | A |
| 1 | 4 | 5 | 6 | B |
| 2 | 7 | 8 | 9 | C |
| 3 | * | 0 | # | D |

Each key is represented using a four-bit identifier.

The upper two bits identify the keypad row, while the lower
two bits identify the keypad column.

The behavioral model monitors the `KeypadRows` output generated
by the production matrix keypad scanner.

When a key is held and its corresponding row is driven low,
the model drives the associated keypad column low.

When no key is held, all keypad columns remain high.

The model therefore exercises the actual matrix keypad scanner
and debouncing circuitry instead of directly forcing internal
keypress events.

Each simulated keypress consists of:

1. Selecting the requested key.
2. Holding the key for 30 ms.
3. Releasing the key.
4. Maintaining the released condition for 30 ms.
5. Verifying that exactly one debounced keypress was generated.

## 5. LCD Acknowledgment Model

The testbench includes a behavioral acknowledgment mechanism
for the LCD I2C communication interface.

Pull-up primitives are connected to `LCD_SCL` and `LCD_SDA`
to represent the released state of the communication lines.

The acknowledgment model observes the internal state and phase
counter of `I2CControllerInstance`.

During the address and data acknowledgment states, the model
conditionally drives `LCD_SDA` low.

Outside these acknowledgment intervals, the model releases
`LCD_SDA` into its high-impedance state.

This allows the production LCD initialization and communication
controllers to execute without requiring a physical LCD peripheral.

The testbench verifies:

- Successful LCD initialization.
- Absence of LCD communication errors.
- Completion of LCD result transactions.
- Correct result character generation.
- Absence of unintended repeated result transactions.

The acknowledgment model is not a complete independent I2C slave
or LCD controller implementation.

LCD result characters are verified separately at the character
transaction interface.

## 6. Expression Reference Model

The testbench maintains an independent reference representation
of the expression entered through the simulated keypad.

The reference model uses two principal variables.

| Variable | Width | Responsibility |
|---|---|---|
| `ExpectedTokens` | 160 bits | Stores expected expression tokens |
| `ExpectedTokenCount` | 6 bits | Tracks the expected number of tokens |

Each expression token occupies five bits.

The reference model calculates the token bit offset using
an explicitly widened multiplication.

    BitOffset = ExpectedTokenCount * 5

The address calculation supports the complete 160-bit expression
storage range.

After each numerical digit or mathematical symbol is entered,
the testbench compares:

- The production token count against `ExpectedTokenCount`.
- The production expression buffer against `ExpectedTokens`.

This independently verifies the expression storage process
before the expression is submitted for arithmetic evaluation.

### 6.1 Expression Token Definitions

| Token value | Representation |
|---:|---|
| 0 through 9 | Numerical digits |
| 10 | Decimal point |
| 11 | Addition |
| 12 | Subtraction |
| 13 | Multiplication |
| 14 | Division |
| 15 | Opening parenthesis |
| 16 | Closing parenthesis |
| 17 | Greater-than comparison |
| 18 | Less-than comparison |
| 19 | Square root |

The reference model supports expressions containing up to
32 tokens.

### 6.2 Expression Addressing

| Token index | Starting bit | Ending bit |
|---:|---:|---:|
| 0 | 0 | 4 |
| 1 | 5 | 9 |
| 12 | 60 | 64 |
| 13 | 65 | 69 |
| 20 | 100 | 104 |
| 30 | 150 | 154 |
| 31 | 155 | 159 |

The widened address calculation prevents truncation when
addressing token positions beyond bit 63.

## 7. Testbench Tasks and Reference Functions

The testbench uses reusable Verilog tasks and functions to
organize stimulus generation, reference-model construction
and functional verification.

### 7.1 Verification Tasks

| Task | Responsibility |
|---|---|
| `Check` | Evaluates a verification condition |
| `ResetDUT` | Resets the integrated calculator and reference model |
| `PressKey` | Simulates a complete physical keypress |
| `SelectMode` | Selects the numerical representation |
| `RecordToken` | Updates and verifies the reference expression buffer |
| `EnterDigit` | Enters a numerical digit through the keypad |
| `EnterSymbol` | Enters a mathematical symbol through the keypad |
| `EnterExpression` | Converts an expression string into keypad interactions |
| `WaitForLCDInitialization` | Waits for successful LCD initialization |
| `SubmitExpression` | Submits an expression and verifies its arithmetic result |
| `VerifyDecimalResult` | Verifies decimal conversion, display formatting and result presentation |
| `PrintDecimalText` | Prints the captured decimal ASCII characters |
| `RunExpression` | Executes a complete expression verification sequence |

### 7.2 Reference Functions

| Function | Return width | Responsibility |
|---|---:|---|
| `PackDecimalText` | 96 bits | Constructs the expected decimal ASCII buffer |
| `PackLCDResult` | 160 bits | Constructs the expected LCD result row |

These functions construct expected character representations
independently of the production decimal conversion logic.

The expected mathematical results are supplied explicitly
by the individual verification scenarios.

### 7.3 Self-Checking Mechanism

The `Check` task evaluates a supplied verification condition
using four-state equality.

A condition is considered successful only when it evaluates
to a definite logical one.

False or unknown conditions increment the failed-check counter.

For each unsuccessful condition, the testbench reports:

- The numbered test scenario.
- The verification condition description.
- The simulation time at which the failure occurred.

The verification counters accumulate across the complete
test sequence.

### 7.4 Expression Verification Sequence

The `RunExpression` task organizes a complete expression test
using the following sequence:

1. Reset the Device Under Test.
2. Configure signed or unsigned operation.
3. Wait for LCD initialization.
4. Select the numerical representation.
5. Enter the mathematical expression.
6. Verify the stored expression tokens.
7. Submit the expression.
8. Wait for arithmetic completion.
9. Verify the arithmetic result and status outputs.
10. Verify the captured signed-mode configuration.
11. Verify decimal conversion request and completion events.
12. Verify the decimal ASCII result.
13. Verify comparison result classification.
14. Verify seven-segment digit formatting.
15. Verify decimal-point placement.
16. Verify enabled digit positions.
17. Verify negative-result indication and LED15.
18. Verify the LCD result character transactions.
19. Verify the absence of repeated conversion and display events.

Specialized scenarios exercise cancellation, backspace and
consecutive expressions without relying exclusively on the
standard expression verification sequence.

## 8. System Event Monitoring

The testbench monitors significant events occurring within
the integrated calculator.

### 8.1 Event Counters

| Monitoring variable | Responsibility |
|---|---|
| `KeyPressCount` | Counts debounced keypad events |
| `ArithmeticDoneCount` | Counts expression completion events |
| `LCDDoneCount` | Counts LCD completion events |
| `CoreStartCount` | Counts arithmetic core start events |
| `DecimalStartCount` | Counts decimal conversion requests |
| `DecimalDoneCount` | Counts decimal conversion completions |
| `LCDResultRowCount` | Counts captured LCD result rows |

### 8.2 Captured Results

| Monitoring variable | Responsibility |
|---|---|
| `CapturedResult` | Stores the completed arithmetic result |
| `CapturedResultValid` | Stores the completed result-valid status |
| `CapturedArithmeticError` | Stores the arithmetic error status |
| `CapturedEncodingError` | Stores the numerical encoding error status |
| `CapturedComparisonResult` | Stores the comparison result classification |
| `CapturedDecimalText` | Stores the completed decimal ASCII result |
| `CapturedLCDRow` | Stores characters belonging to the active LCD row |
| `CompletedLCDRow` | Stores the completed LCD result row |

The event-monitoring process operates on the rising edge
of the simulation clock.

Arithmetic results and their associated status outputs are
captured when `ArithmeticDone` is asserted.

Decimal ASCII results are captured when
`DecimalConversionDone` is asserted.

This allows the testbench to verify completed operations
even when the completion signals are asserted for only
a limited interval.

The event counters and captured result variables are reset
when the Device Under Test is reset.

The `LCDDoneCount` and `CoreStartCount` variables provide
additional visibility into subsystem activity during
waveform inspection.

## 9. Decimal ASCII Reference Model

The expanded testbench verifies the conversion of native
binary arithmetic results into human-readable decimal
ASCII representations.

The reference model constructs a 96-bit expected character
buffer containing twelve ASCII character positions.

### 9.1 Character Storage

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
eight bits of the character buffer.

Unused character positions contain ASCII spaces.

### 9.2 Reference Character Values

| Character | ASCII encoding |
|---|---|
| Space | `8'b00100000` |
| Minus sign | `8'b00101101` |
| Decimal point | `8'b00101110` |
| 0 | `8'b00110000` |
| 1 | `8'b00110001` |
| 2 | `8'b00110010` |
| 3 | `8'b00110011` |
| 4 | `8'b00110100` |
| 5 | `8'b00110101` |
| 6 | `8'b00110110` |
| 7 | `8'b00110111` |
| 8 | `8'b00111000` |
| 9 | `8'b00111001` |

The `PackDecimalText` function converts the supplied expected
result string into the character ordering used by the
production decimal result formatter.

### 9.3 Verified Decimal Representations

| Numerical representation | Native result | Expected ASCII result |
|---|---|---|
| Unsigned integer | `0x0000007B` | `123` |
| Signed integer | `0x00000085` | `-123` |
| Fixed-point | `0x00000024` | `2.25` |
| Signed fixed-point | `0x000000DC` | `-2.25` |
| Fixed-point | `0x00000001` | `0.0625` |
| FP16 | `0x00004080` | `2.25` |
| FP16 | `0x0000C080` | `-2.25` |
| FP16 | `0x00004380` | `3.75` |
| FP16 | `0x00003E00` | `1.5` |
| FP16 | `0x000064D2` | `1234` |
| FP16 | `0x0000E1FC` | `-766` |
| FP16 | `0x000070E2` | `10000` |
| FP16 | `0x0000E4D2` | `-1234` |

The regression verifies both the native arithmetic encoding
and the corresponding decimal character representation.

### 9.4 Comparison Result Classification

Comparison operations produce Boolean results rather than
ordinary numerical values.

The testbench verifies that comparison results are correctly
classified and presented across all three numerical modes.

| Numerical mode | Comparison result | Native result | Decimal result |
|---|---|---|---|
| Integer | True | `0x00000001` | `1` |
| Integer | False | `0x00000000` | `0` |
| Fixed-point | True | `0x00000001` | `1` |
| Fixed-point | False | `0x00000000` | `0` |
| FP16 | True | `0x00000001` | `1` |
| FP16 | False | `0x00000000` | `0` |

The comparison classification prevents Boolean true from
being interpreted as a fixed-point fraction or an FP16
subnormal numerical value.

## 10. LCD Character Transaction Verification

The testbench captures character transactions accepted by
the production LCD text interface.

### 10.1 Monitored Signals

| Signal | Responsibility |
|---|---|
| `DUT.LCDTextStart` | Indicates a requested LCD text transaction |
| `DUT.LCDTextBusy` | Indicates an active LCD text transaction |
| `DUT.LCDTextInitialize` | Identifies LCD initialization requests |
| `DUT.LCDTextRS` | Distinguishes commands from character data |
| `DUT.LCDTextData` | Contains the command or character byte |

Character capture occurs when the LCD text interface accepts
a non-initialization transaction.

### 10.2 Result Row Capture

The LCD monitoring process identifies the beginning of a
first-row transaction using the LCD address command.

    8'b10000000

The monitoring process then captures the following twenty
character transactions.

| Capture variable | Responsibility |
|---|---|
| `CapturedLCDRow` | Stores the active 20-character row |
| `CompletedLCDRow` | Stores the completed result row |
| `LCDCharacterIndex` | Tracks the active character position |
| `LCDRowCaptureActive` | Indicates an active row capture |
| `LCDResultRowCount` | Counts completed result rows |

A captured row is classified as a result row when its first
eight characters match the expected result prefix.

    RESULT:

The result prefix includes a trailing ASCII space.

### 10.3 LCD Result Row Reference Model

The `PackLCDResult` function constructs the expected
160-bit LCD result row.

| Character positions | Content |
|---|---|
| 0 through 7 | Result prefix |
| 8 through 19 | Decimal result characters |

The reference model preserves negative signs, decimal points
and supported fractional digits.

Example result rows, excluding trailing padding spaces:

    RESULT: 123
    RESULT: -123
    RESULT: 2.25
    RESULT: -2.25
    RESULT: 0.0625
    RESULT: 1234
    RESULT: -1234
    RESULT: ERROR

### 10.4 LCD Verification Conditions

The testbench verifies:

- Correct result row identification.
- Correct result character ordering.
- Correct decimal result characters.
- Correct negative sign presentation.
- Correct fractional digit presentation.
- Correct result row completion count.
- Completion of the LCD transaction.
- Absence of LCD communication errors.
- Absence of unintended repeated result rows.

This verification is performed at the LCD character
transaction interface rather than by independently decoding
the complete physical I2C communication stream.

## 11. Seven-Segment Formatting Verification

The testbench verifies the internal decimal formatting
outputs supplied to the production seven-segment driver.

### 11.1 Monitored Signals

| Signal | Width | Responsibility |
|---|---:|---|
| `DUT.FormattedDisplayData` | 16 bits | Contains four packed display digits |
| `DUT.FormattedDecimalPoints` | 4 bits | Identifies enabled decimal points |
| `DUT.FormattedDigitEnable` | 4 bits | Identifies enabled digit positions |
| `DUT.DisplayState` | 2 bits | Identifies the formatting controller state |
| `DUT.NegativeResultIndicator` | 1 bit | Indicates a negative numerical result |
| `LEDs[15]` | 1 bit | Provides external negative-result indication |

### 11.2 Verified Formatting Results

| Decimal result | Packed digits | Decimal-point mask | Digit-enable mask |
|---|---|---|---|
| `16` | `0x0016` | `0000` | `0011` |
| `-5` | `0x0005` | `0000` | `0001` |
| `123` | `0x0123` | `0000` | `0111` |
| `-123` | `0x0123` | `0000` | `0111` |
| `2.25` | `0x0225` | `0100` | `0111` |
| `-2.25` | `0x0225` | `0100` | `0111` |
| `0.0625` | `0x0062` | `1000` | `1111` |
| `3.75` | `0x0375` | `0100` | `0111` |
| `1.5` | `0x0015` | `0010` | `0011` |
| `1234` | `0x1234` | `0000` | `1111` |
| `-766` | `0x0766` | `0000` | `0111` |
| `10000` | `0xEEEE` | `0000` | `1111` |
| `-1234` | `0x1234` | `0000` | `1111` |
| `0` | `0x0000` | `0000` | `0001` |
| `ERROR` | `0xEEEE` | `0000` | `1111` |

### 11.3 Negative Result Presentation

Negative results are presented as numerical magnitudes on
the four-digit seven-segment display.

The negative sign is preserved on the LCD and communicated
through LED15.

| Decimal result | LCD result | Seven-segment result | LED15 |
|---|---|---|---:|
| `123` | `123` | `123` | 0 |
| `-123` | `-123` | `123` | 1 |
| `2.25` | `2.25` | `2.25` | 0 |
| `-2.25` | `-2.25` | `2.25` | 1 |
| `-766` | `-766` | `766` | 1 |
| `-1234` | `-1234` | `1234` | 1 |
| `0` | `0` | `0` | 0 |

LED15 is assigned to negative-result indication.

LED1 remains assigned to fixed-point mode indication.

The testbench verifies both the internal negative-result
signal and the corresponding external LED15 output.

### 11.4 Fractional Display Capacity

The seven-segment display provides four numerical digit
positions.

When the decimal result contains more fractional digits
than can be displayed, excess fractional digits are
truncated.

| Display interface | Verified presentation |
|---|---|
| Decimal ASCII buffer | `0.0625` |
| LCD result | `0.0625` |
| Seven-segment result | `0.062` |

The display limitation does not modify the native arithmetic
result or the decimal ASCII buffer.

### 11.5 Integer Display Capacity

A numerical result containing more than four integer digits
cannot be represented by the four-digit seven-segment display.

The testbench verifies this condition using the FP16
expression:

    10000 + 0

| Verification condition | Expected result |
|---|---|
| Native arithmetic result | `0x000070E2` |
| Arithmetic result valid | 1 |
| Arithmetic error | 0 |
| Decimal ASCII result | `10000` |
| LCD result | `10000` |
| Seven-segment result | `EEEE` |
| Decimal-point mask | `0000` |
| Digit-enable mask | `1111` |
| LED15 | 0 |

The seven-segment capacity limitation is a presentation
condition rather than an arithmetic error.

## 12. Functional Verification Scenarios

The final system-level regression contains 40 numbered
test scenarios.

### 12.1 Core System Integration Scenarios

| Test | Verification scenario | Expression or action | Expected behavior |
|---:|---|---|---|
| 1 | Reset and initialization | Reset | Successful initialization |
| 2 | Integer addition | `12+4` | 16 |
| 3 | Integer subtraction | `9-4` | 5 |
| 4 | Integer multiplication | `6*7` | 42 |
| 5 | Integer division | `8/2` | 4 |
| 6 | Operator precedence | `2+3*4` | 14 |
| 7 | Parenthesized expression | `(2+3)*4` | 20 |
| 8 | Nested parentheses | `((2+3)*4)` | 20 |
| 9 | Signed integer arithmetic | `-7+2` | -5 |
| 10 | Square root | `sqrt(9)` | 3 |
| 11 | Greater-than comparison | `8>3` | 1 |
| 12 | Less-than comparison | `2<1` | 0 |
| 13 | Fixed-point arithmetic | `1.5+2.5` | 4 |
| 14 | FP16 arithmetic | `1.5+2.5` | 4 |
| 15 | Division by zero | `8/0` | Arithmetic error |
| 16 | Integer encoding error | `1.5` | Encoding error |
| 17 | Unmatched parenthesis | `(2+3` | Expression error |
| 18 | Expression cancellation | Cancel `12+3` | Expression cleared |
| 19 | Expression backspace | Change `12+5` to `12+4` | 16 |
| 20 | Maximum expression capacity | 32-token expression | 6 |
| 21 | Reset recovery | `4+5` | 9 |

The square-root operator is represented using the character
`r` within the testbench expression string.

### 12.2 Extended Numerical and Display Scenarios

| Test | Verification scenario | Expression | Expected result |
|---:|---|---|---|
| 22 | Three-digit unsigned integer | `100+23` | 123 |
| 23 | Negative integer magnitude | `2-125` | -123 |
| 24 | Positive fixed-point fraction | `1.5+0.75` | 2.25 |
| 25 | Negative fixed-point fraction | `1.5-3.75` | -2.25 |
| 26 | Fixed-point fractional display capacity | `0.0625+0` | 0.0625 |
| 27 | Positive FP16 fraction | `1.5+0.75` | 2.25 |
| 28 | Negative FP16 fraction | `1.5-3.75` | -2.25 |
| 29 | FP16 sequential multiplication | `1.5*2.5` | 3.75 |
| 30 | FP16 division | `3/2` | 1.5 |
| 31 | Fixed-point comparison true | `2.5>1.5` | 1 |
| 32 | Fixed-point comparison false | `2.5<1.5` | 0 |
| 33 | FP16 comparison true | `2.5>1.5` | 1 |
| 34 | FP16 comparison false | `2.5<1.5` | 0 |
| 35 | Four-digit FP16 result | `1000+234` | 1234 |
| 36 | Negative three-digit FP16 result | `234-1000` | -766 |
| 37 | Seven-segment integer capacity exceeded | `10000+0` | 10000 |
| 38 | Negative four-digit magnitude | `0-1234` | -1234 |
| 39 | Zero result presentation | `7-7` | 0 |
| 40 | Consecutive negative and positive results | `2-125`, `2+3` | -123, 5 |

The extended scenarios verify numerical conversion, display
formatting, sign preservation, comparison classification
and consecutive result transactions.

### 12.3 Numerical Result Encodings

The testbench verifies arithmetic results according to
their configured numerical representation.

| Numerical mode | Mathematical result | Expected 32-bit result |
|---|---:|---|
| Unsigned integer | 16 | `0x00000010` |
| Signed integer | -5 | `0x000000FB` |
| Signed integer | -123 | `0x00000085` |
| Fixed-point | 4 | `0x00000040` |
| Fixed-point | 2.25 | `0x00000024` |
| Signed fixed-point | -2.25 | `0x000000DC` |
| Fixed-point | 0.0625 | `0x00000001` |
| IEEE 754 binary16 | 4 | `0x00004400` |
| IEEE 754 binary16 | 2.25 | `0x00004080` |
| IEEE 754 binary16 | -2.25 | `0x0000C080` |
| IEEE 754 binary16 | 3.75 | `0x00004380` |
| IEEE 754 binary16 | 1.5 | `0x00003E00` |

Signed integer results use the eight-bit two's complement
representation stored in the lower eight bits of the
result bus.

Fixed-point results use four fractional bits.

For example:

    4.0 * 16 = 64

Consequently, the fixed-point representation of 4.0 is
hexadecimal 40.

Floating-point results use the IEEE 754 binary16 encoding
stored in the lower sixteen bits of the result bus.

## 13. Error Handling Verification

The testbench verifies the response of the integrated
calculator to three categories of invalid mathematical input.

### 13.1 Arithmetic and Encoding Errors

| Error scenario | ArithmeticError | EncodingError | ResultValid |
|---|---:|---:|---:|
| Division by zero | 1 | 0 | 0 |
| Fractional literal in integer mode | 1 | 1 | 0 |
| Unmatched opening parenthesis | 1 | 0 | 0 |

The testbench verifies that invalid mathematical operations
do not produce a valid arithmetic result.

The corresponding display behavior is also verified.

| Display condition | Expected result |
|---|---|
| Decimal ASCII buffer | `ERROR` |
| LCD result characters | `ERROR` |
| Seven-segment result | `EEEE` |
| Negative-result indication | 0 |

### 13.2 Expression Cancellation

Expression cancellation is verified by checking that:

- The expression token count returns to zero.
- The expression storage buffer is cleared.
- Expression entry is deactivated.
- The arithmetic controller remains idle.
- No decimal conversion request is generated.
- No decimal conversion completion is generated.
- No LCD result row is generated.

### 13.3 Expression Backspace

The backspace scenario verifies that the token count is
decremented and that a replacement digit produces the
corrected expression.

The original expression is:

    12 + 5

After removing the final digit and entering the replacement
digit, the expression becomes:

    12 + 4

The corrected arithmetic result is 16.

The decimal result and display formatting are verified
following expression submission.

## 14. Maximum Expression Capacity Verification

The maximum-capacity scenario verifies the complete
32-token expression storage and evaluation path.

The expression used in Test 20 is:

    (000000000001+000000000002)+0003

The expression contains:

| Token category | Quantity |
|---|---:|
| Numerical digits | 28 |
| Addition operators | 2 |
| Opening parentheses | 1 |
| Closing parentheses | 1 |
| Total tokens | 32 |

The leading zeros increase the expression length without
changing the numerical values of its operands.

The mathematical expression is equivalent to:

    (1 + 2) + 3 = 6

### 14.1 Expected Terminal Conditions

| Verification condition | Expected value |
|---|---|
| Expression token count | 32 |
| Final evaluator token index | 32 |
| Arithmetic result | `0x00000006` |
| Arithmetic error | 0 |
| Encoding error | 0 |
| Result valid | 1 |
| Decimal ASCII result | `6` |
| Seven-segment data | `0x0006` |
| Decimal-point mask | `0000` |
| Digit-enable mask | `0001` |
| LED15 | 0 |

This scenario verifies the interaction between expression
token storage and expression token retrieval across the
complete 160-bit expression buffer.

### 14.2 Expression Addressing Correction

During the initial system-level regression, the
maximum-capacity scenario exposed an address-width limitation
in the expression token-packing logic.

The original token-address calculation did not provide
sufficient width to represent every valid bit offset within
the expression storage buffer.

The production RTL was corrected using explicitly widened
token-address calculations.

The correction was incorporated into the expression storage
and retrieval mechanisms associated with
`UserInterfaceController` and `ExpressionEvaluator`.

The original maximum-capacity verification scenario was
retained in the expanded regression.

The corrected design successfully completes the scenario
without requiring a reduction in expression capacity.

## 15. Transaction and Consecutive Result Verification

### 15.1 Decimal Conversion Transactions

The testbench verifies that each completed expression
produces the expected decimal conversion request and
completion events.

| Verification condition | Expected behavior |
|---|---|
| Decimal conversion requests | One per completed expression |
| Decimal conversion completions | One per completed expression |
| Decimal formatter busy status | Inactive after completion |
| Decimal ASCII buffer | Matches expected characters |
| Seven-segment formatting state | Returns to idle |
| LCD result rows | One per completed expression |

The testbench also verifies that conversion requests,
conversion completions and LCD result rows are not
unintentionally repeated during the subsequent observation
interval.

### 15.2 Consecutive Result Transactions

Test 40 verifies consecutive negative and positive results
without resetting the Device Under Test between expressions.

The first expression is:

    2 - 125 = -123

The second expression is:

    2 + 3 = 5

| Verification condition | First result | Second result |
|---|---|---|
| Numerical mode | Signed integer | Signed integer |
| Native result | `0x00000085` | `0x00000005` |
| Decimal result | `-123` | `5` |
| LCD result | `-123` | `5` |
| Seven-segment data | `0x0123` | `0x0005` |
| Decimal-point mask | `0000` | `0000` |
| Digit-enable mask | `0111` | `0001` |
| LED15 | 1 | 0 |

The testbench verifies that the previous expression token
count is cleared when expression entry restarts.

### 15.3 Expected Transaction Counts

| Event | Expected count |
|---|---:|
| Arithmetic completions | 2 |
| Decimal conversion completions | 2 |
| LCD result rows | 2 |

The scenario verifies that the negative-result indication
is correctly cleared when the subsequent positive result
is presented.

## 16. Regression Results

### 16.1 Final System-Level Regression

The final system-level regression completed successfully.

| Verification metric | Result |
|---|---:|
| Numbered test scenarios | 40 |
| Passed test scenarios | 40 |
| Failed test scenarios | 0 |
| Passed verification checks | 2,097 |
| Failed verification checks | 0 |
| Total verification checks | 2,097 |
| Check success rate | 100% |
| Regression status | PASSED |

### 16.2 Regression Evolution

| Verification metric | Previous regression | Final regression |
|---|---:|---:|
| Numbered test scenarios | 21 | 40 |
| Passed verification checks | 664 | 2,097 |
| Failed verification checks | 0 | 0 |
| Total verification checks | 664 | 2,097 |
| Check success rate | 100% | 100% |

| Improvement metric | Result |
|---|---:|
| Additional test scenarios | 19 |
| Additional passing checks | 1,433 |
| Increase in test scenario count | 90.48% |
| Increase in verification check count | 215.81% |
| Final check count relative to previous regression | 3.16x |

The expanded regression retains the original system-level
verification scenarios while extending verification to
decimal conversion, display formatting and peripheral
result transactions.

### 16.3 Verification Coverage Summary

| Verification category | Status |
|---|---|
| Reset and initialization | Passed |
| Matrix keypad scanning | Passed |
| Keypad debouncing | Passed |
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
| Arithmetic error handling | Passed |
| Numerical encoding error handling | Passed |
| Expression cancellation | Passed |
| Expression backspace | Passed |
| Maximum expression capacity | Passed |
| Decimal conversion | Passed |
| Decimal ASCII character generation | Passed |
| Comparison result classification | Passed |
| Decimal conversion transaction control | Passed |
| LCD initialization | Passed |
| LCD result character transactions | Passed |
| Seven-segment digit formatting | Passed |
| Decimal-point placement | Passed |
| Digit-enable mask generation | Passed |
| Negative-result indication | Passed |
| LED15 output verification | Passed |
| Fractional display capacity | Passed |
| Integer display capacity | Passed |
| FP16 sequential multiplication | Passed |
| FP16 division | Passed |
| Consecutive result transactions | Passed |
| Reset recovery | Passed |

### 16.4 Final Simulation Output

The final simulation console reported:

    ==================================================
    PROTEUS SYSTEM INTEGRATION VERIFICATION
    ==================================================
    Numbered Tests : 40
    Passed Checks  : 2097
    Failed Checks  : 0
    Total Checks   : 2097
    SYSTEM INTEGRATION VERIFICATION PASSED
    ==================================================

These results establish successful behavioral verification
of the exercised system-level scenarios.

The check success rate describes the proportion of executed
verification checks that passed.

It does not represent exhaustive functional coverage of
the complete design.

## 17. Simulation Execution

The system-level testbench can be executed using Vivado XSim.

### 17.1 Project Configuration

| Project setting | Configuration |
|---|---|
| FPGA device | xc7a35tcpg236-1 |
| Design sources | 62 production Verilog design files |
| Shared header files | `ArithmeticDefinitions.vh`, `FP16Definitions.vh` |
| Synthesis top | `Basys3_top` |
| Simulation source | `topModule_TB.v` |
| Simulation top | `topModule_TB` |
| Simulation type | Behavioral simulation |
| Simulation frequency | 1 MHz |
| Production frequency | 100 MHz |

### 17.2 Execution Procedure

1. Open or create the Vivado project.
2. Add the production Verilog files as design sources.
3. Add the shared Verilog header files.
4. Configure the required header include paths.
5. Add `topModule_TB.v` as a simulation source.
6. Set `topModule_TB` as the simulation top.
7. Launch behavioral simulation.
8. Execute the following command in the Tcl console:

       run all

9. Inspect the final verification summary.
10. Confirm that all 40 scenarios completed.
11. Confirm that 2,097 verification checks passed.
12. Confirm that the failed-check count is zero.

The testbench terminates automatically after completing
the verification sequence.

### 17.3 Simulation Watchdog

The simulation watchdog terminates the simulation if the
test sequence does not complete within the configured
maximum simulated duration.

| Watchdog parameter | Value |
|---|---:|
| Simulation clock frequency | 1 MHz |
| Maximum simulated duration | 120 seconds |
| Maximum simulated clock cycles | 120,000,000 |

The watchdog prevents an unsuccessful transaction or
nonterminating verification sequence from allowing the
simulation to continue indefinitely.

## 18. Verification Scope and Limitations

The system-level regression verifies the integrated behavior
of the exercised input, expression-processing, arithmetic,
decimal conversion and peripheral-control mechanisms.

The regression does not independently establish:

- Exhaustive arithmetic correctness for every possible operand.
- Complete IEEE 754 compliance.
- Exhaustive expression grammar coverage.
- Exhaustive decimal conversion coverage.
- Complete floating-point special-value formatting coverage.
- Independent I2C protocol compliance.
- Correct physical LCD character rendering.
- Independent verification of every seven-segment output waveform.
- Post-synthesis or post-implementation functional equivalence.
- Physical FPGA operation.

The testbench directly instantiates `topModule` rather than
`Basys3_top`.

Consequently, FPGA-level pin assignments and physical board
connections are outside the scope of this verification.

LCD verification is performed at the character transaction
interface using a behavioral acknowledgment model.

Seven-segment verification is performed using the internal
formatted digit values, decimal-point masks and digit-enable
masks.

The negative-result indication is verified using both the
internal negative-result signal and the external LED15 output.

The behavioral simulation operates at 1 MHz.

Production timing closure at 100 MHz is established separately
through the Vivado routed implementation reports.

Physical hardware validation remains a separate engineering
milestone.

## 19. Directory Contents

| File | Description |
|---|---|
| `README.md` | System-level verification documentation |
| `topModule_TB.v` | Self-checking integrated calculator testbench |

The simulation waveform configuration, waveform database
and regression output are maintained separately within the
`SimulationResults` directory.
