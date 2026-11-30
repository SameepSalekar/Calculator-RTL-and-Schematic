`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/26/2026 04:27:18 PM
// Design Name: 
// Module Name: FP16ArithmeticEngine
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

`include "FP16Definitions.vh"

module FP16ArithmeticEngine( input wire clk,
                             input wire reset,
                             input wire Start,
                             input wire Clear,
                             input wire [`FP16_OPERATION_WIDTH - 1:0] Operation,
                             input wire [`FP16_WIDTH - 1:0] OperandA,
                             input wire [`FP16_WIDTH - 1:0] OperandB,
                             output reg [`FP16_WIDTH - 1:0] Result,
                             output reg [31:0] WideResult,
                             output reg Busy,
                             output reg Done,
                             output reg InvalidOperation,
                             output reg DivideByZero,
                             output reg Overflow,
                             output reg Underflow,
                             output reg Inexact,
                             output reg [`FP16_EXCEPTION_WIDTH - 1:0] ExceptionVector,
                             output reg Greater,
                             output reg Equal,
                             output reg Lesser,
                             output reg Unordered );

      wire [`FP16_WIDTH - 1:0] SequentialMultiplierResult;
      wire SequentialMultiplierBusy;
      wire SequentialMultiplierDone;
      wire SequentialMultiplierInvalidOperation;
      wire SequentialMultiplierOverflow;
      wire SequentialMultiplierUnderflow;
      wire SequentialMultiplierInexact;
      wire [`FP16_EXCEPTION_WIDTH - 1:0] SequentialMultiplierExceptionVector;

      wire ComparatorGreater;
      wire ComparatorEqual;
      wire ComparatorLesser;
      wire ComparatorUnordered;
      wire ComparatorInvalidOperation;

      wire WideAccumulatorEnable;
      wire WideAccumulatorReset;
      wire [31:0] WideAccumulatorSum;
      wire WideAccumulatorInvalidOperation;
      wire WideAccumulatorOverflow;
      wire WideAccumulatorUnderflow;
      wire WideAccumulatorInexact;
      wire [`FP16_EXCEPTION_WIDTH - 1:0] WideAccumulatorExceptionVector;

      wire DividerStart;
      wire [`FP16_WIDTH - 1:0] DividerResult;
      wire DividerBusy;
      wire DividerDone;
      wire DividerInvalidOperation;
      wire DividerDivideByZero;
      wire DividerOverflow;
      wire DividerUnderflow;
      wire DividerInexact;
      wire [`FP16_EXCEPTION_WIDTH - 1:0] DividerExceptionVector;

      wire SquareRootStart;
      wire [`FP16_WIDTH - 1:0] SquareRootResult;
      wire SquareRootBusy;
      wire SquareRootDone;
      wire SquareRootInvalidOperation;
      wire SquareRootOverflow;
      wire SquareRootUnderflow;
      wire SquareRootInexact;
      wire [`FP16_EXCEPTION_WIDTH - 1:0] SquareRootExceptionVector;

      wire RunningProductStart;
      wire RunningProductClear;
      wire [`FP16_WIDTH - 1:0] RunningProductResult;
      wire RunningProductBusy;
      wire RunningProductDone;
      wire RunningProductInvalidOperation;
      wire RunningProductOverflow;
      wire RunningProductUnderflow;
      wire RunningProductInexact;
      wire [`FP16_EXCEPTION_WIDTH - 1:0] RunningProductExceptionVector;

      wire IterativeReset = reset || Clear;

      localparam [2:0] IDLE = 0;
      localparam [2:0] START_ADD = 1;
      localparam [2:0] WAIT_ADD = 2;
      localparam [2:0] START_MUL = 3;
      localparam [2:0] WAIT_MUL = 4;

      reg [2:0] State;
      reg [3:0] ActiveOperation;
      reg [15:0] HeldA;
      reg [15:0] HeldB;
      reg [15:0] Accumulated;
      reg [15:0] MACAccumulated;
      reg [15:0] Product;
      reg [4:0] ProductFlags;
      reg [4:0] TransactionFlags;
      reg [15:0] TransactionResult;
      reg TransactionDone;
      reg WideDone;

      wire TransactionBusy = State != IDLE;
      wire AddDone;
      wire [15:0] AddResult;
      wire [4:0] AddFlags;
      
      wire IsTransaction = Operation == `FP16_OP_ADD || Operation == `FP16_OP_SUBTRACT ||
                           Operation == `FP16_OP_MULTIPLY || Operation == `FP16_OP_SEQUENTIAL_MULTIPLY ||
                           Operation == `FP16_OP_ACCUMULATE || Operation == `FP16_OP_MAC;
                           
      wire IsMAC = ActiveOperation == `FP16_OP_MAC;
      
      wire IsACC = ActiveOperation == `FP16_OP_ACCUMULATE;

      assign WideAccumulatorEnable = Start && Operation == `FP16_OP_WIDE_ACCUMULATE;
      assign WideAccumulatorReset = reset || (Clear && Operation == `FP16_OP_WIDE_ACCUMULATE);

      FP16AddSubClocked AddSubtractUnit (.clk(clk), .reset(IterativeReset), .start(State == START_ADD),
                                        .subtract(ActiveOperation == `FP16_OP_SUBTRACT),
                                        .a(IsMAC ? MACAccumulated : IsACC ? Accumulated : HeldA),
                                        .b(IsMAC ? Product : IsACC ? HeldA : HeldB),
                                        .busy(), .done(AddDone), .result(AddResult), .flags(AddFlags));

      always @(posedge clk) begin
        if (reset) begin
            State <= IDLE;
            TransactionDone <= 0;
            TransactionResult <= 0;
            TransactionFlags <= 0;
            Accumulated <= 0;
            MACAccumulated <= 0;
            WideDone <= 0;
        end
        else
            if (Clear) begin
                State <= IDLE;
                TransactionDone <= 0;
                TransactionResult <= 0;
                TransactionFlags <= 0;
                WideDone <= 0;
                if (Operation == `FP16_OP_ACCUMULATE) 
                    Accumulated <= 0;
                if (Operation == `FP16_OP_MAC) 
                    MACAccumulated <= 0;
            end
            else
            begin
                WideDone <= WideAccumulatorEnable;
                TransactionDone <= 0;

                case (State)
                    IDLE: if (Start && IsTransaction) begin
                        HeldA <= OperandA;
                        HeldB <= OperandB;
                        ActiveOperation <= Operation;
                        State <= (Operation == `FP16_OP_MULTIPLY ||
                                  Operation == `FP16_OP_SEQUENTIAL_MULTIPLY ||
                                  Operation == `FP16_OP_MAC) ? START_MUL : START_ADD;
                    end

                    START_ADD: State <= WAIT_ADD;

                    WAIT_ADD: if (AddDone) begin
                        TransactionResult <= AddResult;
                        TransactionFlags <= AddFlags | (IsMAC ? ProductFlags : 5'b0);
                        if (IsACC) 
                            Accumulated <= AddResult;
                        if (IsMAC) 
                            MACAccumulated <= AddResult;
                        TransactionDone <= 1;
                        State <= IDLE;
                    end

                    START_MUL: State <= WAIT_MUL;

                    WAIT_MUL: if (SequentialMultiplierDone) begin
                        if (IsMAC) begin
                            Product <= SequentialMultiplierResult;
                            ProductFlags <= SequentialMultiplierExceptionVector;
                            State <= START_ADD;
                        end
                        else
                        begin
                            TransactionResult <= SequentialMultiplierResult;
                            TransactionFlags <= SequentialMultiplierExceptionVector;
                            TransactionDone <= 1;
                            State <= IDLE;
                        end
                    end

                    default: State <= IDLE;
                endcase
            end
      end

      assign DividerStart = Start && (Operation == `FP16_OP_DIVIDE) && ~DividerBusy;
      assign SquareRootStart = Start && (Operation == `FP16_OP_SQUARE_ROOT) && ~SquareRootBusy;
      assign RunningProductStart = Start && (Operation == `FP16_OP_RUNNING_PRODUCT) && ~RunningProductBusy;
      assign RunningProductClear = Clear && (Operation == `FP16_OP_RUNNING_PRODUCT);

      FP16SequentialMultiplier SequentialMultiplierUnit (.clk(clk), .reset(IterativeReset), .START(State == START_MUL),
                                                         .OperandA(HeldA), .OperandB(HeldB),
                                                         .Result(SequentialMultiplierResult), .BUSY(SequentialMultiplierBusy),
                                                         .DONE(SequentialMultiplierDone),
                                                         .InvalidOperation(SequentialMultiplierInvalidOperation),
                                                         .Overflow(SequentialMultiplierOverflow),
                                                         .Underflow(SequentialMultiplierUnderflow),
                                                         .Inexact(SequentialMultiplierInexact),
                                                         .ExceptionVector(SequentialMultiplierExceptionVector));

      FP16Comparator ComparatorUnit (.OperandA(OperandA), .OperandB(OperandB), .Greater(ComparatorGreater), 
                                     .Equal(ComparatorEqual), .Lesser(ComparatorLesser), .Unordered(ComparatorUnordered),
                                     .InvalidOperation(ComparatorInvalidOperation));

      FP16WideAccumulator WideAccumulatorUnit (.clk(clk), .reset(WideAccumulatorReset), .Clear(1'b0),
                                               .enable(WideAccumulatorEnable), .X(OperandA), .Sum(WideAccumulatorSum),
                                               .InvalidOperation(WideAccumulatorInvalidOperation),
                                               .Overflow(WideAccumulatorOverflow), .Underflow(WideAccumulatorUnderflow),
                                               .Inexact(WideAccumulatorInexact),
                                               .ExceptionVector(WideAccumulatorExceptionVector));

      FP16Divider DividerUnit (.clk(clk), .reset(IterativeReset), .START(DividerStart), .OperandA(OperandA), .OperandB(OperandB), 
                               .Result(DividerResult), .BUSY(DividerBusy), .DONE(DividerDone), 
                               .InvalidOperation(DividerInvalidOperation), .DivideByZero(DividerDivideByZero),
                               .Overflow(DividerOverflow), .Underflow(DividerUnderflow), .Inexact(DividerInexact), 
                               .ExceptionVector(DividerExceptionVector));

      FP16SquareRoot SquareRootUnit (.clk(clk), .reset(IterativeReset), .START(SquareRootStart),
                                     .Radicand(OperandA), .Result(SquareRootResult),
                                     .BUSY(SquareRootBusy), .DONE(SquareRootDone),
                                     .InvalidOperation(SquareRootInvalidOperation),
                                     .Overflow(SquareRootOverflow), .Underflow(SquareRootUnderflow),
                                     .Inexact(SquareRootInexact), .ExceptionVector(SquareRootExceptionVector));

      FP16RunningProduct RunningProductUnit (.clk(clk), .reset(reset), .Start(RunningProductStart), 
                                             .Clear(RunningProductClear), .OperandIn(OperandA), 
                                             .RunningProduct(RunningProductResult), .Busy(RunningProductBusy), 
                                             .Done(RunningProductDone), .InvalidOperation(RunningProductInvalidOperation),
                                             .Overflow(RunningProductOverflow), .Underflow(RunningProductUnderflow),
                                             .Inexact(RunningProductInexact), .ExceptionVector(RunningProductExceptionVector));

      always @(*) begin
        Result = `FP16_POSITIVE_ZERO;
        WideResult = 32'b0;
        Busy = 1'b0;
        Done = 1'b0;
        InvalidOperation = 1'b0;
        DivideByZero = 1'b0;
        Overflow = 1'b0;
        Underflow = 1'b0;
        Inexact = 1'b0;
        ExceptionVector = `FP16_NO_EXCEPTIONS;
        Greater = 1'b0;
        Equal = 1'b0;
        Lesser = 1'b0;
        Unordered = 1'b0;

        case (Operation)
            `FP16_OP_ADD, `FP16_OP_SUBTRACT, `FP16_OP_MULTIPLY, `FP16_OP_SEQUENTIAL_MULTIPLY, `FP16_OP_ACCUMULATE, `FP16_OP_MAC: begin
                Result = TransactionResult;
                Busy = TransactionBusy;
                Done = TransactionDone && !reset && !Clear;
                ExceptionVector = TransactionFlags;
                {InvalidOperation, DivideByZero, Overflow, Underflow, Inexact} = TransactionFlags;
            end

            `FP16_OP_COMPARE: begin
                Greater = ComparatorGreater;
                Equal = ComparatorEqual;
                Lesser = ComparatorLesser;
                Unordered = ComparatorUnordered;
                InvalidOperation = ComparatorInvalidOperation;
                Result[0] = ComparatorLesser;
                Result[1] = ComparatorEqual;
                Result[2] = ComparatorGreater;
                Result[3] = ComparatorUnordered;
                ExceptionVector[`FP16_EXCEPTION_INVALID_BIT] = ComparatorInvalidOperation;
                Done = Start;
            end

            `FP16_OP_WIDE_ACCUMULATE: begin
                WideResult = WideAccumulatorSum;
                Done = WideDone && !reset && !Clear;
                InvalidOperation = WideAccumulatorInvalidOperation;
                Overflow = WideAccumulatorOverflow;
                Underflow = WideAccumulatorUnderflow;
                Inexact = WideAccumulatorInexact;
                ExceptionVector = WideAccumulatorExceptionVector;
            end

            `FP16_OP_DIVIDE: begin
                Result = DividerResult;
                Busy = DividerBusy;
                Done = DividerDone;
                InvalidOperation = DividerInvalidOperation;
                DivideByZero = DividerDivideByZero;
                Overflow = DividerOverflow;
                Underflow = DividerUnderflow;
                Inexact = DividerInexact;
                ExceptionVector = DividerExceptionVector;
            end

            `FP16_OP_SQUARE_ROOT: begin
                Result = SquareRootResult;
                Busy = SquareRootBusy;
                Done = SquareRootDone;
                InvalidOperation = SquareRootInvalidOperation;
                Overflow = SquareRootOverflow;
                Underflow = SquareRootUnderflow;
                Inexact = SquareRootInexact;
                ExceptionVector = SquareRootExceptionVector;
            end

            `FP16_OP_RUNNING_PRODUCT: begin
                Result = RunningProductResult;
                Busy = RunningProductBusy;
                Done = RunningProductDone;
                InvalidOperation = RunningProductInvalidOperation;
                Overflow = RunningProductOverflow;
                Underflow = RunningProductUnderflow;
                Inexact = RunningProductInexact;
                ExceptionVector = RunningProductExceptionVector;
            end

            default: begin
                Result = `FP16_POSITIVE_ZERO;
                WideResult = 32'b0;
            end
        endcase
      end
endmodule