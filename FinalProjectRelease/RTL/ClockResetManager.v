`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/19/2026 05:22:27 AM
// Design Name: 
// Module Name: ClockResetManager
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


module ClockResetManager
#(parameter CLOCK_FREQUENCY = 100000000)
( input wire clk,
  input wire reset,
  output wire SystemClock,
  output wire SystemReset,
  output reg MicrosecondEnable,
  output reg MillisecondEnable);

      localparam integer MICROSECOND_DIVIDER = CLOCK_FREQUENCY / 1000000;
      localparam integer MILLISECOND_DIVIDER = CLOCK_FREQUENCY / 1000;

      localparam integer MICROSECOND_COUNTER_WIDTH = (MICROSECOND_DIVIDER > 1) ? $clog2(MICROSECOND_DIVIDER) : 1;
      localparam integer MILLISECOND_COUNTER_WIDTH = (MILLISECOND_DIVIDER > 1) ? $clog2(MILLISECOND_DIVIDER) : 1;

      (* ASYNC_REG = "TRUE" *) reg ResetSynchronizer1;
      (* ASYNC_REG = "TRUE" *) reg ResetSynchronizer2;

      reg [MICROSECOND_COUNTER_WIDTH - 1:0] MicrosecondCounter;
      reg [MILLISECOND_COUNTER_WIDTH - 1:0] MillisecondCounter;

      assign SystemClock = clk;
      assign SystemReset = ResetSynchronizer2;

      // Asynchronous reset assertion and synchronous release
      always @(posedge clk or posedge reset) begin
        if (reset) begin
            ResetSynchronizer1 <= 1'b1;
            ResetSynchronizer2 <= 1'b1;
        end
        else
        begin
            ResetSynchronizer1 <= 1'b0;
            ResetSynchronizer2 <= ResetSynchronizer1;
        end
      end

      // Generate one-cycle microsecond enable pulses
      always @(posedge clk) begin
        if (SystemReset) begin
            MicrosecondCounter <= {MICROSECOND_COUNTER_WIDTH{1'b0}};
            MicrosecondEnable <= 1'b0;
        end
        else
            if (MicrosecondCounter == MICROSECOND_DIVIDER - 1) begin
                MicrosecondCounter <= {MICROSECOND_COUNTER_WIDTH{1'b0}};
                MicrosecondEnable <= 1'b1;
            end
            else
            begin
                MicrosecondCounter <= MicrosecondCounter + 1'b1;
                MicrosecondEnable <= 1'b0;
            end
      end

      // Generate one-cycle millisecond enable pulses
      always @(posedge clk) begin
        if (SystemReset) begin
            MillisecondCounter <= {MILLISECOND_COUNTER_WIDTH{1'b0}};
            MillisecondEnable <= 1'b0;
        end
        else
            if (MillisecondCounter == MILLISECOND_DIVIDER - 1) begin
                MillisecondCounter <= {MILLISECOND_COUNTER_WIDTH{1'b0}};
                MillisecondEnable <= 1'b1;
            end
            else
            begin
                MillisecondCounter <= MillisecondCounter + 1'b1;
                MillisecondEnable <= 1'b0;
            end
      end
endmodule