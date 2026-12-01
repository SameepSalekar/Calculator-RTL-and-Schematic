# Proteus Release Notes

## 1. Release Overview

This release consolidates the production RTL, architectural documentation, system-level verification results, engineering reports, and operating instructions for the Proteus FPGA calculator.

Proteus implements a hardware-based mathematical expression-processing architecture supporting integer, fixed-point, and IEEE 754 binary16 floating-point arithmetic.

The release represents the documented and behaviorally verified RTL configuration of the calculator.

Final board-specific constraints, implementation at the intended operating frequency, bitstream generation, and physical hardware validation remain outstanding.

## 2. Release Configuration

| Parameter | Configuration |
|---|---|
| Project | Proteus FPGA Calculator |
| Hardware Description Language | Verilog HDL |
| Development Board | Digilent Basys 3 |
| FPGA Family | Xilinx Artix-7 |
| FPGA Device | xc7a35tcpg236-1 |
| Development Environment | Vivado 2026.1 |
| FPGA-Level Top Module | Basys3_top |
| System Integration Module | topModule |
| Production RTL Modules | 62 |
| Intended Operating Frequency | 100 MHz |
| Intended Clock Period | 10.000 ns |
| Default Arithmetic Width | 8 bits |
| Default Fractional Width | 4 bits |
| System Result Width | 32 bits |
| Floating-Point Representation | IEEE 754 Binary16 |
| Expression Storage Width | 160 bits |
| Expression Token Width | 5 bits |
| Maximum Expression Tokens | 32 |
| Maximum Numerical Operands | 6 |
| Maximum Parenthesis Pairs | 3 |

## 3. Major Engineering Achievements

The Proteus architecture integrates multiple digital hardware subsystems into a unified mathematical calculator.

The principal engineering achievements include:

- Hierarchical FPGA system integration.
- Synthesizable Verilog RTL implementation.
- Parameterized arithmetic datapaths.
- Dedicated integer arithmetic hardware.
- Dedicated fixed-point arithmetic hardware.
- IEEE 754 binary16 floating-point arithmetic hardware.
- Sequential multiplication and division architectures.
- Dedicated square-root computation hardware.
- Carry-lookahead addition and subtraction.
- Signed and unsigned numerical comparison.
- Mathematical expression tokenization.
- Stack-based expression evaluation.
- Operator precedence and parenthesis processing.
- Numerical literal conversion.
- Matrix keypad scanning and debouncing.
- Arithmetic request and result management.
- Seven-segment display formatting and multiplexing.
- LCD initialization and transaction coordination.
- I2C communication.
- Numerical mode and operation indication.
- Arithmetic and expression error handling.
- Self-checking system-level behavioral verification.

## 4. Production RTL Organization

The production RTL hierarchy contains 62 Verilog modules organized according to their functional responsibilities.

| Functional Category | Modules |
|---|---:|
| System Integration | 3 |
| Keypad and Expression Processing | 5 |
| Arithmetic Control and Status | 6 |
| Integer Arithmetic | 6 |
| Fixed-Point Arithmetic | 4 |
| Floating-Point Arithmetic | 20 |
| Shared Arithmetic Hardware | 12 |
| Display and Peripheral Communication | 6 |
| Total | 62 |

The production RTL inventory includes the modules required by the Basys3_top design hierarchy.

Earlier development modules and alternative arithmetic implementations are excluded from the production RTL inventory when they are not required by the released hierarchy.

Their exclusion from the release directory does not imply that the corresponding development files have been deleted from the repository.

## 5. Numerical Architecture

### 5.1 Integer Arithmetic

The integer arithmetic architecture incorporates dedicated hardware for signed and unsigned numerical operations.

The principal arithmetic capabilities include:

- Addition.
- Subtraction.
- Numerical comparison.
- Registered multiplication.
- Sequential multiplication.
- Division.
- Integer square root.
- Accumulation.
- Wide accumulation.
- Multiply-accumulate operations.
- Running-product operations.

The integer datapath utilizes dedicated carry-chain resources, sequential arithmetic units, register-based storage, and operation-specific result selection.

### 5.2 Fixed-Point Arithmetic

The fixed-point arithmetic architecture supports parameterized numerical and fractional widths.

The principal arithmetic capabilities include:

- Fixed-point addition.
- Fixed-point subtraction.
- Fixed-point multiplication.
- Fixed-point division.
- Numerical comparison.
- Numerical scaling.
- Iterative square root.
- Fixed-point accumulation.
- Running-product operations.

The default four-bit fractional configuration provides a numerical resolution of 0.0625.

### 5.3 Floating-Point Arithmetic

The floating-point architecture operates on IEEE 754 binary16 numerical representations.

The principal arithmetic capabilities include:

- Floating-point addition.
- Floating-point subtraction.
- Sequential floating-point multiplication.
- Floating-point division.
- Floating-point square root.
- Floating-point comparison.
- Running-product operations.
- Wide accumulation.
- Binary16-to-binary32 conversion.

The floating-point architecture incorporates dedicated processing modules for numerical classification, unpacking, normalization, rounding, packing, and special-case resolution.

The wide accumulation architecture incorporates binary32 arithmetic resources.

The presence of an internal arithmetic capability does not necessarily imply direct accessibility through the calculator's expression-entry interface.

## 6. Expression Processing Enhancements

### 6.1 Multi-Operand Expression Entry

The expression-processing architecture extends the calculator beyond isolated two-operand arithmetic operations.

The released architecture supports mathematical expressions containing multiple numerical operands and mathematical operators.

The expression buffer stores up to 32 five-bit mathematical tokens within a 160-bit register structure.

### 6.2 Operator Precedence

The expression evaluator incorporates operator precedence processing.

Multiplication and division can be evaluated before addition and subtraction without requiring the user to manually divide the expression into separate calculations.

### 6.3 Parenthesis Processing

Parenthesized mathematical expressions are supported.

The architecture supports up to three parenthesis pairs and six numerical operands within the documented expression capacity.

Nested parenthesized expressions are exercised by the system-level regression.

### 6.4 Numerical Literal Conversion

Numerical literals are converted into the representation required by the selected arithmetic mode.

The conversion architecture supports integer, fixed-point, and floating-point operand representations.

Invalid numerical representations are identified through numerical encoding error handling.

### 6.5 Expression Editing

The expression-entry interface supports removal of the most recently entered mathematical token and cancellation of the current expression.

Expression editing occurs before arithmetic submission.

### 6.6 Expression Presentation

The display architecture incorporates mathematical expression presentation and arithmetic result presentation through the LCD communication interface.

Physical LCD presentation remains subject to hardware validation.

## 7. Peripheral Architecture

### 7.1 Matrix Keypad Interface

The matrix keypad architecture incorporates:

- Four-row and four-column keypad scanning.
- Keypress detection.
- Keypad debouncing.
- Numerical key decoding.
- Mathematical symbol decoding.
- Numerical mode selection.
- Expression editing and submission.

### 7.2 Seven-Segment Display

The seven-segment display architecture incorporates:

- Numerical result formatting.
- Digit selection.
- Segment decoding.
- Decimal-point control.
- Display multiplexing.

### 7.3 LCD Communication

The LCD communication architecture incorporates:

- LCD initialization sequencing.
- Command transmission.
- Character transmission.
- Character index management.
- Execution delay management.
- Transaction coordination.
- Arithmetic result presentation.
- Error presentation.

The LCD transaction coordinator processes twenty character positions per row.

### 7.4 I2C Communication

The I2C communication architecture incorporates:

- Serial clock generation.
- Serial data transmission.
- Bit sequencing.
- Communication phase sequencing.
- Acknowledgment handling.
- Transaction completion signaling.

The system-level behavioral testbench models I2C acknowledgment behavior.

### 7.5 LED Indicators

The LED indicator architecture provides visual information associated with numerical mode selection, arithmetic operation selection, and system status.

## 8. RTL Corrections

### 8.1 Expression Token Write Address Width

A maximum-capacity expression regression identified incorrect expression token storage at higher token indices.

The original indexed part-select calculation used an insufficiently wide multiplication expression.

Affected Module:

    UserInterfaceController.v

Original Expression:

    ExpressionTokens[(TokenCount * 3'b101) +: 5]

Corrected Expression:

    ExpressionTokens[({2'b00, TokenCount} * 8'b00000101) +: 5]

The corrected calculation explicitly widens the token index and multiplication operand before calculating the bit offset.

The maximum valid stored token index is 31.

Its corresponding bit offset is:

    31 * 5 = 155

An eight-bit offset is sufficient to represent the starting bit position of every valid token within the 160-bit expression buffer.

The correction prevents token write addresses from wrapping when the calculated offset exceeds the capacity of the original arithmetic expression.

### 8.2 Expression Token Read Address Width

A corresponding token address width issue was identified within the expression evaluator.

Affected Module:

    ExpressionEvaluator.v

The corrected implementation introduces an explicitly sized token bit offset.

Corrected Implementation:

    wire [7:0] TokenBitOffset;

    assign TokenBitOffset = {2'b00, TokenIndex} * 8'b00000101;

    assign CurrentToken = EndOfExpression ? 5'b00000 : HeldTokens[TokenBitOffset +: 5];

The corrected calculation preserves the required bit offset across the complete expression buffer.

The end-of-expression condition prevents normal token extraction after the stored expression has been fully processed.

### 8.3 Independent Testbench Token Address Calculation

The system-level testbench maintains an independent expected expression token buffer.

The reference token packing calculation was explicitly widened to prevent the testbench from reproducing the same address-width defect as the production RTL.

This correction improves the reliability of comparisons between expected and observed expression token storage.

### 8.4 Maximum-Capacity Regression Recovery

The corrected token addressing architecture was exercised using the following mathematical expression:

    (000000000001+000000000002)+0003

The expression contains 32 mathematical tokens.

| Token Category | Count |
|---|---:|
| Numerical Digits | 28 |
| Addition Operators | 2 |
| Opening Parentheses | 1 |
| Closing Parentheses | 1 |
| Total | 32 |

Expected Mathematical Result:

    6

The corrected system-level regression successfully processes the complete expression buffer.

### 8.5 Regression Improvement

| Verification Metric | Initial Regression | Corrected Regression |
|---|---:|---:|
| Numbered Test Scenarios | 21 | 21 |
| Passed Verification Checks | 641 | 664 |
| Failed Verification Checks | 23 | 0 |
| Total Verification Checks | 664 | 664 |
| Check Success Rate | 96.54% | 100.00% |
| Regression Status | FAILED | PASSED |

The initial regression failures were associated with the maximum-capacity expression scenario.

The corrected regression reports zero failed verification checks.

## 9. System-Level Behavioral Verification

### 9.1 Verification Environment

The integrated calculator was exercised using a self-checking Verilog testbench.

| Parameter | Configuration |
|---|---|
| Testbench | topModule_TB.v |
| Device Under Test | topModule |
| Simulation Environment | Vivado Behavioral Simulation |
| Simulation Clock Frequency | 1 MHz |
| Simulation Clock Period | 1000 ns |
| Arithmetic Width | 8 bits |
| Fractional Width | 4 bits |
| Result Width | 32 bits |
| Keypad Interface | Behavioral Matrix Keypad Model |
| LCD Communication | Modeled I2C Acknowledgment |

The reduced simulation clock frequency is a testbench configuration.

It does not replace the intended production operating frequency of 100 MHz.

### 9.2 Regression Coverage

| Test | Verification Scenario | Status |
|---:|---|---|
| 1 | System Reset and LCD Initialization | PASSED |
| 2 | Integer Addition | PASSED |
| 3 | Integer Subtraction | PASSED |
| 4 | Integer Multiplication | PASSED |
| 5 | Integer Division | PASSED |
| 6 | Operator Precedence | PASSED |
| 7 | Parenthesized Expression | PASSED |
| 8 | Nested Parenthesized Expression | PASSED |
| 9 | Signed Integer Arithmetic | PASSED |
| 10 | Square-Root Operation | PASSED |
| 11 | Greater-Than Comparison | PASSED |
| 12 | Less-Than Comparison | PASSED |
| 13 | Fixed-Point Addition | PASSED |
| 14 | Floating-Point Addition | PASSED |
| 15 | Division-by-Zero Error Handling | PASSED |
| 16 | Numerical Encoding Error Handling | PASSED |
| 17 | Unmatched Parenthesis Error Handling | PASSED |
| 18 | Expression Cancellation | PASSED |
| 19 | Expression Correction | PASSED |
| 20 | Maximum-Capacity Expression | PASSED |
| 21 | Reset Recovery | PASSED |

### 9.3 Final Regression Results

| Verification Metric | Result |
|---|---:|
| Numbered Test Scenarios | 21 |
| Passed Verification Checks | 664 |
| Failed Verification Checks | 0 |
| Total Verification Checks | 664 |
| Check Success Rate | 100% |
| Behavioral Regression Status | PASSED |

The recorded system-level regression concludes with the following summary:

    ==================================================
    PROTEUS SYSTEM INTEGRATION VERIFICATION
    ==================================================
    Numbered Tests : 21
    Passed Checks  : 664
    Failed Checks  : 0
    SYSTEM INTEGRATION VERIFICATION PASSED
    ==================================================

The regression verifies the exercised interactions between keypad input, expression processing, numerical conversion, arithmetic execution, error handling, and peripheral communication.

The reported check success rate applies to the executed verification checks and does not imply exhaustive functional coverage.

### 9.4 Verification Limitations

The system-level behavioral regression does not independently establish:

- Exhaustive arithmetic correctness across all representable operands.
- Exhaustive expression syntax coverage.
- Complete floating-point compliance across every exceptional numerical condition.
- Complete LCD character correctness.
- Physical keypad electrical behavior.
- Physical I2C communication reliability.
- Post-implementation timing correctness.
- Final timing closure at 100 MHz.
- Successful physical FPGA operation.

Earlier component-level verification results remain separate from the final system-level regression.

## 10. Archived Engineering Results

The release preserves engineering reports generated during an earlier synthesis and implementation run.

The archived implementation uses a 25 MHz clock constraint.

These results provide an engineering baseline and must not be interpreted as final implementation results for the corrected production RTL at 100 MHz.

### 10.1 FPGA Resource Utilization

| Resource | Post-Synthesis | Post-Placement |
|---|---:|---:|
| Slice LUTs | 6307 | 6236 |
| LUTs as Logic | 6255 | 6184 |
| LUTs as Memory | 52 | 52 |
| Slice Registers | 2963 | 2963 |
| CARRY4 Primitives | 329 | 329 |
| DSP Blocks | 0 | 0 |
| Block RAM Tiles | 0 | 0 |

### 10.2 Post-Placement Resource Distribution

| Resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 6236 | 20800 | 29.98% |
| Slice Registers | 2963 | 41600 | 7.12% |
| Occupied Slices | 1944 | 8150 | 23.85% |
| CARRY4 Primitives | 329 | 8150 | 4.04% |
| Bonded IOBs | 41 | 106 | 38.68% |
| DSP Blocks | 0 | 90 | 0.00% |
| Block RAM Tiles | 0 | 50 | 0.00% |

The archived implementation fits within the reported logic and storage resource capacities of the target FPGA.

### 10.3 Implementation and Routing

| Metric | Result |
|---|---:|
| Routable Nets | 7987 |
| Fully Routed Nets | 7987 |
| Nets with Routing Errors | 0 |
| Routable Net Completion | 100% |

All routable nets were successfully routed in the archived implementation.

### 10.4 Archived Timing Results

| Metric | Result |
|---|---:|
| Clock Frequency | 25 MHz |
| Clock Period | 40.000 ns |
| Worst Negative Slack | +22.783 ns |
| Total Negative Slack | 0.000 ns |
| Failing Setup Endpoints | 0 |
| Worst Hold Slack | +0.034 ns |
| Total Hold Slack | 0.000 ns |
| Failing Hold Endpoints | 0 |
| Worst Pulse Width Slack | +18.750 ns |

The archived implementation satisfies its analyzed setup, hold, and pulse width timing requirements.

External timing constraint coverage remains incomplete.

### 10.5 Archived Power Estimation

| Power Component | Estimated Power |
|---|---:|
| Device Static Power | 70 mW |
| Dynamic Power | 10 mW |
| Total On-Chip Power | 80 mW |
| Overall Estimation Confidence | Low |

The reported power consumption is a preliminary model-based estimate.

It does not represent measured hardware power consumption or validated power consumption at 100 MHz.

### 10.6 Archived Design Rule Status

The archived implementation identifies unresolved design rule checks associated with:

- Unspecified I/O standards.
- Unconstrained logical ports.
- Missing configuration voltage properties.

The methodology report additionally identifies LUT-based small multipliers and incomplete external timing constraints.

These issues require engineering review before final hardware deployment.

## 11. Documentation Deliverables

### 11.1 Production RTL

The RTL directory contains the 62 production Verilog source files and their architectural inventory.

The documentation identifies the functional organization and principal dependencies of the production design.

### 11.2 System-Level Testbench

The Testbenches directory contains the integrated self-checking calculator testbench.

The associated documentation describes the verification environment, test scenarios, reference calculations, and verification limitations.

### 11.3 Simulation Results

The SimulationResults directory preserves:

- System-level regression documentation.
- Regression summary.
- Original simulation log.
- Vivado waveform configuration.
- Compressed waveform database.

The waveform database preserves recorded simulation activity for subsequent inspection.

### 11.4 System Architecture

The SystemArchitecture directory contains eight architectural diagrams.

| Diagram | Description |
|---|---|
| SystemArchitecture.png | Overall calculator architecture |
| Basys3_top.png | FPGA-level peripheral interface mapping |
| ExpressionProcessing.png | Expression storage and evaluation architecture |
| ProteusArithmeticCore.png | Arithmetic control and result architecture |
| IntegerDatapath.png | Integer arithmetic engine architecture |
| FixedPointDatapath.png | Fixed-point arithmetic engine architecture |
| FP16Datapath.png | Floating-point arithmetic engine architecture |
| DisplayArchitecture.png | Display and peripheral communication architecture |

The diagrams emphasize principal module relationships and functional data propagation.

They do not represent exhaustive physical FPGA connectivity.

### 11.5 Engineering Reports

The Reports directory preserves the original Vivado-generated engineering reports and associated analysis.

The reports cover:

- Post-synthesis resource utilization.
- Post-placement resource utilization.
- Sequential logic control sets.
- Input/output resource information.
- Routing completion.
- Clock resource utilization.
- Static timing analysis.
- Estimated power consumption.
- Design rule checks.
- Methodology checks.
- Bus skew constraint analysis.

### 11.6 User Manual

The user manual documents:

- Hardware requirements.
- Numerical modes.
- Keypad functions.
- Mathematical symbol entry.
- Expression editing.
- Expression submission.
- Worked arithmetic examples.
- Display operation.
- Error handling.
- Troubleshooting.
- Operational limitations.
- Hardware deployment status.

## 12. Release Directory Structure

    FinalProjectRelease/
    |
    |-- README.md
    |
    |-- RTL/
    |   |-- README.md
    |   `-- Production Verilog source files
    |
    |-- Testbenches/
    |   |-- README.md
    |   `-- topModule_TB.v
    |
    |-- SimulationResults/
    |   |-- README.md
    |   |-- RegressionSummary.txt
    |   |-- simulate.log
    |   |-- topModule_TB_behav.wcfg
    |   `-- Compressed waveform database
    |
    |-- SystemArchitecture/
    |   |-- README.md
    |   `-- Eight architectural diagrams
    |
    |-- Reports/
    |   |-- README.md
    |   `-- Twelve original Vivado reports
    |
    |-- UserManual.md
    |
    `-- ReleaseNotes.md

The release directory consolidates the production design and its supporting engineering documentation.

Intermediate Vivado-generated project files are not duplicated within the consolidated release directory.

## 13. Known Limitations

### 13.1 Mathematical Expression Capacity

The expression architecture supports a maximum of 32 stored tokens, six numerical operands, and three parenthesis pairs.

Expressions exceeding these capacities are outside the documented operating limits.

### 13.2 Numerical Representation

Integer and fixed-point arithmetic are subject to finite numerical representation ranges.

Floating-point arithmetic is subject to binary16 precision, rounding, and representable range limitations.

The calculator does not implement arbitrary-precision arithmetic.

### 13.3 Verification Coverage

The successful system-level behavioral regression establishes correctness for the exercised verification scenarios.

It does not establish exhaustive verification of every arithmetic operation, numerical representation, expression sequence, or peripheral condition.

### 13.4 Display Verification

The behavioral testbench exercises peripheral communication using modeled keypad input and I2C acknowledgment behavior.

Complete physical LCD character presentation and electrical interface behavior remain unverified.

### 13.5 Timing Closure

The archived implementation satisfies its 25 MHz timing constraint.

Timing closure for the corrected production RTL at the intended 100 MHz operating frequency has not been established.

### 13.6 Power Estimation

The archived power estimate has a low overall confidence level.

Representative switching activity and an updated implementation are required for a more reliable power estimate.

### 13.7 Physical Hardware Constraints

Complete board-specific physical pin assignments, I/O standards, configuration voltage properties, and external timing constraints remain outstanding.

### 13.8 Hardware Deployment

A final hardware-ready bitstream and physical calculator demonstration are not included in the current release.

## 14. Outstanding Engineering Activities

The following activities remain necessary for final hardware deployment.

1. Establish the complete Basys 3 physical pin assignments.
2. Define appropriate I/O standards.
3. Verify external keypad and LCD electrical compatibility.
4. Define the required configuration voltage properties.
5. Establish the intended 100 MHz clock constraint.
6. Review and complete external input and output timing constraints.
7. Perform synthesis using the final production RTL.
8. Perform logic optimization and placement.
9. Perform physical optimization and routing.
10. Verify setup and hold timing requirements.
11. Resolve outstanding design rule violations.
12. Review implementation methodology warnings.
13. Update power estimation using representative switching activity.
14. Generate the final FPGA bitstream.
15. Program the physical FPGA.
16. Verify matrix keypad operation.
17. Verify seven-segment display operation.
18. Verify LCD initialization and character presentation.
19. Verify physical I2C communication.
20. Verify representative mathematical expressions on physical hardware.
21. Document the final hardware demonstration.

## 15. Release Verification Status

| Engineering Activity | Status |
|---|---|
| Production RTL Organization | COMPLETED |
| Integer Arithmetic Architecture | IMPLEMENTED |
| Fixed-Point Arithmetic Architecture | IMPLEMENTED |
| Floating-Point Arithmetic Architecture | IMPLEMENTED |
| Mathematical Expression Architecture | IMPLEMENTED |
| Peripheral Communication Architecture | IMPLEMENTED |
| Expression Token Address Corrections | COMPLETED |
| System-Level Behavioral Regression | PASSED |
| System Architecture Documentation | COMPLETED |
| Archived Synthesis | COMPLETED |
| Archived Implementation | COMPLETED |
| Archived 25 MHz Timing Analysis | PASSED |
| Archived Power Estimation | COMPLETED |
| Engineering Report Documentation | COMPLETED |
| User Manual | COMPLETED |
| Release Notes | COMPLETED |
| Final Physical Constraints | PENDING |
| Final Production RTL Synthesis | PENDING |
| Final 100 MHz Implementation | PENDING |
| Final 100 MHz Timing Closure | PENDING |
| Final Hardware-Ready Bitstream | PENDING |
| Physical Hardware Validation | PENDING |

## 16. Release Conclusion

Proteus demonstrates the integration of digital arithmetic, numerical representation, sequential control, mathematical expression processing, and peripheral communication within a hierarchical FPGA architecture.

The production design consolidates 62 Verilog modules and supports integer, fixed-point, and floating-point mathematical expression evaluation.

The corrected system-level behavioral regression successfully completes 21 numbered test scenarios and 664 verification checks without reported failures.

The archived engineering reports establish an earlier synthesis and implementation baseline, while the architectural diagrams and supporting documentation explain the organization and operation of the calculator.

The current release represents a documented and behaviorally verified RTL milestone.

Final implementation at the intended operating frequency, hardware-ready bitstream generation, and physical FPGA validation remain separate engineering milestones.
