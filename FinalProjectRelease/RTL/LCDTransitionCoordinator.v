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
  input wire [RESULT_WIDTH - 1:0] ResultIn,
  input wire [95:0] DecimalText,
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

    localparam [3:0] STATE_INIT_START          = 4'b0000;
    localparam [3:0] STATE_INIT_WAIT_BUSY      = 4'b0001;
    localparam [3:0] STATE_INIT_WAIT_DONE      = 4'b0010;
    localparam [3:0] STATE_IDLE                = 4'b0011;
    localparam [3:0] STATE_ADDRESS_START       = 4'b0100;
    localparam [3:0] STATE_ADDRESS_WAIT_BUSY   = 4'b0101;
    localparam [3:0] STATE_ADDRESS_WAIT_DONE   = 4'b0110;
    localparam [3:0] STATE_CHARACTER_START     = 4'b0111;
    localparam [3:0] STATE_CHARACTER_WAIT_BUSY = 4'b1000;
    localparam [3:0] STATE_CHARACTER_WAIT_DONE = 4'b1001;
    localparam [3:0] STATE_COMPLETE            = 4'b1010;
    localparam [3:0] STATE_ERROR               = 4'b1011;

    // ASCII Character Definitions

    localparam [7:0] ASCII_SPACE = 8'b00100000;

    // State and Result Registers

    reg [3:0] CurrentState;

    reg [95:0] ActiveDecimalText;
    reg [95:0] PendingDecimalText;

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

    // LCD Character Generator
    //
    // Displays the RESULT: prefix followed by the decimal ASCII characters.
    // Unused positions contain spaces to clear the previous LCD contents.
    //
    // DecimalText[7:0] contains the first decimal character.
    // DecimalText[95:88] contains the final decimal character.

    function [7:0] GetCharacter;
        input [4:0] Position;
        input [95:0] Value;
        input IsError;

        reg [4:0] DecimalCharacterIndex;

        begin
            DecimalCharacterIndex = 5'b00000;
            GetCharacter = ASCII_SPACE;

            case (Position)

                5'b00000: GetCharacter = 8'b01010010; // R
                5'b00001: GetCharacter = 8'b01000101; // E
                5'b00010: GetCharacter = 8'b01010011; // S
                5'b00011: GetCharacter = 8'b01010101; // U
                5'b00100: GetCharacter = 8'b01001100; // L
                5'b00101: GetCharacter = 8'b01010100; // T
                5'b00110: GetCharacter = 8'b00111010; // Colon
                5'b00111: GetCharacter = ASCII_SPACE;

                default: begin
                    if (IsError) begin
                        case (Position)

                            5'b01000: GetCharacter = 8'b01000101; // E
                            5'b01001: GetCharacter = 8'b01010010; // R
                            5'b01010: GetCharacter = 8'b01010010; // R
                            5'b01011: GetCharacter = 8'b01001111; // O
                            5'b01100: GetCharacter = 8'b01010010; // R

                            default: GetCharacter = ASCII_SPACE;

                        endcase
                    end
                    else
                        if ((Position >= 5'b01000) && (Position <= 5'b10011)) begin
                            DecimalCharacterIndex = Position - 5'b01000;

                            GetCharacter = Value[{DecimalCharacterIndex, 3'b000} +: 8];
                        end
                        else
                        begin
                            GetCharacter = ASCII_SPACE;
                        end
                end

            endcase
        end
    endfunction

    // Sequential Control

    always @(posedge clk) begin
        if (reset) begin
            CurrentState <= STATE_INIT_START;

            ActiveDecimalText <= {12{ASCII_SPACE}};
            PendingDecimalText <= {12{ASCII_SPACE}};

            ActiveResultError <= 1'b0;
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

            ActiveExpressionRow <= {20{ASCII_SPACE}};
            PendingExpressionRow <= {20{ASCII_SPACE}};
        end
        else
        begin
            // Default Pulse Outputs

            TextStart <= 1'b0;
            Done <= 1'b0;

            PreviousArithmeticDone <= ArithmeticDone;

            // Buffer the Newest Completed Decimal Result

            if (NewResultEvent) begin
                PendingDecimalText <= DecimalText;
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

                // Select the Pending Display Transaction

                STATE_IDLE: begin
                    Busy <= 1'b0;
                    TextInitialize <= 1'b0;

                    // Give newly received display events priority over
                    // previously buffered display transactions.

                    if (PendingValid && !NewDisplayEvent) begin
                        ActiveDecimalText <= PendingDecimalText;
                        ActiveResultError <= PendingResultError;

                        ActiveIsExpression <= PendingIsExpression;
                        ActiveExpressionRow <= PendingExpressionRow;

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

                        if (ActiveIsExpression) begin
                            TextData <= ActiveExpressionRow[{CharacterIndex, 3'b000} +: 8];
                        end
                        else
                        begin
                            TextData <= GetCharacter(CharacterIndex, ActiveDecimalText, ActiveResultError);
                        end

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

                // Retry Initialization When a Display Event Is Available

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
