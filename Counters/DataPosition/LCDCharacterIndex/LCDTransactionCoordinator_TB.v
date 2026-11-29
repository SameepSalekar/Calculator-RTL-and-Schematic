`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 08:07:38 PM
// Design Name: 
// Module Name: LCDTransactionCoordinator_TB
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


module LCDTransactionCoordinator_TB;

    parameter RESULT_WIDTH = 32;
    parameter CLOCK_FREQUENCY = 100000000;
    parameter CLOCK_PERIOD = 10;

    localparam ROW_LENGTH = 20;
    localparam START_DELAY = 3;
    localparam EXECUTION_DELAY = 5;

    localparam STATE_INIT_START = 4'b0000;
    localparam STATE_INIT_WAIT_BUSY = 4'b0001;
    localparam STATE_INIT_WAIT_DONE = 4'b0010;
    localparam STATE_IDLE = 4'b0011;
    localparam STATE_ADDRESS_START = 4'b0100;
    localparam STATE_ADDRESS_WAIT_BUSY = 4'b0101;
    localparam STATE_ADDRESS_WAIT_DONE = 4'b0110;
    localparam STATE_CHARACTER_START = 4'b0111;
    localparam STATE_CHARACTER_WAIT_BUSY = 4'b1000;
    localparam STATE_CHARACTER_WAIT_DONE = 4'b1001;
    localparam STATE_COMPLETE = 4'b1010;
    localparam STATE_ERROR = 4'b1011;

    localparam MODEL_IDLE = 2'b00;
    localparam MODEL_WAIT_BUSY = 2'b01;
    localparam MODEL_EXECUTE = 2'b10;

    reg clk;
    reg reset;
    reg [RESULT_WIDTH-1:0] ResultIn;
    reg [159:0] ExpressionRow;
    reg ResultValid;
    reg ArithmeticDone;
    reg ArithmeticError;
    reg TextBusy;
    reg TextDone;
    reg TextError;
    reg ExpressionUpdate;

    wire TextStart;
    wire TextInitialize;
    wire TextRS;
    wire [7:0] TextData;
    wire Busy;
    wire Initialized;
    wire Done;
    wire Error;

    wire [3:0] CurrentState;
    wire [4:0] CharacterIndex;

    wire [31:0] ActiveResult;
    wire [31:0] PendingResult;

    wire ActiveResultError;
    wire PendingResultError;
    wire PendingValid;
    wire ActiveIsExpression;
    wire PendingIsExpression;

    wire [159:0] ActiveExpressionRow;
    wire [159:0] PendingExpressionRow;

    wire PreviousArithmeticDone;
    wire NewResultEvent;
    wire NewDisplayEvent;

    reg [3:0] PreviousState;
    reg [4:0] PreviousCharacterIndex;

    reg PreviousTextStart;
    reg PreviousTextBusy;
    reg PreviousTextDone;
    reg PreviousTextError;
    reg PreviousDone;

    reg [1:0] ModelState;

    reg InjectInitializationError;
    reg InjectAddressError;
    reg InjectCharacterError;

    reg [4:0] ErrorCharacterIndex;

    reg CapturedInitialize;
    reg CapturedRS;
    reg [7:0] CapturedData;
    reg [4:0] CapturedCharacterIndex;

    reg MonitoringEnabled;

    reg [159:0] ExpectedCharacters;
    reg [159:0] ReceivedCharacters;

    integer ModelCounter;
    integer PassedChecks;
    integer FailedChecks;
    integer InitializationCount;
    integer AddressCommandCount;
    integer CharacterStartCount;
    integer CharacterCompletionCount;
    integer IndexIncrementCount;
    integer TerminalCountEvents;
    integer WaitBusyCycleCount;
    integer WaitDoneCycleCount;
    integer DoneCount;

    LCDTransactionCoordinator #(.RESULT_WIDTH(RESULT_WIDTH))
        DUT (.clk(clk), .reset(reset), .ResultIn(ResultIn), .ExpressionRow(ExpressionRow),
             .ResultValid(ResultValid), .ArithmeticDone(ArithmeticDone), .ArithmeticError(ArithmeticError),
             .TextBusy(TextBusy), .TextDone(TextDone), .TextError(TextError),
             .ExpressionUpdate(ExpressionUpdate), .TextStart(TextStart), .TextInitialize(TextInitialize),
             .TextRS(TextRS), .TextData(TextData), .Busy(Busy), .Initialized(Initialized),
             .Done(Done), .Error(Error));

    assign CurrentState = DUT.CurrentState;
    assign CharacterIndex = DUT.CharacterIndex;

    assign ActiveResult = DUT.ActiveResult;
    assign PendingResult = DUT.PendingResult;

    assign ActiveResultError = DUT.ActiveResultError;
    assign PendingResultError = DUT.PendingResultError;
    assign PendingValid = DUT.PendingValid;

    assign ActiveIsExpression = DUT.ActiveIsExpression;
    assign PendingIsExpression = DUT.PendingIsExpression;

    assign ActiveExpressionRow = DUT.ActiveExpressionRow;
    assign PendingExpressionRow = DUT.PendingExpressionRow;

    assign PreviousArithmeticDone = DUT.PreviousArithmeticDone;
    assign NewResultEvent = DUT.NewResultEvent;
    assign NewDisplayEvent = DUT.NewDisplayEvent;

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
                $display("CharacterIndex = %0d", CharacterIndex);
                $display("TextStart = %b", TextStart);
                $display("TextBusy = %b", TextBusy);
                $display("TextDone = %b", TextDone);
                $display("TextError = %b", TextError);
                $display("TextData = %h", TextData);
            end
        end
    endtask

    // Reset the device under test.

    task ResetDUT;
        begin
            @(negedge clk);

            MonitoringEnabled = 1'b0;

            reset = 1'b1;
            ResultIn = {RESULT_WIDTH{1'b0}};
            ExpressionRow = {20{8'b00100000}};

            ResultValid = 1'b0;
            ArithmeticDone = 1'b0;
            ArithmeticError = 1'b0;
            ExpressionUpdate = 1'b0;

            InjectInitializationError = 1'b0;
            InjectAddressError = 1'b0;
            InjectCharacterError = 1'b0;

            ErrorCharacterIndex = 5'b00000;

            repeat (4) @(negedge clk);

            Check(CurrentState == STATE_INIT_START, "Controller returns to initialization state after reset");

            Check(CharacterIndex == 5'b00000, "CharacterIndex cleared by reset");

            Check(!Initialized, "Initialized cleared by reset");

            Check(!PendingValid, "PendingValid cleared by reset");

            Check(!TextStart && !Done && !Error, "Pulse and error outputs cleared by reset");

            Check(Busy, "Controller remains busy during initialization");

            reset = 1'b0;

            MonitoringEnabled = 1'b1;
        end
    endtask

    // Prepare verification variables for the next test.

    task PrepareTest;
        begin
            @(negedge clk);

            AddressCommandCount = 0;
            CharacterStartCount = 0;
            CharacterCompletionCount = 0;
            IndexIncrementCount = 0;
            TerminalCountEvents = 0;
            WaitBusyCycleCount = 0;
            WaitDoneCycleCount = 0;
            DoneCount = 0;

            ExpectedCharacters = {160{1'b0}};
            ReceivedCharacters = {160{1'b0}};
        end
    endtask

    // Wait for LCD initialization.

    task WaitForInitialization;
        begin
            while (Initialized !== 1'b1 || Busy !== 1'b0 || CurrentState !== STATE_IDLE) begin
                @(negedge clk);
            end

            Check(Initialized, "LCD initialization completed");

            Check(!Busy, "Busy cleared following initialization");

            Check(!Error, "Initialization completed without error");

            Check(CharacterIndex == 5'b00000, "CharacterIndex remains zero during initialization");
        end
    endtask

    // Submit an arithmetic result.

    task SubmitResult;
        input [RESULT_WIDTH-1:0] Value;
        input ValidResult;
        input ResultError;

        begin
            @(negedge clk);

            ResultIn = Value;
            ResultValid = ValidResult;
            ArithmeticError = ResultError;
            ArithmeticDone = 1'b1;

            @(negedge clk);

            ArithmeticDone = 1'b0;

            Check(PendingValid, "Completed arithmetic result captured");

            Check(PendingResult == Value, "PendingResult captures arithmetic result");

            Check(PendingResultError == (ResultError || !ValidResult), "Pending result error status captured");

            Check(!PendingIsExpression, "Pending display event identified as arithmetic result");
        end
    endtask

    // Submit an expression row.
    // The first displayed character occupies the least-significant byte.

    task SubmitExpression;
        input [159:0] Characters;

        integer Position;

        begin
            @(negedge clk);

            for (Position = 0; Position < ROW_LENGTH; Position = Position + 1'b1) begin
                ExpressionRow[Position*8 +: 8] = Characters[(ROW_LENGTH-1-Position)*8 +: 8];
            end

            ExpressionUpdate = 1'b1;

            @(negedge clk);

            ExpressionUpdate = 1'b0;

            Check(PendingValid, "Expression update captured");

            Check(PendingIsExpression, "Pending display event identified as expression");

            Check(PendingExpressionRow == ExpressionRow, "PendingExpressionRow captures expression data");
        end
    endtask

    // Wait for LCD row completion.

    task WaitForCompletion;
        begin
            while (Done !== 1'b1) begin
                @(negedge clk);
            end

            Check(!Busy, "Busy cleared at row completion");

            Check(Initialized, "LCD remains initialized");

            Check(!Error, "LCD row completed without communication error");

            Check(CharacterIndex == 5'b10011, "CharacterIndex reaches terminal count");

            Check(CurrentState == STATE_IDLE, "Controller returns to idle after row completion");

            @(negedge clk);

            Check(!Done, "Done is a single-cycle pulse");

            Check(DoneCount == 1, "Exactly one row completion pulse generated");
        end
    endtask

    // Behavioral LCD interface model.
    // Models delayed acceptance, execution, completion, and communication errors.

    always @(posedge clk) begin
        if (reset) begin
            ModelState <= MODEL_IDLE;
            ModelCounter <= 0;

            TextBusy <= 1'b0;
            TextDone <= 1'b0;
            TextError <= 1'b0;

            CapturedInitialize <= 1'b0;
            CapturedRS <= 1'b0;
            CapturedData <= 8'b00000000;
            CapturedCharacterIndex <= 5'b00000;
        end
        else
        begin
            TextDone <= 1'b0;
            TextError <= 1'b0;

            case (ModelState)
                MODEL_IDLE: begin
                    TextBusy <= 1'b0;
                    ModelCounter <= 0;

                    if (TextStart) begin
                        CapturedInitialize <= TextInitialize;
                        CapturedRS <= TextRS;
                        CapturedData <= TextData;
                        CapturedCharacterIndex <= CharacterIndex;

                        ModelState <= MODEL_WAIT_BUSY;
                    end
                end

                MODEL_WAIT_BUSY: begin
                    if (ModelCounter == START_DELAY - 1) begin
                        ModelCounter <= 0;
                        TextBusy <= 1'b1;

                        ModelState <= MODEL_EXECUTE;
                    end
                    else
                    begin
                        ModelCounter <= ModelCounter + 1'b1;
                    end
                end

                MODEL_EXECUTE: begin
                    if (ModelCounter == EXECUTION_DELAY - 1) begin
                        ModelCounter <= 0;

                        TextBusy <= 1'b0;
                        TextDone <= 1'b1;

                        if (CapturedInitialize && InjectInitializationError) begin
                            TextError <= 1'b1;
                        end
                        else
                            if (!CapturedInitialize && !CapturedRS && InjectAddressError) begin
                                TextError <= 1'b1;
                            end
                            else
                                if (CapturedRS && InjectCharacterError && CapturedCharacterIndex == ErrorCharacterIndex) begin
                                    TextError <= 1'b1;
                                end

                        ModelState <= MODEL_IDLE;
                    end
                    else
                    begin
                        ModelCounter <= ModelCounter + 1'b1;
                    end
                end

                default: begin
                    ModelState <= MODEL_IDLE;
                    ModelCounter <= 0;

                    TextBusy <= 1'b0;
                    TextDone <= 1'b0;
                    TextError <= 1'b0;
                end
            endcase
        end
    end

    // LCD transaction request verification monitor.

    always @(posedge clk) begin
        if (!reset && MonitoringEnabled && TextStart) begin

            Check(ModelState == MODEL_IDLE, "LCD request issued only when interface is available");

            Check(!TextBusy, "TextStart asserted while TextBusy is low");

            if (TextInitialize) begin
                InitializationCount = InitializationCount + 1'b1;

                Check(!TextRS, "Initialization request uses command register");

                Check(CharacterIndex == 5'b00000, "CharacterIndex remains zero during initialization request");
            end
            else
                if (!TextRS) begin
                    AddressCommandCount = AddressCommandCount + 1'b1;

                    Check(TextData == 8'b10000000, "LCD first-row address command transmitted");

                    Check(CharacterIndex == 5'b00000, "CharacterIndex remains zero during address command");
                end
                else
                begin
                    Check(CharacterIndex == CharacterStartCount, "CharacterIndex identifies the transmitted character position");

                    Check(CharacterIndex <= 5'b10011, "Character request remains within LCD row boundaries");

                    CharacterStartCount = CharacterStartCount + 1'b1;
                end
        end
    end

    // Character index verification monitor.
    // Registered values are sampled before and after each rising edge.

    always @(posedge clk) begin
        PreviousState = CurrentState;
        PreviousCharacterIndex = CharacterIndex;

        PreviousTextStart = TextStart;
        PreviousTextBusy = TextBusy;
        PreviousTextDone = TextDone;
        PreviousTextError = TextError;
        PreviousDone = Done;

        #1;

        if (reset) begin
            Check(CharacterIndex == 5'b00000, "Synchronous reset clears CharacterIndex");
        end
        else
            if (MonitoringEnabled) begin

                // Counter range verification.

                Check(CharacterIndex <= 5'b10011, "CharacterIndex remains within the twenty-character row");

                // Counter initialization verification.

                if (PreviousState == STATE_IDLE && CurrentState == STATE_ADDRESS_START) begin

                    Check(CharacterIndex == 5'b00000, "CharacterIndex initialized before new LCD row");
                end
                else
                    if (PreviousState == STATE_CHARACTER_WAIT_DONE && PreviousTextDone && !PreviousTextError) begin

                        // Successful character completion.

                        CharacterCompletionCount = CharacterCompletionCount + 1'b1;

                        ReceivedCharacters = {ReceivedCharacters[151:0], CapturedData};

                        Check(CapturedCharacterIndex == PreviousCharacterIndex, "Completed character corresponds to current index");

                        if (PreviousCharacterIndex == 5'b10011) begin

                            // Terminal count verification.

                            TerminalCountEvents = TerminalCountEvents + 1'b1;

                            Check(CharacterIndex == 5'b10011, "CharacterIndex remains at terminal count");

                            Check(CurrentState == STATE_COMPLETE, "Final character initiates row completion");

                            Check(CharacterCompletionCount == ROW_LENGTH, "Exactly twenty characters completed");

                            Check(!TextStart, "No additional character requested after terminal count");
                        end
                        else
                        begin

                            // Sequential counter incrementation.

                            Check(CharacterIndex === PreviousCharacterIndex + 1'b1, "CharacterIndex increments after successful character completion");

                            Check(CurrentState == STATE_CHARACTER_START, "Controller advances to the next character");

                            if (CharacterIndex === PreviousCharacterIndex + 1'b1) begin
                                IndexIncrementCount = IndexIncrementCount + 1'b1;
                            end
                        end
                    end
                    else
                    begin

                        // Counter stability verification.

                        Check(CharacterIndex === PreviousCharacterIndex, "CharacterIndex remains stable without successful character completion");
                    end

                // Delayed LCD acceptance verification.

                if (PreviousState == STATE_CHARACTER_WAIT_BUSY && !PreviousTextBusy) begin

                    WaitBusyCycleCount = WaitBusyCycleCount + 1'b1;

                    Check(CharacterIndex === PreviousCharacterIndex, "CharacterIndex remains stable while waiting for TextBusy");

                    Check(CurrentState == STATE_CHARACTER_WAIT_BUSY, "Controller waits for character transmission to begin");

                    Check(!TextStart, "Character request is not repeated while waiting for TextBusy");
                end

                // LCD execution delay verification.

                if (PreviousState == STATE_CHARACTER_WAIT_DONE && !PreviousTextDone) begin

                    WaitDoneCycleCount = WaitDoneCycleCount + 1'b1;

                    Check(CharacterIndex === PreviousCharacterIndex, "CharacterIndex remains stable while waiting for TextDone");

                    Check(CurrentState == STATE_CHARACTER_WAIT_DONE, "Controller waits for character transmission to complete");
                end

                // Character transmission error verification.

                if (PreviousState == STATE_CHARACTER_WAIT_DONE && PreviousTextDone && PreviousTextError) begin

                    Check(CharacterIndex === PreviousCharacterIndex, "CharacterIndex does not advance after failed character transmission");

                    Check(CurrentState == STATE_ERROR, "Character transmission error enters error state");

                    Check(Error, "Character transmission error reported");
                end

                // Address command error verification.

                if (PreviousState == STATE_ADDRESS_WAIT_DONE && PreviousTextDone && PreviousTextError) begin

                    Check(CharacterIndex == 5'b00000, "CharacterIndex remains zero following address command error");

                    Check(CurrentState == STATE_ERROR, "Address command error enters error state");

                    Check(Error, "Address command error reported");
                end

                // Request pulse verification.

                if (PreviousTextStart) begin
                    Check(!TextStart, "TextStart is a single-cycle pulse");
                end

                // Completion pulse verification.

                if (Done) begin
                    DoneCount = DoneCount + 1'b1;

                    Check(!PreviousDone, "Done remains asserted for one clock cycle");

                    Check(CharacterIndex == 5'b10011, "Done asserted only after terminal character");
                end
            end
    end

    // Complete LCD row verification.

    task VerifyRow;
        input [159:0] ExpectedText;

        begin
            ExpectedCharacters = ExpectedText;

            WaitForCompletion;

            Check(AddressCommandCount == 1, "Exactly one LCD address command generated");

            Check(CharacterStartCount == ROW_LENGTH, "Exactly twenty character requests generated");

            Check(CharacterCompletionCount == ROW_LENGTH, "Exactly twenty successful character completions recorded");

            Check(IndexIncrementCount == ROW_LENGTH - 1, "Exactly nineteen CharacterIndex increments recorded");

            Check(TerminalCountEvents == 1, "Exactly one terminal count event recorded");

            Check(ReceivedCharacters == ExpectedCharacters, "Received LCD row matches expected character sequence");

            Check(WaitBusyCycleCount > 0, "Delayed character acceptance exercised");

            Check(WaitDoneCycleCount > 0, "Character execution delay exercised");

            $display("[ROW END] Expected = %0s, Received = %0s", ExpectedCharacters, ReceivedCharacters);

            $display("[SEQUENCING] Character requests = %0d, Completed characters = %0d, Index increments = %0d", CharacterStartCount, CharacterCompletionCount, IndexIncrementCount);

            $display("[TIMING] WaitBusy cycles = %0d, WaitDone cycles = %0d", WaitBusyCycleCount, WaitDoneCycleCount);
        end
    endtask

    // Arithmetic result row verification.

    task VerifyResult;
        input [RESULT_WIDTH-1:0] Value;
        input ValidResult;
        input ResultError;
        input [159:0] ExpectedText;

        begin
            PrepareTest;

            SubmitResult(Value, ValidResult, ResultError);

            VerifyRow(ExpectedText);
        end
    endtask

    // Expression row verification.

    task VerifyExpression;
        input [159:0] ExpectedText;

        begin
            PrepareTest;

            SubmitExpression(ExpectedText);

            VerifyRow(ExpectedText);
        end
    endtask

    // Main verification sequence.

    initial begin
        reset = 1'b1;

        ResultIn = {RESULT_WIDTH{1'b0}};
        ExpressionRow = {20{8'b00100000}};

        ResultValid = 1'b0;
        ArithmeticDone = 1'b0;
        ArithmeticError = 1'b0;
        ExpressionUpdate = 1'b0;

        InjectInitializationError = 1'b0;
        InjectAddressError = 1'b0;
        InjectCharacterError = 1'b0;

        ErrorCharacterIndex = 5'b00000;

        MonitoringEnabled = 1'b0;

        ExpectedCharacters = {160{1'b0}};
        ReceivedCharacters = {160{1'b0}};

        PassedChecks = 0;
        FailedChecks = 0;
        InitializationCount = 0;
        AddressCommandCount = 0;
        CharacterStartCount = 0;
        CharacterCompletionCount = 0;
        IndexIncrementCount = 0;
        TerminalCountEvents = 0;
        WaitBusyCycleCount = 0;
        WaitDoneCycleCount = 0;
        DoneCount = 0;


        // TEST 1: Reset and LCD initialization.

        $display("\nTEST 1: Reset and LCD initialization");

        ResetDUT;

        WaitForInitialization;

        Check(InitializationCount == 1, "Exactly one initialization request generated");


        // TEST 2: Zero arithmetic result.

        $display("\nTEST 2: Zero arithmetic result");

        VerifyResult(32'b00000000000000000000000000000000, 1'b1, 1'b0, "RESULT: 00000000    ");


        // TEST 3: Hexadecimal arithmetic result.

        $display("\nTEST 3: Hexadecimal arithmetic result");

        VerifyResult(32'b00010010001101001010101111001101, 1'b1, 1'b0, "RESULT: 1234ABCD    ");


        // TEST 4: Maximum unsigned hexadecimal result.

        $display("\nTEST 4: Maximum unsigned hexadecimal result");

        VerifyResult(32'b11111111111111111111111111111111, 1'b1, 1'b0, "RESULT: FFFFFFFF    ");


        // TEST 5: Arithmetic error display.

        $display("\nTEST 5: Arithmetic error display");

        VerifyResult(32'b00000000000000000000000000000000, 1'b1, 1'b1, "RESULT: ERROR       ");


        // TEST 6: Invalid arithmetic result display.

        $display("\nTEST 6: Invalid arithmetic result display");

        VerifyResult(32'b00000000000000000000000000000000, 1'b0, 1'b0, "RESULT: ERROR       ");


        // TEST 7: Mathematical expression display.

        $display("\nTEST 7: Mathematical expression display");

        VerifyExpression("12+34*56            ");


        // TEST 8: Complete twenty-character expression row.

        $display("\nTEST 8: Complete twenty-character expression row");

        VerifyExpression("1234567890ABCDEFGHIJ");


        // TEST 9: Blank expression row.

        $display("\nTEST 9: Blank expression row");

        VerifyExpression("                    ");


        // TEST 10: Consecutive LCD row updates.

        $display("\nTEST 10: Consecutive LCD row updates");

        VerifyResult(32'b00000000000000000000000000001010, 1'b1, 1'b0, "RESULT: 0000000A    ");

        VerifyExpression("25*4=100            ");

        VerifyResult(32'b00000000000000000000000001100100, 1'b1, 1'b0, "RESULT: 00000064    ");


        // TEST 11: Reset during active character transmission.

        $display("\nTEST 11: Reset during active character transmission");

        PrepareTest;

        SubmitResult(32'b00010010001101001010101111001101, 1'b1, 1'b0);

        wait (CurrentState == STATE_CHARACTER_WAIT_DONE && CharacterIndex == 5'b00111);

        Check(CharacterIndex == 5'b00111, "Seven characters completed before interrupted character");

        Check(CharacterCompletionCount == 7, "Seven successful character completions recorded before reset");

        ResetDUT;

        Check(CharacterIndex == 5'b00000, "CharacterIndex cleared during interrupted transmission");

        Check(!PendingValid, "Pending display request cleared during reset");

        WaitForInitialization;


        // TEST 12: Recovery following interrupted character transmission.

        $display("\nTEST 12: Recovery following interrupted character transmission");

        VerifyResult(32'b00000000000000000000000000101010, 1'b1, 1'b0, "RESULT: 0000002A    ");


        // TEST 13: LCD address command error.

        $display("\nTEST 13: LCD address command error");

        PrepareTest;

        InjectAddressError = 1'b1;

        SubmitResult(32'b00000000000000000000000000000001, 1'b1, 1'b0);

        wait (CurrentState == STATE_ERROR);

        @(negedge clk);

        Check(Error, "LCD address command error detected");

        Check(CharacterIndex == 5'b00000, "CharacterIndex remains zero after address command failure");

        Check(CharacterStartCount == 0, "No characters transmitted following address command failure");

        Check(CharacterCompletionCount == 0, "No successful character completions recorded");

        Check(DoneCount == 0, "Failed address command does not generate row completion");

        InjectAddressError = 1'b0;


        // TEST 14: Recovery following LCD address command error.

        $display("\nTEST 14: Recovery following LCD address command error");

        VerifyResult(32'b00000000000000000000000000000010, 1'b1, 1'b0, "RESULT: 00000002    ");


        // TEST 15: LCD character transmission error.

        $display("\nTEST 15: LCD character transmission error");

        PrepareTest;

        InjectCharacterError = 1'b1;
        ErrorCharacterIndex = 5'b00101;

        SubmitResult(32'b00010010001101001010101111001101, 1'b1, 1'b0);

        wait (CurrentState == STATE_ERROR);

        @(negedge clk);

        Check(Error, "LCD character transmission error detected");

        Check(CharacterIndex == 5'b00101, "CharacterIndex remains at failed character position");

        Check(CharacterStartCount == 6, "Six character requests generated before error");

        Check(CharacterCompletionCount == 5, "Five successful characters completed before error");

        Check(IndexIncrementCount == 5, "CharacterIndex increments only after successful characters");

        Check(TerminalCountEvents == 0, "Terminal count not reached following character error");

        Check(DoneCount == 0, "Failed character transmission does not generate row completion");

        InjectCharacterError = 1'b0;


        // TEST 16: Recovery following LCD character transmission error.

        $display("\nTEST 16: Recovery following LCD character transmission error");

        ResetDUT;

        WaitForInitialization;

        VerifyResult(32'b10101011110011011110111100010010, 1'b1, 1'b0, "RESULT: ABCDEF12    ");


        // TEST 17: Error during final character transmission.

        $display("\nTEST 17: Error during final character transmission");

        PrepareTest;

        InjectCharacterError = 1'b1;
        ErrorCharacterIndex = 5'b10011;

        SubmitResult(32'b00010010001101001010101111001101, 1'b1, 1'b0);

        wait (CurrentState == STATE_ERROR);

        @(negedge clk);

        Check(Error, "Final character transmission error detected");

        Check(CharacterIndex == 5'b10011, "CharacterIndex remains at terminal position following error");

        Check(CharacterStartCount == ROW_LENGTH, "Twenty character requests generated");

        Check(CharacterCompletionCount == ROW_LENGTH - 1, "Only nineteen successful character completions recorded");

        Check(IndexIncrementCount == ROW_LENGTH - 1, "Nineteen successful index increments recorded");

        Check(TerminalCountEvents == 0, "Failed final character does not generate terminal count event");

        Check(DoneCount == 0, "Failed final character does not generate row completion");

        InjectCharacterError = 1'b0;


        // TEST 18: Recovery following final character transmission error.

        $display("\nTEST 18: Recovery following final character transmission error");

        ResetDUT;

        WaitForInitialization;

        VerifyExpression("RECOVERY SUCCESSFUL ");


        // Final verification summary.

        MonitoringEnabled = 1'b0;

        $display("\n========================================");
        $display("LCD TRANSACTION COORDINATOR VERIFICATION");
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

    // Simulation watchdog: 1 ms, assuming a 1 ns simulation time unit.

    initial begin
        #1000000;

        $display("[FAIL] Simulation timeout");

        $fatal(1);
    end

endmodule
