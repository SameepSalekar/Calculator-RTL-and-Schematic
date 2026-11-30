`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 07:21:17 PM
// Design Name: 
// Module Name: SevenSegmentDriver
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


module SevenSegmentDriver
#(parameter CLOCK_FREQUENCY = 100000000,
  parameter REFRESH_FREQUENCY = 1000)
( input wire clk,
  input wire reset,
  input wire [15:0] DisplayData,
  input wire [3:0] DecimalPoints,
  input wire [3:0] DigitEnable,
  output reg [6:0] Segments,
  output reg DecimalPoint,
  output reg [3:0] Anodes);

      localparam integer DIGIT_SCAN_FREQUENCY = REFRESH_FREQUENCY * 4;
      localparam integer CLOCK_DIVIDER = CLOCK_FREQUENCY / DIGIT_SCAN_FREQUENCY;
      localparam integer COUNTER_WIDTH = (CLOCK_DIVIDER > 1) ? $clog2(CLOCK_DIVIDER) : 1;

      reg [COUNTER_WIDTH - 1:0] ClockCounter;
      reg [1:0] ActiveDigit;

      reg [3:0] CurrentNibble;
      reg CurrentDecimalPoint;
      reg CurrentDigitEnable;

      reg [6:0] SegmentPattern;

      wire ClockEnable;

      assign ClockEnable = (ClockCounter == CLOCK_DIVIDER - 1);

      // Clock Divider and Digit Selection
      always @(posedge clk) begin
        if (reset) begin
            ClockCounter <= {COUNTER_WIDTH{1'b0}};
            ActiveDigit <= 2'b00;
        end
        else
            if (ClockEnable) begin
                ClockCounter <= {COUNTER_WIDTH{1'b0}};
                ActiveDigit <= ActiveDigit + 1'b1;
            end
            else
                ClockCounter <= ClockCounter + 1'b1;
      end

      // Active Digit Selection
      always @(*) begin
        CurrentNibble = 4'b0000;
        CurrentDecimalPoint = 1'b0;
        CurrentDigitEnable = 1'b0;

        case (ActiveDigit)
            2'b00: begin
                CurrentNibble = DisplayData[3:0];
                CurrentDecimalPoint = DecimalPoints[0];
                CurrentDigitEnable = DigitEnable[0];
            end

            2'b01: begin
                CurrentNibble = DisplayData[7:4];
                CurrentDecimalPoint = DecimalPoints[1];
                CurrentDigitEnable = DigitEnable[1];
            end

            2'b10: begin
                CurrentNibble = DisplayData[11:8];
                CurrentDecimalPoint = DecimalPoints[2];
                CurrentDigitEnable = DigitEnable[2];
            end

            2'b11: begin
                CurrentNibble = DisplayData[15:12];
                CurrentDecimalPoint = DecimalPoints[3];
                CurrentDigitEnable = DigitEnable[3];
            end

            default: begin
                CurrentNibble = 4'b0000;
                CurrentDecimalPoint = 1'b0;
                CurrentDigitEnable = 1'b0;
            end
        endcase
      end

      // Hexadecimal-to-Seven-Segment Decoder
      always @(*) begin
        case (CurrentNibble)
            4'b0000: SegmentPattern = 7'b1000000; // h'0
            4'b0001: SegmentPattern = 7'b1111001; // h'1
            4'b0010: SegmentPattern = 7'b0100100; // h'2
            4'b0011: SegmentPattern = 7'b0110000; // h'3

            4'b0100: SegmentPattern = 7'b0011001; // h'4
            4'b0101: SegmentPattern = 7'b0010010; // h'5
            4'b0110: SegmentPattern = 7'b0000010; // h'6
            4'b0111: SegmentPattern = 7'b1111000; // h'7

            4'b1000: SegmentPattern = 7'b0000000; // h'8
            4'b1001: SegmentPattern = 7'b0010000; // h'9
            4'b1010: SegmentPattern = 7'b0001000; // h'A
            4'b1011: SegmentPattern = 7'b0000011; // h'B

            4'b1100: SegmentPattern = 7'b1000110; // h'C
            4'b1101: SegmentPattern = 7'b0100001; // h'D
            4'b1110: SegmentPattern = 7'b0000110; // h'E
            4'b1111: SegmentPattern = 7'b0001110; // h'F

            default: SegmentPattern = 7'b1111111;
        endcase
      end

      // Active-Low Segments, Decimal Point, and Anodes
      always @(*) begin
        Segments = 7'b1111111;
        DecimalPoint = 1'b1;
        Anodes = 4'b1111;

        if (!reset && CurrentDigitEnable) begin
            Segments = SegmentPattern;
            DecimalPoint = ~CurrentDecimalPoint;

            case (ActiveDigit)
                2'b00: Anodes = 4'b1110;
                2'b01: Anodes = 4'b1101;
                2'b10: Anodes = 4'b1011;
                2'b11: Anodes = 4'b0111;

                default: Anodes = 4'b1111;
            endcase
        end
      end
endmodule