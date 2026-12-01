`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/29/2026 06:05:37 PM
// Design Name: 
// Module Name: topModule_TB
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

module topModule_TB;

    parameter CLOCK_FREQUENCY = 1000000;
    parameter CLOCK_PERIOD = 1000;
    parameter WIDTH = 8;
    parameter FRACTIONAL_BITS = 4;
    parameter RESULT_WIDTH = 32;

    localparam KEY_HOLD_CYCLES = CLOCK_FREQUENCY * 30 / 1000;
    localparam KEY_RELEASE_CYCLES = CLOCK_FREQUENCY * 30 / 1000;
    localparam TIMEOUT_CYCLES = CLOCK_FREQUENCY / 2;

    // Keypad Definitions

    localparam [3:0] KEY_1 = 4'b0000;
    localparam [3:0] KEY_2 = 4'b0001;
    localparam [3:0] KEY_3 = 4'b0010;
    localparam [3:0] KEY_A = 4'b0011;
    localparam [3:0] KEY_4 = 4'b0100;
    localparam [3:0] KEY_5 = 4'b0101;
    localparam [3:0] KEY_6 = 4'b0110;
    localparam [3:0] KEY_B = 4'b0111;
    localparam [3:0] KEY_7 = 4'b1000;
    localparam [3:0] KEY_8 = 4'b1001;
    localparam [3:0] KEY_9 = 4'b1010;
    localparam [3:0] KEY_C = 4'b1011;
    localparam [3:0] KEY_STAR = 4'b1100;
    localparam [3:0] KEY_0 = 4'b1101;
    localparam [3:0] KEY_HASH = 4'b1110;
    localparam [3:0] KEY_D = 4'b1111;

    // Numerical Mode Definitions

    localparam [1:0] MODE_INTEGER = 2'b00;
    localparam [1:0] MODE_FIXED_POINT = 2'b01;
    localparam [1:0] MODE_FP16 = 2'b10;

    // DUT Inputs

    reg clk;
    reg reset;
    reg SignedModeSwitch;
    reg [3:0] KeypadColumns;

    // DUT Outputs

    wire [3:0] KeypadRows;
    wire [6:0] Segments;
    wire DecimalPoint;
    wire [3:0] Anodes;
    wire LCD_SCL;
    wire LCD_SDA;
    wire [15:0] LEDs;

    wire [RESULT_WIDTH - 1:0] ArithmeticResult;
    wire ArithmeticResultValid;
    wire ArithmeticBusy;
    wire ArithmeticDone;
    wire ArithmeticError;
    wire EncodingError;

    wire [1:0] ActiveNumericalMode;
    wire [3:0] ActiveOperation;
    wire ActiveSignedMode;
    wire [15:0] OperandAValue;
    wire [15:0] OperandBValue;

    wire LCDInitialized;
    wire LCDBusy;
    wire LCDDone;
    wire LCDError;

    // Behavioral Keypad Model

    reg KeyHeld;
    reg [3:0] HeldKey;

    // Behavioral LCD Acknowledgment Model

    wire SlaveAcknowledge;

    // Verification Variables

    integer PassedChecks;
    integer FailedChecks;
    integer KeyPressCount;
    integer ArithmeticDoneCount;
    integer LCDDoneCount;
    integer CoreStartCount;
    integer TimeoutCounter;
    integer TestNumber;

    reg [RESULT_WIDTH - 1:0] CapturedResult;
    reg CapturedResultValid;
    reg CapturedArithmeticError;
    reg CapturedEncodingError;

    reg [159:0] ExpectedTokens;
    reg [5:0] ExpectedTokenCount;

    // Device Under Test

    topModule #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY), .WIDTH(WIDTH),
                .FRACTIONAL_BITS(FRACTIONAL_BITS), .RESULT_WIDTH(RESULT_WIDTH))
    DUT (.clk(clk), .reset(reset), .SignedModeSwitch(SignedModeSwitch),
         .KeypadColumns(KeypadColumns), .KeypadRows(KeypadRows),
         .Segments(Segments), .DecimalPoint(DecimalPoint), .Anodes(Anodes),
         .LCD_SCL(LCD_SCL), .LCD_SDA(LCD_SDA), .LEDs(LEDs),
         .ArithmeticResult(ArithmeticResult), .ArithmeticResultValid(ArithmeticResultValid),
         .ArithmeticBusy(ArithmeticBusy), .ArithmeticDone(ArithmeticDone),
         .ArithmeticError(ArithmeticError), .EncodingError(EncodingError),
         .ActiveNumericalMode(ActiveNumericalMode), .ActiveOperation(ActiveOperation),
         .ActiveSignedMode(ActiveSignedMode), .OperandAValue(OperandAValue),
         .OperandBValue(OperandBValue), .LCDInitialized(LCDInitialized),
         .LCDBusy(LCDBusy), .LCDDone(LCDDone), .LCDError(LCDError));

    // Clock Generation

    initial begin
        clk = 1'b0;
        forever #(CLOCK_PERIOD / 2) clk = ~clk;
    end

    // Matrix Keypad Model

    always @(*) begin
        KeypadColumns = 4'b1111;

        if (KeyHeld) begin
            if (!KeypadRows[HeldKey[3:2]])
                KeypadColumns[HeldKey[1:0]] = 1'b0;
        end
    end

    // I2C Pull-Up Resistors

    pullup (LCD_SCL);
    pullup (LCD_SDA);

    // LCD Acknowledgment Model
    // Acknowledge address and data transfers.

    assign SlaveAcknowledge = ((DUT.I2CControllerInstance.CurrentState == 4'b0011) || (DUT.I2CControllerInstance.CurrentState == 4'b0101)) && (DUT.I2CControllerInstance.PhaseCounter != 2'b00);

    assign LCD_SDA = SlaveAcknowledge ? 1'b0 : 1'bz;

    // Verification Task

    task Check;
        input Condition;
        input [8 * 100 - 1:0] Description;
        begin
            if (Condition === 1'b1) begin
                PassedChecks = PassedChecks + 1;
            end
            else
            begin
                FailedChecks = FailedChecks + 1;
                $display("FAIL: Test %0d: %0s at %0t", TestNumber, Description, $time);
            end
        end
    endtask

    // System Event Monitoring

    always @(posedge clk) begin
        if (reset) begin
            KeyPressCount = 0;
            ArithmeticDoneCount = 0;
            LCDDoneCount = 0;
            CoreStartCount = 0;

            CapturedResult = {RESULT_WIDTH{1'b0}};
            CapturedResultValid = 1'b0;
            CapturedArithmeticError = 1'b0;
            CapturedEncodingError = 1'b0;
        end
        else
        begin
            if (DUT.KeyPressed)
                KeyPressCount = KeyPressCount + 1;

            if (DUT.CoreStart)
                CoreStartCount = CoreStartCount + 1;

            if (LCDDone)
                LCDDoneCount = LCDDoneCount + 1;

            if (ArithmeticDone) begin
                ArithmeticDoneCount = ArithmeticDoneCount + 1;
                CapturedResult = ArithmeticResult;
                CapturedResultValid = ArithmeticResultValid;
                CapturedArithmeticError = ArithmeticError;
                CapturedEncodingError = EncodingError;
            end
        end
    end

    // Reset Task

    task ResetDUT;
        begin
            @(negedge clk);

            reset = 1'b1;
            KeyHeld = 1'b0;
            HeldKey = 4'b0000;
            SignedModeSwitch = 1'b0;

            ExpectedTokens = 160'b0;
            ExpectedTokenCount = 6'b000000;

            repeat (10) @(negedge clk);

            reset = 1'b0;

            repeat (10) @(negedge clk);
        end
    endtask

    // Physical Keypress Simulation

    task PressKey;
        input [3:0] RequestedKey;

        integer PreviousKeyPressCount;

        begin
            @(negedge clk);

            PreviousKeyPressCount = KeyPressCount;

            HeldKey = RequestedKey;
            KeyHeld = 1'b1;

            repeat (KEY_HOLD_CYCLES) @(negedge clk);

            KeyHeld = 1'b0;

            repeat (KEY_RELEASE_CYCLES) @(negedge clk);

            Check(KeyPressCount == PreviousKeyPressCount + 1, "Exactly one debounced keypress");
        end
    endtask

    // Numerical Mode Selection

    task SelectMode;
        input [1:0] RequestedMode;

        begin
            case (RequestedMode)
                MODE_INTEGER: begin
                end

                MODE_FIXED_POINT: begin
                    PressKey(KEY_B);
                end

                MODE_FP16: begin
                    PressKey(KEY_A);
                end

                default: begin
                    Check(1'b0, "Unsupported numerical mode");
                end
            endcase

            Check(ActiveNumericalMode == RequestedMode, "Numerical mode selection");

            PressKey(KEY_HASH);

            Check(DUT.ExpressionEntryActive, "Expression entry activated");
        end
    endtask

    // Token Packing Reference Model

    task RecordToken;
        input [4:0] Token;

        begin
            ExpectedTokens[({2'b00, ExpectedTokenCount} * 8'b00000101) +: 5] = Token;
            ExpectedTokenCount = ExpectedTokenCount + 1'b1;

            Check(DUT.TokenCount == ExpectedTokenCount, "Expression token count");
            Check(DUT.ExpressionTokens == ExpectedTokens, "Expression token packing");
        end
    endtask

    // Numerical Digit Entry

    task EnterDigit;
        input [3:0] Digit;

        begin
            case (Digit)
                4'b0000: PressKey(KEY_0);
                4'b0001: PressKey(KEY_1);
                4'b0010: PressKey(KEY_2);
                4'b0011: PressKey(KEY_3);
                4'b0100: PressKey(KEY_4);
                4'b0101: PressKey(KEY_5);
                4'b0110: PressKey(KEY_6);
                4'b0111: PressKey(KEY_7);
                4'b1000: PressKey(KEY_8);
                4'b1001: PressKey(KEY_9);

                default: begin
                    Check(1'b0, "Invalid numerical digit");
                end
            endcase

            RecordToken({1'b0, Digit});
        end
    endtask

    // Mathematical Symbol Entry

    task EnterSymbol;
        input [3:0] Symbol;

        begin
            PressKey(KEY_D);

            case (Symbol)
                4'b0000: PressKey(KEY_0);
                4'b0001: PressKey(KEY_1);
                4'b0010: PressKey(KEY_2);
                4'b0011: PressKey(KEY_3);
                4'b0100: PressKey(KEY_4);
                4'b0101: PressKey(KEY_5);
                4'b0110: PressKey(KEY_6);
                4'b0111: PressKey(KEY_7);
                4'b1000: PressKey(KEY_8);
                4'b1001: PressKey(KEY_9);

                default: begin
                    Check(1'b0, "Invalid mathematical symbol");
                end
            endcase

            RecordToken({1'b0, Symbol} + 5'b01010);
        end
    endtask

    // Expression Entry

    task EnterExpression;
        input [8 * 32 - 1:0] Expression;
        input integer Length;

        integer i;
        reg [7:0] Character;

        begin
            for (i = Length - 1; i >= 0; i = i - 1) begin
                Character = Expression[(i * 8) +: 8];

                case (Character)
                    "0": EnterDigit(4'b0000);
                    "1": EnterDigit(4'b0001);
                    "2": EnterDigit(4'b0010);
                    "3": EnterDigit(4'b0011);
                    "4": EnterDigit(4'b0100);
                    "5": EnterDigit(4'b0101);
                    "6": EnterDigit(4'b0110);
                    "7": EnterDigit(4'b0111);
                    "8": EnterDigit(4'b1000);
                    "9": EnterDigit(4'b1001);

                    ".": EnterSymbol(4'b0000);
                    "+": EnterSymbol(4'b0001);
                    "-": EnterSymbol(4'b0010);
                    "*": EnterSymbol(4'b0011);
                    "/": EnterSymbol(4'b0100);
                    "(": EnterSymbol(4'b0101);
                    ")": EnterSymbol(4'b0110);
                    ">": EnterSymbol(4'b0111);
                    "<": EnterSymbol(4'b1000);
                    "r": EnterSymbol(4'b1001);

                    default: begin
                        Check(1'b0, "Unsupported expression character");
                    end
                endcase
            end
        end
    endtask

    // LCD Initialization Verification

    task WaitForLCDInitialization;
        begin
            TimeoutCounter = 0;

            while ((LCDInitialized !== 1'b1) && (TimeoutCounter < TIMEOUT_CYCLES)) begin
                @(negedge clk);
                TimeoutCounter = TimeoutCounter + 1;
            end

            Check(LCDInitialized, "LCD initialization completed");
            Check(!LCDError, "LCD initialization without error");
        end
    endtask

    // Expression Completion Verification

    task SubmitExpression;
        input [RESULT_WIDTH - 1:0] ExpectedResult;
        input ExpectedError;
        input ExpectedEncodingError;

        integer PreviousDoneCount;

        begin
            PreviousDoneCount = ArithmeticDoneCount;

            PressKey(KEY_HASH);

            TimeoutCounter = 0;

            while ((ArithmeticDoneCount == PreviousDoneCount) && (TimeoutCounter < TIMEOUT_CYCLES)) begin
                @(negedge clk);
                TimeoutCounter = TimeoutCounter + 1;
            end

            Check(ArithmeticDoneCount == PreviousDoneCount + 1, "Exactly one expression completion");
            Check(CapturedArithmeticError == ExpectedError, "Arithmetic error status");
            Check(CapturedEncodingError == ExpectedEncodingError, "Encoding error status");

            if (ExpectedError) begin
                Check(!CapturedResultValid, "Invalid result rejected");
            end
            else
            begin
                Check(CapturedResultValid, "Valid arithmetic result");
                Check(CapturedResult == ExpectedResult, "Correct arithmetic result");
            end

            Check(!ArithmeticBusy, "Arithmetic controller returned to idle");
            Check(!LCDError, "LCD communication without error");

            $display("Expression result: %h, Expected: %h", CapturedResult, ExpectedResult);
        end
    endtask

    // Complete Expression Test

    task RunExpression;
        input [8 * 32 - 1:0] Expression;
        input integer Length;
        input [1:0] NumericalMode;
        input SignedMode;
        input [RESULT_WIDTH - 1:0] ExpectedResult;
        input ExpectedError;
        input ExpectedEncodingError;

        begin
            ResetDUT;

            SignedModeSwitch = SignedMode;

            WaitForLCDInitialization;
            SelectMode(NumericalMode);
            EnterExpression(Expression, Length);
            SubmitExpression(ExpectedResult, ExpectedError, ExpectedEncodingError);

            Check(ActiveSignedMode == SignedMode, "Signed mode captured correctly");
        end
    endtask

    // Test Sequence

    initial begin
        reset = 1'b0;
        SignedModeSwitch = 1'b0;
        KeyHeld = 1'b0;
        HeldKey = 4'b0000;

        PassedChecks = 0;
        FailedChecks = 0;
        TestNumber = 0;

        ExpectedTokens = 160'b0;
        ExpectedTokenCount = 6'b000000;


        // TEST 1: Reset and Initialization

        TestNumber = 1;
        $display("TEST 1: Reset and Initialization");

        ResetDUT;
        WaitForLCDInitialization;

        Check(ActiveNumericalMode == MODE_INTEGER, "Default integer mode");
        Check(!ArithmeticBusy, "Arithmetic controller idle");
        Check(!ArithmeticResultValid, "Result invalid after reset");
        Check(DUT.TokenCount == 6'b000000, "Token count cleared");


        // TEST 2: Integer Addition

        TestNumber = 2;
        $display("TEST 2: Integer Addition");

        RunExpression("12+4", 4, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010000, 1'b0, 1'b0);


        // TEST 3: Integer Subtraction

        TestNumber = 3;
        $display("TEST 3: Integer Subtraction");

        RunExpression("9-4", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000101, 1'b0, 1'b0);


        // TEST 4: Integer Multiplication

        TestNumber = 4;
        $display("TEST 4: Integer Multiplication");

        RunExpression("6*7", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000101010, 1'b0, 1'b0);


        // TEST 5: Integer Division

        TestNumber = 5;
        $display("TEST 5: Integer Division");

        RunExpression("8/2", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000100, 1'b0, 1'b0);


        // TEST 6: Operator Precedence

        TestNumber = 6;
        $display("TEST 6: Operator Precedence");

        RunExpression("2+3*4", 5, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000001110, 1'b0, 1'b0);


        // TEST 7: Parenthesized Expression

        TestNumber = 7;
        $display("TEST 7: Parenthesized Expression");

        RunExpression("(2+3)*4", 7, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010100, 1'b0, 1'b0);


        // TEST 8: Nested Parentheses

        TestNumber = 8;
        $display("TEST 8: Nested Parentheses");

        RunExpression("((2+3)*4)", 9, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010100, 1'b0, 1'b0);


        // TEST 9: Signed Integer Arithmetic

        TestNumber = 9;
        $display("TEST 9: Signed Integer Arithmetic");

        RunExpression("-7+2", 4, MODE_INTEGER, 1'b1, 32'b00000000000000000000000011111011, 1'b0, 1'b0);


        // TEST 10: Square Root

        TestNumber = 10;
        $display("TEST 10: Square Root");

        RunExpression("r9", 2, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000011, 1'b0, 1'b0);


        // TEST 11: Greater-Than Comparison

        TestNumber = 11;
        $display("TEST 11: Greater-Than Comparison");

        RunExpression("8>3", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000001, 1'b0, 1'b0);


        // TEST 12: Less-Than Comparison

        TestNumber = 12;
        $display("TEST 12: Less-Than Comparison");

        RunExpression("2<1", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000000, 1'b0, 1'b0);


        // TEST 13: Fixed-Point Arithmetic

        TestNumber = 13;
        $display("TEST 13: Fixed-Point Arithmetic");

        RunExpression("1.5+2.5", 7, MODE_FIXED_POINT, 1'b0, 32'b00000000000000000000000001000000, 1'b0, 1'b0);


        // TEST 14: FP16 Arithmetic

        TestNumber = 14;
        $display("TEST 14: FP16 Arithmetic");

        RunExpression("1.5+2.5", 7, MODE_FP16, 1'b0, 32'b00000000000000000100010000000000, 1'b0, 1'b0);


        // TEST 15: Division by Zero

        TestNumber = 15;
        $display("TEST 15: Division by Zero");

        RunExpression("8/0", 3, MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0);


        // TEST 16: Integer Encoding Error

        TestNumber = 16;
        $display("TEST 16: Integer Encoding Error");

        RunExpression("1.5", 3, MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b1);


        // TEST 17: Unmatched Parenthesis

        TestNumber = 17;
        $display("TEST 17: Unmatched Parenthesis");

        RunExpression("(2+3", 4, MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0);


        // TEST 18: Expression Cancellation

        TestNumber = 18;
        $display("TEST 18: Expression Cancellation");

        ResetDUT;
        WaitForLCDInitialization;
        SelectMode(MODE_INTEGER);
        EnterExpression("12+3", 4);

        PressKey(KEY_STAR);

        Check(DUT.TokenCount == 6'b000000, "Token count cleared after cancellation");
        Check(DUT.ExpressionTokens == 160'b0, "Expression storage cleared");
        Check(!DUT.ExpressionEntryActive, "Returned to mode selection");
        Check(!ArithmeticBusy, "Arithmetic controller idle");


        // TEST 19: Expression Backspace

        TestNumber = 19;
        $display("TEST 19: Expression Backspace");

        ResetDUT;
        WaitForLCDInitialization;
        SelectMode(MODE_INTEGER);
        EnterExpression("12+5", 4);

        PressKey(KEY_C);

        ExpectedTokenCount = ExpectedTokenCount - 1'b1;

        Check(DUT.TokenCount == ExpectedTokenCount, "Token count decremented");

        EnterDigit(4'b0100);

        SubmitExpression(32'b00000000000000000000000000010000, 1'b0, 1'b0);


        // TEST 20: Maximum Expression Capacity

        TestNumber = 20;
        $display("TEST 20: Maximum Expression Capacity");

        RunExpression("(000000000001+000000000002)+0003", 32, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000110, 1'b0, 1'b0);

        Check(DUT.TokenCount == 6'b100000, "Maximum expression token count");
        Check(DUT.ExpressionEvaluatorInstance.TokenIndex == 6'b100000, "Maximum terminal token index");


        // TEST 21: Reset Recovery

        TestNumber = 21;
        $display("TEST 21: Reset Recovery");

        RunExpression("4+5", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000001001, 1'b0, 1'b0);


        // Verification Summary

        $display("==================================================");
        $display("PROTEUS SYSTEM INTEGRATION VERIFICATION");
        $display("==================================================");
        $display("Numbered Tests : %0d", TestNumber);
        $display("Passed Checks  : %0d", PassedChecks);
        $display("Failed Checks  : %0d", FailedChecks);

        if (FailedChecks == 0) begin
            $display("SYSTEM INTEGRATION VERIFICATION PASSED");
        end
        else
        begin
            $display("SYSTEM INTEGRATION VERIFICATION FAILED");
        end

        $display("==================================================");

        $finish;
    end

    // Simulation Watchdog

    initial begin
        repeat (CLOCK_FREQUENCY * 60) @(posedge clk);

        $display("FAIL: System integration simulation timeout");
        $finish;
    end

endmodule