# LCD Execution Delay

## 1. Overview

The LCD execution delay counter is a sequential digital
circuit implemented within the TextDisplayInterface module
of Proteus. It measures elapsed clock cycles to provide
the waiting periods required during LCD initialization,
command execution, and character transmission.

The counter operates synchronously with the system clock
and uses a programmable terminal count to accommodate
different LCD timing requirements.

## 2. RTL Architecture

The execution delay circuitry consists of the following
components:

| Component | Function |
| --- | --- |
| DelayCounter | Stores the number of elapsed clock cycles. |
| DelayTarget | Stores the required number of clock cycles for the current delay. |
| Incrementer | Increments DelayCounter by one. |
| Subtractor | Calculates the terminal count from DelayTarget. |
| Comparator | Determines whether the terminal count has been reached. |
| Multiplexers | Select the appropriate counter values and execution delay targets. |
| Control Logic | Coordinates counter initialization, incrementation, and termination. |

Both DelayCounter and DelayTarget are 21-bit registers
at the default system clock frequency of 100 MHz.

The register width is parameterized through DELAY_WIDTH,
which is calculated using the maximum execution delay.

## 3. Timing Parameters

The execution delays are derived from the CLOCK_FREQUENCY
parameter rather than being implemented as fixed
clock-cycle counts.

At a system clock frequency of 100 MHz, each clock cycle
has a duration of 10 ns.

| Parameter | Clock Cycles | Duration |
| --- | ---: | ---: |
| POWER_ON_DELAY | 2,000,000 | 20 ms |
| FIRST_WAKEUP_DELAY | 500,000 | 5 ms |
| SECOND_WAKEUP_DELAY | 10,000 | 100 µs |
| SHORT_DELAY | 5,000 | 50 µs |
| CLEAR_DELAY | 200,000 | 2 ms |

The required delay is selected according to the current
LCD operation and initialization step.

## 4. Counter Operation

The execution delay counter operates in coordination
with the finite-state machine of TextDisplayInterface.

1. DelayCounter is initialized to zero.
2. DelayTarget is assigned according to the required
   execution delay.
3. The controller transitions to STATE_DELAY.
4. DelayCounter increments on each rising clock edge
   until the terminal condition is satisfied.
5. Upon reaching the terminal count, DelayCounter
   is cleared.
6. The controller advances to the next initialization
   step or completes the current LCD operation.

### Terminal Count Detection

The terminal condition is evaluated using the following
Verilog expression:

```verilog
DelayCounter >= DelayTarget - 1'b1
```

If the terminal condition is not satisfied, the counter
increments:

```verilog
DelayCounter <= DelayCounter + 1'b1;
```

When the terminal condition is satisfied, the counter
is cleared:

```verilog
DelayCounter <= {DELAY_WIDTH{1'b0}};
```

Starting the counter at zero and terminating at
DelayTarget minus one allows the required delay to
be generated without introducing an additional
clock cycle.

## 5. LCD Initialization Sequence

During LCD initialization, the execution delay circuitry
generates ten delay intervals.

| Initialization Step | Operation | Delay |
| ---: | --- | ---: |
| 0 | Power-on waiting period | 20 ms |
| 1 | First wakeup transmission | 5 ms |
| 2 | Second wakeup transmission | 100 µs |
| 3 | Third wakeup transmission | 50 µs |
| 4 | Four-bit mode selection | 50 µs |
| 5 | Function set | 50 µs |
| 6 | Display off | 50 µs |
| 7 | Clear display | 2 ms |
| 8 | Entry mode set | 50 µs |
| 9 | Display on | 50 µs |

The combined execution delays during initialization
amount to 2,740,000 clock cycles, equivalent to 27.4 ms
at 100 MHz, excluding I2C transmission time and
additional state-transition cycles.

## 6. Design Significance

The execution delay counter provides deterministic
timing without requiring an external timing circuit.

Its integration with the LCD controller ensures that
subsequent operations are initiated only after the
required execution delay has elapsed.

The parameterized implementation allows the timing
constants and register width to adapt to different
system clock frequencies while maintaining the intended
delay durations, subject to integer clock-cycle
resolution.

## 7. Functional Verification

The self-checking testbench, TextDisplayInterface_TB.v,
verifies the execution delay circuitry within the
complete TextDisplayInterface module.

A behavioral I2C handshake model is implemented within
the testbench, allowing the module to be verified
independently without requiring the complete Proteus
system or the physical I2C controller.

### Verification Scenarios

| Test | Verification Scenario |
| ---: | --- |
| 1 | Normal character transmission |
| 2 | Normal LCD command execution |
| 3 | Clear-display command execution |
| 4 | Register-select discrimination |
| 5 | Complete LCD initialization |
| 6 | Reset during an active execution delay |
| 7 | Recovery following reset |
| 8 | I2C acknowledgment error handling |
| 9 | Recovery following an I2C acknowledgment error |

The testbench checks the following:

- Counter initialization and reset.
- Selection of execution delay targets.
- Sequential counter incrementation.
- Stability of the selected delay target.
- Terminal count detection.
- Execution delay accuracy.
- Counter reset upon completion.
- Reset during an active execution delay.
- Recovery following reset and communication errors.
- Operation completion and I2C transfer counts.

Verification checks are recorded through PassedChecks
and FailedChecks.

The testbench verifies the LCD controller and its
execution delay circuitry using simulated I2C
handshaking. Physical I2C signaling and electrical
LCD behavior are outside its verification scope.

## 8. Simulation Waveform

The simulation waveform configuration organizes the
testbench signals into the following functional
categories:

| Category | Description |
| --- | --- |
| Clk and Reset | System clock and synchronous reset signals. |
| LCD Control Inputs | Operation requests, register selection, and input data. |
| I2C Communication | Transfer requests, handshake signals, address, and transmitted data. |
| LCD Control Outputs | Operation status, completion, and error indication. |
| Testbench Monitoring | Observed execution delays, expected delays, and transfer counts. |
| Verification Results | Successful and unsuccessful verification checks. |
| Timing Parameters | Clock frequency, clock period, and execution delay constants. |

The waveform configuration preserves signal selection,
grouping, radix settings, and display organization.

The waveform database contains the recorded signal
values and transitions generated during behavioral
simulation.

### Waveform Database Compression

Due to GitHub's browser upload size limitation, the
original waveform database has been compressed using
lossless XZ compression and divided into two segments.

| File | Description |
| --- | --- |
| Waveform.wdb.xz.001 | First segment of the compressed waveform database. |
| Waveform.wdb.xz.002 | Second segment of the compressed waveform database. |

Both segments belong to the same waveform database
and do not represent separate simulations.

Neither segment can be opened independently in Vivado.
Both segments are required to reconstruct the complete
waveform database.

### Waveform Database Reconstruction

The original waveform database can be reconstructed
using 7-Zip through the following procedure:

1. Download Waveform.wdb.xz.001 and
   Waveform.wdb.xz.002.
2. Place both segments in the same directory.
3. Extract Waveform.wdb.xz.001 using 7-Zip.
4. Extract the resulting Waveform.wdb.xz archive.
5. Rename the reconstructed Waveform.wdb file to
   TextDisplayInterface_TB_behav.wdb.
6. Open the reconstructed waveform database in Vivado.
7. Load TextDisplayInterface_TB_behav.wcfg to restore
   the waveform configuration.

The compression and reconstruction process preserves
the original simulation data without modification or
loss of information.

## 9. Elaborated RTL Schematic

The schematic was generated from the elaborated design
of TextDisplayInterface using AMD Vivado.

It illustrates the RTL-level hardware architecture,
including registers, arithmetic blocks, comparators,
multiplexers, and control logic.

The execution delay circuitry can be identified through
the following schematic components:

- DelayCounter_reg[20:0]
- DelayTarget_reg[20:0]
- DelayCounter0_i
- Counter control and target-selection multiplexers
- Terminal count comparison logic

The elaborated design is used instead of the synthesized
or implemented design to preserve the logical
relationships between RTL components before
technology-specific FPGA mapping and physical
implementation.

The schematic represents the complete
TextDisplayInterface module, including the execution
delay circuitry and its interaction with the
surrounding control logic.

## 10. Directory Contents

| File | Description |
| --- | --- |
| README.md | Documentation of the LCD execution delay circuitry. |
| TextDisplayInterface.v | Verilog RTL source containing the execution delay circuitry and LCD controller. |
| TextDisplayInterface_TB.v | Self-checking Verilog testbench. |
| TextDisplayInterface_TB_behav.wcfg | Vivado behavioral simulation waveform configuration. |
| Waveform.wdb.xz.001 | First segment of the compressed behavioral simulation waveform database. |
| Waveform.wdb.xz.002 | Second segment of the compressed behavioral simulation waveform database. |
| schematic.sch | Elaborated RTL schematic of TextDisplayInterface. |

## 11. Development and Verification Environment

| Specification | Configuration |
| --- | --- |
| Hardware Description Language | Verilog HDL |
| Development Environment | AMD Vivado |
| Design Module | TextDisplayInterface |
| Simulation Module | TextDisplayInterface_TB |
| System Clock Frequency | 100 MHz |
| Clock Period | 10 ns |
| Counter Width | 21 bits |
| Simulation Type | Behavioral Simulation |
| Schematic Type | Elaborated RTL Design |
