`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/07/2026 03:09:01 PM
// Design Name: 
// Module Name: ProteusArithmeticCore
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

`include "ArithmeticDefinitions.vh"
`include "FP16Definitions.vh"

module ProteusArithmeticCore
#(parameter WIDTH = 8,
  parameter FRACTIONAL_BITS = 4,
  parameter RESULT_WIDTH = 32)
( input wire clk,
  input wire reset,
  input wire Start,
  input wire Clear,
  input wire [15:0] OperandAIn,
  input wire [15:0] OperandBIn,
  input wire [`ARITHMETIC_OPERATION_WIDTH - 1:0] OperationIn,
  input wire [`NUMERICAL_MODE_WIDTH - 1:0] NumericalModeIn,
  input wire SignedModeIn,
  output wire [RESULT_WIDTH - 1:0] Result,
  output wire ResultValid,
  output wire Busy,
  output wire Done,
  output wire ArithmeticError,
  output wire InvalidOperation,
  output wire DivideByZero, 
  output wire Overflow,
  output wire Underflow,
  output wire Inexact,
  output wire [`FP16_EXCEPTION_WIDTH - 1:0] ExceptionVector,
  output wire ErrorValid,
  output wire AnyError,
  output wire ZeroFlag,
  output wire NegativeFlag,
  output wire CarryFlag,
  output wire Greater,
  output wire Equal,
  output wire Lesser,
  output wire Unordered);
  
      localparam OP_ADD = 4'b0000;
      localparam OP_SUBTRACT = 4'b0001;
      localparam OP_COMPARE = 4'b0010;
      localparam OP_MULTIPLY = 4'b0011;
      localparam OP_SEQUENTIAL_MULTIPLY = 4'b0100;
      localparam OP_ACCUMULATE = 4'b0101;
      localparam OP_WIDE_ACCUMULATE = 4'b0110;
      localparam OP_MAC = 4'b0111;
      localparam OP_DIVIDE = 4'b1000;
      localparam OP_SQUARE_ROOT = 4'b1001;
      localparam OP_RUNNING_PRODUCT = 4'b1010;
      
      wire [15:0] OperandA;
      wire [15:0] OperandB;
      wire [`ARITHMETIC_OPERATION_WIDTH - 1:0] Operation;
      wire [`NUMERICAL_MODE_WIDTH - 1:0] NumericalMode;
      wire SignedMode;
      wire RequestValid;
      
      wire CaptureRequest;
      wire ClearRequest;
      wire EngineStart;
      wire EngineClear;
      wire CaptureResult;
      wire CaptureStatus;
      wire ClearResult;
      wire ClearStatus;
      wire EngineBusy;
      wire EngineDone;
      
      reg PendingStart;
      
      reg ZeroFlagRegister;
      reg NegativeFlagRegister;
      reg CarryFlagRegister;
      reg GreaterRegister;
      reg EqualRegister;
      reg LesserRegister;
      reg UnorderedRegister;
      
      reg [3:0] IntegerOperation;
      reg [3:0] FixedPointOperation;
      reg OperationSupported;
      
      wire IntegerStart;
      wire FixedPointStart;
      wire FP16Start;
      
      wire [(2 * WIDTH) - 1:0] IntegerResult;
      wire [(2 * WIDTH) - 1:0] FixedPointResult;
      wire [15:0] FP16Result;
      wire [31:0] FP16WideResult;
      
      wire IntegerBusy;
      wire IntegerDone;
      wire IntegerError;
      wire IntegerZero;
      wire IntegerNegative;
      wire IntegerCarry;
      wire IntegerOverflow;
      wire IntegerGreater;
      wire IntegerEqual;
      wire IntegerLesser;
      
      wire FixedPointBusy;
      wire FixedPointDone;
      wire FixedPointError;
      wire FixedPointZero;
      wire FixedPointNegative;
      wire FixedPointCarry;
      wire FixedPointOverflow;
      wire FixedPointGreater;
      wire FixedPointEqual;
      wire FixedPointLesser;
      
      wire FP16Busy;
      wire FP16Done;
      wire FP16Invalid;
      wire FP16DivideByZero;
      wire FP16Overflow;
      wire FP16Underflow;
      wire FP16Inexact;
      wire [`FP16_EXCEPTION_WIDTH - 1:0] FP16Exceptions;
      wire FP16Greater;
      wire FP16Equal;
      wire FP16Lesser;
      wire FP16Unordered;
      
      reg [RESULT_WIDTH - 1:0] SelectedResult;
      reg SelectedBusy;
      reg SelectedDone;
      reg SelectedError;
      reg SelectedOverflow;
      reg [`FP16_EXCEPTION_WIDTH - 1:0] SelectedExceptions;
      
      reg SelectedZero;
      reg SelectedNegative;
      reg SelectedCarry;
      reg SelectedGreater;
      reg SelectedEqual;
      reg SelectedLesser;
      reg SelectedUnordered;
      
      assign CaptureRequest = Start && ~Busy && ~RequestValid && ~Clear && ~PendingStart;
      
      always@(*)begin
        IntegerOperation = 4'b0000;
        FixedPointOperation = 4'b0000;
        OperationSupported = 1'b1;
        
        case (NumericalMode)
            
            `MODE_INTEGER: begin
                case(Operation)
                    OP_ADD: IntegerOperation = 4'b0000;
                    OP_SUBTRACT: IntegerOperation = 4'b0001;
                    OP_COMPARE: IntegerOperation = 4'b0010;
                    OP_MULTIPLY: IntegerOperation = 4'b0011;
                    OP_SEQUENTIAL_MULTIPLY: IntegerOperation = 4'b0100;
                    OP_ACCUMULATE: IntegerOperation = 4'b0111;
                    OP_WIDE_ACCUMULATE: IntegerOperation = 4'b1000;
                    OP_MAC: IntegerOperation = 4'b1001;
                    OP_DIVIDE: IntegerOperation = 4'b0101;
                    OP_SQUARE_ROOT: IntegerOperation = 4'b0110;
                    OP_RUNNING_PRODUCT: IntegerOperation = 4'b1010;
                    default: OperationSupported = 1'b0; 
                endcase
             end
             
            `MODE_FIXED_POINT: begin
                case (Operation)
                    OP_ADD: FixedPointOperation = 4'b0000;
                    OP_SUBTRACT: FixedPointOperation = 4'b0001;
                    OP_COMPARE: FixedPointOperation = 4'b0010;
                    OP_MULTIPLY: FixedPointOperation = 4'b0011;
                    OP_SEQUENTIAL_MULTIPLY: FixedPointOperation = 4'b0100;
                    OP_ACCUMULATE: FixedPointOperation = 4'b0111;
                    OP_MAC: FixedPointOperation = 4'b1001;
                    OP_DIVIDE: FixedPointOperation = 4'b0101;
                    OP_SQUARE_ROOT: FixedPointOperation = 4'b0110;
                    OP_RUNNING_PRODUCT: FixedPointOperation = 4'b1010;
                    default: OperationSupported = 1'b0;
                endcase
            end
            
            `MODE_FP16: begin
                if (Operation > OP_RUNNING_PRODUCT) begin
                    OperationSupported = 1'b0;
                end
            end
            
            default: begin
                OperationSupported = 1'b0;
            end
                
        endcase
      end
      
      always@(posedge clk) begin
        if (reset) begin
            PendingStart <= 1'b0;
        end
        else
            if (Clear) begin
                PendingStart <= 1'b0;
            end
            else
            begin
                if (CaptureRequest) begin
                    PendingStart <= 1'b1;
                end 
                else
                    if (PendingStart && RequestValid) begin
                        PendingStart <= 1'b0;
                    end
            end
      end
      
      ArithmeticRequestRegister #(.OPERAND_WIDTH(16))
      RequestRegister (.clk(clk), .reset(reset), .CaptureRequest(CaptureRequest), .ClearRequest(ClearRequest),
                       .OperandAIn(OperandAIn), .OperandBIn(OperandBIn), .OperationIn(OperationIn), 
                       .NumericalModeIn(NumericalModeIn), .SignedModeIn(SignedModeIn), .RequestValid(RequestValid),
                       .OperandA(OperandA), .OperandB(OperandB), .Operation(Operation), .NumericalMode(NumericalMode),
                       .SignedMode(SignedMode));
                       
      ArithmeticExecutionController ExecutionController (.clk(clk), .reset(reset), .Start(PendingStart), .Clear(Clear),
                                                         .RequestValid(RequestValid), .EngineBusy(EngineBusy), 
                                                         .EngineDone(EngineDone), .EngineStart(EngineStart),
                                                         .EngineClear(EngineClear), .CaptureResult(CaptureResult),
                                                         .CaptureStatus(CaptureStatus), .ClearResult(ClearResult), .ClearStatus(ClearStatus),
                                                         .ClearRequest(ClearRequest), .Busy(Busy), .Done(Done));
                                                         
      assign IntegerStart = EngineStart && (NumericalMode == `MODE_INTEGER) && OperationSupported;
      
      assign FixedPointStart = EngineStart && (NumericalMode == `MODE_FIXED_POINT) && OperationSupported;
      
      assign FP16Start = EngineStart && (NumericalMode == `MODE_FP16) && OperationSupported;
      
      IntegerArithmeticEngine #(.WIDTH(WIDTH))
      IntegerEngine (.clk(clk), .reset(reset), .Start(IntegerStart), .Clear(EngineClear), .Operation(IntegerOperation),
                     .SignedMode(SignedMode), .OperandA(OperandA[WIDTH - 1:0]), .OperandB(OperandB[WIDTH - 1:0]),
                     .Result(IntegerResult), .Busy(IntegerBusy), .Done(IntegerDone), .Error(IntegerError),
                     .ZeroFlag(IntegerZero), .NegativeFlag(IntegerNegative), .CarryFlag(IntegerCarry), 
                     .OverflowFlag(IntegerOverflow), .Greater(IntegerGreater), .Equal(IntegerEqual), .Lesser(IntegerLesser));
     
      FixedPointArithmeticEngine #(.WIDTH(WIDTH), .FRACTIONAL_BITS(FRACTIONAL_BITS))
      FixedPointEngine (.clk(clk), .reset(reset), .Start(FixedPointStart), .Clear(EngineClear), .Operation(FixedPointOperation),
                       .SignedMode(SignedMode), .OperandA(OperandA[WIDTH - 1:0]), .OperandB(OperandB[WIDTH - 1:0]),
                       .Result(FixedPointResult), .Busy(FixedPointBusy), .Done(FixedPointDone), .Error(FixedPointError),
                       .ZeroFlag(FixedPointZero), .NegativeFlag(FixedPointNegative), .CarryFlag(FixedPointCarry),
                       .OverflowFlag(FixedPointOverflow), .Greater(FixedPointGreater), .Equal(FixedPointEqual),
                       .Lesser(FixedPointLesser));
     
      FP16ArithmeticEngine FP16Engine (.clk(clk), .reset(reset), .Start(FP16Start), .Clear(EngineClear), 
                                      .Operation(Operation), .OperandA(OperandA), .OperandB(OperandB), .Result(FP16Result), 
                                      .WideResult(FP16WideResult), .Busy(FP16Busy), .Done(FP16Done),
                                      .InvalidOperation(FP16Invalid), .DivideByZero(FP16DivideByZero),
                                      .Overflow(FP16Overflow), .Underflow(FP16Underflow), .Inexact(FP16Inexact),
                                      .ExceptionVector(FP16Exceptions), .Greater(FP16Greater), .Equal(FP16Equal),
                                      .Lesser(FP16Lesser), .Unordered(FP16Unordered));
                                      
      always @(*) begin
        SelectedResult = {RESULT_WIDTH{1'b0}};
        SelectedBusy = 1'b0;
        SelectedDone = 1'b0;
        SelectedError = 1'b0;
        SelectedOverflow = 1'b0;
        SelectedExceptions = `FP16_NO_EXCEPTIONS;
        
        SelectedZero = 1'b0;
        SelectedNegative = 1'b0;
        SelectedCarry = 1'b0;
        SelectedGreater = 1'b0;
        SelectedEqual = 1'b0;
        SelectedLesser = 1'b0;
        SelectedUnordered = 1'b0;
        
        if (OperationSupported) begin
            case (NumericalMode)
                
                `MODE_INTEGER: begin
                    SelectedResult = {{(RESULT_WIDTH - (2 * WIDTH)){1'b0}}, IntegerResult};
                    SelectedBusy = IntegerBusy;
                    SelectedDone = IntegerDone;
                    SelectedError = IntegerError;
                    SelectedOverflow = IntegerOverflow;
                    SelectedZero = IntegerZero;
                    SelectedNegative = IntegerNegative;
                    SelectedCarry = IntegerCarry;
                    SelectedGreater = IntegerGreater;
                    SelectedEqual = IntegerEqual;
                    SelectedLesser = IntegerLesser;
                end
                
                `MODE_FIXED_POINT: begin
                    SelectedResult = {{(RESULT_WIDTH - (2 * WIDTH)){1'b0}}, FixedPointResult};
                    SelectedBusy = FixedPointBusy;
                    SelectedDone = FixedPointDone;
                    SelectedError = FixedPointError;
                    SelectedOverflow = FixedPointOverflow;
                    SelectedZero = FixedPointZero;
                    SelectedNegative = FixedPointNegative;
                    SelectedCarry = FixedPointCarry;
                    SelectedGreater = FixedPointGreater;
                    SelectedEqual = FixedPointEqual;
                    SelectedLesser = FixedPointLesser;
                end
                
                `MODE_FP16: begin
                    if (Operation == OP_WIDE_ACCUMULATE) begin
                        SelectedResult = FP16WideResult;
                    end
                    else
                    begin
                        SelectedResult = {{(RESULT_WIDTH - 16){1'b0}}, FP16Result};
                    end
                    SelectedBusy = FP16Busy;
                    SelectedDone = FP16Done;
                    SelectedExceptions = FP16Exceptions;
                    SelectedGreater = FP16Greater;
                    SelectedEqual = FP16Equal;
                    SelectedLesser = FP16Lesser;
                    SelectedUnordered = FP16Unordered;     
                end
                
                default: begin
                    SelectedError = 1'b1;
                end
            endcase
        end
        else
        begin
            SelectedDone = EngineStart;
            SelectedError = 1'b1;
        end    
      end
      
      assign EngineBusy = SelectedBusy;
      assign EngineDone = SelectedDone;
      
      ArithmeticResultRegister #(.RESULT_WIDTH(RESULT_WIDTH))
      ResultRegister (.clk(clk), .reset(reset), .CaptureResult(CaptureResult), .ClearResult(ClearResult), 
                      .ResultIn(SelectedResult), .Result(Result), .ResultValid(ResultValid));
                      
      ArithmeticErrorStatus #(.EXCEPTION_WIDTH(`FP16_EXCEPTION_WIDTH))
      ErrorStatusRegister (.clk(clk), .reset(reset), .CaptureStatus(CaptureStatus), .ClearStatus(ClearStatus), 
                           .ArithmeticErrorIn(SelectedError), .OverflowIn(SelectedOverflow), 
                           .ExceptionVectorIn(SelectedExceptions), .ArithmeticError(ArithmeticError),
                           .InvalidOperation(InvalidOperation), .DivideByZero(DivideByZero), .Overflow(Overflow),
                           .Underflow(Underflow), .Inexact(Inexact), .ExceptionVector(ExceptionVector),
                           .ErrorValid(ErrorValid), .AnyError(AnyError));
      
      always @(posedge clk) begin
        if (reset || Clear || ClearStatus) begin
            ZeroFlagRegister <= 1'b0;
            NegativeFlagRegister <= 1'b0;
            CarryFlagRegister <= 1'b0;
            GreaterRegister <= 1'b0;
            EqualRegister <= 1'b0;
            LesserRegister <= 1'b0;
            UnorderedRegister <= 1'b0;
        end
        else
            if (CaptureStatus) begin
                ZeroFlagRegister <= SelectedZero;
                NegativeFlagRegister <= SelectedNegative;
                CarryFlagRegister <= SelectedCarry;
                GreaterRegister <= SelectedGreater;
                EqualRegister <= SelectedEqual;
                LesserRegister <= SelectedLesser;
                UnorderedRegister <= SelectedUnordered;
            end
      end
      
      assign ZeroFlag = ZeroFlagRegister;
      assign NegativeFlag = NegativeFlagRegister;
      assign CarryFlag = CarryFlagRegister;
      assign Greater = GreaterRegister;
      assign Equal = EqualRegister;
      assign Lesser = LesserRegister;
      assign Unordered = UnorderedRegister;
      
endmodule