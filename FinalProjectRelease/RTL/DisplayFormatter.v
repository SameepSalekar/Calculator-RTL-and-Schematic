`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2026 03:49:50 AM
// Design Name: 
// Module Name: DisplayFormatter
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


module DisplayFormatter
#(parameter DATA_WIDTH = 16)
( input wire [DATA_WIDTH - 1:0] NumberIn,
  input wire DisplayMode,
  input wire SignedMode,
  input wire [3:0] DecimalPointPosition,
  input wire LeadingZeroBlank,
  output reg [15:0] DisplayData,
  output reg [3:0] DecimalPoints,
  output reg [3:0] DigitEnable,
  output reg NegativeIndicator,
  output reg Overflow);

      localparam MODE_DECIMAL = 1'b0;
      localparam MODE_HEXADECIMAL = 1'b1;

      reg [DATA_WIDTH - 1:0] Magnitude;
      reg [15:0] BCDResult;

      reg [3:0] ThousandsDigit;
      reg [3:0] HundredsDigit;
      reg [3:0] TensDigit;
      reg [3:0] OnesDigit;

      reg [3:0] DigitMask;

      integer i;
      integer j;

      // Format Binary Input for the Four-Digit Display
      always @(*) begin
        i = 0;
        j = 0;

        Magnitude = NumberIn;
        BCDResult = 16'b0000000000000000;

        ThousandsDigit = 4'b0000;
        HundredsDigit = 4'b0000;
        TensDigit = 4'b0000;
        OnesDigit = 4'b0000;

        DigitMask = 4'b1111;

        DisplayData = 16'b0000000000000000;
        DecimalPoints = 4'b0000;
        DigitEnable = 4'b1111;

        NegativeIndicator = 1'b0;
        Overflow = 1'b0;

        // Hexadecimal Display Mode
        if (DisplayMode == MODE_HEXADECIMAL) begin
            DisplayData = NumberIn[15:0];

            if (LeadingZeroBlank) begin
                if (DisplayData[15:12] == 4'b0000)
                    DigitMask[3] = 1'b0;

                if (DisplayData[15:8] == 8'b00000000)
                    DigitMask[2] = 1'b0;

                if (DisplayData[15:4] == 12'b000000000000)
                    DigitMask[1] = 1'b0;
            end

            DigitMask[0] = 1'b1;
            DigitEnable = DigitMask;
        end
        else
        begin
            // Decimal Display Mode
            // Determine the Magnitude and Sign
            if (SignedMode && NumberIn[DATA_WIDTH - 1]) begin
                NegativeIndicator = 1'b1;
                Magnitude = (~NumberIn) + 1'b1;
            end

            // Binary-to-BCD Conversion Using Double Dabble
            BCDResult = 16'b0000000000000000;

            for (i = DATA_WIDTH - 1; i >= 0; i = i - 1) begin
                for (j = 0; j < 4; j = j + 1) begin
                    if (BCDResult[j * 4 +: 4] >= 4'b0101)
                        BCDResult[j * 4 +: 4] = BCDResult[j * 4 +: 4] + 4'b0011;
                end

                BCDResult = {BCDResult[14:0], Magnitude[i]};
            end

            ThousandsDigit = BCDResult[15:12];
            HundredsDigit = BCDResult[11:8];
            TensDigit = BCDResult[7:4];
            OnesDigit = BCDResult[3:0];

            // Check the Four-Digit Display Limit
            if (Magnitude > 9999) begin
                Overflow = 1'b1;
                DisplayData = 16'b1110111011101110; // h'EEEE
                DigitEnable = 4'b1111;
            end
            else
            begin
                DisplayData = {ThousandsDigit, HundredsDigit, TensDigit, OnesDigit};

                // Optional Leading-Zero Blanking
                if (LeadingZeroBlank) begin
                    if (Magnitude < 1000)
                        DigitMask[3] = 1'b0;

                    if (Magnitude < 100)
                        DigitMask[2] = 1'b0;

                    if (Magnitude < 10)
                        DigitMask[1] = 1'b0;
                end

                DigitMask[0] = 1'b1;
                DigitEnable = DigitMask;
            end
        end

        // Apply Decimal Points Only to Enabled Digits
        DecimalPoints = DecimalPointPosition & DigitEnable;

        // Suppress Decimal Points During Overflow
        if (Overflow)
            DecimalPoints = 4'b0000;
      end
endmodule