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


`timescale 1ns / 1ps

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

    // Display Definitions

    localparam ASCII_SPACE = 8'b00100000;
    localparam ASCII_MINUS = 8'b00101101;

    localparam [1:0] DISPLAY_IDLE = 2'b00;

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
    integer DecimalStartCount;
    integer DecimalDoneCount;
    integer TimeoutCounter;
    integer TestNumber;

    reg [RESULT_WIDTH - 1:0] CapturedResult;
    reg CapturedResultValid;
    reg CapturedArithmeticError;
    reg CapturedEncodingError;
    reg CapturedComparisonResult;

    reg [95:0] CapturedDecimalText;

    reg [159:0] ExpectedTokens;
    reg [5:0] ExpectedTokenCount;

    // Behavioral LCD Character Capture

    reg [159:0] CapturedLCDRow;
    reg [159:0] CompletedLCDRow;

    integer LCDCharacterIndex;
    integer LCDResultRowCount;

    reg LCDRowCaptureActive;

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

    // Decimal ASCII Reference Model

    function [95:0] PackDecimalText;
        input [95:0] Text;
        input integer Length;

        integer CharacterIndex;

        begin
            PackDecimalText = {12{ASCII_SPACE}};

            for (CharacterIndex = 0; CharacterIndex < Length; CharacterIndex = CharacterIndex + 1) begin
                PackDecimalText[(CharacterIndex * 8) +: 8] = Text[((Length - CharacterIndex - 1) * 8) +: 8];
            end
        end
    endfunction

    // LCD Result Row Reference Model

    function [159:0] PackLCDResult;
        input [95:0] Text;
        input integer Length;

        reg [95:0] DecimalBuffer;

        begin
            DecimalBuffer = PackDecimalText(Text, Length);

            PackLCDResult = {DecimalBuffer, 8'b00100000, 8'b00111010, 8'b01010100, 8'b01001100, 8'b01010101, 8'b01010011, 8'b01000101, 8'b01010010};
        end
    endfunction

    // Decimal Text Presentation

    task PrintDecimalText;
        input [95:0] Text;

        integer CharacterIndex;

        begin
            for (CharacterIndex = 0; CharacterIndex < 12; CharacterIndex = CharacterIndex + 1)
                $write("%c", Text[(CharacterIndex * 8) +: 8]);
        end
    endtask

    // System Event Monitoring

    always @(posedge clk) begin
        if (reset) begin
            KeyPressCount = 0;
            ArithmeticDoneCount = 0;
            LCDDoneCount = 0;
            CoreStartCount = 0;
            DecimalStartCount = 0;
            DecimalDoneCount = 0;

            CapturedResult = {RESULT_WIDTH{1'b0}};
            CapturedResultValid = 1'b0;
            CapturedArithmeticError = 1'b0;
            CapturedEncodingError = 1'b0;
            CapturedComparisonResult = 1'b0;

            CapturedDecimalText = {12{ASCII_SPACE}};
        end
        else
        begin
            if (DUT.KeyPressed)
                KeyPressCount = KeyPressCount + 1;

            if (DUT.CoreStart)
                CoreStartCount = CoreStartCount + 1;

            if (LCDDone)
                LCDDoneCount = LCDDoneCount + 1;

            if (DUT.DecimalConversionStart)
                DecimalStartCount = DecimalStartCount + 1;

            if (DUT.DecimalConversionDone) begin
                DecimalDoneCount = DecimalDoneCount + 1;

                CapturedDecimalText = DUT.DecimalResultText;
            end

            if (ArithmeticDone) begin
                ArithmeticDoneCount = ArithmeticDoneCount + 1;

                CapturedResult = ArithmeticResult;
                CapturedResultValid = ArithmeticResultValid;
                CapturedArithmeticError = ArithmeticError;
                CapturedEncodingError = EncodingError;
                CapturedComparisonResult = DUT.ResultIsComparison;
            end
        end
    end

    // LCD Character Transaction Monitoring
    //
    // Capture the character transactions accepted by
    // the LCD text display interface.

    always @(posedge clk) begin
        if (reset) begin
            CapturedLCDRow = {20{ASCII_SPACE}};
            CompletedLCDRow = {20{ASCII_SPACE}};

            LCDCharacterIndex = 0;
            LCDResultRowCount = 0;

            LCDRowCaptureActive = 1'b0;
        end
        else
        begin
            if (DUT.LCDTextStart && !DUT.LCDTextBusy && !DUT.LCDTextInitialize) begin
                if (!DUT.LCDTextRS) begin
                    if (DUT.LCDTextData == 8'b10000000) begin
                        CapturedLCDRow = {20{ASCII_SPACE}};

                        LCDCharacterIndex = 0;
                        LCDRowCaptureActive = 1'b1;
                    end
                    else
                    begin
                        LCDRowCaptureActive = 1'b0;
                    end
                end
                else
                begin
                    if (LCDRowCaptureActive && (LCDCharacterIndex < 20)) begin
                        CapturedLCDRow[(LCDCharacterIndex * 8) +: 8] = DUT.LCDTextData;

                        LCDCharacterIndex = LCDCharacterIndex + 1;

                        if (LCDCharacterIndex == 20) begin
                            LCDRowCaptureActive = 1'b0;

                            // Identify a completed RESULT: row.

                            if (CapturedLCDRow[63:0] == 64'b0010000000111010010101000100110001010101010100110100010101010010) begin
                                CompletedLCDRow = CapturedLCDRow;

                                LCDResultRowCount = LCDResultRowCount + 1;
                            end
                        end
                    end
                end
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

    // Decimal Result Verification

    task VerifyDecimalResult;
        input [95:0] ExpectedText;
        input integer ExpectedLength;
        input ExpectedComparison;
        input ExpectedNegative;
        input [15:0] ExpectedDisplayData;
        input [3:0] ExpectedDecimalPoints;
        input [3:0] ExpectedDigitEnable;

        integer PreviousDecimalStartCount;
        integer PreviousDecimalDoneCount;
        integer PreviousLCDResultRowCount;

        begin
            PreviousDecimalStartCount = DecimalStartCount;
            PreviousDecimalDoneCount = DecimalDoneCount;
            PreviousLCDResultRowCount = LCDResultRowCount;

            // A result may already have completed during
            // the physical keypress release interval.

            TimeoutCounter = 0;

            while ((DecimalDoneCount < ArithmeticDoneCount) && (TimeoutCounter < TIMEOUT_CYCLES)) begin
                @(negedge clk);

                TimeoutCounter = TimeoutCounter + 1;
            end

            Check(DecimalStartCount == ArithmeticDoneCount, "Exactly one decimal conversion request per expression");
            Check(DecimalDoneCount == ArithmeticDoneCount, "Exactly one decimal conversion completion per expression");
            Check(!DUT.DecimalConversionBusy, "Decimal formatter returned to idle");
            Check(CapturedDecimalText === PackDecimalText(ExpectedText, ExpectedLength), "Correct decimal ASCII result");
            Check(CapturedComparisonResult === ExpectedComparison, "Correct comparison-result classification");

            // Wait for seven-segment formatting.

            TimeoutCounter = 0;

            while ((DUT.DisplayState != DISPLAY_IDLE) && (TimeoutCounter < TIMEOUT_CYCLES)) begin
                @(negedge clk);

                TimeoutCounter = TimeoutCounter + 1;
            end

            repeat (2) @(negedge clk);

            Check(DUT.DisplayState == DISPLAY_IDLE, "Seven-segment formatting completed");
            Check(DUT.FormattedDisplayData === ExpectedDisplayData, "Correct seven-segment decimal digits");
            Check(DUT.FormattedDecimalPoints === ExpectedDecimalPoints, "Correct decimal-point placement");
            Check(DUT.FormattedDigitEnable === ExpectedDigitEnable, "Correct enabled digit positions");
            Check(DUT.NegativeResultIndicator === ExpectedNegative, "Correct negative-result indication");

            // LED15 indicates a negative numerical result.
            // LED1 remains assigned to fixed-point mode indication.

            Check(LEDs[15] === ExpectedNegative, "Correct LED15 negative-result status");

            // Wait for the complete LCD result row.

            TimeoutCounter = 0;

            while (((LCDResultRowCount < ArithmeticDoneCount) || LCDBusy) && (TimeoutCounter < TIMEOUT_CYCLES)) begin
                @(negedge clk);

                TimeoutCounter = TimeoutCounter + 1;
            end

            Check(LCDResultRowCount == ArithmeticDoneCount, "Exactly one LCD result row per expression");
            Check(CompletedLCDRow === PackLCDResult(ExpectedText, ExpectedLength), "Correct LCD result characters");
            Check(!LCDBusy, "LCD transaction completed");
            Check(!LCDError, "LCD transaction completed without error");

            $write("Decimal result: [");
            PrintDecimalText(CapturedDecimalText);
            $display("]");

            $display("Seven-segment data: %h", DUT.FormattedDisplayData);
            $display("Decimal-point mask: %b", DUT.FormattedDecimalPoints);
            $display("Digit-enable mask:  %b", DUT.FormattedDigitEnable);
            $display("Negative LED15:     %b", LEDs[15]);

            // Confirm completion signals are not repeated.

            PreviousDecimalStartCount = DecimalStartCount;
            PreviousDecimalDoneCount = DecimalDoneCount;
            PreviousLCDResultRowCount = LCDResultRowCount;

            repeat (20) @(negedge clk);

            Check(DecimalStartCount == PreviousDecimalStartCount, "No repeated decimal conversion request");
            Check(DecimalDoneCount == PreviousDecimalDoneCount, "No repeated decimal conversion completion");
            Check(LCDResultRowCount == PreviousLCDResultRowCount, "No repeated LCD result transaction");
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

            $display("Binary arithmetic result: %h, Expected: %h", CapturedResult, ExpectedResult);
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

        input [95:0] ExpectedText;
        input integer ExpectedTextLength;
        input ExpectedComparison;
        input ExpectedNegative;
        input [15:0] ExpectedDisplayData;
        input [3:0] ExpectedDecimalPoints;
        input [3:0] ExpectedDigitEnable;

        begin
            ResetDUT;

            SignedModeSwitch = SignedMode;

            WaitForLCDInitialization;
            SelectMode(NumericalMode);
            EnterExpression(Expression, Length);
            SubmitExpression(ExpectedResult, ExpectedError, ExpectedEncodingError);

            Check(ActiveSignedMode == SignedMode, "Signed mode captured correctly");

            VerifyDecimalResult(ExpectedText, ExpectedTextLength, ExpectedComparison, ExpectedNegative, ExpectedDisplayData, ExpectedDecimalPoints, ExpectedDigitEnable);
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

        Check(!DUT.DecimalConversionBusy, "Decimal formatter idle after reset");
        Check(!DUT.DecimalConversionDone, "Decimal completion inactive after reset");
        Check(DUT.DecimalResultText === {12{ASCII_SPACE}}, "Decimal character buffer cleared");
        Check(DUT.FormattedDisplayData == 16'b0, "Seven-segment display initialized to zero");
        Check(DUT.FormattedDecimalPoints == 4'b0000, "Decimal points cleared");
        Check(DUT.FormattedDigitEnable == 4'b0001, "Single zero digit enabled");
        Check(!LEDs[15], "Negative-result LED15 cleared");


        // TEST 2: Integer Addition

        TestNumber = 2;
        $display("TEST 2: Integer Addition");

        RunExpression("12+4", 4, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010000, 1'b0, 1'b0, "16", 2, 1'b0, 1'b0, 16'b0000000000010110, 4'b0000, 4'b0011);


        // TEST 3: Integer Subtraction

        TestNumber = 3;
        $display("TEST 3: Integer Subtraction");

        RunExpression("9-4", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000101, 1'b0, 1'b0, "5", 1, 1'b0, 1'b0, 16'b0000000000000101, 4'b0000, 4'b0001);


        // TEST 4: Integer Multiplication

        TestNumber = 4;
        $display("TEST 4: Integer Multiplication");

        RunExpression("6*7", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000101010, 1'b0, 1'b0, "42", 2, 1'b0, 1'b0, 16'b0000000001000010, 4'b0000, 4'b0011);


        // TEST 5: Integer Division

        TestNumber = 5;
        $display("TEST 5: Integer Division");

        RunExpression("8/2", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000100, 1'b0, 1'b0, "4", 1, 1'b0, 1'b0, 16'b0000000000000100, 4'b0000, 4'b0001);


        // TEST 6: Operator Precedence

        TestNumber = 6;
        $display("TEST 6: Operator Precedence");

        RunExpression("2+3*4", 5, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000001110, 1'b0, 1'b0, "14", 2, 1'b0, 1'b0, 16'b0000000000010100, 4'b0000, 4'b0011);


        // TEST 7: Parenthesized Expression

        TestNumber = 7;
        $display("TEST 7: Parenthesized Expression");

        RunExpression("(2+3)*4", 7, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010100, 1'b0, 1'b0, "20", 2, 1'b0, 1'b0, 16'b0000000000100000, 4'b0000, 4'b0011);


        // TEST 8: Nested Parentheses

        TestNumber = 8;
        $display("TEST 8: Nested Parentheses");

        RunExpression("((2+3)*4)", 9, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010100, 1'b0, 1'b0, "20", 2, 1'b0, 1'b0, 16'b0000000000100000, 4'b0000, 4'b0011);


        // TEST 9: Signed Integer Arithmetic

        TestNumber = 9;
        $display("TEST 9: Signed Integer Arithmetic");

        RunExpression("-7+2", 4, MODE_INTEGER, 1'b1, 32'b00000000000000000000000011111011, 1'b0, 1'b0, "-5", 2, 1'b0, 1'b1, 16'b0000000000000101, 4'b0000, 4'b0001);


        // TEST 10: Square Root

        TestNumber = 10;
        $display("TEST 10: Square Root");

        RunExpression("r9", 2, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000011, 1'b0, 1'b0, "3", 1, 1'b0, 1'b0, 16'b0000000000000011, 4'b0000, 4'b0001);


        // TEST 11: Greater-Than Comparison

        TestNumber = 11;
        $display("TEST 11: Greater-Than Comparison");

        RunExpression("8>3", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000001, 1'b0, 1'b0, "1", 1, 1'b1, 1'b0, 16'b0000000000000001, 4'b0000, 4'b0001);


        // TEST 12: Less-Than Comparison

        TestNumber = 12;
        $display("TEST 12: Less-Than Comparison");

        RunExpression("2<1", 3, MODE_INTEGER, 1'b0, 32'b0, 1'b0, 1'b0, "0", 1, 1'b1, 1'b0, 16'b0, 4'b0000, 4'b0001);


        // TEST 13: Fixed-Point Arithmetic

        TestNumber = 13;
        $display("TEST 13: Fixed-Point Arithmetic");

        RunExpression("1.5+2.5", 7, MODE_FIXED_POINT, 1'b0, 32'b00000000000000000000000001000000, 1'b0, 1'b0, "4", 1, 1'b0, 1'b0, 16'b0000000000000100, 4'b0000, 4'b0001);


        // TEST 14: FP16 Arithmetic

        TestNumber = 14;
        $display("TEST 14: FP16 Arithmetic");

        RunExpression("1.5+2.5", 7, MODE_FP16, 1'b0, 32'b00000000000000000100010000000000, 1'b0, 1'b0, "4", 1, 1'b0, 1'b0, 16'b0000000000000100, 4'b0000, 4'b0001);


        // TEST 15: Division by Zero

        TestNumber = 15;
        $display("TEST 15: Division by Zero");

        RunExpression("8/0", 3, MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, "ERROR", 5, 1'b0, 1'b0, 16'b1110111011101110, 4'b0000, 4'b1111);


        // TEST 16: Integer Encoding Error

        TestNumber = 16;
        $display("TEST 16: Integer Encoding Error");

        RunExpression("1.5", 3, MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b1, "ERROR", 5, 1'b0, 1'b0, 16'b1110111011101110, 4'b0000, 4'b1111);


        // TEST 17: Unmatched Parenthesis

        TestNumber = 17;
        $display("TEST 17: Unmatched Parenthesis");

        RunExpression("(2+3", 4, MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, "ERROR", 5, 1'b0, 1'b0, 16'b1110111011101110, 4'b0000, 4'b1111);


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

        Check(DecimalStartCount == 0, "Cancellation does not initiate decimal conversion");
        Check(DecimalDoneCount == 0, "Cancellation does not produce decimal completion");
        Check(LCDResultRowCount == 0, "Cancellation does not produce a result row");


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

        VerifyDecimalResult("16", 2, 1'b0, 1'b0, 16'b0000000000010110, 4'b0000, 4'b0011);


        // TEST 20: Maximum Expression Capacity

        TestNumber = 20;
        $display("TEST 20: Maximum Expression Capacity");

        RunExpression("(000000000001+000000000002)+0003", 32, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000110, 1'b0, 1'b0, "6", 1, 1'b0, 1'b0, 16'b0000000000000110, 4'b0000, 4'b0001);

        Check(DUT.TokenCount == 6'b100000, "Maximum expression token count");
        Check(DUT.ExpressionEvaluatorInstance.TokenIndex == 6'b100000, "Maximum terminal token index");


        // TEST 21: Reset Recovery

        TestNumber = 21;
        $display("TEST 21: Reset Recovery");

        RunExpression("4+5", 3, MODE_INTEGER, 1'b0, 32'b00000000000000000000000000001001, 1'b0, 1'b0, "9", 1, 1'b0, 1'b0, 16'b0000000000001001, 4'b0000, 4'b0001);


        // TEST 22: Three-Digit Unsigned Integer

        TestNumber = 22;
        $display("TEST 22: Three-Digit Unsigned Integer");

        RunExpression("100+23", 6, MODE_INTEGER, 1'b0, 32'b00000000000000000000000001111011, 1'b0, 1'b0, "123", 3, 1'b0, 1'b0, 16'b0000000100100011, 4'b0000, 4'b0111);


        // TEST 23: Negative Integer Magnitude

        TestNumber = 23;
        $display("TEST 23: Negative Integer Magnitude");

        RunExpression("2-125", 5, MODE_INTEGER, 1'b1, 32'b00000000000000000000000010000101, 1'b0, 1'b0, "-123", 4, 1'b0, 1'b1, 16'b0000000100100011, 4'b0000, 4'b0111);


        // TEST 24: Positive Fixed-Point Fraction

        TestNumber = 24;
        $display("TEST 24: Positive Fixed-Point Fraction");

        RunExpression("1.5+0.75", 8, MODE_FIXED_POINT, 1'b0, 32'b00000000000000000000000000100100, 1'b0, 1'b0, "2.25", 4, 1'b0, 1'b0, 16'b0000001000100101, 4'b0100, 4'b0111);


        // TEST 25: Negative Fixed-Point Fraction

        TestNumber = 25;
        $display("TEST 25: Negative Fixed-Point Fraction");

        RunExpression("1.5-3.75", 8, MODE_FIXED_POINT, 1'b1, 32'b00000000000000000000000011011100, 1'b0, 1'b0, "-2.25", 5, 1'b0, 1'b1, 16'b0000001000100101, 4'b0100, 4'b0111);


        // TEST 26: Fixed-Point Fractional Display Capacity

        TestNumber = 26;
        $display("TEST 26: Fixed-Point Fractional Display Capacity");

        RunExpression("0.0625+0", 8, MODE_FIXED_POINT, 1'b0, 32'b00000000000000000000000000000001, 1'b0, 1'b0, "0.0625", 6, 1'b0, 1'b0, 16'b0000000001100010, 4'b1000, 4'b1111);


        // TEST 27: Positive FP16 Fraction

        TestNumber = 27;
        $display("TEST 27: Positive FP16 Fraction");

        RunExpression("1.5+0.75", 8, MODE_FP16, 1'b0, 32'b00000000000000000100000010000000, 1'b0, 1'b0, "2.25", 4, 1'b0, 1'b0, 16'b0000001000100101, 4'b0100, 4'b0111);


        // TEST 28: Negative FP16 Fraction

        TestNumber = 28;
        $display("TEST 28: Negative FP16 Fraction");

        RunExpression("1.5-3.75", 8, MODE_FP16, 1'b1, 32'b00000000000000001100000010000000, 1'b0, 1'b0, "-2.25", 5, 1'b0, 1'b1, 16'b0000001000100101, 4'b0100, 4'b0111);


        // TEST 29: FP16 Sequential Multiplication

        TestNumber = 29;
        $display("TEST 29: FP16 Sequential Multiplication");

        RunExpression("1.5*2.5", 7, MODE_FP16, 1'b0, 32'b00000000000000000100001110000000, 1'b0, 1'b0, "3.75", 4, 1'b0, 1'b0, 16'b0000001101110101, 4'b0100, 4'b0111);


        // TEST 30: FP16 Division

        TestNumber = 30;
        $display("TEST 30: FP16 Division");

        RunExpression("3/2", 3, MODE_FP16, 1'b0, 32'b00000000000000000011111000000000, 1'b0, 1'b0, "1.5", 3, 1'b0, 1'b0, 16'b0000000000010101, 4'b0010, 4'b0011);


        // TEST 31: Fixed-Point Comparison True

        TestNumber = 31;
        $display("TEST 31: Fixed-Point Comparison True");

        RunExpression("2.5>1.5", 7, MODE_FIXED_POINT, 1'b0, 32'b00000000000000000000000000000001, 1'b0, 1'b0, "1", 1, 1'b1, 1'b0, 16'b0000000000000001, 4'b0000, 4'b0001);


        // TEST 32: Fixed-Point Comparison False

        TestNumber = 32;
        $display("TEST 32: Fixed-Point Comparison False");

        RunExpression("2.5<1.5", 7, MODE_FIXED_POINT, 1'b0, 32'b0, 1'b0, 1'b0, "0", 1, 1'b1, 1'b0, 16'b0, 4'b0000, 4'b0001);


        // TEST 33: FP16 Comparison True

        TestNumber = 33;
        $display("TEST 33: FP16 Comparison True");

        RunExpression("2.5>1.5", 7, MODE_FP16, 1'b0, 32'b00000000000000000000000000000001, 1'b0, 1'b0, "1", 1, 1'b1, 1'b0, 16'b0000000000000001, 4'b0000, 4'b0001);


        // TEST 34: FP16 Comparison False

        TestNumber = 34;
        $display("TEST 34: FP16 Comparison False");

        RunExpression("2.5<1.5", 7, MODE_FP16, 1'b0, 32'b0, 1'b0, 1'b0, "0", 1, 1'b1, 1'b0, 16'b0, 4'b0000, 4'b0001);


        // TEST 35: Four-Digit FP16 Result

        TestNumber = 35;
        $display("TEST 35: Four-Digit FP16 Result");

        RunExpression("1000+234", 8, MODE_FP16, 1'b0, 32'b00000000000000000110010011010010, 1'b0, 1'b0, "1234", 4, 1'b0, 1'b0, 16'b0001001000110100, 4'b0000, 4'b1111);


        // TEST 36: Negative Three-Digit FP16 Result

        TestNumber = 36;
        $display("TEST 36: Negative Three-Digit FP16 Result");

        RunExpression("234-1000", 8, MODE_FP16, 1'b1, 32'b00000000000000001110000111111100, 1'b0, 1'b0, "-766", 4, 1'b0, 1'b1, 16'b0000011101100110, 4'b0000, 4'b0111);


        // TEST 37: Seven-Segment Integer Capacity Exceeded

        TestNumber = 37;
        $display("TEST 37: Seven-Segment Integer Capacity Exceeded");

        RunExpression("10000+0", 7, MODE_FP16, 1'b0, 32'b00000000000000000111000011100010, 1'b0, 1'b0, "10000", 5, 1'b0, 1'b0, 16'b1110111011101110, 4'b0000, 4'b1111);


        // TEST 38: Negative Four-Digit Magnitude

        TestNumber = 38;
        $display("TEST 38: Negative Four-Digit Magnitude");

        RunExpression("0-1234", 6, MODE_FP16, 1'b1, 32'b00000000000000001110010011010010, 1'b0, 1'b0, "-1234", 5, 1'b0, 1'b1, 16'b0001001000110100, 4'b0000, 4'b1111);


        // TEST 39: Zero Result Presentation

        TestNumber = 39;
        $display("TEST 39: Zero Result Presentation");

        RunExpression("7-7", 3, MODE_INTEGER, 1'b1, 32'b0, 1'b0, 1'b0, "0", 1, 1'b0, 1'b0, 16'b0, 4'b0000, 4'b0001);


        // TEST 40: Consecutive Negative and Positive Results

        TestNumber = 40;
        $display("TEST 40: Consecutive Negative and Positive Results");

        ResetDUT;

        SignedModeSwitch = 1'b1;

        WaitForLCDInitialization;
        SelectMode(MODE_INTEGER);
        EnterExpression("2-125", 5);

        SubmitExpression(32'b00000000000000000000000010000101, 1'b0, 1'b0);

        VerifyDecimalResult("-123", 4, 1'b0, 1'b1, 16'b0000000100100011, 4'b0000, 4'b0111);

        // Return to expression entry without resetting the DUT.

        PressKey(KEY_HASH);

        ExpectedTokens = 160'b0;
        ExpectedTokenCount = 6'b000000;

        Check(DUT.ExpressionEntryActive, "Expression entry restarted");
        Check(DUT.TokenCount == 6'b000000, "Previous expression token count cleared");

        EnterExpression("2+3", 3);

        SubmitExpression(32'b00000000000000000000000000000101, 1'b0, 1'b0);

        VerifyDecimalResult("5", 1, 1'b0, 1'b0, 16'b0000000000000101, 4'b0000, 4'b0001);

        Check(ArithmeticDoneCount == 2, "Two consecutive arithmetic results");
        Check(DecimalDoneCount == 2, "Two consecutive decimal conversions");
        Check(LCDResultRowCount == 2, "Two consecutive LCD result rows");
        Check(!LEDs[15], "Negative-result LED15 cleared by positive result");


        // Verification Summary

        $display("==================================================");
        $display("PROTEUS SYSTEM INTEGRATION VERIFICATION");
        $display("==================================================");
        $display("Numbered Tests : %0d", TestNumber);
        $display("Passed Checks  : %0d", PassedChecks);
        $display("Failed Checks  : %0d", FailedChecks);
        $display("Total Checks   : %0d", PassedChecks + FailedChecks);

        if (FailedChecks == 0) begin
            $display("SYSTEM INTEGRATION VERIFICATION PASSED");
        end
        else
        begin
            $display("SYSTEM INTEGRATION VERIFICATION FAILED");
        end

        $display("==================================================");

        if (FailedChecks != 0)
            $fatal(1, "System integration regression failed");

        $finish;
    end

    // Simulation Watchdog

    initial begin
        repeat (CLOCK_FREQUENCY * 120) @(posedge clk);

        $display("FAIL: System integration simulation timeout");

        $fatal(1, "System integration simulation timeout");
    end

endmodule