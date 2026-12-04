`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/31/2026 03:21:47 PM
// Design Name: 
// Module Name: topModule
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


module topModule
#(parameter CLOCK_FREQUENCY = 100000000,
  parameter WIDTH = 8,
  parameter FRACTIONAL_BITS = 4,
  parameter RESULT_WIDTH = 32)
( input wire clk,
  input wire reset,
  input wire SignedModeSwitch,
  input wire [3:0] KeypadColumns,
  output wire [3:0] KeypadRows,
  output wire [6:0] Segments,
  output wire DecimalPoint,
  output wire [3:0] Anodes,
  output wire LCD_SCL,
  inout wire LCD_SDA,
  output wire [15:0] LEDs,
  output wire [RESULT_WIDTH - 1:0] ArithmeticResult,
  output wire ArithmeticResultValid,
  output wire ArithmeticBusy,
  output wire ArithmeticDone,
  output wire ArithmeticError,
  output wire EncodingError,
  output wire [1:0] ActiveNumericalMode,
  output wire [3:0] ActiveOperation,
  output wire ActiveSignedMode,
  output wire [15:0] OperandAValue,
  output wire [15:0] OperandBValue,
  output wire LCDInitialized,
  output wire LCDBusy,
  output wire LCDDone,
  output wire LCDError);

    // System Clock and Reset

    wire SystemClock;
    wire SystemReset;
    wire MicrosecondEnable;
    wire MillisecondEnable;

    ClockResetManager #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY))
    ClockResetManagerInstance (.clk(clk), .reset(reset), .SystemClock(SystemClock), .SystemReset(SystemReset),
                               .MicrosecondEnable(MicrosecondEnable), .MillisecondEnable(MillisecondEnable));

    // Matrix Keypad

    wire ScannerKeyValid;
    wire [3:0] ScannerKeyCode;
    wire KeyPressed;
    wire [3:0] KeyCode;

    MatrixKeypadScanner #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY), .SCAN_INTERVAL_US(1000))
    MatrixKeypadScannerInstance (.clk(SystemClock), .reset(SystemReset), .ColumnIn(KeypadColumns), .RowOut(KeypadRows),
                                 .KeyValid(ScannerKeyValid), .KeyCode(ScannerKeyCode));

    KeypadDebouncer #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY), .DEBOUNCE_TIME_MS(20))
    KeypadDebouncerInstance (.clk(SystemClock), .reset(SystemReset), .KeyValidIn(ScannerKeyValid),
                             .KeyCodeIn(ScannerKeyCode), .KeyCode(KeyCode), .KeyDown(),
                             .KeyPressed(KeyPressed), .KeyReleased());

    // Expression Entry

    wire [159:0] ExpressionTokens;
    wire [5:0] TokenCount;
    wire EvaluateStart;
    wire EvaluateClear;
    wire EvaluatorBusy;
    wire EvaluatorOverflow;
    wire InterfaceError;
    wire ExpressionEntryActive;
    wire ResultIsComparison;

    reg LatchedSignedMode;
    reg [1:0] LatchedNumericalMode;

    assign ActiveSignedMode = LatchedSignedMode;

    // Preserve the numerical and signed modes for the entire expression.

    always @(posedge SystemClock) begin
        if (SystemReset) begin
            LatchedSignedMode <= 1'b0;
            LatchedNumericalMode <= 2'b00;
        end
        else
            if (EvaluateStart) begin
                LatchedSignedMode <= SignedModeSwitch;
                LatchedNumericalMode <= ActiveNumericalMode;
            end
    end

    UserInterfaceController UserInterfaceControllerInstance (.clk(SystemClock), .reset(SystemReset), .Clear(1'b0),
                                                             .KeyPressed(KeyPressed), .KeyCode(KeyCode),
                                                             .EvaluatorBusy(EvaluatorBusy), .EvaluatorDone(ArithmeticDone),
                                                             .EvaluatorError(ArithmeticError),
                                                             .NumericalMode(ActiveNumericalMode), .ExpressionTokens(ExpressionTokens),
                                                             .TokenCount(TokenCount), .EvaluateStart(EvaluateStart),
                                                             .EvaluateClear(EvaluateClear), .SymbolPending(),
                                                             .InterfaceBusy(ArithmeticBusy), .InterfaceDone(),
                                                             .InterfaceError(InterfaceError), .ExpressionEntryActive(ExpressionEntryActive));

    // Arithmetic Core Handshake

    wire CoreStart;
    wire [RESULT_WIDTH - 1:0] CoreResult;
    wire CoreResultValid;
    wire CoreBusy;
    wire CoreDone;
    wire CoreError;
    wire CoreArithmeticError;
    wire CoreInvalidOperation;
    wire CoreDivideByZero;
    wire CoreOverflow;
    wire CoreGreater;
    wire CoreEqual;
    wire CoreLesser;
    wire CoreUnordered;

    // Inexact and underflow remain arithmetic status flags.

    assign CoreError = CoreArithmeticError | CoreInvalidOperation | CoreDivideByZero;

    // Expression Evaluation

    ExpressionEvaluator #(.WIDTH(WIDTH), .FRACTIONAL_BITS(FRACTIONAL_BITS), .RESULT_WIDTH(RESULT_WIDTH))
    ExpressionEvaluatorInstance (.clk(SystemClock), .reset(SystemReset), .Clear(EvaluateClear), .Start(EvaluateStart),
                                 .ExpressionTokens(ExpressionTokens), .TokenCount(TokenCount),
                                 .NumericalMode(ActiveNumericalMode), .SignedMode(SignedModeSwitch),
                                 .CoreStart(CoreStart), .CoreOperation(ActiveOperation),
                                 .CoreOperandA(OperandAValue), .CoreOperandB(OperandBValue),
                                 .CoreResult(CoreResult), .CoreResultValid(CoreResultValid),
                                 .CoreBusy(CoreBusy), .CoreDone(CoreDone), .CoreError(CoreError),
                                 .CoreOverflow(CoreOverflow), .CoreGreater(CoreGreater),
                                 .CoreEqual(CoreEqual), .CoreLesser(CoreLesser), .CoreUnordered(CoreUnordered),
                                 .Result(ArithmeticResult), .ResultValid(ArithmeticResultValid),
                                 .Busy(EvaluatorBusy), .Done(ArithmeticDone), .Error(ArithmeticError),
                                 .EncodingError(EncodingError), .Overflow(EvaluatorOverflow),
                                 .ResultIsComparison(ResultIsComparison));

    // Arithmetic Datapath

    ProteusArithmeticCore #(.WIDTH(WIDTH), .FRACTIONAL_BITS(FRACTIONAL_BITS), .RESULT_WIDTH(RESULT_WIDTH))
    ProteusArithmeticCoreInstance (.clk(SystemClock), .reset(SystemReset), .Start(CoreStart), .Clear(EvaluateClear),
                                   .OperandAIn(OperandAValue), .OperandBIn(OperandBValue),
                                   .OperationIn(ActiveOperation), .NumericalModeIn(ActiveNumericalMode),
                                   .SignedModeIn(LatchedSignedMode), .Result(CoreResult), .ResultValid(CoreResultValid),
                                   .Busy(CoreBusy), .Done(CoreDone), .ArithmeticError(CoreArithmeticError),
                                   .InvalidOperation(CoreInvalidOperation), .DivideByZero(CoreDivideByZero),
                                   .Overflow(CoreOverflow), .Greater(CoreGreater), .Equal(CoreEqual),
                                   .Lesser(CoreLesser), .Unordered(CoreUnordered));

    // Decimal Result Conversion

    wire DecimalConversionStart;
    wire DecimalConversionBusy;
    wire DecimalConversionDone;
    wire [95:0] DecimalResultText;

    reg PreviousArithmeticDone;
    reg DecimalResultValid;
    reg DecimalResultError;

    assign DecimalConversionStart = ArithmeticDone && !PreviousArithmeticDone && !DecimalConversionBusy;

    always @(posedge SystemClock) begin
        if (SystemReset) begin
            PreviousArithmeticDone <= 1'b0;
            DecimalResultValid <= 1'b0;
            DecimalResultError <= 1'b0;
        end
        else
        begin
            PreviousArithmeticDone <= ArithmeticDone;

            if (DecimalConversionStart) begin
                DecimalResultValid <= ArithmeticResultValid;
                DecimalResultError <= ArithmeticError | EncodingError | !ArithmeticResultValid;
            end
        end
    end

    DecimalResultFormatter DecimalResultFormatterInstance (.clk(SystemClock), .reset(SystemReset),
                                                           .START(DecimalConversionStart), .ResultIn(ArithmeticResult),
                                                           .NumericalMode(LatchedNumericalMode), .SignedMode(LatchedSignedMode),
                                                           .ComparisonResult(ResultIsComparison),
                                                           .ResultError(ArithmeticError | EncodingError | !ArithmeticResultValid),
                                                           .DecimalText(DecimalResultText),
                                                           .BUSY(DecimalConversionBusy), .DONE(DecimalConversionDone));

    // Seven-Segment Decimal Display
    //
    // The LCD provides the complete formatted decimal result.
    // The seven-segment display presents up to four decimal digits.
    //
    // Digit Encoding:
    // 0000 through 1001: Decimal digits
    // 1110: Error indicator
    //
    // Decimal points do not occupy a separate digit.
    // Negative signs are skipped on the seven-segment display.
    // LED1 indicates a negative arithmetic result.

    localparam ASCII_ZERO  = 8'b00110000;
    localparam ASCII_NINE  = 8'b00111001;
    localparam ASCII_MINUS = 8'b00101101;
    localparam ASCII_POINT = 8'b00101110;
    localparam ASCII_SPACE = 8'b00100000;

    localparam SEGMENT_ERROR = 4'b1110;

    localparam DISPLAY_IDLE     = 2'b00;
    localparam DISPLAY_SCAN     = 2'b01;
    localparam DISPLAY_COMPLETE = 2'b10;

    reg [1:0] DisplayState;

    reg [15:0] FormattedDisplayData;
    reg [3:0] FormattedDecimalPoints;
    reg [3:0] FormattedDigitEnable;

    reg [15:0] WorkingDisplayData;
    reg [3:0] WorkingDecimalPoints;
    reg [3:0] WorkingDigitEnable;

    reg [95:0] HeldDecimalText;
    reg [3:0] DisplayCharacterIndex;
    reg [2:0] DisplayDigitCount;
    reg DisplayFormatError;
    reg FractionalPartStarted;

    wire [7:0] CurrentDisplayCharacter;
    wire [3:0] CurrentDecimalDigit;

    assign CurrentDisplayCharacter = HeldDecimalText[{DisplayCharacterIndex, 3'b000} +: 8];
    assign CurrentDecimalDigit = CurrentDisplayCharacter[3:0];

    always @(posedge SystemClock) begin
        if (SystemReset) begin
            DisplayState <= DISPLAY_IDLE;

            FormattedDisplayData <= 16'b0;
            FormattedDecimalPoints <= 4'b0000;
            FormattedDigitEnable <= 4'b0001;

            WorkingDisplayData <= 16'b0;
            WorkingDecimalPoints <= 4'b0000;
            WorkingDigitEnable <= 4'b0000;

            HeldDecimalText <= {12{ASCII_SPACE}};
            DisplayCharacterIndex <= 4'b0000;
            DisplayDigitCount <= 3'b000;

            DisplayFormatError <= 1'b0;
            FractionalPartStarted <= 1'b0;
        end
        else
        begin
            case (DisplayState)

                DISPLAY_IDLE: begin
                    if (DecimalConversionDone) begin
                        HeldDecimalText <= DecimalResultText;

                        WorkingDisplayData <= 16'b0;
                        WorkingDecimalPoints <= 4'b0000;
                        WorkingDigitEnable <= 4'b0000;

                        DisplayCharacterIndex <= 4'b0000;
                        DisplayDigitCount <= 3'b000;

                        DisplayFormatError <= DecimalResultError;
                        FractionalPartStarted <= 1'b0;

                        DisplayState <= DISPLAY_SCAN;
                    end
                end

                DISPLAY_SCAN: begin
                    if ((CurrentDisplayCharacter >= ASCII_ZERO) && (CurrentDisplayCharacter <= ASCII_NINE)) begin
                        if (DisplayDigitCount < 3'b100) begin
                            WorkingDisplayData <= {WorkingDisplayData[11:0], CurrentDecimalDigit};
                            WorkingDecimalPoints <= {WorkingDecimalPoints[2:0], 1'b0};
                            WorkingDigitEnable <= {WorkingDigitEnable[2:0], 1'b1};

                            DisplayDigitCount <= DisplayDigitCount + 1'b1;
                        end
                        else
                        begin
                            if (!FractionalPartStarted)
                                DisplayFormatError <= 1'b1;
                        end
                    end
                    else
                    begin
                        if (CurrentDisplayCharacter == ASCII_MINUS) begin
                            // Skip a leading negative sign without consuming a digit.

                            if (DisplayCharacterIndex != 4'b0000)
                                DisplayFormatError <= 1'b1;
                        end
                        else
                        begin
                            if (CurrentDisplayCharacter == ASCII_POINT) begin
                                if (!FractionalPartStarted && (DisplayDigitCount != 3'b000)) begin
                                    FractionalPartStarted <= 1'b1;
                                    WorkingDecimalPoints[0] <= 1'b1;
                                end
                                else
                                begin
                                    DisplayFormatError <= 1'b1;
                                end
                            end
                            else
                            begin
                                if (CurrentDisplayCharacter != ASCII_SPACE)
                                    DisplayFormatError <= 1'b1;
                            end
                        end
                    end

                    if (DisplayCharacterIndex == 4'b1011) begin
                        DisplayState <= DISPLAY_COMPLETE;
                    end
                    else
                    begin
                        DisplayCharacterIndex <= DisplayCharacterIndex + 1'b1;
                    end
                end

                DISPLAY_COMPLETE: begin
                    if (DisplayFormatError || (DisplayDigitCount == 3'b000)) begin
                        FormattedDisplayData <= {SEGMENT_ERROR, SEGMENT_ERROR, SEGMENT_ERROR, SEGMENT_ERROR};
                        FormattedDecimalPoints <= 4'b0000;
                        FormattedDigitEnable <= 4'b1111;
                    end
                    else
                    begin
                        FormattedDisplayData <= WorkingDisplayData;
                        FormattedDecimalPoints <= WorkingDecimalPoints;
                        FormattedDigitEnable <= WorkingDigitEnable;
                    end

                    DisplayState <= DISPLAY_IDLE;
                end

                default: begin
                    DisplayState <= DISPLAY_IDLE;
                end

            endcase
        end
    end

    SevenSegmentDriver #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY), .REFRESH_FREQUENCY(1000))
    SevenSegmentDriverInstance (.clk(SystemClock), .reset(SystemReset), .DisplayData(FormattedDisplayData),
                                .DecimalPoints(FormattedDecimalPoints), .DigitEnable(FormattedDigitEnable),
                                .Segments(Segments), .DecimalPoint(DecimalPoint), .Anodes(Anodes));

    // Live Expression Display

    reg PreviousExpressionEntryActive;
    reg [5:0] PreviousTokenCount;
    reg [159:0] ExpressionRow;
    reg [5:0] FirstVisibleToken;
    reg [5:0] VisibleTokenIndex;

    integer ColumnIndex;

    wire ExpressionUpdate;

    assign ExpressionUpdate = ExpressionEntryActive && (!PreviousExpressionEntryActive || (TokenCount != PreviousTokenCount));

    always @(posedge SystemClock) begin
        if (SystemReset) begin
            PreviousExpressionEntryActive <= 1'b0;
            PreviousTokenCount <= 6'b000000;
        end
        else
        begin
            PreviousExpressionEntryActive <= ExpressionEntryActive;
            PreviousTokenCount <= TokenCount;
        end
    end

    // Expression Token-to-ASCII Conversion

    function [7:0] TokenCharacter;
        input [4:0] Token;
        begin
            if (Token <= 5'b01001)
                TokenCharacter = 8'b00110000 + {3'b000, Token};
            else
            begin
                case (Token)
                    5'b01010: TokenCharacter = 8'b00101110; // .
                    5'b01011: TokenCharacter = 8'b00101011; // +
                    5'b01100: TokenCharacter = 8'b00101101; // -
                    5'b01101: TokenCharacter = 8'b00101010; // *
                    5'b01110: TokenCharacter = 8'b00101111; // /
                    5'b01111: TokenCharacter = 8'b00101000; // (
                    5'b10000: TokenCharacter = 8'b00101001; // )
                    5'b10001: TokenCharacter = 8'b00111110; // >
                    5'b10010: TokenCharacter = 8'b00111100; // <
                    5'b10011: TokenCharacter = 8'b01110010; // r
                    default: TokenCharacter = 8'b00100000; // Space
                endcase
            end
        end
    endfunction

    // Generate the Visible Expression Row

    always @(*) begin
        ExpressionRow = {20{8'b00100000}};
        FirstVisibleToken = 6'b000000;

        if (TokenCount > 6'b010100)
            FirstVisibleToken = TokenCount - 6'b010100;

        for (ColumnIndex = 0; ColumnIndex < 20; ColumnIndex = ColumnIndex + 1) begin
            VisibleTokenIndex = FirstVisibleToken + ColumnIndex;

            if (VisibleTokenIndex < TokenCount)
                ExpressionRow[(ColumnIndex * 8) +: 8] = TokenCharacter(ExpressionTokens[({2'b00, VisibleTokenIndex} * 8'b00000101) +: 5]);
        end
    end

    // LCD Transaction Coordinator

    wire LCDTextStart;
    wire LCDTextInitialize;
    wire LCDTextRS;
    wire [7:0] LCDTextData;
    wire LCDTextBusy;
    wire LCDTextDone;
    wire LCDTextError;

    LCDTransactionCoordinator #(.RESULT_WIDTH(RESULT_WIDTH))
    LCDTransactionCoordinatorInstance (.clk(SystemClock), .reset(SystemReset), .ResultIn(ArithmeticResult),
                                       .DecimalText(DecimalResultText), .ResultValid(DecimalResultValid),
                                       .ArithmeticDone(DecimalConversionDone), .ArithmeticError(DecimalResultError),
                                       .TextBusy(LCDTextBusy), .TextDone(LCDTextDone), .TextError(LCDTextError),
                                       .TextStart(LCDTextStart), .ExpressionUpdate(ExpressionUpdate),
                                       .ExpressionRow(ExpressionRow), .TextInitialize(LCDTextInitialize),
                                       .TextRS(LCDTextRS), .TextData(LCDTextData), .Busy(LCDBusy),
                                       .Initialized(LCDInitialized), .Done(LCDDone), .Error(LCDError));

    // HD44780 Text Display Interface

    wire LCDI2CStart;
    wire [6:0] LCDI2CSlaveAddress;
    wire [7:0] LCDI2CData;
    wire LCDI2CBusy;
    wire LCDI2CDone;
    wire LCDI2CAcknowledgeError;

    TextDisplayInterface #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY),
                          .LCD_ADDRESS(7'b0100111), // h'27
                          .BACKLIGHT_ENABLE(1))
    TextDisplayInterfaceInstance (.clk(SystemClock), .reset(SystemReset), .Start(LCDTextStart),
                                  .Initialize(LCDTextInitialize), .RS(LCDTextRS), .DataIn(LCDTextData),
                                  .I2CBusy(LCDI2CBusy), .I2CDone(LCDI2CDone), .I2CAcknowledgeError(LCDI2CAcknowledgeError),
                                  .I2CStart(LCDI2CStart), .I2CSlaveAddress(LCDI2CSlaveAddress), .I2CData(LCDI2CData),
                                  .Busy(LCDTextBusy), .Done(LCDTextDone), .Error(LCDTextError));

    // I2C Controller

    I2CController #(.CLOCK_FREQUENCY(CLOCK_FREQUENCY), .I2C_FREQUENCY(100000))
    I2CControllerInstance (.clk(SystemClock), .reset(SystemReset), .Start(LCDI2CStart),
                           .SlaveAddress(LCDI2CSlaveAddress), .DataIn(LCDI2CData),
                           .Busy(LCDI2CBusy), .Done(LCDI2CDone), .AcknowledgeError(LCDI2CAcknowledgeError),
                           .SCL(LCD_SCL), .SDA(LCD_SDA));

    // LED Status Indicators

    wire CombinedArithmeticError;
    wire CombinedCalculationBusy;
    wire CombinedDisplayActivity;
    wire NegativeResultIndicator;

    assign CombinedArithmeticError = ArithmeticError | InterfaceError | EncodingError | LCDError;
    assign CombinedCalculationBusy = ArithmeticBusy | DecimalConversionBusy;
    assign CombinedDisplayActivity = LCDBusy | (DisplayState != DISPLAY_IDLE);
    assign NegativeResultIndicator = DecimalResultValid && (DecimalResultText[7:0] == ASCII_MINUS);

    ModeOperationIndicators ModeOperationIndicatorsInstance (.reset(SystemReset), .ArithmeticMode(ActiveNumericalMode),
                                                             .ArithmeticOperation(ActiveOperation),
                                                             .CalculationBusy(CombinedCalculationBusy), .CalculationDone(ArithmeticDone),
                                                             .ArithmeticError(CombinedArithmeticError), .Overflow(EvaluatorOverflow),
                                                             .KeypadActivity(KeyPressed), .DisplayActivity(CombinedDisplayActivity),
                                                             .NegativeIndicator(NegativeResultIndicator), .LEDs(LEDs));

endmodule
