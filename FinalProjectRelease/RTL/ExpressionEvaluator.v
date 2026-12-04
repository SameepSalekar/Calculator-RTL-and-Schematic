`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/27/2026 01:22:37 AM
// Design Name: 
// Module Name: ExpressionEvaluator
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


module ExpressionEvaluator
#(parameter WIDTH = 8,
  parameter FRACTIONAL_BITS = 4,
  parameter RESULT_WIDTH = 32)
( input wire clk,
  input wire reset,
  input wire Clear,
  input wire Start,
  input wire [159:0] ExpressionTokens,
  input wire [5:0] TokenCount,
  input wire [1:0] NumericalMode,
  input wire SignedMode,
  input wire [RESULT_WIDTH - 1:0] CoreResult,
  input wire CoreResultValid,
  input wire CoreBusy,
  input wire CoreDone,
  input wire CoreError,
  input wire CoreOverflow,
  input wire CoreGreater,
  input wire CoreEqual,
  input wire CoreLesser,
  input wire CoreUnordered,
  output wire CoreStart,
  output reg [3:0] CoreOperation,
  output wire [15:0] CoreOperandA,
  output wire [15:0] CoreOperandB,
  output reg [RESULT_WIDTH - 1:0] Result,
  output reg ResultValid,
  output wire Busy,
  output reg Done,
  output reg Error,
  output reg EncodingError,
  output reg Overflow,
  output reg ResultIsComparison);

    // Evaluator State Definitions

    localparam [3:0] STATE_IDLE = 4'b0000;
    localparam [3:0] STATE_SCAN = 4'b0001;
    localparam [3:0] STATE_NUMBER = 4'b0010;
    localparam [3:0] STATE_CONVERT = 4'b0011;
    localparam [3:0] STATE_WAIT_CONVERSION = 4'b0100;
    localparam [3:0] STATE_ISSUE = 4'b0101;
    localparam [3:0] STATE_WAIT_CORE = 4'b0110;
    localparam [3:0] STATE_COMPLETE = 4'b0111;
    localparam [3:0] STATE_ERROR = 4'b1000;

    // These token values match UserInterfaceController.

    localparam [4:0] TOKEN_DECIMAL_POINT = 5'b01010;
    localparam [4:0] TOKEN_ADD = 5'b01011;
    localparam [4:0] TOKEN_SUBTRACT = 5'b01100;
    localparam [4:0] TOKEN_MULTIPLY = 5'b01101;
    localparam [4:0] TOKEN_DIVIDE = 5'b01110;
    localparam [4:0] TOKEN_OPEN_PAREN = 5'b01111;
    localparam [4:0] TOKEN_CLOSE_PAREN = 5'b10000;
    localparam [4:0] TOKEN_GREATER_THAN = 5'b10001;
    localparam [4:0] TOKEN_LESS_THAN = 5'b10010;
    localparam [4:0] TOKEN_SQUARE_ROOT = 5'b10011;

    // These operation codes match ProteusArithmeticCore.

    localparam [3:0] OP_ADD = 4'b0000;
    localparam [3:0] OP_SUBTRACT = 4'b0001;
    localparam [3:0] OP_COMPARE = 4'b0010;
    localparam [3:0] OP_MULTIPLY = 4'b0011;
    localparam [3:0] OP_DIVIDE = 4'b1000;
    localparam [3:0] OP_SQUARE_ROOT = 4'b1001;

    localparam [1:0] MODE_INTEGER = 2'b00;
    localparam [1:0] MODE_FP16 = 2'b10;
    localparam [1:0] MODE_RESERVED = 2'b11;

    localparam [2:0] MAX_OPERANDS = 3'b110;
    localparam [1:0] MAX_PAREN_PAIRS = 2'b11;
    localparam [5:0] MAX_TOKENS = 6'b100000;
    localparam [4:0] MAX_LITERAL_TOKENS = 5'b10000;

    reg [3:0] CurrentState;
    reg [3:0] NextState;

    reg [159:0] HeldTokens;
    reg [5:0] HeldTokenCount;
    reg [5:0] TokenIndex;
    reg [1:0] HeldNumericalMode;
    reg HeldSignedMode;

    reg [15:0] ValueStack [0:5];
    reg [4:0] OperatorStack [0:31];

    reg [2:0] ValueCount;
    reg [5:0] OperatorCount;
    reg [2:0] OperandCount;
    reg [1:0] ParenthesisDepth;
    reg [1:0] ParenthesisPairs;
    reg ComparisonSeen;
    reg ExpectOperand;

    reg [63:0] LiteralBuffer;
    reg [4:0] LiteralLength;
    reg LiteralNegative;

    reg PushOperator;
    reg CloseParenthesis;
    reg BeginLiteral;

    wire EndOfExpression;
    wire [7:0] TokenBitOffset;
    wire [4:0] CurrentToken;
    wire [4:0] TopOperator;
    wire [15:0] TopValue;
    wire [15:0] PreviousValue;
    wire NumberToken;
    wire ComparisonToken;
    wire BinaryOperatorToken;
    wire UnaryReduction;
    wire ComparisonReduction;
    wire ReductionReady;

    wire ConversionStart;
    wire ConversionDone;
    wire [15:0] ConvertedOperand;
    wire ConversionValid;
    wire ConversionError;
    wire ConversionOverflow;

    wire [WIDTH - 1:0] NarrowResult;
    wire [15:0] ReductionResult;
    wire IntegerProductOverflow;
    wire ReductionError;

    assign EndOfExpression = (TokenIndex >= HeldTokenCount);

    // Each expression token occupies five bits.
    // An eight-bit offset supports all thirty-two token positions.

    assign TokenBitOffset = {2'b00, TokenIndex} * 8'b00000101;
    assign CurrentToken = EndOfExpression ? 5'b00000 : HeldTokens[TokenBitOffset +: 5];

    assign TopOperator = (OperatorCount != 6'b000000) ? OperatorStack[OperatorCount - 1'b1] : TOKEN_OPEN_PAREN;
    assign TopValue = (ValueCount != 3'b000) ? ValueStack[ValueCount - 1'b1] : 16'b0;
    assign PreviousValue = (ValueCount >= 3'b010) ? ValueStack[ValueCount - 3'b010] : 16'b0;

    assign NumberToken = (CurrentToken <= 5'b01001) || (CurrentToken == TOKEN_DECIMAL_POINT);
    assign ComparisonToken = (CurrentToken == TOKEN_GREATER_THAN) || (CurrentToken == TOKEN_LESS_THAN);
    assign BinaryOperatorToken = ComparisonToken || (CurrentToken == TOKEN_ADD) || (CurrentToken == TOKEN_SUBTRACT) || (CurrentToken == TOKEN_MULTIPLY) || (CurrentToken == TOKEN_DIVIDE);

    assign UnaryReduction = (TopOperator == TOKEN_SQUARE_ROOT);
    assign ComparisonReduction = (TopOperator == TOKEN_GREATER_THAN) || (TopOperator == TOKEN_LESS_THAN);
    assign ReductionReady = (OperatorCount != 6'b000000) && (TopOperator != TOKEN_OPEN_PAREN) && (UnaryReduction ? (ValueCount >= 3'b001) : (ValueCount >= 3'b010));

    assign Busy = (CurrentState != STATE_IDLE);
    assign ConversionStart = (CurrentState == STATE_CONVERT) && !reset && !Clear;
    assign CoreStart = (CurrentState == STATE_ISSUE) && ReductionReady && !CoreBusy && !reset && !Clear;

    assign CoreOperandA = UnaryReduction ? TopValue : PreviousValue;
    assign CoreOperandB = UnaryReduction ? 16'b0 : TopValue;

    // Integer multiplication returns a full-width product.

    assign NarrowResult = CoreResult[WIDTH - 1:0];
    assign IntegerProductOverflow = (HeldNumericalMode == MODE_INTEGER) && (TopOperator == TOKEN_MULTIPLY) && (CoreResult[(2 * WIDTH) - 1:WIDTH] != {WIDTH{HeldSignedMode && NarrowResult[WIDTH - 1]}});

    // Keep only the operand field for chained operations.

    assign ReductionResult = ComparisonReduction ? {15'b0, !CoreUnordered && !CoreEqual && ((TopOperator == TOKEN_GREATER_THAN) ? CoreGreater : CoreLesser)} : ((HeldNumericalMode == MODE_FP16) ? CoreResult[15:0] : {{(16 - WIDTH){1'b0}}, NarrowResult});

    assign ReductionError = !CoreResultValid || CoreError || CoreOverflow || IntegerProductOverflow;

    // Sequential Operand Conversion

    SequentialOperandEntry #(.WIDTH(WIDTH), .FRACTIONAL_BITS(FRACTIONAL_BITS))
    LiteralConverter (.clk(clk), .reset(reset), .cancel(Clear), .start(ConversionStart),
                      .entry_buffer(LiteralBuffer), .entry_length(LiteralLength),
                      .negative_in(LiteralNegative), .mode_in(HeldNumericalMode),
                      .signed_in(HeldSignedMode), .done(ConversionDone), .encoded(ConvertedOperand),
                      .valid(ConversionValid), .error(ConversionError),
                      .overflow(ConversionOverflow), .underflow(), .inexact());

    // Operator Precedence

    function [2:0] OperatorPrecedence;
        input [4:0] OperatorToken;
        begin
            case (OperatorToken)

                TOKEN_SQUARE_ROOT: OperatorPrecedence = 3'b100;

                TOKEN_MULTIPLY, TOKEN_DIVIDE: OperatorPrecedence = 3'b011;

                TOKEN_ADD, TOKEN_SUBTRACT: OperatorPrecedence = 3'b010;

                TOKEN_GREATER_THAN, TOKEN_LESS_THAN: OperatorPrecedence = 3'b001;

                default: OperatorPrecedence = 3'b000;

            endcase
        end
    endfunction

    // Decode the operator at the top of the stack.

    always @(*) begin
        case (TopOperator)

            TOKEN_ADD: CoreOperation = OP_ADD;
            TOKEN_SUBTRACT: CoreOperation = OP_SUBTRACT;
            TOKEN_MULTIPLY: CoreOperation = OP_MULTIPLY;
            TOKEN_DIVIDE: CoreOperation = OP_DIVIDE;
            TOKEN_SQUARE_ROOT: CoreOperation = OP_SQUARE_ROOT;

            TOKEN_GREATER_THAN, TOKEN_LESS_THAN: CoreOperation = OP_COMPARE;

            default: CoreOperation = OP_ADD;

        endcase
    end

    // Combinational Next-State Logic

    always @(*) begin
        NextState = CurrentState;
        PushOperator = 1'b0;
        CloseParenthesis = 1'b0;
        BeginLiteral = 1'b0;

        case (CurrentState)

            STATE_IDLE: begin
                if (Start) begin
                    if ((TokenCount == 6'b000000) || (TokenCount > MAX_TOKENS) || (NumericalMode == MODE_RESERVED))
                        NextState = STATE_ERROR;
                    else
                        NextState = STATE_SCAN;
                end
            end

            STATE_SCAN: begin
                if (EndOfExpression) begin
                    if (ExpectOperand || (ParenthesisDepth != 2'b00))
                        NextState = STATE_ERROR;
                    else
                        if (OperatorCount != 6'b000000)
                            NextState = STATE_ISSUE;
                        else
                            if (ValueCount == 3'b001)
                                NextState = STATE_COMPLETE;
                            else
                                NextState = STATE_ERROR;
                end
                else
                    if (ExpectOperand) begin
                        case (CurrentToken)

                            TOKEN_OPEN_PAREN: begin
                                if (ParenthesisPairs == MAX_PAREN_PAIRS)
                                    NextState = STATE_ERROR;
                                else
                                    PushOperator = 1'b1;
                            end

                            TOKEN_SQUARE_ROOT: begin
                                PushOperator = 1'b1;
                            end

                            default: begin
                                if ((NumberToken || (CurrentToken == TOKEN_SUBTRACT)) && (OperandCount < MAX_OPERANDS)) begin
                                    BeginLiteral = 1'b1;
                                    NextState = STATE_NUMBER;
                                end
                                else
                                    NextState = STATE_ERROR;
                            end

                        endcase
                    end
                    else
                        if (CurrentToken == TOKEN_CLOSE_PAREN) begin
                            if (ParenthesisDepth == 2'b00)
                                NextState = STATE_ERROR;
                            else
                                if (TopOperator == TOKEN_OPEN_PAREN)
                                    CloseParenthesis = 1'b1;
                                else
                                    NextState = STATE_ISSUE;
                        end
                        else
                            if (BinaryOperatorToken) begin
                                if (ComparisonToken && (ComparisonSeen || (ParenthesisDepth != 2'b00)))
                                    NextState = STATE_ERROR;
                                else
                                    if ((OperatorCount != 6'b000000) && (TopOperator != TOKEN_OPEN_PAREN) && (OperatorPrecedence(TopOperator) >= OperatorPrecedence(CurrentToken)))
                                        NextState = STATE_ISSUE;
                                    else
                                        PushOperator = 1'b1;
                            end
                            else
                                NextState = STATE_ERROR;
            end

            STATE_NUMBER: begin
                if (!EndOfExpression && NumberToken) begin
                    if (LiteralLength == MAX_LITERAL_TOKENS)
                        NextState = STATE_ERROR;
                end
                else
                    if (LiteralLength == 5'b00000)
                        NextState = STATE_ERROR;
                    else
                        NextState = STATE_CONVERT;
            end

            STATE_CONVERT: begin
                NextState = STATE_WAIT_CONVERSION;
            end

            STATE_WAIT_CONVERSION: begin
                if (ConversionDone) begin
                    if (!ConversionValid || ConversionError || ConversionOverflow)
                        NextState = STATE_ERROR;
                    else
                        NextState = STATE_SCAN;
                end
            end

            STATE_ISSUE: begin
                if (!ReductionReady)
                    NextState = STATE_ERROR;
                else
                    if (CoreStart)
                        NextState = STATE_WAIT_CORE;
            end

            STATE_WAIT_CORE: begin
                if (CoreDone) begin
                    if (ReductionError)
                        NextState = STATE_ERROR;
                    else
                        NextState = STATE_SCAN;
                end
            end

            STATE_COMPLETE, STATE_ERROR: begin
                NextState = STATE_IDLE;
            end

            default: begin
                NextState = STATE_IDLE;
            end

        endcase
    end

    // Sequential State and Register Updates

    always @(posedge clk) begin
        if (reset || Clear) begin
            CurrentState <= STATE_IDLE;

            HeldTokens <= {160{1'b0}};
            HeldTokenCount <= 6'b000000;
            TokenIndex <= 6'b000000;

            HeldNumericalMode <= MODE_INTEGER;
            HeldSignedMode <= 1'b0;

            ValueCount <= 3'b000;
            OperatorCount <= 6'b000000;
            OperandCount <= 3'b000;

            ParenthesisDepth <= 2'b00;
            ParenthesisPairs <= 2'b00;

            ComparisonSeen <= 1'b0;
            ExpectOperand <= 1'b1;

            LiteralBuffer <= 64'b0;
            LiteralLength <= 5'b00000;
            LiteralNegative <= 1'b0;

            Result <= {RESULT_WIDTH{1'b0}};
            ResultValid <= 1'b0;
            ResultIsComparison <= 1'b0;

            Done <= 1'b0;
            Error <= 1'b0;
            EncodingError <= 1'b0;
            Overflow <= 1'b0;
        end
        else
        begin
            CurrentState <= NextState;
            Done <= 1'b0;

            case (CurrentState)

                STATE_IDLE: begin
                    if (Start) begin
                        HeldTokens <= ExpressionTokens;
                        HeldTokenCount <= TokenCount;
                        TokenIndex <= 6'b000000;

                        HeldNumericalMode <= NumericalMode;
                        HeldSignedMode <= SignedMode;

                        ValueCount <= 3'b000;
                        OperatorCount <= 6'b000000;
                        OperandCount <= 3'b000;

                        ParenthesisDepth <= 2'b00;
                        ParenthesisPairs <= 2'b00;

                        ComparisonSeen <= 1'b0;
                        ExpectOperand <= 1'b1;

                        ResultValid <= 1'b0;
                        ResultIsComparison <= 1'b0;

                        Error <= 1'b0;
                        EncodingError <= 1'b0;
                        Overflow <= 1'b0;
                    end
                end

                STATE_SCAN: begin
                    if (BeginLiteral) begin
                        LiteralBuffer <= 64'b0;
                        LiteralLength <= 5'b00000;
                        LiteralNegative <= (CurrentToken == TOKEN_SUBTRACT);

                        if (CurrentToken == TOKEN_SUBTRACT)
                            TokenIndex <= TokenIndex + 1'b1;
                    end
                    else
                        if (PushOperator) begin
                            OperatorStack[OperatorCount] <= CurrentToken;
                            OperatorCount <= OperatorCount + 1'b1;
                            TokenIndex <= TokenIndex + 1'b1;
                            ExpectOperand <= 1'b1;

                            if (CurrentToken == TOKEN_OPEN_PAREN) begin
                                ParenthesisDepth <= ParenthesisDepth + 1'b1;
                                ParenthesisPairs <= ParenthesisPairs + 1'b1;
                            end

                            if (ComparisonToken)
                                ComparisonSeen <= 1'b1;
                        end
                        else
                            if (CloseParenthesis) begin
                                OperatorCount <= OperatorCount - 1'b1;
                                ParenthesisDepth <= ParenthesisDepth - 1'b1;
                                TokenIndex <= TokenIndex + 1'b1;
                            end
                end

                STATE_NUMBER: begin
                    if (!EndOfExpression && NumberToken && (LiteralLength < MAX_LITERAL_TOKENS)) begin
                        // The converter reads the first digit from the low nibble.

                        LiteralBuffer[{LiteralLength[3:0], 2'b00} +: 4] <= CurrentToken[3:0];
                        LiteralLength <= LiteralLength + 1'b1;
                        TokenIndex <= TokenIndex + 1'b1;
                    end
                end

                STATE_WAIT_CONVERSION: begin
                    if (ConversionDone) begin
                        if (NextState == STATE_ERROR) begin
                            EncodingError <= 1'b1;
                            Overflow <= ConversionOverflow;
                        end
                        else
                        begin
                            ValueStack[ValueCount] <= ConvertedOperand;
                            ValueCount <= ValueCount + 1'b1;
                            OperandCount <= OperandCount + 1'b1;
                            ExpectOperand <= 1'b0;
                        end
                    end
                end

                STATE_WAIT_CORE: begin
                    if (CoreDone) begin
                        if (ReductionError) begin
                            Overflow <= CoreOverflow || IntegerProductOverflow;
                        end
                        else
                        begin
                            // Leave the input token in place until reductions finish.

                            OperatorCount <= OperatorCount - 1'b1;

                            if (UnaryReduction)
                                ValueStack[ValueCount - 1'b1] <= ReductionResult;
                            else
                            begin
                                ValueStack[ValueCount - 3'b010] <= ReductionResult;
                                ValueCount <= ValueCount - 1'b1;
                            end
                        end
                    end
                end

                STATE_COMPLETE: begin
                    Result <= {{(RESULT_WIDTH - 16){1'b0}}, TopValue};
                    ResultValid <= 1'b1;
                    ResultIsComparison <= ComparisonSeen;

                    Done <= 1'b1;
                end

                STATE_ERROR: begin
                    Result <= {RESULT_WIDTH{1'b0}};
                    ResultValid <= 1'b0;
                    ResultIsComparison <= 1'b0;

                    Error <= 1'b1;
                    Done <= 1'b1;
                end

                default: begin
                end

            endcase
        end
    end

endmodule
