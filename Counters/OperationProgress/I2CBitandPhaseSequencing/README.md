# I2C Bit and Phase Sequencing

## 1. Overview

The I2C bit and phase sequencing circuitry consists of
three sequential digital counters implemented within
the I2CController module of Proteus.

These counters coordinate the timing, phase progression,
and bit-position sequencing required for serial
communication between the I2C controller and an
external slave device.

The circuitry operates synchronously with the system
clock and supports the transmission of a seven-bit
slave address, a write bit, and an eight-bit data byte,
together with acknowledgment handling and the
generation of START and STOP conditions.

## 2. RTL Architecture

The bit and phase sequencing circuitry consists of
the following components:

| Component | Function |
| --- | --- |
| ClockCounter | Counts system clock cycles to generate the timing interval for each I2C phase. |
| PhaseCounter | Sequences the four phases of an I2C operation. |
| BitCounter | Tracks the current bit position during address and data transmission. |
| ClockEnable | Indicates that the clock divider has reached its terminal count. |
| Incrementers | Increment ClockCounter and advance PhaseCounter. |
| Decrementer | Decrements BitCounter after each completed bit transmission. |
| Comparators | Detect terminal counts and determine when sequencing operations are complete. |
| Multiplexers | Select counter values, transmitted bits, and register inputs. |
| Control Logic | Coordinates counter initialization, progression, termination, and state transitions. |

The three counters operate hierarchically.

| Counter | Width | Direction | Operating Range |
| --- | ---: | --- | --- |
| ClockCounter | 8 bits | Up | 0 to 249 |
| PhaseCounter | 2 bits | Up | 0 to 3 |
| BitCounter | 3 bits | Down | 7 to 0 |

The width of ClockCounter is parameterized through
COUNTER_WIDTH, which is calculated from CLOCK_DIVIDER.

PhaseCounter and BitCounter have fixed widths determined
by the four-phase sequencing architecture and eight-bit
transmission format, respectively.

## 3. Timing Parameters

The timing circuitry derives the I2C phase interval
from the system clock frequency and the desired
I2C communication frequency.

The clock divider is calculated using the following
Verilog expression:

```verilog
localparam integer CLOCK_DIVIDER =
    CLOCK_FREQUENCY / (I2C_FREQUENCY * 4);
```

The required clock counter width is calculated using:

```verilog
localparam integer COUNTER_WIDTH =
    (CLOCK_DIVIDER > 1) ? $clog2(CLOCK_DIVIDER) : 1;
```

At the default system clock frequency of 100 MHz
and I2C frequency of 100 kHz, the timing parameters
are as follows:

| Parameter | Value |
| --- | ---: |
| CLOCK_FREQUENCY | 100 MHz |
| I2C_FREQUENCY | 100 kHz |
| CLOCK_PERIOD | 10 ns |
| CLOCK_DIVIDER | 250 |
| COUNTER_WIDTH | 8 bits |
| ClockCounter Terminal Count | 249 |
| I2C Phase Duration | 2.5 µs |
| I2C Bit Duration | 10 µs |
| SCL High Duration During Bit Transmission | 5 µs |
| SCL Low Duration During Bit Transmission | 5 µs |
| Eight-Bit Transmission Duration | 80 µs |
| Acknowledgment Duration | 10 µs |

Each I2C bit transmission consists of four phases,
with each phase requiring 250 system clock cycles.

Consequently, one complete bit transmission requires
1,000 system clock cycles at the default operating
frequencies.

## 4. Counter Operation

The three counters operate in coordination with the
finite-state machine of I2CController.

### ClockCounter

ClockCounter generates the timing interval required
for each I2C phase.

1. ClockCounter is initialized to zero.
2. The counter increments on each rising clock edge
   during an active I2C transaction.
3. ClockEnable is asserted when ClockCounter reaches
   CLOCK_DIVIDER minus one.
4. The counter is cleared on the following rising
   clock edge.
5. The counting sequence repeats until the transaction
   is complete.

The terminal count is detected using:

```verilog
assign ClockEnable = (ClockCounter == CLOCK_DIVIDER - 1);
```

When the terminal condition is not satisfied, the
counter increments:

```verilog
ClockCounter <= ClockCounter + 1'b1;
```

When the terminal condition is satisfied, the counter
is cleared:

```verilog
ClockCounter <= {COUNTER_WIDTH{1'b0}};
```

ClockCounter is also cleared during reset and while
the controller occupies STATE_IDLE or STATE_COMPLETE.

At the default operating frequencies, ClockCounter
repeatedly progresses from zero to 249, generating
one ClockEnable interval every 250 active system
clock cycles.

### PhaseCounter

PhaseCounter is a two-bit sequential counter that
coordinates the four phases of each I2C operation.

The counter advances only when ClockEnable is asserted
during an active sequencing state.

| Current Phase | Next Phase |
| --- | --- |
| 00 | 01 |
| 01 | 10 |
| 10 | 11 |
| 11 | 00 |

During address and data transmission, the four phases
perform the following operations:

| Phase | Operation |
| --- | --- |
| 00 | Drive SCL low and establish the selected data bit on SDA. |
| 01 | Release SCL to allow the clock line to rise. |
| 10 | Maintain the high clock interval and stable transmitted data. |
| 11 | Drive SCL low and advance to the next bit or acknowledgment state. |

The phase transitions are implemented explicitly
through case statements within the finite-state
machine.

Although the individual bus operations differ between
transmission, acknowledgment, START, and STOP states,
the same four-phase sequencing architecture is used
throughout the transaction.

### BitCounter

BitCounter is a three-bit down counter that identifies
the current bit position within the eight-bit
transmission register.

The counter is initialized to seven:

```verilog
BitCounter <= 3'b111;
```

The transmitted bit is selected directly from
ShiftRegister using BitCounter:

```verilog
SDARelease <= ShiftRegister[BitCounter];
```

After completing all four phases of a bit transmission,
BitCounter decrements:

```verilog
BitCounter <= BitCounter - 1'b1;
```

The counter progresses through the following sequence:

| Binary Value | Bit Position |
| --- | ---: |
| 111 | 7 |
| 110 | 6 |
| 101 | 5 |
| 100 | 4 |
| 011 | 3 |
| 010 | 2 |
| 001 | 1 |
| 000 | 0 |

This descending sequence ensures that address and data
bytes are transmitted in most-significant-bit-first
order.

When BitCounter reaches zero and the final phase is
completed, the controller advances to the corresponding
acknowledgment state instead of decrementing the
counter further.

Following successful address acknowledgment, BitCounter
is reloaded to seven for data transmission.

## 5. I2C Transaction Sequence

The I2CController finite-state machine coordinates
the complete write transaction through eight states.

| State | Binary Encoding | Function |
| --- | --- | --- |
| STATE_IDLE | 0000 | Waits for a transaction request. |
| STATE_START | 0001 | Generates the I2C START condition. |
| STATE_SEND_ADDRESS | 0010 | Transmits the slave address and write bit. |
| STATE_ADDRESS_ACK | 0011 | Samples the slave address acknowledgment. |
| STATE_SEND_DATA | 0100 | Transmits the eight-bit data byte. |
| STATE_DATA_ACK | 0101 | Samples the slave data acknowledgment. |
| STATE_STOP | 0110 | Generates the I2C STOP condition. |
| STATE_COMPLETE | 0111 | Clears Busy and generates the Done pulse. |

### Address Transmission

The seven-bit slave address is concatenated with
a zero-valued write bit and loaded into ShiftRegister.

```verilog
ShiftRegister <= {SlaveAddress, 1'b0};
```

BitCounter selects each bit of the resulting eight-bit
value in descending order.

### Address Acknowledgment

Following address transmission, the controller releases
SDA and samples the acknowledgment supplied by the
slave device.

```verilog
AddressAcknowledged <= ~SDA;
```

If the slave acknowledges the address, DataRegister
is transferred to ShiftRegister and BitCounter is
reinitialized.

If the slave does not acknowledge the address,
AcknowledgeError is asserted and the controller
advances directly to STATE_STOP.

### Data Transmission

The captured input data is loaded into ShiftRegister:

```verilog
ShiftRegister <= DataRegister;
```

BitCounter sequences the eight data bits using the
same four-phase transmission procedure employed
during address transmission.

### Data Acknowledgment

Following data transmission, the controller releases
SDA and samples the acknowledgment supplied by the
slave device.

```verilog
DataAcknowledged <= ~SDA;
```

A missing data acknowledgment causes AcknowledgeError
to be asserted.

The controller generates a STOP condition following
either a successful data acknowledgment or a data
acknowledgment error.

### Transaction Timing

A complete address-and-data transaction consists of
the following sequencing intervals:

| Operation | Phases | System Clock Cycles | Duration |
| --- | ---: | ---: | ---: |
| START condition | 4 | 1,000 | 10 µs |
| Address transmission | 32 | 8,000 | 80 µs |
| Address acknowledgment | 4 | 1,000 | 10 µs |
| Data transmission | 32 | 8,000 | 80 µs |
| Data acknowledgment | 4 | 1,000 | 10 µs |
| STOP condition | 4 | 1,000 | 10 µs |
| Total | 80 | 20,000 | 200 µs |

If the slave does not acknowledge the address, data
transmission and data acknowledgment are omitted.

| Transaction Type | Phases | System Clock Cycles | Duration |
| --- | ---: | ---: | ---: |
| Successful transaction | 80 | 20,000 | 200 µs |
| Address acknowledgment error | 44 | 11,000 | 110 µs |
| Data acknowledgment error | 80 | 20,000 | 200 µs |

These durations represent the counter-controlled
sequencing intervals and exclude additional clock
cycles associated with transaction initiation and
completion.

## 6. Design Significance

The hierarchical counter architecture separates
system clock division, I2C phase progression, and
serial bit-position sequencing into distinct
sequential digital circuits.

ClockCounter establishes the timing resolution of
the communication interface.

PhaseCounter coordinates the relationship between
SCL, SDA, and the current I2C operation.

BitCounter determines the transmission order and
identifies when an address or data byte has been
completely transmitted.

This architecture allows the same sequencing
circuitry to be reused for address transmission,
data transmission, acknowledgment handling,
and the generation of START and STOP conditions.

The parameterized clock divider allows the I2C
communication frequency to be adjusted without
changing the fundamental phase and bit sequencing
architecture, subject to integer clock division.

The controller implements open-drain-style bus
signaling by driving SCL and SDA low or releasing
them into a high-impedance state.

```verilog
assign SCL = SCLRelease ? 1'bz : 1'b0;
assign SDA = SDARelease ? 1'bz : 1'b0;
```

External pull-up resistors, represented by pull-up
primitives during behavioral simulation, establish
the high logic levels when the bus lines are released.

## 7. Functional Verification

The self-checking testbench, I2CController_TB.v,
verifies the clock division, phase progression,
and bit-position sequencing circuitry within the
complete I2CController module.

A behavioral I2C slave model is implemented within
the testbench to generate address and data
acknowledgments through the open-drain SDA bus.

The testbench also reconstructs transmitted address
and data bytes by sampling SDA on rising edges of SCL.

### Verification Scenarios

| Test | Verification Scenario |
| ---: | --- |
| 1 | Reset and initialization |
| 2 | Alternating data pattern |
| 3 | All-zero data |
| 4 | All-one data |
| 5 | Complementary alternating data pattern |
| 6 | Different slave address |
| 7 | Address acknowledgment error |
| 8 | Recovery following address acknowledgment error |
| 9 | Data acknowledgment error |
| 10 | Recovery following data acknowledgment error |
| 11 | Reset during address transmission |
| 12 | Recovery following interrupted address transmission |
| 13 | Reset during data transmission |
| 14 | Recovery following interrupted data transmission |

### Clock Divider Verification

The testbench checks the following:

- ClockCounter initialization and reset.
- Sequential counter incrementation.
- ClockCounter operating range.
- ClockEnable terminal count detection.
- Counter reset upon reaching the terminal count.
- Counter clearing outside active transactions.

### Phase Sequencing Verification

The testbench checks the following:

- PhaseCounter initialization and reset.
- Four-phase progression.
- PhaseCounter stability without ClockEnable.
- Correspondence between clock enables and phase transitions.
- Correct number of phases for complete transactions.
- Correct number of phases following address acknowledgment errors.

### Bit Sequencing Verification

The testbench checks the following:

- BitCounter initialization to seven.
- Sequential counter decrementation.
- Counter stability between completed bit transmissions.
- Terminal bit detection.
- Prevention of counter underflow.
- Transition to acknowledgment states.
- Counter reinitialization for data transmission.
- Most-significant-bit-first transmission.
- Correct number of transmitted address and data bits.

### Communication and Control Verification

The testbench additionally checks the following:

- START and STOP condition generation.
- SCL rising-edge counts.
- Correct address and write-bit transmission.
- Correct data-byte transmission.
- Address and data acknowledgment handling.
- Prevention of data transmission following an address acknowledgment error.
- Error reporting and subsequent transaction recovery.
- Reset during active address and data transmission.
- Operation completion and single-cycle Done pulses.
- Release of the I2C bus following reset and completion.

Previous-cycle register values are retained within
the testbench to verify sequential counter behavior
before and after rising system clock edges.

Verification checks are recorded through PassedChecks
and FailedChecks.

The verification scope is limited to the implemented
single-byte I2C write controller and its sequencing
circuitry.

Physical bus characteristics, electrical timing
constraints, clock stretching, multi-master
arbitration, and read transactions are outside
the scope of this verification.

## 8. Simulation Waveform

The simulation waveform configuration organizes the
testbench signals into the following functional
categories:

| Category | Description |
| --- | --- |
| Clk and Reset | System clock and synchronous reset signals. |
| I2C Control Inputs | Transaction requests, slave address, and input data. |
| I2C Control Outputs | Transaction status, completion, and acknowledgment error indication. |
| I2C Communication | Serial clock and serial data bus signals. |
| Slave Simulation | Behavioral slave bus control and reconstructed address and data bytes. |
| Testbench Control | Acknowledgment error injection and verification monitoring control. |
| Bit and Phase Sequencing | ClockCounter, ClockEnable, PhaseCounter, BitCounter, and CurrentState. |
| Data Registers | Captured input data and transmission register contents. |
| Bus Control and Acknowledgment | Bus release signals and captured acknowledgment values. |
| Previous Cycle Registers | Previous-cycle counter values, state, clock enable, and completion status. |
| Verification Results | Successful and unsuccessful verification checks. |
| Testbench Monitoring | START and STOP counts, transmitted bit counts, clock enables, phase transitions, and completion pulses. |
| Timing Parameters | System clock frequency, I2C frequency, clock period, clock divider, and counter width. |
| FSM State Definitions | Binary encodings of the finite-state machine states. |

The waveform configuration preserves signal selection,
grouping, radix settings, and display organization.

The waveform database contains the recorded signal
values and transitions generated during behavioral
simulation.

The Bit and Phase Sequencing group provides direct
visibility into the hierarchical relationship between
ClockCounter, ClockEnable, PhaseCounter, and BitCounter.

The Previous Cycle Registers and Testbench Monitoring
groups provide additional information for examining
the sequential behavior and verification of the
counter circuitry.

### Waveform Files

The behavioral simulation is preserved through
the following files:

| File | Function |
| --- | --- |
| I2CController_TB_behav.wcfg | Preserves the waveform configuration and signal organization. |
| I2CController_TB_behav.wdb | Stores the recorded behavioral simulation data. |

Both files can be used together in Vivado to examine
the recorded simulation results without rerunning
the testbench.

## 9. Elaborated RTL Schematic

The schematic was generated from the elaborated design
of I2CController using AMD Vivado.

It illustrates the RTL-level hardware architecture,
including registers, arithmetic blocks, comparators,
multiplexers, and finite-state machine control logic.

The bit and phase sequencing circuitry can be
identified through the following schematic components:

- ClockCounter register
- PhaseCounter register
- BitCounter_reg[2:0]
- ClockCounter0_i
- BitCounter0_i
- Clock divider terminal count comparison logic
- Phase sequencing control logic
- Bit-position selection logic
- Counter initialization and control multiplexers
- Finite-state machine control circuitry

The elaborated design is used instead of the synthesized
or implemented design to preserve the logical
relationships between RTL components before
technology-specific FPGA mapping and physical
implementation.

The schematic represents the complete I2CController
module, including the three counters and their
interaction with the surrounding communication,
data storage, and control circuitry.

## 10. Directory Contents

| File | Description |
| --- | --- |
| README.md | Documentation of the I2C bit and phase sequencing circuitry. |
| I2CController.v | Verilog RTL source containing the clock divider, phase counter, bit counter, and I2C controller. |
| I2CController_TB.v | Self-checking Verilog testbench containing a behavioral I2C slave model. |
| I2CController_TB_behav.wcfg | Vivado behavioral simulation waveform configuration. |
| I2CController_TB_behav.wdb | Vivado behavioral simulation waveform database. |
| schematic.sch | Elaborated RTL schematic of I2CController. |

## 11. Development and Verification Environment

| Specification | Configuration |
| --- | --- |
| Hardware Description Language | Verilog HDL |
| Development Environment | AMD Vivado |
| Design Module | I2CController |
| Simulation Module | I2CController_TB |
| System Clock Frequency | 100 MHz |
| System Clock Period | 10 ns |
| I2C Communication Frequency | 100 kHz |
| I2C Bit Period | 10 µs |
| I2C Phase Duration | 2.5 µs |
| Clock Divider | 250 |
| ClockCounter Width | 8 bits |
| PhaseCounter Width | 2 bits |
| BitCounter Width | 3 bits |
| Communication Type | Single-Byte I2C Write |
| Verification Scenarios | 14 |
| Simulation Type | Behavioral Simulation |
| Schematic Type | Elaborated RTL Design |
