`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/14/2026 06:49:08 PM
// Design Name: 
// Module Name: I2CController_TB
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


module I2CController_TB;

    parameter CLOCK_FREQUENCY = 100000000;
    parameter I2C_FREQUENCY = 100000;
    parameter CLOCK_PERIOD = 10;

    localparam CLOCK_DIVIDER = CLOCK_FREQUENCY / (I2C_FREQUENCY * 4);
    localparam COUNTER_WIDTH = (CLOCK_DIVIDER > 1) ? $clog2(CLOCK_DIVIDER) : 1;

    localparam STATE_IDLE = 4'b0000;
    localparam STATE_START = 4'b0001;
    localparam STATE_SEND_ADDRESS = 4'b0010;
    localparam STATE_ADDRESS_ACK = 4'b0011;
    localparam STATE_SEND_DATA = 4'b0100;
    localparam STATE_DATA_ACK = 4'b0101;
    localparam STATE_STOP = 4'b0110;
    localparam STATE_COMPLETE = 4'b0111;

    reg clk;
    reg reset;
    reg Start;
    reg [6:0] SlaveAddress;
    reg [7:0] DataIn;

    wire Busy;
    wire Done;
    wire AcknowledgeError;

    wire SCL;
    wire SDA;

    reg SlaveDriveLow;
    reg InjectAddressNACK;
    reg InjectDataNACK;
    reg MonitoringEnabled;

    reg [7:0] ReceivedAddress;
    reg [7:0] ReceivedData;

    wire [COUNTER_WIDTH-1:0] ClockCounter;
    wire [1:0] PhaseCounter;
    wire [2:0] BitCounter;
    wire [3:0] CurrentState;
    wire ClockEnable;

    wire [7:0] ShiftRegister;
    wire [7:0] DataRegister;

    wire SCLRelease;
    wire SDARelease;
    wire AddressAcknowledged;
    wire DataAcknowledged;

    reg [COUNTER_WIDTH-1:0] PreviousClockCounter;
    reg [1:0] PreviousPhaseCounter;
    reg [2:0] PreviousBitCounter;
    reg [3:0] PreviousState;

    reg PreviousClockEnable;
    reg PreviousDone;

    integer PassedChecks;
    integer FailedChecks;
    integer StartCount;
    integer StopCount;
    integer SCLRiseCount;
    integer AddressBitCount;
    integer DataBitCount;
    integer PhaseTransitionCount;
    integer ClockEnableCount;
    integer DoneCount;

    pullup(SCL);
    pullup(SDA);

    assign SDA = SlaveDriveLow ? 1'b0 : 1'bz;

    I2CController #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY), .I2C_FREQUENCY(I2C_FREQUENCY))
        DUT (.clk(clk), .reset(reset), .Start(Start), .SlaveAddress(SlaveAddress), .DataIn(DataIn),
             .Busy(Busy), .Done(Done), .AcknowledgeError(AcknowledgeError), .SCL(SCL), .SDA(SDA));

    assign ClockCounter = DUT.ClockCounter;
    assign PhaseCounter = DUT.PhaseCounter;
    assign BitCounter = DUT.BitCounter;
    assign CurrentState = DUT.CurrentState;
    assign ClockEnable = DUT.ClockEnable;

    assign ShiftRegister = DUT.ShiftRegister;
    assign DataRegister = DUT.DataRegister;

    assign SCLRelease = DUT.SCLRelease;
    assign SDARelease = DUT.SDARelease;
    assign AddressAcknowledged = DUT.AddressAcknowledged;
    assign DataAcknowledged = DUT.DataAcknowledged;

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
                $display("CurrentState = %b", CurrentState);
                $display("ClockCounter = %0d", ClockCounter);
                $display("PhaseCounter = %b", PhaseCounter);
                $display("BitCounter = %0d", BitCounter);
                $display("SCL = %b, SDA = %b", SCL, SDA);
            end
        end
    endtask

    // Reset the device under test.

    task ResetDUT;
        begin
            @(negedge clk);

            MonitoringEnabled = 1'b0;

            reset = 1'b1;
            Start = 1'b0;
            SlaveAddress = 7'b0000000;
            DataIn = 8'b00000000;

            InjectAddressNACK = 1'b0;
            InjectDataNACK = 1'b0;

            repeat (4) @(negedge clk);

            Check(CurrentState == STATE_IDLE, "Controller returns to idle after reset");

            Check(ClockCounter == 0, "ClockCounter cleared by reset");

            Check(PhaseCounter == 2'b00, "PhaseCounter cleared by reset");

            Check(BitCounter == 3'b000, "BitCounter cleared by reset");

            Check(!Busy && !Done && !AcknowledgeError, "Outputs cleared by reset");

            Check(SCL && SDA, "I2C bus released by reset");

            reset = 1'b0;

            @(negedge clk);

            MonitoringEnabled = 1'b1;
        end
    endtask

    // Prepare verification variables for the next test.

    task PrepareTest;
        begin
            @(negedge clk);

            StartCount = 0;
            StopCount = 0;
            SCLRiseCount = 0;

            AddressBitCount = 0;
            DataBitCount = 0;

            PhaseTransitionCount = 0;
            ClockEnableCount = 0;
            DoneCount = 0;

            ReceivedAddress = 8'b00000000;
            ReceivedData = 8'b00000000;
        end
    endtask

    // Initiate an I2C transaction.

    task StartTransaction;
        input [6:0] Address;
        input [7:0] InputData;

        begin
            @(negedge clk);

            SlaveAddress = Address;
            DataIn = InputData;
            Start = 1'b1;

            @(negedge clk);

            Start = 1'b0;

            Check(Busy, "Busy asserted after Start");

            Check(BitCounter == 3'b111, "BitCounter initialized to seven");

            Check(PhaseCounter == 2'b00, "PhaseCounter initialized to zero");

            Check(ShiftRegister == {Address, 1'b0}, "Address and write bit loaded correctly");

            Check(DataRegister == InputData, "DataRegister captures input data");

            Check(!AcknowledgeError, "Acknowledgment error cleared by new transaction");
        end
    endtask

    // Wait for transaction completion.

    task WaitForCompletion;
        begin
            wait (Done === 1'b1);

            @(negedge clk);

            Check(!Busy, "Busy cleared at completion");

            Check(CurrentState == STATE_IDLE, "Controller returns to idle");

            Check(ClockCounter == 0, "ClockCounter cleared at completion");

            Check(PhaseCounter == 2'b00, "PhaseCounter cleared at completion");

            Check(SCL && SDA, "I2C bus released at completion");

            @(negedge clk);

            Check(!Done, "Done is a single-cycle pulse");

            Check(DoneCount == 1, "Exactly one completion pulse generated");
        end
    endtask

    // Behavioral I2C slave model.
    // Generates address and data acknowledgments through the open-drain SDA bus.

    always @(*) begin
        SlaveDriveLow = 1'b0;

        if (!reset && Busy) begin
            if (CurrentState == STATE_ADDRESS_ACK) begin
                if (!InjectAddressNACK && PhaseCounter != 2'b00) begin
                    SlaveDriveLow = 1'b1;
                end
            end
            else
                if (CurrentState == STATE_DATA_ACK) begin
                    if (!InjectDataNACK && PhaseCounter != 2'b00) begin
                        SlaveDriveLow = 1'b1;
                    end
                end
        end
    end

    // START condition verification monitor.

    always @(negedge SDA) begin
        if (!reset && MonitoringEnabled && Busy && SCL === 1'b1) begin
            StartCount = StartCount + 1'b1;
        end
    end

    // STOP condition verification monitor.

    always @(posedge SDA) begin
        if (!reset && MonitoringEnabled && Busy && SCL === 1'b1) begin
            StopCount = StopCount + 1'b1;
        end
    end

    // Serial data reception monitor.
    // Address and data bits are sampled on rising edges of SCL.

    always @(posedge SCL) begin
        if (!reset && MonitoringEnabled && Busy) begin
            SCLRiseCount = SCLRiseCount + 1'b1;

            if (CurrentState == STATE_SEND_ADDRESS) begin
                ReceivedAddress = {ReceivedAddress[6:0], SDA};

                AddressBitCount = AddressBitCount + 1'b1;
            end
            else
                if (CurrentState == STATE_SEND_DATA) begin
                    ReceivedData = {ReceivedData[6:0], SDA};

                    DataBitCount = DataBitCount + 1'b1;
                end
        end
    end

    // Clock, phase, and bit counter verification monitor.
    // Registered values are sampled before and after each rising edge.

    always @(posedge clk) begin
        PreviousClockCounter = ClockCounter;
        PreviousPhaseCounter = PhaseCounter;
        PreviousBitCounter = BitCounter;
        PreviousState = CurrentState;

        PreviousClockEnable = ClockEnable;
        PreviousDone = Done;

        #1;

        if (!reset && MonitoringEnabled) begin

            // Clock divider verification.

            Check(ClockCounter < CLOCK_DIVIDER, "ClockCounter remains within valid range");

            Check(ClockEnable === (ClockCounter == CLOCK_DIVIDER - 1),
                  "ClockEnable corresponds to terminal count");

            if (PreviousState == STATE_IDLE || PreviousState == STATE_COMPLETE) begin
                Check(ClockCounter == 0, "ClockCounter cleared outside active transaction");
            end
            else
                if (PreviousClockEnable) begin
                    Check(ClockCounter == 0, "ClockCounter cleared at terminal count");

                    ClockEnableCount = ClockEnableCount + 1'b1;
                end
                else
                begin
                    Check(ClockCounter === PreviousClockCounter + 1'b1,
                          "ClockCounter increments by one");
                end

            // Phase sequencing verification.

            if (PreviousState != STATE_IDLE && PreviousState != STATE_COMPLETE) begin
                if (PreviousClockEnable) begin
                    Check(PhaseCounter === PreviousPhaseCounter + 1'b1,
                          "PhaseCounter advances modulo four");

                    PhaseTransitionCount = PhaseTransitionCount + 1'b1;
                end
                else
                begin
                    Check(PhaseCounter === PreviousPhaseCounter,
                          "PhaseCounter remains stable without ClockEnable");
                end
            end

            // Bit sequencing verification.

            if (PreviousState == STATE_SEND_ADDRESS || PreviousState == STATE_SEND_DATA) begin
                if (PreviousClockEnable && PreviousPhaseCounter == 2'b11) begin
                    if (PreviousBitCounter != 3'b000) begin
                        Check(BitCounter === PreviousBitCounter - 1'b1,
                              "BitCounter decrements after four phases");

                        Check(CurrentState == PreviousState,
                              "Transmission continues before final bit");
                    end
                    else
                    begin
                        Check(BitCounter == 3'b000, "BitCounter does not underflow");

                        if (PreviousState == STATE_SEND_ADDRESS) begin
                            Check(CurrentState == STATE_ADDRESS_ACK,
                                  "Final address bit enters acknowledgment state");
                        end
                        else
                        begin
                            Check(CurrentState == STATE_DATA_ACK,
                                  "Final data bit enters acknowledgment state");
                        end
                    end
                end
                else
                begin
                    Check(BitCounter === PreviousBitCounter,
                          "BitCounter remains stable between completed bits");
                end
            end

            // Address-to-data transition verification.

            if (PreviousState == STATE_ADDRESS_ACK && CurrentState == STATE_SEND_DATA) begin
                Check(BitCounter == 3'b111, "BitCounter reloaded for data transmission");

                Check(PhaseCounter == 2'b00, "Data transmission begins at phase zero");

                Check(ShiftRegister == DataRegister, "DataRegister transferred to ShiftRegister");
            end

            // Completion pulse verification.

            if (Done) begin
                DoneCount = DoneCount + 1'b1;

                Check(!PreviousDone, "Done remains asserted for one clock cycle");
            end
        end
    end

    // Complete transaction verification.

    task VerifyTransaction;
        input [6:0] ExpectedAddress;
        input [7:0] ExpectedData;
        input ExpectedAddressNACK;
        input ExpectedDataNACK;

        begin
            PrepareTest;

            InjectAddressNACK = ExpectedAddressNACK;
            InjectDataNACK = ExpectedDataNACK;

            StartTransaction(ExpectedAddress, ExpectedData);

            WaitForCompletion;

            Check(ReceivedAddress == {ExpectedAddress, 1'b0},
                  "Address transmitted correctly in MSB-first order");

            Check(AddressBitCount == 8, "Eight address bits transmitted");

            Check(StartCount == 1, "One START condition generated");

            Check(StopCount == 1, "One STOP condition generated");

            Check(ClockEnableCount == PhaseTransitionCount,
                  "Each ClockEnable advances one phase");

            if (ExpectedAddressNACK) begin
                Check(AcknowledgeError, "Address acknowledgment error detected");

                Check(!AddressAcknowledged, "Address acknowledgment remains cleared");

                Check(DataBitCount == 0, "Data transmission prevented after address NACK");

                Check(SCLRiseCount == 10, "Nine bit clocks and STOP rising edge generated");

                Check(PhaseTransitionCount == 44, "All address-only sequencing phases completed");
            end
            else
            begin
                Check(AddressAcknowledged, "Address acknowledgment captured");

                Check(ReceivedData == ExpectedData, "Data transmitted correctly in MSB-first order");

                Check(DataBitCount == 8, "Eight data bits transmitted");

                Check(SCLRiseCount == 19, "Eighteen bit clocks and STOP rising edge generated");

                Check(PhaseTransitionCount == 80, "All transaction sequencing phases completed");

                if (ExpectedDataNACK) begin
                    Check(AcknowledgeError, "Data acknowledgment error detected");

                    Check(!DataAcknowledged, "Data acknowledgment remains cleared");
                end
                else
                begin
                    Check(!AcknowledgeError, "Transaction completed without error");

                    Check(DataAcknowledged, "Data acknowledgment captured");
                end
            end

            $display("[TRANSACTION END] Address = %h, Data = %h", ReceivedAddress, ReceivedData);
            $display("[SEQUENCING] Clock enables = %0d, Phase transitions = %0d",
                     ClockEnableCount, PhaseTransitionCount);
        end
    endtask

    // Main verification sequence.

    initial begin
        reset = 1'b1;
        Start = 1'b0;
        SlaveAddress = 7'b0000000;
        DataIn = 8'b00000000;

        InjectAddressNACK = 1'b0;
        InjectDataNACK = 1'b0;
        MonitoringEnabled = 1'b0;

        ReceivedAddress = 8'b00000000;
        ReceivedData = 8'b00000000;

        PassedChecks = 0;
        FailedChecks = 0;
        StartCount = 0;
        StopCount = 0;
        SCLRiseCount = 0;
        AddressBitCount = 0;
        DataBitCount = 0;
        PhaseTransitionCount = 0;
        ClockEnableCount = 0;
        DoneCount = 0;


        // TEST 1: Reset and initialization.

        $display("\nTEST 1: Reset and initialization");

        ResetDUT;


        // TEST 2: Alternating data pattern.

        $display("\nTEST 2: Alternating data pattern");

        VerifyTransaction(7'b0100111, 8'b10100101, 1'b0, 1'b0); // h'A5


        // TEST 3: All-zero data.

        $display("\nTEST 3: All-zero data");

        VerifyTransaction(7'b0100111, 8'b00000000, 1'b0, 1'b0); // h'00


        // TEST 4: All-one data.

        $display("\nTEST 4: All-one data");

        VerifyTransaction(7'b0100111, 8'b11111111, 1'b0, 1'b0); // h'FF


        // TEST 5: Complementary alternating data pattern.

        $display("\nTEST 5: Complementary alternating data pattern");

        VerifyTransaction(7'b0100111, 8'b01011010, 1'b0, 1'b0); // h'5A


        // TEST 6: Different slave address.

        $display("\nTEST 6: Different slave address");

        VerifyTransaction(7'b0111111, 8'b10000001, 1'b0, 1'b0); // h'81


        // TEST 7: Address acknowledgment error.

        $display("\nTEST 7: Address acknowledgment error");

        VerifyTransaction(7'b0100111, 8'b10100101, 1'b1, 1'b0);


        // TEST 8: Recovery following address acknowledgment error.

        $display("\nTEST 8: Recovery following address acknowledgment error");

        VerifyTransaction(7'b0100111, 8'b00111100, 1'b0, 1'b0); // h'3C


        // TEST 9: Data acknowledgment error.

        $display("\nTEST 9: Data acknowledgment error");

        VerifyTransaction(7'b0100111, 8'b11000011, 1'b0, 1'b1); // h'C3


        // TEST 10: Recovery following data acknowledgment error.

        $display("\nTEST 10: Recovery following data acknowledgment error");

        VerifyTransaction(7'b0100111, 8'b01100110, 1'b0, 1'b0); // h'66


        // TEST 11: Reset during address transmission.

        $display("\nTEST 11: Reset during address transmission");

        PrepareTest;

        StartTransaction(7'b0100111, 8'b10100101);

        wait (CurrentState == STATE_SEND_ADDRESS &&
              BitCounter == 3'b100 &&
              PhaseCounter == 2'b10);

        ResetDUT;

        Check(CurrentState == STATE_IDLE, "Address transmission cancelled by reset");

        Check(BitCounter == 3'b000, "BitCounter cleared during address transmission");

        Check(PhaseCounter == 2'b00, "PhaseCounter cleared during address transmission");

        Check(DataBitCount == 0, "No data transmitted before address transmission completes");


        // TEST 12: Recovery following interrupted address transmission.

        $display("\nTEST 12: Recovery following interrupted address transmission");

        VerifyTransaction(7'b0100111, 8'b10011001, 1'b0, 1'b0); // h'99


        // TEST 13: Reset during data transmission.

        $display("\nTEST 13: Reset during data transmission");

        PrepareTest;

        StartTransaction(7'b0100111, 8'b10100101);

        wait (CurrentState == STATE_SEND_DATA &&
              BitCounter == 3'b011 &&
              PhaseCounter == 2'b10);

        ResetDUT;

        Check(CurrentState == STATE_IDLE, "Data transmission cancelled by reset");

        Check(BitCounter == 3'b000, "BitCounter cleared during data transmission");

        Check(PhaseCounter == 2'b00, "PhaseCounter cleared during data transmission");

        Check(!Busy && !Done, "Interrupted transaction terminated by reset");


        // TEST 14: Recovery following interrupted data transmission.

        $display("\nTEST 14: Recovery following interrupted data transmission");

        VerifyTransaction(7'b0100111, 8'b11001100, 1'b0, 1'b0); // h'CC


        // Final verification summary.

        MonitoringEnabled = 1'b0;

        $display("\n========================================");
        $display("I2C CONTROLLER VERIFICATION");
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

    // Simulation watchdog: 100 ms, assuming a 1 ns simulation time unit.

    initial begin
        #100000000;

        $display("[FAIL] Simulation timeout");

        $fatal(1);
    end

endmodule