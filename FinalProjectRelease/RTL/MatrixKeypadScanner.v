`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/09/2026 03:42:09 AM
// Design Name: 
// Module Name: MatrixKeypadScanner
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


module MatrixKeypadScanner
#(parameter CLOCK_FREQUENCY = 100000000,
  parameter SCAN_INTERVAL_US = 1000)
( input wire clk,
  input wire reset,
  input wire [3:0] ColumnIn,
  output reg [3:0] RowOut,
  output reg KeyValid,
  output reg [3:0] KeyCode);

      localparam SCAN_CYCLES = (CLOCK_FREQUENCY / 1000000) * SCAN_INTERVAL_US;
      localparam COUNTER_WIDTH = (SCAN_CYCLES > 1) ? $clog2(SCAN_CYCLES) : 1;

      reg [COUNTER_WIDTH - 1:0] ScanCounter;
      reg [1:0] ActiveRow;

      (* ASYNC_REG = "TRUE" *) reg [3:0] ColumnSync1;
      (* ASYNC_REG = "TRUE" *) reg [3:0] ColumnSync2;

      reg [15:0] FrameKeys;
      reg [15:0] CompletedFrame;

      reg [3:0] DecodedKey;
      reg ExactlyOneKey;

      integer i;

      always @(*) begin
        case (ActiveRow)
            2'b00: RowOut = 4'b1110;
            2'b01: RowOut = 4'b1101;
            2'b10: RowOut = 4'b1011;
            2'b11: RowOut = 4'b0111;
            default: RowOut = 4'b1111;
        endcase
      end

      always @(posedge clk) begin
        if (reset) begin
            ColumnSync1 <= 4'b1111;
            ColumnSync2 <= 4'b1111;
        end
        else
        begin
            ColumnSync1 <= ColumnIn;
            ColumnSync2 <= ColumnSync1;
        end
      end

      always @(*) begin
        CompletedFrame = FrameKeys;
        CompletedFrame[(4 * ActiveRow) +: 4] = ~ColumnSync2;
        ExactlyOneKey = (CompletedFrame != 16'b0) && ((CompletedFrame & (CompletedFrame - 16'b0000000000000001)) == 16'b0);
        DecodedKey = 4'b0000;

        for (i = 0; i < 16; i = i + 1) begin
            if (CompletedFrame[i])
                DecodedKey = i;
        end
      end

      always @(posedge clk) begin
        if (reset) begin
            ScanCounter <= {COUNTER_WIDTH{1'b0}};
            ActiveRow <= 2'b00;
            FrameKeys <= 16'b0;
            KeyValid <= 1'b0;
            KeyCode <= 4'b0000;
        end
        else
            if (ScanCounter == SCAN_CYCLES - 1) begin
                ScanCounter <= {COUNTER_WIDTH{1'b0}};

                if (ActiveRow == 2'b11) begin
                    ActiveRow <= 2'b00;
                    FrameKeys <= 16'b0;
                    KeyValid <= ExactlyOneKey;
                    KeyCode <= ExactlyOneKey ? DecodedKey : 4'b0000;
                end
                else
                begin
                    FrameKeys[(4 * ActiveRow) +: 4] <= ~ColumnSync2;
                    ActiveRow <= ActiveRow + 1'b1;
                end
            end
            else
                ScanCounter <= ScanCounter + 1'b1;
      end
endmodule