`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2026 10:36:31 PM
// Design Name: 
// Module Name: TextDisplayInterface_TB
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module TextDisplayInterface_TB;

    parameter CLOCK_FREQUENCY = 100000000;
    parameter CLOCK_PERIOD = 10;

    localparam POWER_ON_DELAY = CLOCK_FREQUENCY / 50;
    localparam FIRST_WAKEUP_DELAY = CLOCK_FREQUENCY / 200;
    localparam SECOND_WAKEUP_DELAY = CLOCK_FREQUENCY / 10000;
    localparam SHORT_DELAY = CLOCK_FREQUENCY / 20000;
    localparam CLEAR_DELAY = CLOCK_FREQUENCY / 500;

    reg clk;
    reg reset;
    reg Start;
    reg Initialize;
    reg RS;
    reg [7:0] DataIn;

    reg I2CBusy;
    reg I2CDone;
    reg I2CAcknowledgeError;

    wire I2CStart;
    wire [6:0] I2CSlaveAddress;
    wire [7:0] I2CData;

    wire Busy;
    wire Done;
    wire Error;

    reg InjectAcknowledgeError;
    reg DelayActive;

    integer PassedChecks;
    integer FailedChecks;
    integer TransferCount;
    integer DelayCount;
    integer ObservedCycles;
    integer ExpectedDelay;
    integer ExpectedDelayCount;
    integer ExpectedDelays [0:15];

    TextDisplayInterface #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY))
        DUT (.clk(clk), .reset(reset), .Start(Start), .Initialize(Initialize), .RS(RS), .DataIn(DataIn), .I2CBusy(I2CBusy), 
             .I2CDone(I2CDone), .I2CAcknowledgeError(I2CAcknowledgeError), .I2CStart(I2CStart), 
             .I2CSlaveAddress(I2CSlaveAddress), .I2CData(I2CData), .Busy(Busy), .Done(Done), .Error(Error));

    // Clock generation.

    initial begin
        clk = 1'b0;
        forever #(CLOCK_PERIOD / 2) clk = ~clk;
    end

    // Verification task.

    task Check;
        input Condition;
        input [8*100-1:0] Description;

        begin
            if (Condition === 1'b1) begin
                PassedChecks = PassedChecks + 1'b1;
            end
            else
            begin
                FailedChecks = FailedChecks + 1'b1;

                $display("[FAIL] %0s at %0t", Description, $time);
            end
        end
    endtask

    // Reset the device under test.

    task ResetDUT;
        begin
            @(negedge clk);

            reset = 1'b1;
            Start = 1'b0;
            Initialize = 1'b0;
            RS = 1'b0;
            DataIn = 8'b00000000;
            InjectAcknowledgeError = 1'b0;

            repeat (4) @(negedge clk);

            Check(DUT.DelayCounter == 0, "DelayCounter cleared by reset");

            Check(DUT.DelayTarget == 0, "DelayTarget cleared by reset");

            Check(!Busy && !Done && !Error, "Outputs cleared by reset");

            reset = 1'b0;

            @(negedge clk);
        end
    endtask

    // Initiate an LCD operation.

    task StartOperation;
        input InitializationRequest;
        input RegisterSelect;
        input [7:0] InputData;

        begin
            @(negedge clk);

            Initialize = InitializationRequest;
            RS = RegisterSelect;
            DataIn = InputData;
            Start = 1'b1;

            @(negedge clk);

            Start = 1'b0;

            Check(Busy, "Busy asserted after Start");
        end
    endtask

    // Wait for operation completion.

    task WaitForCompletion;
        begin
            wait (Done === 1'b1);

            @(negedge clk);

            Check(!Busy, "Busy cleared at completion");

            @(negedge clk);

            Check(!Done, "Done is a single-cycle pulse");
        end
    endtask

    // Prepare verification variables for the next test.

    task PrepareTest;
        begin
            @(negedge clk);

            TransferCount = 0;
            DelayCount = 0;
            ObservedCycles = 0;
            ExpectedDelayCount = 0;
            DelayActive = 1'b0;
        end
    endtask

    // Behavioral I2C handshake model.
    // Emulates the I2CController without requiring its Verilog source file.

    always @(negedge clk) begin
        if (reset) begin
            I2CBusy = 1'b0;
            I2CDone = 1'b0;
            I2CAcknowledgeError = 1'b0;
        end
        else
        begin
            I2CDone = 1'b0;

            if (I2CStart) begin
                Check(!I2CBusy, "I2CStart asserted while I2C is available");

                TransferCount = TransferCount + 1'b1;

                I2CBusy = 1'b1;
                I2CAcknowledgeError = 1'b0;
            end
            else
                if (I2CBusy) begin
                    I2CBusy = 1'b0;
                    I2CDone = 1'b1;

                    I2CAcknowledgeError = InjectAcknowledgeError;
                end
        end
    end

    // LCD execution delay verification monitor.
    // Registered values are sampled after each rising edge.

    always @(posedge clk) begin
        #1;

        if (reset) begin
            DelayActive = 1'b0;
            ObservedCycles = 0;
        end
        else
        begin
            if (DUT.CurrentState == DUT.STATE_DELAY) begin
                if (!DelayActive) begin
                    DelayActive = 1'b1;
                    ObservedCycles = 0;

                    Check(DelayCount < ExpectedDelayCount, "Expected delay interval entered");

                    ExpectedDelay = ExpectedDelays[DelayCount];

                    Check(DUT.DelayTarget == ExpectedDelay, "Correct DelayTarget selected");

                    Check(DUT.DelayCounter == 0, "DelayCounter starts at zero");

                    $display("[DELAY START] Target = %0d cycles", ExpectedDelay);
                end
                else
                begin
                    ObservedCycles = ObservedCycles + 1'b1;

                    Check(DUT.DelayCounter == ObservedCycles, "DelayCounter increments by one");

                    Check(DUT.DelayTarget == ExpectedDelay, "DelayTarget remains stable");
                end

                Check(DUT.DelayCounter < ExpectedDelay, "Counter remains below DelayTarget");

                Check(Busy && !Done && !I2CStart, "No completion or transmission during delay");
            end
            else
                if (DelayActive) begin
                    ObservedCycles = ObservedCycles + 1'b1;

                    Check(ObservedCycles == ExpectedDelay, "Exact execution delay duration");

                    Check(DUT.DelayCounter == 0, "DelayCounter cleared after terminal count");

                    $display("[DELAY END] Expected = %0d, Observed = %0d", ExpectedDelay, ObservedCycles);

                    DelayCount = DelayCount + 1'b1;
                    DelayActive = 1'b0;
                    ObservedCycles = 0;
                end
        end
    end

    // Main verification sequence.

    initial begin
        reset = 1'b1;
        Start = 1'b0;
        Initialize = 1'b0;
        RS = 1'b0;
        DataIn = 8'b00000000;

        I2CBusy = 1'b0;
        I2CDone = 1'b0;
        I2CAcknowledgeError = 1'b0;

        InjectAcknowledgeError = 1'b0;
        DelayActive = 1'b0;

        PassedChecks = 0;
        FailedChecks = 0;
        TransferCount = 0;
        DelayCount = 0;
        ObservedCycles = 0;
        ExpectedDelay = 0;
        ExpectedDelayCount = 0;

        ResetDUT;

        // TEST 1: Normal character transmission.

        $display("\nTEST 1: Normal character transmission");

        PrepareTest;

        ExpectedDelayCount = 1;
        ExpectedDelays[0] = SHORT_DELAY;

        StartOperation(1'b0, 1'b1, 8'b01000001); // A

        WaitForCompletion;

        Check(DelayCount == 1, "One execution delay completed");

        Check(TransferCount == 4, "Four I2C transfers for one character");

        Check(!Error, "Character transmitted without error");


        // TEST 2: Normal LCD command.

        $display("\nTEST 2: Normal LCD command");

        PrepareTest;

        ExpectedDelayCount = 1;
        ExpectedDelays[0] = SHORT_DELAY;

        StartOperation(1'b0, 1'b0, 8'b00001100); // h'0C

        WaitForCompletion;

        Check(DelayCount == 1, "One short command delay completed");

        Check(TransferCount == 4, "Four I2C transfers for one command");

        Check(!Error, "Command completed without error");


        // TEST 3: Clear-display command.

        $display("\nTEST 3: Clear-display command");

        PrepareTest;

        ExpectedDelayCount = 1;
        ExpectedDelays[0] = CLEAR_DELAY;

        StartOperation(1'b0, 1'b0, 8'b00000001); // h'01

        WaitForCompletion;

        Check(DelayCount == 1, "One clear-display delay completed");

        Check(TransferCount == 4, "Four I2C transfers for clear-display command");

        Check(!Error, "Clear-display completed without error");


        // TEST 4: Register-select discrimination.
        // A data byte equal to the clear-display command must use SHORT_DELAY when RS is asserted.

        $display("\nTEST 4: Register-select discrimination");

        PrepareTest;

        ExpectedDelayCount = 1;
        ExpectedDelays[0] = SHORT_DELAY;

        StartOperation(1'b0, 1'b1, 8'b00000001);

        WaitForCompletion;

        Check(DelayCount == 1, "Data byte uses short delay instead of clear delay");

        Check(TransferCount == 4, "Four I2C transfers for one data byte");

        Check(!Error, "Data byte completed without error");


        // TEST 5: Complete LCD initialization.

        $display("\nTEST 5: Complete LCD initialization");

        PrepareTest;

        ExpectedDelayCount = 10;

        ExpectedDelays[0] = POWER_ON_DELAY;
        ExpectedDelays[1] = FIRST_WAKEUP_DELAY;
        ExpectedDelays[2] = SECOND_WAKEUP_DELAY;
        ExpectedDelays[3] = SHORT_DELAY;
        ExpectedDelays[4] = SHORT_DELAY;
        ExpectedDelays[5] = SHORT_DELAY;
        ExpectedDelays[6] = SHORT_DELAY;
        ExpectedDelays[7] = CLEAR_DELAY;
        ExpectedDelays[8] = SHORT_DELAY;
        ExpectedDelays[9] = SHORT_DELAY;

        StartOperation(1'b1, 1'b0, 8'b00000000);

        WaitForCompletion;

        Check(DelayCount == 10, "All initialization delays completed");

        Check(TransferCount == 28, "All initialization transfers completed");

        Check(!Error, "LCD initialized without error");


        // TEST 6: Reset during an active execution delay.

        $display("\nTEST 6: Reset during active delay");

        PrepareTest;

        ExpectedDelayCount = 1;
        ExpectedDelays[0] = POWER_ON_DELAY;

        StartOperation(1'b1, 1'b0, 8'b00000000);

        wait (DUT.DelayCounter == 100);

        ResetDUT;

        Check(DUT.CurrentState == DUT.STATE_IDLE, "Controller returns to idle after reset");

        Check(DUT.DelayCounter == 0, "Active delay cancelled by reset");

        Check(TransferCount == 0, "No transmission before power-on delay completes");


        // TEST 7: Recovery following reset.

        $display("\nTEST 7: Recovery following reset");

        PrepareTest;

        ExpectedDelayCount = 1;
        ExpectedDelays[0] = SHORT_DELAY;

        StartOperation(1'b0, 1'b1, 8'b01000010); // B

        WaitForCompletion;

        Check(DelayCount == 1, "Delay operation recovered after reset");

        Check(TransferCount == 4, "Four I2C transfers following reset");

        Check(!Error, "Operation recovered without error");


        // TEST 8: I2C acknowledgment error.

        $display("\nTEST 8: I2C acknowledgment error");

        PrepareTest;

        InjectAcknowledgeError = 1'b1;

        StartOperation(1'b0, 1'b1, 8'b01000011); // C

        WaitForCompletion;

        Check(Error, "I2C acknowledgment error detected");

        Check(DelayCount == 0, "No execution delay after failed transfer");

        Check(TransferCount == 1, "Transmission stopped after acknowledgment error");


        // TEST 9: Recovery following acknowledgment error.

        $display("\nTEST 9: Recovery following I2C error");

        PrepareTest;

        InjectAcknowledgeError = 1'b0;

        ExpectedDelayCount = 1;
        ExpectedDelays[0] = SHORT_DELAY;

        StartOperation(1'b0, 1'b1, 8'b01000100); // D

        WaitForCompletion;

        Check(!Error,
              "Error cleared by subsequent operation");

        Check(DelayCount == 1,
              "Execution delay recovered after I2C error");

        Check(TransferCount == 4,
              "Four I2C transfers following error recovery");


        // Final verification summary.

        $display("\n========================================");
        $display("TEXT DISPLAY INTERFACE VERIFICATION");
        $display("========================================");
        $display("Passed checks : %0d", PassedChecks);
        $display("Failed checks : %0d", FailedChecks);
        $display("========================================");

        if (FailedChecks == 0) begin
            $display("RESULT: ALL TESTS PASSED");
            $finish;
        end
        else
        begin
            $display("RESULT: VERIFICATION FAILED");
            $fatal(1);
        end
    end

    // Simulation watchdog: 100 ms.

    initial begin
        #100000000;

        $display("[FAIL] Simulation timeout");

        $fatal(1);
    end

endmodule