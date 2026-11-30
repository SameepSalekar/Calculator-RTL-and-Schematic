# Proteus: Final Project Release

## 1. Overview

Proteus is a hardware-based scientific calculator implemented in
Verilog HDL and designed for the Digilent Basys 3 FPGA development board.

The project integrates numerical input processing, mathematical
expression evaluation, multiple arithmetic representations, sequential
and combinational datapaths, finite state machines, and peripheral
communication within a unified digital hardware architecture.

Mathematical expressions are processed directly through dedicated
RTL circuitry without relying on a software processor.

This directory establishes the production release baseline of Proteus
and consolidates its synthesizable RTL, system-level verification,
structural architecture, engineering reports, and hardware documentation.

## 2. Principal Features

- Signed and unsigned integer arithmetic.
- Fixed-point arithmetic with configurable fractional precision.
- IEEE 754 binary16 floating-point arithmetic.
- Stack-based mathematical expression evaluation.
- Mathematical operator precedence and parenthesis handling.
- Support for expressions containing up to 32 tokens.
- Support for up to six numerical operands.
- Support for up to three parenthesis pairs.
- Sequential multiplication, division, and square-root computation.
- Accumulation and multiply-accumulate datapaths.
- Numerical encoding and arithmetic error handling.
- Matrix keypad scanning and debouncing.
- Expression editing and cancellation.
- Seven-segment display control.
- LCD communication through an I2C interface.
- Numerical mode and operation indication.

## 3. Hardware and Design Specifications

| Parameter | Specification |
|---|---|
| Development board | Digilent Basys 3 |
| FPGA family | Xilinx Artix-7 |
| FPGA device | xc7a35tcpg236-1 |
| Hardware description language | Verilog HDL |
| Development environment | Vivado 2026.1 |
| Synthesis top | Basys3_top |
| System integration module | topModule |
| Intended operating frequency | 100 MHz |
| Intended clock period | 10 ns |
| Production RTL modules | 62 |
| Integer operand width | 8 bits |
| Fixed-point fractional bits | 4 |
| Floating-point representation | IEEE 754 binary16 |
| Result width | 32 bits |
| Expression storage width | 160 bits |
| Expression token width | 5 bits |
| Maximum expression capacity | 32 tokens |
| Keypad configuration | 4-by-4 matrix |
| LCD communication protocol | I2C |

## 4. System Architecture

The Proteus architecture is organized into eight principal functional
subsystems.

| Subsystem | Responsibility |
|---|---|
| System Integration | FPGA-level integration, clock and reset management |
| Keypad and Expression Processing | User input, token storage, and expression evaluation |
| Arithmetic Control and Status | Request management, execution sequencing, and result handling |
| Integer Arithmetic | Signed and unsigned integer computation |
| Fixed-Point Arithmetic | Fractional numerical computation |
| Floating-Point Arithmetic | Binary16 arithmetic and extended-precision accumulation |
| Shared Arithmetic Components | Addition, subtraction, comparison, multiplication, and division |
| Display and Peripheral Communication | Result formatting, display control, and I2C communication |

The production architecture follows a hierarchical RTL design
methodology in which specialized hardware modules are integrated
through dedicated control and datapath interfaces.

## 5. System-Level Functional Verification

The integrated calculator was verified using a self-checking
Verilog testbench that exercises the actual production RTL through
simulated matrix keypad interactions.

The verification process includes mathematical expression entry,
numerical mode selection, arithmetic execution, operator precedence,
parenthesis handling, error detection, expression editing, and
reset recovery.

### 5.1 Regression Results

| Verification metric | Result |
|---|---:|
| Test scenarios | 21 |
| Passed scenarios | 21 |
| Failed scenarios | 0 |
| Passed verification checks | 664 |
| Failed verification checks | 0 |
| Check success rate | 100% |
| System integration regression | PASSED |

### 5.2 Maximum Expression Capacity

The complete 32-token expression storage and evaluation path
was successfully exercised during system-level verification.

The verification process identified and resolved token-address
width limitations in the expression storage and retrieval logic.

The corrected production RTL successfully evaluated the
maximum-capacity expression without reducing its supported
expression length.

## 6. Release Directory Organization

The final release is organized according to the following
documentation and engineering structure.

| Directory or file | Purpose |
|---|---|
| RTL | Synthesizable production Verilog modules |
| Testbenches | System-level functional verification |
| SimulationResults | Regression results and simulation waveforms |
| SystemArchitecture | Structural RTL diagrams and architecture documentation |
| SynthesisReports | FPGA synthesis and resource utilization reports |
| ImplementationReports | Placement, routing, timing, and power analysis |
| Constraints | FPGA pin assignments and timing constraints |
| Bitstream | Generated FPGA programming file |
| HardwareDemonstration | Physical hardware verification and demonstration |
| UserManual.md | Calculator operation and usage instructions |
| ReleaseNotes.md | Release history and engineering modifications |

The release directory is being populated progressively as each
documentation and verification milestone is completed.

## 7. Engineering Verification Status

| Engineering milestone | Status |
|---|---|
| Integrated production RTL | Complete |
| Expression token-addressing correction | Complete |
| System-level behavioral simulation | Passed |
| Maximum expression capacity verification | Passed |
| Simulation waveform generation | Complete |
| Archived synthesis reports | Available |
| Archived implementation reports | Available |
| Final constraint verification | Pending |
| Final synthesis of corrected RTL | Pending |
| Final implementation at 100 MHz | Pending |
| Setup and hold timing closure at 100 MHz | Pending |
| Final bitstream generation | Pending |
| Physical hardware validation | Pending |

The existing synthesis and implementation reports represent
an earlier engineering baseline and must not be interpreted
as final implementation results for the corrected production RTL.

## 8. Verification Scope

Successful behavioral simulation establishes functional correctness
for the exercised verification scenarios.

It does not independently establish exhaustive arithmetic correctness,
complete IEEE 754 compliance, physical peripheral operation, or
timing closure at the intended operating frequency.

Final hardware validation requires verified FPGA constraints,
successful synthesis and implementation, timing analysis,
bitstream generation, and physical testing on the Basys 3
development board.

## 9. Release Objective

The objective of this release is to establish a complete,
documented, reproducible, and functionally verified FPGA
calculator implementation.

The release consolidates the digital design, arithmetic
architecture, hardware description, verification methodology,
resource analysis, and physical implementation into a unified
engineering project.
