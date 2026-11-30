`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/11/2026 03:39:55 PM
// Design Name: 
// Module Name: UserInterfaceController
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


module UserInterfaceController(
    input wire clk,
    input wire reset,
    input wire Clear,
    input wire KeyPressed,
    input wire [3:0] KeyCode,
    input wire EvaluatorBusy,
    input wire EvaluatorDone,
    input wire EvaluatorError,
    output reg [1:0] NumericalMode,
    output reg [159:0] ExpressionTokens,
    output reg [5:0] TokenCount,
    output wire EvaluateStart,
    output wire EvaluateClear,
    output wire SymbolPending,
    output wire InterfaceBusy,
    output wire InterfaceDone,
    output wire ExpressionEntryActive,
    output wire InterfaceError
    );

    // User Interface State Definitions
    localparam [2:0] STATE_MODE_SELECT = 3'b000;
    localparam [2:0] STATE_EXPRESSION_ENTRY = 3'b001;
    localparam [2:0] STATE_START = 3'b010;
    localparam [2:0] STATE_WAIT = 3'b011;
    localparam [2:0] STATE_RESULT = 3'b100;
    localparam [2:0] STATE_ERROR = 3'b101;

    // Numerical Mode Definitions
    localparam [1:0] MODE_INTEGER = 2'b00;
    localparam [1:0] MODE_FIXED_POINT = 2'b01;
    localparam [1:0] MODE_FP16 = 2'b10;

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

    // Digit tokens use their numerical values.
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
    localparam [5:0] MAX_TOKENS = 6'b100000;

    reg [2:0] CurrentState;
    reg [2:0] NextState;
    reg SymbolMode;
    reg EntryError;
    reg TokenKey;
    reg [4:0] DecodedToken;

    wire CancelExpression;
    wire SubmitKey;
    wire RestartEntry;

    assign CancelExpression = KeyPressed && (KeyCode == KEY_STAR) && (CurrentState != STATE_MODE_SELECT);
    assign SubmitKey = KeyPressed && (KeyCode == KEY_HASH);
    assign RestartEntry = SubmitKey && ((CurrentState == STATE_RESULT) || (CurrentState == STATE_ERROR));

    assign EvaluateClear = reset || Clear || CancelExpression;
    assign EvaluateStart = (CurrentState == STATE_START) && !EvaluatorBusy && !EvaluateClear;

    assign SymbolPending = SymbolMode;
    assign InterfaceBusy = (CurrentState == STATE_START) || (CurrentState == STATE_WAIT);
    assign InterfaceDone = (CurrentState == STATE_RESULT);
    assign InterfaceError = EntryError || (CurrentState == STATE_ERROR);

    // D makes the next digit key enter a symbol.
    always @(*) begin
        TokenKey = 1'b1;

        case (KeyCode)
            KEY_0: DecodedToken = SymbolMode ? TOKEN_DECIMAL_POINT : 5'b00000;
            KEY_1: DecodedToken = SymbolMode ? TOKEN_ADD : 5'b00001;
            KEY_2: DecodedToken = SymbolMode ? TOKEN_SUBTRACT : 5'b00010;
            KEY_3: DecodedToken = SymbolMode ? TOKEN_MULTIPLY : 5'b00011;
            KEY_4: DecodedToken = SymbolMode ? TOKEN_DIVIDE : 5'b00100;
            KEY_5: DecodedToken = SymbolMode ? TOKEN_OPEN_PAREN : 5'b00101;
            KEY_6: DecodedToken = SymbolMode ? TOKEN_CLOSE_PAREN : 5'b00110;
            KEY_7: DecodedToken = SymbolMode ? TOKEN_GREATER_THAN : 5'b00111;
            KEY_8: DecodedToken = SymbolMode ? TOKEN_LESS_THAN : 5'b01000;
            KEY_9: DecodedToken = SymbolMode ? TOKEN_SQUARE_ROOT : 5'b01001;

            default: begin
                TokenKey = 1'b0;
                DecodedToken = 5'b00000;
            end
        endcase
    end

    // Combinational Next-State Logic
    always @(*) begin
        NextState = CurrentState;

        case (CurrentState)
            STATE_MODE_SELECT: begin
                if (SubmitKey)
                    NextState = STATE_EXPRESSION_ENTRY;
            end

            STATE_EXPRESSION_ENTRY: begin
                if (SubmitKey && !SymbolMode && !EntryError &&
                    (TokenCount != 6'b000000))
                    NextState = STATE_START;
            end

            STATE_START: begin
                if (EvaluateStart)
                    NextState = STATE_WAIT;
            end

            STATE_WAIT: begin
                if (EvaluatorDone) begin
                    if (EvaluatorError)
                        NextState = STATE_ERROR;
                    else
                        NextState = STATE_RESULT;
                end
            end

            STATE_RESULT, STATE_ERROR: begin
                if (RestartEntry)
                    NextState = STATE_EXPRESSION_ENTRY;
            end

            default: begin
                NextState = STATE_MODE_SELECT;
            end
        endcase
    end

    // Sequential State and Register Updates
    always @(posedge clk) begin
        if (reset || Clear) begin
            CurrentState <= STATE_MODE_SELECT;
            NumericalMode <= MODE_INTEGER;
            ExpressionTokens <= {160{1'b0}};
            TokenCount <= 6'b000000;
            SymbolMode <= 1'b0;
            EntryError <= 1'b0;
        end
        else
            if (CancelExpression) begin
                CurrentState <= STATE_MODE_SELECT;
                ExpressionTokens <= {160{1'b0}};
                TokenCount <= 6'b000000;
                SymbolMode <= 1'b0;
                EntryError <= 1'b0;
            end
            else
            begin
                CurrentState <= NextState;

                if (RestartEntry) begin
                    ExpressionTokens <= {160{1'b0}};
                    TokenCount <= 6'b000000;
                    SymbolMode <= 1'b0;
                    EntryError <= 1'b0;
                end
                else
                    if (KeyPressed) begin
                        case (CurrentState)
                            STATE_MODE_SELECT: begin
                                case (KeyCode)
                                    KEY_A: begin
                                        case (NumericalMode)
                                            MODE_INTEGER: NumericalMode <= MODE_FP16;
                                            MODE_FP16: NumericalMode <= MODE_FIXED_POINT;
                                            default: NumericalMode <= MODE_INTEGER;
                                        endcase
                                    end

                                    KEY_B: begin
                                        case (NumericalMode)
                                            MODE_INTEGER: NumericalMode <= MODE_FIXED_POINT;
                                            MODE_FIXED_POINT: NumericalMode <= MODE_FP16;
                                            default: NumericalMode <= MODE_INTEGER;
                                        endcase
                                    end

                                    default: begin
                                    end
                                endcase
                            end

                            STATE_EXPRESSION_ENTRY: begin
                                if (TokenKey) begin
                                    SymbolMode <= 1'b0;

                                    if (TokenCount < MAX_TOKENS) begin
                                        // The first token occupies bits 4 through 0.
                                        ExpressionTokens[({2'b00, TokenCount} * 8'b00000101) +: 5] <= DecodedToken;
                                        TokenCount <= TokenCount + 1'b1;
                                        EntryError <= 1'b0;
                                    end
                                    else
                                    begin
                                        EntryError <= 1'b1;
                                    end
                                end
                                else
                                begin
                                    case (KeyCode)
                                        KEY_D: begin
                                            SymbolMode <= !SymbolMode;
                                        end

                                        KEY_C: begin
                                            if (!SymbolMode && (TokenCount != 6'b000000))
                                                TokenCount <= TokenCount - 1'b1;

                                            SymbolMode <= 1'b0;
                                            EntryError <= 1'b0;
                                        end

                                        default: begin
                                        end
                                    endcase
                                end
                            end

                            default: begin
                            end
                        endcase
                    end
            end
    end
    
    assign ExpressionEntryActive = (CurrentState == STATE_EXPRESSION_ENTRY);
    
endmodule