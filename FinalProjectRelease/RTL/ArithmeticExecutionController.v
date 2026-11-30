`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/06/2026 09:00:10 PM
// Design Name: 
// Module Name: ArithmeticExecutionController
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


module ArithmeticExecutionController(
    input wire clk,
    input wire reset,
    input wire Start,
    input wire Clear,
    input wire RequestValid,
    input wire EngineBusy,
    input wire EngineDone,
    output wire EngineStart,
    output wire EngineClear,
    output wire CaptureResult,
    output wire CaptureStatus,
    output wire ClearResult,
    output wire ClearStatus,
    output wire ClearRequest,
    output wire Busy,
    output reg Done
    );
    
    localparam STATE_IDLE = 2'b00;
    localparam STATE_START = 2'b01;
    localparam STATE_WAIT = 2'b10;
    
    reg [1:0] CurrentState;
    reg [1:0] NextState;
    
    wire ExecutionComplete;
    
    assign EngineStart = (CurrentState == STATE_START) && ~Clear;
    
    assign EngineClear = Clear;
    
    assign ExecutionComplete = ((CurrentState == STATE_START) || (CurrentState == STATE_WAIT)) && EngineDone && ~Clear;
    
    assign CaptureResult = ExecutionComplete;
    
    assign CaptureStatus = ExecutionComplete;
    
    assign ClearResult = Clear;
    
    assign ClearRequest = ExecutionComplete || Clear;
    
    assign Busy = (CurrentState != STATE_IDLE); 
    
    always@(*)begin
        NextState = CurrentState;
        
        case (CurrentState) 
        
            STATE_IDLE: begin
                if (Start && RequestValid) begin
                    NextState = STATE_START; 
                end
            end
            
            STATE_START: begin
                if (EngineDone) begin
                    NextState = STATE_IDLE;
                end    
                else
                begin
                    NextState = STATE_WAIT;
                end
            end
            
            STATE_WAIT: begin
                if (EngineDone) begin
                    NextState = STATE_IDLE;
                end
            end
            
            default: begin
                NextState = STATE_IDLE;
            end
        endcase
    end
    
    
    always@(posedge clk)begin
        if (reset) begin
            CurrentState <= STATE_IDLE;
            Done <= 1'b0;
        end
        else
            if (Clear) begin
                CurrentState <= STATE_IDLE;
                Done <= 1'b0;
            end
            else
            begin
                CurrentState <= NextState;
                Done <= ExecutionComplete;
            end    
    end    
endmodule
