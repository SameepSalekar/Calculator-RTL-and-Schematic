`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/23/2026 05:34:47 PM
// Design Name: 
// Module Name: LCDTransitionCoordinator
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


module LCDTransactionCoordinator
#(parameter RESULT_WIDTH = 32)
( input wire clk,
  input wire reset,
  input wire [RESULT_WIDTH-1:0] ResultIn,
  input wire [159:0] ExpressionRow,
  input wire ResultValid,
  input wire ArithmeticDone,
  input wire ArithmeticError,
  input wire TextBusy,
  input wire TextDone,
  input wire TextError,
  input wire ExpressionUpdate,
  output reg TextStart,
  output reg TextInitialize,
  output reg TextRS,
  output reg [7:0] TextData,
  output reg Busy,
  output reg Initialized,
  output reg Done,
  output reg Error);

    // State Definitions
    localparam [3:0] STATE_INIT_START = 4'b0000;
    localparam [3:0] STATE_INIT_WAIT_BUSY = 4'b0001;
    localparam [3:0] STATE_INIT_WAIT_DONE = 4'b0010;
    localparam [3:0] STATE_IDLE = 4'b0011;
    localparam [3:0] STATE_ADDRESS_START = 4'b0100;
    localparam [3:0] STATE_ADDRESS_WAIT_BUSY = 4'b0101;
    localparam [3:0] STATE_ADDRESS_WAIT_DONE = 4'b0110;
    localparam [3:0] STATE_CHARACTER_START = 4'b0111;
    localparam [3:0] STATE_CHARACTER_WAIT_BUSY = 4'b1000;
    localparam [3:0] STATE_CHARACTER_WAIT_DONE = 4'b1001;
    localparam [3:0] STATE_COMPLETE = 4'b1010;
    localparam [3:0] STATE_ERROR = 4'b1011;

    // State and Result Registers
    reg [3:0] CurrentState;
    reg [31:0] ActiveResult; // The result currently being written to the LCD.
    reg [31:0] PendingResult; // The newest completed result waiting to be displayed.
    reg ActiveResultError;
    reg PendingResultError;
    reg PendingValid;
    reg [4:0] CharacterIndex;
    reg PreviousArithmeticDone;
    reg ActiveIsExpression;
    reg PendingIsExpression;
    reg [159:0] ActiveExpressionRow;
    reg [159:0] PendingExpressionRow;

    // Result Completion Detection
    wire NewResultEvent;
    wire NewDisplayEvent;

    assign NewResultEvent = ArithmeticDone && !PreviousArithmeticDone;
    assign NewDisplayEvent = NewResultEvent || ExpressionUpdate;

    // Hexadecimal to ASCII Conversion
    function [7:0] HexToASCII;
        input [3:0] Nibble;
        begin
            if (Nibble <= 4'b1001) begin
                HexToASCII = 8'b00110000 + {4'b0000, Nibble};
            end
            else
            begin
                HexToASCII = 8'b01000001 + {4'b0000, (Nibble - 4'b1010)};
            end
        end
    endfunction

    // LCD Character Generator
    // Display RESULT: XXXXXXXX or RESULT: ERROR.
    // Fill unused positions with spaces to clear the previous row.
    function [7:0] GetCharacter;
        input [4:0] Position;
        input [31:0] Value;
        input IsError;
        reg [3:0] SelectedNibble;
        begin
            SelectedNibble = 4'b0000;
            GetCharacter = 8'b00100000;

            case (Position)
                5'b00000: GetCharacter = 8'b01010010; // R
                5'b00001: GetCharacter = 8'b01000101; // E
                5'b00010: GetCharacter = 8'b01010011; // S
                5'b00011: GetCharacter = 8'b01010101; // U
                5'b00100: GetCharacter = 8'b01001100; // L
                5'b00101: GetCharacter = 8'b01010100; // T
                5'b00110: GetCharacter = 8'b00111010; // Colon
                5'b00111: GetCharacter = 8'b00100000; // Space

                default: begin
                    if (IsError) begin
                        case (Position)
                            5'b01000: GetCharacter = 8'b01000101; // E
                            5'b01001: GetCharacter = 8'b01010010; // R
                            5'b01010: GetCharacter = 8'b01010010; // R
                            5'b01011: GetCharacter = 8'b01001111; // O
                            5'b01100: GetCharacter = 8'b01010010; // R
                            default: GetCharacter = 8'b00100000;
                        endcase
                    end
                    else
                        if (Position >= 5'b01000 && Position <= 5'b01111) begin
                            case (Position)
                                5'b01000: SelectedNibble = Value[31:28];
                                5'b01001: SelectedNibble = Value[27:24];
                                5'b01010: SelectedNibble = Value[23:20];
                                5'b01011: SelectedNibble = Value[19:16];
                                5'b01100: SelectedNibble = Value[15:12];
                                5'b01101: SelectedNibble = Value[11:8];
                                5'b01110: SelectedNibble = Value[7:4];
                                5'b01111: SelectedNibble = Value[3:0];
                                default: SelectedNibble = 4'b0000;
                            endcase

                            GetCharacter = HexToASCII(SelectedNibble);
                        end
                        else
                        begin
                            GetCharacter = 8'b00100000;
                        end
                end
            endcase
        end
    endfunction

    // Sequential Control
    always @(posedge clk) begin
        if (reset) begin
            CurrentState <= STATE_INIT_START;

            ActiveResult <= 32'b00000000000000000000000000000000;
            ActiveResultError <= 1'b0;
            PendingResult <= 32'b00000000000000000000000000000000;
            PendingResultError <= 1'b0;
            PendingValid <= 1'b0;
            CharacterIndex <= 5'b00000;
            PreviousArithmeticDone <= 1'b0;

            TextStart <= 1'b0;
            TextInitialize <= 1'b0;
            TextRS <= 1'b0;
            TextData <= 8'b00000000;

            Busy <= 1'b1;
            Initialized <= 1'b0;
            Done <= 1'b0;
            Error <= 1'b0;
            
            ActiveIsExpression <= 1'b0;
            PendingIsExpression <= 1'b0;
            ActiveExpressionRow <= {20{8'b00100000}};
            PendingExpressionRow <= {20{8'b00100000}};
            
        end
        else
        begin
            // Default Pulse Outputs
            TextStart <= 1'b0;
            Done <= 1'b0;
            PreviousArithmeticDone <= ArithmeticDone;

            // The newest completed result replaces the pending result.
            if (NewResultEvent) begin
                PendingResult <= ResultIn;
                PendingResultError <= ArithmeticError || !ResultValid;
                PendingIsExpression <= 1'b0;
                PendingValid <= 1'b1;
            end
            else
                if (ExpressionUpdate) begin
                    PendingExpressionRow <= ExpressionRow;
                    PendingIsExpression <= 1'b1;
                    PendingValid <= 1'b1;
                end

            // Main State Machine
            case (CurrentState)
                // Request LCD Initialization
                STATE_INIT_START: begin
                    Busy <= 1'b1;
                    Initialized <= 1'b0;
                    TextInitialize <= 1'b1;
                    TextRS <= 1'b0;
                    TextData <= 8'b00000000;

                    if (!TextBusy) begin
                        TextStart <= 1'b1;
                        CurrentState <= STATE_INIT_WAIT_BUSY;
                    end
                end

                // Wait for Initialization to Start
                STATE_INIT_WAIT_BUSY: begin
                    Busy <= 1'b1;

                    if (TextBusy) begin
                        CurrentState <= STATE_INIT_WAIT_DONE;
                    end
                end

                // Wait for Initialization to Finish
                STATE_INIT_WAIT_DONE: begin
                    Busy <= 1'b1;

                    if (TextDone) begin
                        TextInitialize <= 1'b0;

                        if (TextError) begin
                            Error <= 1'b1;
                            CurrentState <= STATE_ERROR;
                        end
                        else
                        begin
                            Initialized <= 1'b1;
                            CurrentState <= STATE_IDLE;
                        end
                    end
                end

                // Select the Pending Result
                STATE_IDLE: begin
                    Busy <= 1'b0;
                    TextInitialize <= 1'b0;

                    // Give a newly completed result priority over the pending one.
                    if (PendingValid && !NewDisplayEvent) begin
                        ActiveResult <= PendingResult;
                        ActiveIsExpression <= PendingIsExpression;
                        ActiveExpressionRow <= PendingExpressionRow;
                        ActiveResultError <= PendingResultError;
                        PendingValid <= 1'b0;
                        CharacterIndex <= 5'b00000;
                        Busy <= 1'b1;
                        CurrentState <= STATE_ADDRESS_START;
                    end
                end

                // Set the LCD Cursor to the First Row
                STATE_ADDRESS_START: begin
                    Busy <= 1'b1;

                    if (!TextBusy) begin
                        TextInitialize <= 1'b0;
                        TextRS <= 1'b0;
                        TextData <= 8'b10000000;
                        TextStart <= 1'b1;
                        CurrentState <= STATE_ADDRESS_WAIT_BUSY;
                    end
                end

                // Wait for the Address Command to Start
                STATE_ADDRESS_WAIT_BUSY: begin
                    Busy <= 1'b1;

                    if (TextBusy) begin
                        CurrentState <= STATE_ADDRESS_WAIT_DONE;
                    end
                end

                // Wait for the Address Command to Finish
                STATE_ADDRESS_WAIT_DONE: begin
                    Busy <= 1'b1;

                    if (TextDone) begin
                        if (TextError) begin
                            Error <= 1'b1;
                            CurrentState <= STATE_ERROR;
                        end
                        else
                        begin
                            CurrentState <= STATE_CHARACTER_START;
                        end
                    end
                end

                // Send the Next LCD Character
                STATE_CHARACTER_START: begin
                    Busy <= 1'b1;

                    if (!TextBusy) begin
                        TextInitialize <= 1'b0;
                        TextRS <= 1'b1;
                        if (ActiveIsExpression)
                            TextData <= ActiveExpressionRow[{CharacterIndex, 3'b000} +: 8];
                        else
                            TextData <= GetCharacter(CharacterIndex, ActiveResult, ActiveResultError);    
                        TextStart <= 1'b1;
                        CurrentState <= STATE_CHARACTER_WAIT_BUSY;
                    end
                end

                // Wait for the Character Write to Start
                STATE_CHARACTER_WAIT_BUSY: begin
                    Busy <= 1'b1;

                    if (TextBusy) begin
                        CurrentState <= STATE_CHARACTER_WAIT_DONE;
                    end
                end

                // Wait for the Character Write to Finish
                STATE_CHARACTER_WAIT_DONE: begin
                    Busy <= 1'b1;

                    if (TextDone) begin
                        if (TextError) begin
                            Error <= 1'b1;
                            CurrentState <= STATE_ERROR;
                        end
                        else
                            if (CharacterIndex == 5'b10011) begin
                                CurrentState <= STATE_COMPLETE;
                            end
                            else
                            begin
                                CharacterIndex <= CharacterIndex + 1'b1;
                                CurrentState <= STATE_CHARACTER_START;
                            end
                    end
                end

                // Completed LCD Row
                STATE_COMPLETE: begin
                    Busy <= 1'b0;
                    Done <= 1'b1;
                    CurrentState <= STATE_IDLE;
                end

                // Retry Initialization When a Result Is Available
                STATE_ERROR: begin
                    Busy <= 1'b0;
                    Initialized <= 1'b0;

                    if (PendingValid || NewDisplayEvent) begin
                        Error <= 1'b0;
                        TextInitialize <= 1'b0;
                        CurrentState <= STATE_INIT_START;
                    end
                end

                // Invalid State Recovery
                default: begin
                    Error <= 1'b1;
                    Initialized <= 1'b0;
                    CurrentState <= STATE_ERROR;
                end
            endcase
        end
    end

endmodule