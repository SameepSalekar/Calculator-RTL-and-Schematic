# LCD Character Index

## 1. Overview

The LCD Character Index is a five-bit sequential up counter implemented within the LCDTransactionCoordinator module of the Proteus calculator.

The counter tracks the current character position within a twenty-character LCD row. It coordinates the sequential transmission of arithmetic results, mathematical expressions, and arithmetic error messages to the LCD interface.

Unlike a continuously incrementing counter, CharacterIndex advances only after the successful completion of an LCD character transaction. This ensures that characters are transmitted in the correct order without being skipped, duplicated, or overwritten.

## 2. RTL Architecture

The counter is implemented as a five-bit register:

```verilog
reg [4:0] CharacterIndex;
```

The counter operates in conjunction with the finite state machine of the LCDTransactionCoordinator.

| Component | Description |
|---|---|
| CharacterIndex | Stores the current LCD character position. |
| CurrentState | Determines the current stage of LCD transaction sequencing. |
| TextStart | Initiates an LCD command or character transaction. |
| TextBusy | Indicates that the LCD interface is processing a transaction. |
| TextDone | Indicates that the LCD transaction has completed. |
| TextError | Indicates an unsuccessful LCD transaction. |
| TextData | Contains the command or ASCII character being transmitted. |
| TextRS | Selects between LCD command and character data. |
| ActiveExpressionRow | Stores the expression row currently being displayed. |
| ActiveResult | Stores the arithmetic result currently being displayed. |

## 3. Counter Specifications

| Specification | Value |
|---|---|
| Counter type | Sequential up counter |
| Register width | 5 bits |
| Initial count | 0 |
| Terminal count | 19 |
| Valid operating range | 0 to 19 |
| Character positions per row | 20 |
| Counter increments per completed row | 19 |
| Clock frequency | 100 MHz |
| Clock period | 10 ns |
| Reset type | Synchronous |
| Increment condition | Successful character transaction completion |
| Terminal count behavior | Hold at 19 and initiate row completion |

Although a five-bit register can represent values from 0 to 31, the counter is restricted to the twenty valid character positions of the LCD row.

## 4. Counter Operation

### 4.1 Counter Initialization

CharacterIndex is initialized to zero during a synchronous reset and whenever a new pending display request is selected.

```verilog
CharacterIndex <= 5'b00000;
```

This ensures that every new LCD row begins at its first character position.

### 4.2 Character Selection

When displaying a mathematical expression, CharacterIndex selects an eight-bit ASCII character from the 160-bit ActiveExpressionRow register.

```verilog
TextData <= ActiveExpressionRow[{CharacterIndex, 3'b000} +: 8];
```

The concatenation of CharacterIndex with three zero bits multiplies the character position by eight, producing the starting bit position of the selected ASCII character.

When displaying an arithmetic result, CharacterIndex is supplied to the GetCharacter function.

```verilog
TextData <= GetCharacter(CharacterIndex, ActiveResult, ActiveResultError);
```

The function determines the appropriate ASCII character based on the current position, arithmetic result, and arithmetic error status.

### 4.3 Counter Stability

CharacterIndex remains unchanged while the controller waits for the LCD interface to accept or complete a character transaction.

The counter remains stable during:

- LCD initialization.
- LCD address command transmission.
- Delayed character transaction acceptance.
- Active character transmission.
- Unsuccessful character transactions.
- Idle operation between display requests.

This prevents the controller from advancing to another character before the current character has been successfully transmitted.

### 4.4 Counter Incrementation

After a successful character transaction, the counter advances to the next character position unless the terminal count has already been reached.

```verilog
if (CharacterIndex == 5'b10011) begin
    CurrentState <= STATE_COMPLETE;
end
else
begin
    CharacterIndex <= CharacterIndex + 1'b1;
    CurrentState <= STATE_CHARACTER_START;
end
```

The counter therefore advances in response to transaction completion rather than on every rising clock edge.

### 4.5 Terminal Count Detection

The terminal count is represented by:

```verilog
5'b10011
```

This corresponds to decimal 19, which identifies the twentieth character of the LCD row.

When the final character transaction completes successfully, the counter remains at 19 and the controller transitions to STATE_COMPLETE.

The controller subsequently asserts Done for one clock cycle and returns to STATE_IDLE.

A complete LCD row requires twenty successful character transactions but only nineteen counter increments.

### 4.6 Error Handling

If TextError is asserted when TextDone indicates transaction completion, the controller enters STATE_ERROR without incrementing CharacterIndex.

This preserves the position of the unsuccessful character transaction and prevents an incomplete LCD row from being reported as successfully completed.

A subsequent display request can initiate LCD reinitialization and recovery.

## 5. LCD Transaction Sequencing

The LCDTransactionCoordinator uses a finite state machine to coordinate initialization, address selection, character transmission, and transaction completion.

| State | Binary Encoding | Description |
|---|---|---|
| STATE_INIT_START | 0000 | Initiates LCD initialization. |
| STATE_INIT_WAIT_BUSY | 0001 | Waits for initialization to begin. |
| STATE_INIT_WAIT_DONE | 0010 | Waits for initialization to complete. |
| STATE_IDLE | 0011 | Waits for a pending display request. |
| STATE_ADDRESS_START | 0100 | Initiates the LCD row address command. |
| STATE_ADDRESS_WAIT_BUSY | 0101 | Waits for address command acceptance. |
| STATE_ADDRESS_WAIT_DONE | 0110 | Waits for address command completion. |
| STATE_CHARACTER_START | 0111 | Selects and initiates the next character transaction. |
| STATE_CHARACTER_WAIT_BUSY | 1000 | Waits for character transaction acceptance. |
| STATE_CHARACTER_WAIT_DONE | 1001 | Waits for character transaction completion. |
| STATE_COMPLETE | 1010 | Reports successful LCD row completion. |
| STATE_ERROR | 1011 | Handles unsuccessful LCD transactions. |

CharacterIndex is directly associated with the character transmission states.

The counter advances only when STATE_CHARACTER_WAIT_DONE receives a successful transaction completion.

## 6. Design Significance

The LCD Character Index demonstrates the use of a counter as a data-position tracking mechanism within a digital communication controller.

Its primary responsibilities include:

- Sequential selection of LCD character positions.
- Indexed extraction of ASCII characters from a packed register.
- Synchronization between character selection and LCD transaction completion.
- Prevention of premature counter advancement.
- Detection of the final character position.
- Preservation of the failed character position during communication errors.
- Reinitialization when a new LCD row is selected.

The counter illustrates how sequential registers, incrementers, comparators, multiplexers, and finite state machines cooperate to implement transaction-dependent data sequencing.

Unlike an elapsed-time counter, CharacterIndex measures progress through a collection of data elements rather than the passage of clock cycles.

## 7. Functional Verification

The LCDTransactionCoordinator_TB module provides a self-checking verification environment for the LCD Character Index and its associated transaction sequencing logic.

A behavioral LCD interface model generates TextBusy, TextDone, and TextError responses without requiring the physical LCD, TextDisplayInterface, or I2CController modules.

The behavioral model introduces controlled transaction acceptance and execution delays to verify counter stability throughout the LCD handshake.

| Behavioral Model Parameter | Value |
|---|---:|
| START_DELAY | 3 clock cycles |
| EXECUTION_DELAY | 5 clock cycles |

These delays are intended for functional verification and do not represent the physical execution timing of the LCD.

### 7.1 Verification Scenarios

| Test | Verification Scenario |
|---:|---|
| 1 | Reset and LCD initialization |
| 2 | Zero arithmetic result |
| 3 | Hexadecimal arithmetic result |
| 4 | Maximum unsigned hexadecimal result |
| 5 | Arithmetic error display |
| 6 | Invalid arithmetic result display |
| 7 | Mathematical expression display |
| 8 | Complete twenty-character expression row |
| 9 | Blank expression row |
| 10 | Consecutive LCD row updates |
| 11 | Reset during active character transmission |
| 12 | Recovery following interrupted character transmission |
| 13 | LCD address command error |
| 14 | Recovery following LCD address command error |
| 15 | LCD character transmission error |
| 16 | Recovery following LCD character transmission error |
| 17 | Error during final character transmission |
| 18 | Recovery following final character transmission error |

### 7.2 Counter Verification

The testbench monitors CharacterIndex before and after rising clock edges to verify:

- Correct initialization of the counter.
- Valid counter operating range.
- Sequential character-position selection.
- Counter stability while waiting for TextBusy.
- Counter stability while waiting for TextDone.
- Single-step incrementation following successful character transactions.
- Correct terminal count detection.
- Prevention of counter advancement following transaction errors.
- Correct reset behavior during interrupted transmissions.
- Single-cycle assertion of the row completion signal.

### 7.3 Expected Verification Results

For each successfully completed LCD row, the expected verification values are:

| Verification Signal | Expected Value |
|---|---:|
| CharacterIndex | 19 |
| AddressCommandCount | 1 |
| CharacterStartCount | 20 |
| CharacterCompletionCount | 20 |
| IndexIncrementCount | 19 |
| TerminalCountEvents | 1 |
| DoneCount | 1 |
| FailedChecks | 0 |

The testbench also compares ReceivedCharacters against ExpectedCharacters to verify that the complete LCD row is transmitted in the correct order.

PassedChecks and FailedChecks record the cumulative verification results throughout the simulation.

## 8. Simulation Waveform

The simulation waveform provides a visual representation of the LCD transaction sequencing, counter progression, behavioral LCD interface, and verification results.

The waveform configuration organizes the signals into the following groups:

| Waveform Group | Description |
|---|---|
| Clk and Reset | System clock and synchronous reset signals. |
| Arithmetic and Expression Inputs | Arithmetic results, expression data, and display request inputs. |
| LCD Interface Communication | LCD commands, character data, and transaction handshake signals. |
| Controller Outputs | Controller status, initialization, completion, and error outputs. |
| Character Index and State Sequencing | Current and previous counter values and finite state machine states. |
| Active and Pending Display Registers | Arithmetic results and expression rows associated with active and pending display requests. |
| Display Event Detection | Arithmetic completion and display update detection signals. |
| Behavioral LCD Model | Behavioral interface state, transaction counter, and captured transaction data. |
| Error Rejection | Error injection controls and selected failed character position. |
| Testbench Monitoring | Previous handshake values, expected characters, received characters, and monitoring controls. |
| Verification Results | Character transaction counts, counter increment counts, terminal count events, and verification results. |
| Design and Timing Parameters | Register widths, clock specifications, row length, and behavioral model delays. |
| State Definitions | Controller and behavioral LCD model state encodings. |

The Character Index and State Sequencing group provides the primary waveform representation of the counter.

CharacterIndex and PreviousCharacterIndex can be displayed using unsigned decimal radix to simplify observation of the counter progression from 0 to 19.

The waveform database contains the recorded behavioral simulation, while the waveform configuration preserves the signal organization and display settings.

## 9. Elaborated RTL Schematic

The elaborated RTL schematic provides a graphical representation of the hardware inferred from the LCDTransactionCoordinator module.

The counter architecture consists of a five-bit register, incrementer, terminal count detection logic, and state-dependent next-value selection logic.

| RTL Component | Function |
|---|---|
| CharacterIndex_reg[4:0] | Stores the current LCD character position. |
| CharacterIndex0_i | Implements the counter increment operation. |
| CharacterIndex_i | Selects the next counter value. |
| Terminal count comparison logic | Detects the final character position. |
| Multiplexer logic | Selects between initialization, incrementation, and counter retention. |
| State control logic | Determines when the counter is permitted to advance. |

The schematic also illustrates the relationship between CharacterIndex, the finite state machine, character selection logic, and LCD communication signals.

The schematic represents the complete elaborated LCDTransactionCoordinator module rather than an isolated counter circuit.

## 10. Directory Contents

| File | Description |
|---|---|
| README.md | Documentation of the LCD Character Index architecture, operation, and verification. |
| LCDTransitionCoordinator.v | Verilog RTL implementation of the LCDTransactionCoordinator module. |
| LCDTransactionCoordinator_TB.v | Self-checking testbench with a behavioral LCD interface model. |
| LCDTransactionCoordinator_TB_behav.wcfg | Vivado waveform configuration containing organized simulation signals. |
| LCDTransactionCoordinator_TB_behav.wdb | Behavioral simulation waveform database. |
| schematic.sch | Elaborated RTL schematic of the LCDTransactionCoordinator module. |

## 11. Development and Verification Environment

| Specification | Configuration |
|---|---|
| Hardware Description Language | Verilog HDL |
| Development Environment | AMD Vivado |
| Target FPGA Board | Digilent Basys 3 |
| FPGA Device | Artix-7 XC7A35T-1CPG236C |
| Clock Frequency | 100 MHz |
| Clock Period | 10 ns |
| Design Top | LCDTransactionCoordinator |
| Simulation Top | LCDTransactionCoordinator_TB |
| Simulation Type | Behavioral Simulation |
| Schematic Type | Elaborated RTL Design |
| Verification Method | Self-checking testbench |
