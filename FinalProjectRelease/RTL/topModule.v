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

      reg LatchedSignedMode;

      assign ActiveSignedMode = LatchedSignedMode;

      // Use the same signed mode for every operation in the expression.
      always @(posedge SystemClock) begin
          if (SystemReset) begin
              LatchedSignedMode <= 1'b0;
          end
          else
              if (EvaluateStart)
                  LatchedSignedMode <= SignedModeSwitch;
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

      // Inexact and underflow are status flags in this evaluation path.
      assign CoreError = CoreArithmeticError | CoreInvalidOperation | CoreDivideByZero;

      // Publish one result after the whole expression finishes.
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
                                   .EncodingError(EncodingError), .Overflow(EvaluatorOverflow));

      // Intermediate results return to the evaluator.
      ProteusArithmeticCore #(.WIDTH(WIDTH), .FRACTIONAL_BITS(FRACTIONAL_BITS), .RESULT_WIDTH(RESULT_WIDTH))
      ProteusArithmeticCoreInstance (.clk(SystemClock), .reset(SystemReset), .Start(CoreStart), .Clear(EvaluateClear),
                                     .OperandAIn(OperandAValue), .OperandBIn(OperandBValue),
                                     .OperationIn(ActiveOperation), .NumericalModeIn(ActiveNumericalMode),
                                     .SignedModeIn(LatchedSignedMode), .Result(CoreResult), .ResultValid(CoreResultValid),
                                     .Busy(CoreBusy), .Done(CoreDone), .ArithmeticError(CoreArithmeticError),
                                     .InvalidOperation(CoreInvalidOperation), .DivideByZero(CoreDivideByZero),
                                     .Overflow(CoreOverflow), .Greater(CoreGreater), .Equal(CoreEqual),
                                     .Lesser(CoreLesser), .Unordered(CoreUnordered));

      // Seven-Segment Display Formatting
      wire [15:0] FormattedDisplayData;
      wire [3:0] FormattedDecimalPoints;
      wire [3:0] FormattedDigitEnable;

      // Display the low 16 bits of the final result in hexadecimal.
      DisplayFormatter #(.DATA_WIDTH(16))
      DisplayFormatterInstance (.NumberIn(ArithmeticResult[15:0]), .DisplayMode(1'b1), .SignedMode(1'b0),
                                .DecimalPointPosition(4'b0000), .LeadingZeroBlank(1'b0), .DisplayData(FormattedDisplayData),
                                .DecimalPoints(FormattedDecimalPoints), .DigitEnable(FormattedDigitEnable),
                                .NegativeIndicator(), .Overflow());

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

      assign ExpressionUpdate = ExpressionEntryActive &&
                                (!PreviousExpressionEntryActive ||
                                 (TokenCount != PreviousTokenCount));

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

      always @(*) begin
          ExpressionRow = {20{8'b00100000}};
          FirstVisibleToken = 6'b000000;

          if (TokenCount > 6'b010100)
              FirstVisibleToken = TokenCount - 6'b010100;

          for (ColumnIndex = 0; ColumnIndex < 20; ColumnIndex = ColumnIndex + 1) begin
              VisibleTokenIndex = FirstVisibleToken + ColumnIndex;

              if (VisibleTokenIndex < TokenCount)
                  ExpressionRow[(ColumnIndex * 8) +: 8] =
                      TokenCharacter(ExpressionTokens[(VisibleTokenIndex * 5) +: 5]);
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
                                         .ResultValid(ArithmeticResultValid), .ArithmeticDone(ArithmeticDone),
                                         .ArithmeticError(ArithmeticError), .TextBusy(LCDTextBusy), .TextDone(LCDTextDone),
                                         .TextError(LCDTextError), .TextStart(LCDTextStart),.ExpressionUpdate(ExpressionUpdate), 
                                         .ExpressionRow(ExpressionRow), .TextInitialize(LCDTextInitialize), .TextRS(LCDTextRS), 
                                         .TextData(LCDTextData), .Busy(LCDBusy), .Initialized(LCDInitialized), .Done(LCDDone), 
                                         .Error(LCDError));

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

      assign CombinedArithmeticError = ArithmeticError | InterfaceError | EncodingError | LCDError;

      ModeOperationIndicators ModeOperationIndicatorsInstance (.reset(SystemReset), .ArithmeticMode(ActiveNumericalMode),
                                                               .ArithmeticOperation(ActiveOperation),
                                                               .CalculationBusy(ArithmeticBusy), .CalculationDone(ArithmeticDone),
                                                               .ArithmeticError(CombinedArithmeticError), .Overflow(EvaluatorOverflow),
                                                               .KeypadActivity(KeyPressed), .DisplayActivity(LCDBusy),
                                                               .NegativeIndicator(1'b0), .LEDs(LEDs));
endmodule