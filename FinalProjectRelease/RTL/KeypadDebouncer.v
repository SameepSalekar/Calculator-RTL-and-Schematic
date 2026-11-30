`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/08/2026 11:33:51 PM
// Design Name: 
// Module Name: KeypadDebouncer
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


module KeypadDebouncer 
#(parameter CLOCK_FREQUENCY = 100000000,
  parameter DEBOUNCE_TIME_MS = 20)
( input wire clk,
  input wire reset,
  input wire KeyValidIn,
  input wire [3:0] KeyCodeIn,
  output reg [3:0] KeyCode,
  output reg KeyDown,
  output reg KeyPressed,
  output reg KeyReleased);
  
  localparam DEBOUNCE_CYCLES = ((CLOCK_FREQUENCY / 1000) * DEBOUNCE_TIME_MS);
  localparam COUNTER_WIDTH = (DEBOUNCE_CYCLES > 1) ? $clog2(DEBOUNCE_CYCLES) : 1;
  
  reg [COUNTER_WIDTH - 1:0] DebounceCounter;
  reg [4:0] CandidateKey;
  reg [4:0] StableKey;
  
  wire [4:0] CurrentKey;
  
  assign CurrentKey = KeyValidIn ? {1'b1, KeyCodeIn} : 5'b00000;
  
  always @(posedge clk) begin
    if (reset) begin
        DebounceCounter <= {COUNTER_WIDTH{1'b0}};
        CandidateKey <= 5'b00000;
        StableKey <= 5'b00000;
        KeyCode <= 4'b0000;
        KeyDown <= 1'b0;
        KeyPressed <= 1'b0;
        KeyReleased <= 1'b0;
    end
    else
    begin
        KeyPressed <= 1'b0;
        KeyReleased <= 1'b0;
        
        if (CurrentKey != CandidateKey) begin
            CandidateKey <= CurrentKey;
            DebounceCounter <= {COUNTER_WIDTH{1'b0}};
        end
        else
            if (DebounceCounter < DEBOUNCE_CYCLES - 1) begin
                DebounceCounter <= DebounceCounter + 1'b1;
            end 
            else
                if (StableKey != CandidateKey) begin
                    DebounceCounter <= {COUNTER_WIDTH{1'b0}};
                    StableKey <= CandidateKey;
                    KeyDown <= CandidateKey[4];
                    
                    if (CandidateKey[4]) begin
                        KeyCode <= CandidateKey[3:0];
                        KeyPressed <= 1'b1;
                    end
                    
                    if (StableKey[4] && !CandidateKey[4]) begin
                        KeyReleased <= 1'b1;
                    end
                end       
    end  
  end
endmodule
