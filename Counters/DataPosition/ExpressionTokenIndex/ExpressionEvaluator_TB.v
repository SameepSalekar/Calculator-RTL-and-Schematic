`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 10:10:04 PM
// Design Name: 
// Module Name: ExpressionEvaluator_TB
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


module ExpressionEvaluator_TB;

    parameter WIDTH = 8;
    parameter FRACTIONAL_BITS = 4;
    parameter RESULT_WIDTH = 32;
    parameter CLOCK_PERIOD = 10;
    parameter CORE_DELAY = 5;

    reg clk, reset, Clear, Start;

    reg [159:0] ExpressionTokens;
    reg [5:0] TokenCount;
    reg [1:0] NumericalMode;
    reg SignedMode;

    reg [RESULT_WIDTH - 1:0] CoreResult;
    reg CoreResultValid, CoreBusy, CoreDone;
    reg CoreError, CoreOverflow;
    reg CoreGreater, CoreEqual, CoreLesser, CoreUnordered;

    wire CoreStart;
    wire [3:0] CoreOperation;
    wire [15:0] CoreOperandA, CoreOperandB;

    wire [RESULT_WIDTH - 1:0] Result;
    wire ResultValid, Busy, Done;
    wire Error, EncodingError, Overflow;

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

    // Expression Token Definitions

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

    // Arithmetic Operation Definitions

    localparam [3:0] OP_ADD = 4'b0000;
    localparam [3:0] OP_SUBTRACT = 4'b0001;
    localparam [3:0] OP_COMPARE = 4'b0010;
    localparam [3:0] OP_MULTIPLY = 4'b0011;
    localparam [3:0] OP_DIVIDE = 4'b1000;
    localparam [3:0] OP_SQUARE_ROOT = 4'b1001;

    // Numerical Mode Definitions

    localparam [1:0] MODE_INTEGER = 2'b00;
    localparam [1:0] MODE_FIXED_POINT = 2'b01;
    localparam [1:0] MODE_FP16 = 2'b10;
    localparam [1:0] MODE_RESERVED = 2'b11;

    // Counter Parameters

    localparam [5:0] MAX_TOKENS = 6'b100000;
    localparam [4:0] MAX_LITERAL_TOKENS = 5'b10000;

    // Verification Counters

    integer PassedChecks;
    integer FailedChecks;

    integer IndexIncrementCount;
    integer NegativeSignCount;
    integer OperatorPushCount;
    integer CloseParenthesisCount;
    integer NumberTokenCount;

    integer ConversionWaitCycles;
    integer CoreWaitCycles;
    integer CoreIssueWaitCycles;
    integer DoneCount;

    // Behavioral Arithmetic Core

    integer ModelCounter;

    reg [3:0] CapturedOperation;
    reg [15:0] CapturedOperandA;
    reg [15:0] CapturedOperandB;
    reg CapturedSignedMode;

    integer A;
    integer B;
    integer ArithmeticValue;
    integer Root;

    // Error Injection

    reg InjectCoreError;
    reg InjectCoreOverflow;
    reg HoldCoreBusy;

    // Testbench Monitoring

    reg MonitoringEnabled;

    reg [5:0] PreviousTokenIndex;
    reg [5:0] ExpectedTokenIndex;
    reg [3:0] PreviousState;
    reg PreviousDone;

    // Device Under Test

    ExpressionEvaluator #(.WIDTH(WIDTH), .FRACTIONAL_BITS(FRACTIONAL_BITS), .RESULT_WIDTH(RESULT_WIDTH))
    DUT (.clk(clk), .reset(reset), .Clear(Clear), .Start(Start),
         .ExpressionTokens(ExpressionTokens), .TokenCount(TokenCount),
         .NumericalMode(NumericalMode), .SignedMode(SignedMode),
         .CoreResult(CoreResult), .CoreResultValid(CoreResultValid),
         .CoreBusy(CoreBusy), .CoreDone(CoreDone), .CoreError(CoreError),
         .CoreOverflow(CoreOverflow), .CoreGreater(CoreGreater),
         .CoreEqual(CoreEqual), .CoreLesser(CoreLesser),
         .CoreUnordered(CoreUnordered), .CoreStart(CoreStart),
         .CoreOperation(CoreOperation), .CoreOperandA(CoreOperandA),
         .CoreOperandB(CoreOperandB), .Result(Result),
         .ResultValid(ResultValid), .Busy(Busy), .Done(Done),
         .Error(Error), .EncodingError(EncodingError), .Overflow(Overflow));

    // Clock Generation

    initial clk = 1'b0;

    always #(CLOCK_PERIOD / 2)
        clk = ~clk;

    // Verification Task

    task Check;
        input Condition;
        input [959:0] Message;

        begin
            if (Condition === 1'b1)
                PassedChecks = PassedChecks + 1'b1;
            else
            begin
                FailedChecks = FailedChecks + 1'b1;

                $display("FAIL: %0s at %0t", Message, $time);
            end
        end
    endtask

    // Behavioral Arithmetic Core

    always @(posedge clk) begin
        if (reset || Clear) begin
            CoreBusy <= 1'b0;
            CoreDone <= 1'b0;
            CoreResultValid <= 1'b0;
            CoreResult <= {RESULT_WIDTH{1'b0}};

            CoreError <= 1'b0;
            CoreOverflow <= 1'b0;

            CoreGreater <= 1'b0;
            CoreEqual <= 1'b0;
            CoreLesser <= 1'b0;
            CoreUnordered <= 1'b0;

            ModelCounter <= 32'b0;

            CapturedOperation <= 4'b0000;
            CapturedOperandA <= 16'b0;
            CapturedOperandB <= 16'b0;
            CapturedSignedMode <= 1'b0;

            A = 32'b0;
            B = 32'b0;
            ArithmeticValue = 32'b0;
            Root = 32'b0;
        end
        else
        begin
            CoreDone <= 1'b0;

            if (ModelCounter != 32'b0) begin
                if (ModelCounter == 32'b1) begin

                    // Interpret Captured Operands

                    if (CapturedSignedMode) begin
                        A = $signed(CapturedOperandA[WIDTH - 1:0]);
                        B = $signed(CapturedOperandB[WIDTH - 1:0]);
                    end
                    else
                    begin
                        A = $signed({1'b0, CapturedOperandA[WIDTH - 1:0]});
                        B = $signed({1'b0, CapturedOperandB[WIDTH - 1:0]});
                    end

                    ArithmeticValue = 32'b0;

                    CoreError <= InjectCoreError;
                    CoreOverflow <= InjectCoreOverflow;

                    CoreGreater <= (A > B);
                    CoreEqual <= (A == B);
                    CoreLesser <= (A < B);
                    CoreUnordered <= 1'b0;

                    // Arithmetic Operation Selection

                    case (CapturedOperation)

                        OP_ADD:
                            ArithmeticValue = A + B;

                        OP_SUBTRACT:
                            ArithmeticValue = A - B;

                        OP_COMPARE:
                            ArithmeticValue = 32'b0;

                        OP_MULTIPLY:
                            ArithmeticValue = A * B;

                        OP_DIVIDE:
                            if (B != 32'b0)
                                ArithmeticValue = A / B;
                            else
                                CoreError <= 1'b1;

                        OP_SQUARE_ROOT: begin
                            Root = 32'b0;

                            if (A < 32'sb0)
                                CoreError <= 1'b1;
                            else
                            begin
                                while (((Root + 1'b1) * (Root + 1'b1)) <= A)
                                    Root = Root + 1'b1;

                                ArithmeticValue = Root;
                            end
                        end

                        default:
                            CoreError <= 1'b1;

                    endcase

                    CoreResult <= ArithmeticValue;
                    CoreResultValid <= 1'b1;
                    CoreDone <= 1'b1;
                    CoreBusy <= 1'b0;
                end

                ModelCounter <= ModelCounter - 1'b1;
            end
            else
            begin
                CoreBusy <= HoldCoreBusy;

                if (CoreStart) begin
                    CapturedOperation <= CoreOperation;
                    CapturedOperandA <= CoreOperandA;
                    CapturedOperandB <= CoreOperandB;
                    CapturedSignedMode <= DUT.HeldSignedMode;

                    CoreBusy <= 1'b1;
                    CoreResultValid <= 1'b0;

                    ModelCounter <= CORE_DELAY;
                end
            end
        end
    end

    // Token Index Monitoring

    always @(posedge clk) begin
        PreviousTokenIndex = DUT.TokenIndex;
        PreviousState = DUT.CurrentState;
        PreviousDone = Done;

        ExpectedTokenIndex = PreviousTokenIndex;

        if (reset || Clear || ((PreviousState == STATE_IDLE) && Start))
            ExpectedTokenIndex = 6'b000000;
        else
        begin
            if ((PreviousState == STATE_SCAN) && DUT.BeginLiteral && (DUT.CurrentToken == TOKEN_SUBTRACT)) begin
                ExpectedTokenIndex = PreviousTokenIndex + 1'b1;
                NegativeSignCount = NegativeSignCount + 1'b1;
            end
            else
                if ((PreviousState == STATE_SCAN) && DUT.PushOperator) begin
                    ExpectedTokenIndex = PreviousTokenIndex + 1'b1;
                    OperatorPushCount = OperatorPushCount + 1'b1;
                end
                else
                    if ((PreviousState == STATE_SCAN) && DUT.CloseParenthesis) begin
                        ExpectedTokenIndex = PreviousTokenIndex + 1'b1;
                        CloseParenthesisCount = CloseParenthesisCount + 1'b1;
                    end
                    else
                        if ((PreviousState == STATE_NUMBER) && !DUT.EndOfExpression && DUT.NumberToken && (DUT.LiteralLength < MAX_LITERAL_TOKENS)) begin
                            ExpectedTokenIndex = PreviousTokenIndex + 1'b1;
                            NumberTokenCount = NumberTokenCount + 1'b1;
                        end

            if (ExpectedTokenIndex != PreviousTokenIndex)
                IndexIncrementCount = IndexIncrementCount + 1'b1;

            if (PreviousState == STATE_WAIT_CONVERSION)
                ConversionWaitCycles = ConversionWaitCycles + 1'b1;

            if (PreviousState == STATE_WAIT_CORE)
                CoreWaitCycles = CoreWaitCycles + 1'b1;

            if ((PreviousState == STATE_ISSUE) && CoreBusy)
                CoreIssueWaitCycles = CoreIssueWaitCycles + 1'b1;
        end

        #1;

        if (MonitoringEnabled) begin

            Check(DUT.TokenIndex == ExpectedTokenIndex, "TokenIndex next value");
            Check(DUT.TokenIndex <= DUT.HeldTokenCount, "TokenIndex within held token count");
            Check(DUT.TokenIndex <= MAX_TOKENS, "TokenIndex within physical token capacity");
            Check(DUT.EndOfExpression == (DUT.TokenIndex >= DUT.HeldTokenCount), "EndOfExpression terminal condition");

            if (!DUT.EndOfExpression && (DUT.TokenIndex < MAX_TOKENS))
                Check(DUT.CurrentToken == DUT.HeldTokens[({2'b00, DUT.TokenIndex} * 8'b00000101) +: 5], "Indexed token selection");
            else
                if (DUT.EndOfExpression)
                    Check(DUT.CurrentToken == 5'b00000, "Terminal token value");

            Check(!(PreviousDone && Done), "Done pulse width");

            if (Done)
                DoneCount = DoneCount + 1'b1;
        end
    end

    // Expression Token Packing

    task PackExpression;
        input [511:0] Text;

        integer I;

        reg [7:0] Character;
        reg [4:0] Token;

        begin
            ExpressionTokens = 160'b0;
            TokenCount = 6'b000000;

            for (I = 32'b00111111; I >= 32'sb0; I = I - 1'b1) begin
                Character = Text[(I * 4'b1000) +: 8];

                if (Character != 8'b00000000) begin

                    case (Character)

                        ".":
                            Token = TOKEN_DECIMAL_POINT;

                        "+":
                            Token = TOKEN_ADD;

                        "-":
                            Token = TOKEN_SUBTRACT;

                        "*":
                            Token = TOKEN_MULTIPLY;

                        "/":
                            Token = TOKEN_DIVIDE;

                        "(":
                            Token = TOKEN_OPEN_PAREN;

                        ")":
                            Token = TOKEN_CLOSE_PAREN;

                        ">":
                            Token = TOKEN_GREATER_THAN;

                        "<":
                            Token = TOKEN_LESS_THAN;

                        "r":
                            Token = TOKEN_SQUARE_ROOT;

                        default:
                            if ((Character >= "0") && (Character <= "9"))
                                Token = Character - "0";
                            else
                                Token = 5'b11111;

                    endcase

                    if (TokenCount < MAX_TOKENS)
                        ExpressionTokens[({2'b00, TokenCount} * 8'b00000101) +: 5] = Token;

                    TokenCount = TokenCount + 1'b1;
                end
            end
        end
    endtask

    // Reset Device Under Test

    task ResetDUT;
        begin
            @(negedge clk);

            reset = 1'b1;
            Clear = 1'b0;
            Start = 1'b0;

            repeat (2'b11)
                @(negedge clk);

            Check(DUT.TokenIndex == 6'b000000, "TokenIndex reset");
            Check(DUT.CurrentState == STATE_IDLE, "Evaluator reset state");
            Check(!Busy, "Busy cleared during reset");
            Check(!Done, "Done cleared during reset");
            Check(!ResultValid, "ResultValid cleared during reset");
            Check(!Error, "Error cleared during reset");
            Check(!EncodingError, "EncodingError cleared during reset");
            Check(!Overflow, "Overflow cleared during reset");

            reset = 1'b0;
        end
    endtask

    // Prepare Verification Counters

    task PrepareTest;
        begin
            @(negedge clk);

            IndexIncrementCount = 32'b0;
            NegativeSignCount = 32'b0;
            OperatorPushCount = 32'b0;
            CloseParenthesisCount = 32'b0;
            NumberTokenCount = 32'b0;

            ConversionWaitCycles = 32'b0;
            CoreWaitCycles = 32'b0;
            CoreIssueWaitCycles = 32'b0;
            DoneCount = 32'b0;
        end
    endtask

    // Initiate Expression Evaluation

    task Launch;
        begin
            Start = 1'b1;

            @(negedge clk);

            Start = 1'b0;
        end
    endtask

    // Wait for Expression Completion

    task AwaitDone;
        integer Timeout;

        begin
            Timeout = 32'b0;

            while (!Done && (Timeout < 32'b00000000000000000100111000100000)) begin
                @(negedge clk);

                Timeout = Timeout + 1'b1;
            end

            Check(Done, "Evaluation completed before timeout");

            if (!Done)
                $fatal(1, "Expression evaluation timeout");
        end
    endtask

    // Expression Verification Task

    task RunExpression;
        input [511:0] Text;
        input [1:0] Mode;
        input SignedInput;

        input [RESULT_WIDTH - 1:0] ExpectedResult;

        input ExpectedError;
        input ExpectedEncodingError;
        input ExpectedOverflow;

        input [5:0] ExpectedFinalIndex;

        begin
            PrepareTest;

            PackExpression(Text);

            NumericalMode = Mode;
            SignedMode = SignedInput;

            $display("Expression: %0s", Text);

            Launch;

            AwaitDone;

            Check(Error == ExpectedError, "Error status");
            Check(ResultValid == !ExpectedError, "ResultValid status");
            Check(EncodingError == ExpectedEncodingError, "EncodingError status");
            Check(Overflow == ExpectedOverflow, "Overflow status");
            Check(Result == ExpectedResult, "Expression evaluation result");

            Check(DUT.TokenIndex == ExpectedFinalIndex, "Final TokenIndex");
            Check(IndexIncrementCount == ExpectedFinalIndex, "Total TokenIndex increments");
            Check(IndexIncrementCount == (NegativeSignCount + OperatorPushCount + CloseParenthesisCount + NumberTokenCount), "Increment category totals");
            Check(DoneCount == 32'b1, "Single completion event");

            if (!ExpectedError) begin
                Check(DUT.EndOfExpression, "Successful expression terminal condition");
                Check(DUT.TokenIndex == DUT.HeldTokenCount, "All expression tokens consumed");
            end

            @(negedge clk);

            Check(!Done, "Done deassertion");
        end
    endtask

    // Testbench Stimulus

    initial begin

        clk = 1'b0;
        reset = 1'b1;
        Clear = 1'b0;
        Start = 1'b0;

        ExpressionTokens = 160'b0;
        TokenCount = 6'b000000;

        NumericalMode = MODE_INTEGER;
        SignedMode = 1'b0;

        InjectCoreError = 1'b0;
        InjectCoreOverflow = 1'b0;
        HoldCoreBusy = 1'b0;

        MonitoringEnabled = 1'b0;

        PassedChecks = 32'b0;
        FailedChecks = 32'b0;

        IndexIncrementCount = 32'b0;
        NegativeSignCount = 32'b0;
        OperatorPushCount = 32'b0;
        CloseParenthesisCount = 32'b0;
        NumberTokenCount = 32'b0;

        ConversionWaitCycles = 32'b0;
        CoreWaitCycles = 32'b0;
        CoreIssueWaitCycles = 32'b0;
        DoneCount = 32'b0;

        PreviousTokenIndex = 6'b000000;
        ExpectedTokenIndex = 6'b000000;
        PreviousState = STATE_IDLE;
        PreviousDone = 1'b0;

        $display("========================================");
        $display("ExpressionEvaluator TokenIndex Testbench");
        $display("========================================");


        // TEST 1: Reset and Initialization

        $display("TEST 1: Reset and Initialization");

        ResetDUT;

        MonitoringEnabled = 1'b1;


        // TEST 2: Single-Digit Operand

        $display("TEST 2: Single-Digit Operand");

        RunExpression("7", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000111, 1'b0, 1'b0, 1'b0, 6'b000001);

        Check(NumberTokenCount == 32'b1, "Single number token consumed");


        // TEST 3: Multiple-Digit Operand

        $display("TEST 3: Multiple-Digit Operand");

        RunExpression("123", MODE_INTEGER, 1'b0, 32'b00000000000000000000000001111011, 1'b0, 1'b0, 1'b0, 6'b000011);

        Check(NumberTokenCount == 32'b11, "Three number tokens consumed");


        // TEST 4: Addition

        $display("TEST 4: Addition");

        RunExpression("12+4", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010000, 1'b0, 1'b0, 1'b0, 6'b000100);

        Check(NumberTokenCount == 32'b11, "Addition number token count");
        Check(OperatorPushCount == 32'b1, "Addition operator token count");


        // TEST 5: Subtraction

        $display("TEST 5: Subtraction");

        RunExpression("9-4", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000101, 1'b0, 1'b0, 1'b0, 6'b000011);

        Check(NegativeSignCount == 32'b0, "Binary subtraction distinguished from unary negative sign");


        // TEST 6: Multiplication

        $display("TEST 6: Multiplication");

        RunExpression("6*7", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000101010, 1'b0, 1'b0, 1'b0, 6'b000011);


        // TEST 7: Division

        $display("TEST 7: Division");

        RunExpression("8/2", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000100, 1'b0, 1'b0, 1'b0, 6'b000011);


        // TEST 8: Operator Precedence

        $display("TEST 8: Operator Precedence");

        RunExpression("2+3*4", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000001110, 1'b0, 1'b0, 1'b0, 6'b000101);

        Check(OperatorPushCount == 32'b10, "Two operator tokens consumed");


        // TEST 9: Parenthesized Expression

        $display("TEST 9: Parenthesized Expression");

        RunExpression("(2+3)*4", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010100, 1'b0, 1'b0, 1'b0, 6'b000111);

        Check(OperatorPushCount == 32'b11, "Opening parenthesis and operators consumed");
        Check(CloseParenthesisCount == 32'b1, "Closing parenthesis consumed");


        // TEST 10: Nested Parentheses

        $display("TEST 10: Nested Parentheses");

        RunExpression("((2+3)*4)", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010100, 1'b0, 1'b0, 1'b0, 6'b001001);

        Check(CloseParenthesisCount == 32'b10, "Two closing parentheses consumed");


        // TEST 11: Unary Negative Sign

        $display("TEST 11: Unary Negative Sign");

        RunExpression("-7", MODE_INTEGER, 1'b1, 32'b00000000000000000000000011111001, 1'b0, 1'b0, 1'b0, 6'b000010);

        Check(NegativeSignCount == 32'b1, "Unary negative sign consumed");
        Check(NumberTokenCount == 32'b1, "Negative operand digit consumed");


        // TEST 12: Square Root

        $display("TEST 12: Square Root");

        RunExpression("r9", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000011, 1'b0, 1'b0, 1'b0, 6'b000010);

        Check(OperatorPushCount == 32'b1, "Square root token consumed");


        // TEST 13: Greater-Than Comparison

        $display("TEST 13: Greater-Than Comparison");

        RunExpression("8>3", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000001, 1'b0, 1'b0, 1'b0, 6'b000011);


        // TEST 14: Less-Than Comparison

        $display("TEST 14: Less-Than Comparison");

        RunExpression("2<1", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000000, 1'b0, 1'b0, 1'b0, 6'b000011);


        // TEST 15: Fixed-Point Decimal Operand

        $display("TEST 15: Fixed-Point Decimal Operand");

        RunExpression("1.5", MODE_FIXED_POINT, 1'b0, 32'b00000000000000000000000000011000, 1'b0, 1'b0, 1'b0, 6'b000011);

        Check(NumberTokenCount == 32'b11, "Digits and decimal point consumed");


        // TEST 16: FP16 Decimal Operand

        $display("TEST 16: FP16 Decimal Operand");

        RunExpression("1.5", MODE_FP16, 1'b0, 32'b00000000000000000011111000000000, 1'b0, 1'b0, 1'b0, 6'b000011);


        // TEST 17: Maximum Thirty-Two-Token Expression

        $display("TEST 17: Maximum Thirty-Two-Token Expression");

        RunExpression("(000000000001+000000000002)+0003", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000110, 1'b0, 1'b0, 1'b0, 6'b100000);

        Check(TokenCount == MAX_TOKENS, "Thirty-two input tokens supplied");
        Check(NumberTokenCount == 32'b11100, "Twenty-eight number tokens consumed");
        Check(OperatorPushCount == 32'b11, "Opening parenthesis and two addition operators consumed");
        Check(CloseParenthesisCount == 32'b1, "One closing parenthesis consumed");
        Check(NegativeSignCount == 32'b0, "No unary negative signs consumed");
        Check(IndexIncrementCount == 32'b100000, "Thirty-two counter increments");
        Check(DUT.TokenIndex == MAX_TOKENS, "Maximum terminal count reached");
        Check(DUT.EndOfExpression, "Maximum-length expression fully consumed");


        // TEST 18: Empty Expression Rejection

        $display("TEST 18: Empty Expression Rejection");

        RunExpression(512'b0, MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, 1'b0, 6'b000000);


        // TEST 19: Invalid Token Rejection

        $display("TEST 19: Invalid Token Rejection");

        RunExpression("?", MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, 1'b0, 6'b000000);

        Check(IndexIncrementCount == 32'b0, "Invalid token not consumed");


        // TEST 20: Unmatched Parenthesis

        $display("TEST 20: Unmatched Parenthesis");

        RunExpression("(2+3", MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, 1'b0, 6'b000100);


        // TEST 21: Integer Operand Encoding Error

        $display("TEST 21: Integer Operand Encoding Error");

        RunExpression("1.5", MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b1, 1'b0, 6'b000011);


        // TEST 22: Operand Encoding Overflow

        $display("TEST 22: Operand Encoding Overflow");

        RunExpression("256", MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b1, 1'b1, 6'b000011);


        // TEST 23: Division by Zero

        $display("TEST 23: Division by Zero");

        RunExpression("8/0", MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, 1'b0, 6'b000011);


        // TEST 24: Integer Multiplication Overflow

        $display("TEST 24: Integer Multiplication Overflow");

        RunExpression("20*20", MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, 1'b1, 6'b000101);


        // TEST 25: Excessive Token Count Rejection

        $display("TEST 25: Excessive Token Count Rejection");

        PrepareTest;

        PackExpression("1");

        TokenCount = 6'b100001;

        Launch;

        AwaitDone;

        Check(Error, "Excessive token count rejected");
        Check(!ResultValid, "Invalid expression result rejected");
        Check(DUT.TokenIndex == 6'b000000, "TokenIndex remains at zero");
        Check(IndexIncrementCount == 32'b0, "No invalid token consumption");

        @(negedge clk);


        // TEST 26: Arithmetic Core Error

        $display("TEST 26: Arithmetic Core Error");

        InjectCoreError = 1'b1;

        RunExpression("2+3", MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, 1'b0, 6'b000011);

        InjectCoreError = 1'b0;


        // TEST 27: Arithmetic Core Overflow

        $display("TEST 27: Arithmetic Core Overflow");

        InjectCoreOverflow = 1'b1;

        RunExpression("2+3", MODE_INTEGER, 1'b0, 32'b0, 1'b1, 1'b0, 1'b1, 6'b000011);

        InjectCoreOverflow = 1'b0;


        // TEST 28: Counter Stability During Core Availability Delay

        $display("TEST 28: Counter Stability During Core Availability Delay");

        PrepareTest;

        HoldCoreBusy = 1'b1;

        PackExpression("2*3+4");

        NumericalMode = MODE_INTEGER;
        SignedMode = 1'b0;

        Launch;

        wait (DUT.CurrentState == STATE_ISSUE);

        repeat (4'b1000)
            @(negedge clk);

        Check(DUT.TokenIndex == 6'b000011, "Unconsumed operator position retained");
        Check(CoreIssueWaitCycles > 32'b0, "Core availability delay exercised");

        HoldCoreBusy = 1'b0;

        AwaitDone;

        Check(ResultValid, "Delayed arithmetic result valid");
        Check(Result == 32'b00000000000000000000000000001010, "Delayed arithmetic result");
        Check(DUT.TokenIndex == 6'b000101, "Delayed evaluation terminal count");
        Check(IndexIncrementCount == 32'b101, "Delayed evaluation increment count");
        Check(ConversionWaitCycles > 32'b0, "Operand conversion wait exercised");
        Check(CoreWaitCycles > 32'b0, "Arithmetic completion wait exercised");
        Check(DoneCount == 32'b1, "Delayed evaluation completion event");

        @(negedge clk);


        // TEST 29: Reset During Operand Conversion

        $display("TEST 29: Reset During Operand Conversion");

        PrepareTest;

        PackExpression("12+3");

        Launch;

        wait (DUT.CurrentState == STATE_WAIT_CONVERSION);

        @(negedge clk);

        Check(DUT.TokenIndex == 6'b000010, "TokenIndex before conversion interruption");

        reset = 1'b1;

        @(negedge clk);

        Check(DUT.TokenIndex == 6'b000000, "TokenIndex reset during conversion");
        Check(DUT.CurrentState == STATE_IDLE, "Evaluator returned to idle");
        Check(!Busy, "Busy cleared during interrupted conversion");
        Check(!Done, "Interrupted conversion did not assert Done");
        Check(!ResultValid, "Interrupted conversion did not produce a valid result");

        reset = 1'b0;


        // TEST 30: Recovery Following Reset

        $display("TEST 30: Recovery Following Reset");

        RunExpression("4+5", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000001001, 1'b0, 1'b0, 1'b0, 6'b000011);


        // TEST 31: Clear During Arithmetic Reduction

        $display("TEST 31: Clear During Arithmetic Reduction");

        PrepareTest;

        PackExpression("3*4");

        Launch;

        wait (DUT.CurrentState == STATE_WAIT_CORE);

        @(negedge clk);

        Check(DUT.TokenIndex == 6'b000011, "TokenIndex before arithmetic interruption");

        Clear = 1'b1;

        @(negedge clk);

        Check(DUT.TokenIndex == 6'b000000, "TokenIndex cleared during arithmetic reduction");
        Check(DUT.CurrentState == STATE_IDLE, "Evaluator returned to idle after Clear");
        Check(!Busy, "Busy cleared during arithmetic interruption");
        Check(!Done, "Interrupted arithmetic operation did not assert Done");
        Check(!ResultValid, "Interrupted arithmetic operation did not produce a valid result");

        Clear = 1'b0;


        // TEST 32: Recovery Following Clear

        $display("TEST 32: Recovery Following Clear");

        RunExpression("6+2", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000001000, 1'b0, 1'b0, 1'b0, 6'b000011);


        // TEST 33: Consecutive Expression Evaluations

        $display("TEST 33: Consecutive Expression Evaluations");

        RunExpression("10+5", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000001111, 1'b0, 1'b0, 1'b0, 6'b000100);

        RunExpression("7", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000000111, 1'b0, 1'b0, 1'b0, 6'b000001);

        RunExpression("(2+3)*4", MODE_INTEGER, 1'b0, 32'b00000000000000000000000000010100, 1'b0, 1'b0, 1'b0, 6'b000111);


        // Verification Summary

        $display("========================================");
        $display("ExpressionEvaluator TokenIndex Regression");
        $display("========================================");
        $display("Passed Checks: %0d", PassedChecks);
        $display("Failed Checks: %0d", FailedChecks);
        $display("========================================");

        if (FailedChecks == 32'b0)
            $display("ALL VERIFICATION CHECKS PASSED");
        else
            $display("VERIFICATION CHECKS FAILED");

        $display("========================================");

        if (FailedChecks != 32'b0)
            $fatal(1, "ExpressionEvaluator TokenIndex regression failed");

        $finish;
    end

    // Simulation Watchdog

    initial begin
        #10000000;

        $fatal(1, "ExpressionEvaluator testbench watchdog timeout");
    end

endmodule