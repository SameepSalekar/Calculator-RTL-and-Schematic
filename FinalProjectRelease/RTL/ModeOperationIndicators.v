`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 02:01:09 AM
// Design Name: 
// Module Name: ModeOperationIndicators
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


module ModeOperationIndicators(
    input wire reset,
    input wire [1:0] ArithmeticMode,
    input wire [3:0] ArithmeticOperation,
    input wire CalculationBusy,
    input wire CalculationDone,
    input wire ArithmeticError,
    input wire Overflow,
    input wire KeypadActivity,
    input wire DisplayActivity,
    input wire NegativeIndicator,
    output reg [15:0] LEDs
    );
    
    // Numerical Mode Definitions
    localparam [1:0] MODE_INTEGER = 2'b00;
    localparam [1:0] MODE_FIXED_POINT = 2'b01;
    localparam [1:0] MODE_FLOATING_POINT = 2'b10;
    
    // Arithmetic Operation Definitions
    // These operation codes match the external operation encoding of ProteusArithmeticCore.
    localparam [3:0] OP_ADD = 4'b0000;
    localparam [3:0] OP_SUBTRACT = 4'b0001;
    localparam [3:0] OP_COMPARE = 4'b0010;
    localparam [3:0] OP_MULTIPLY = 4'b0011;
    localparam [3:0] OP_SEQUENTIAL_MULTIPLY = 4'b0100;
    localparam [3:0] OP_ACCUMULATE = 4'b0101;
    localparam [3:0] OP_WIDE_ACCUMULATE = 4'b0110;
    localparam [3:0] OP_MAC = 4'b0111;
    localparam [3:0] OP_DIVIDE = 4'b1000;
    localparam [3:0] OP_SQUARE_ROOT = 4'b1001;
    localparam [3:0] OP_RUNNING_PRODUCT = 4'b1010;
    
    always @(*) begin
        LEDs = 16'b0000000000000000;

        if (!reset) begin
            // Numerical Mode Indicators
            case (ArithmeticMode)
                MODE_INTEGER:
                    LEDs[0] = 1'b1;

                MODE_FIXED_POINT:
                    LEDs[1] = 1'b1;

                MODE_FLOATING_POINT:
                    LEDs[2] = 1'b1;

                default:
                    LEDs[2:0] = 3'b000;
            endcase

            // Arithmetic Operation Indicators
            case (ArithmeticOperation)
                OP_ADD:
                    LEDs[3] = 1'b1;

                OP_SUBTRACT:
                    LEDs[4] = 1'b1;

                OP_MULTIPLY:
                    LEDs[5] = 1'b1;

                OP_DIVIDE:
                    LEDs[6] = 1'b1;

                OP_SQUARE_ROOT:
                    LEDs[7] = 1'b1;

                // Operations without dedicated LED indicators
                OP_COMPARE,
                OP_SEQUENTIAL_MULTIPLY,
                OP_ACCUMULATE,
                OP_WIDE_ACCUMULATE,
                OP_MAC,
                OP_RUNNING_PRODUCT:
                    LEDs[7:3] = 5'b00000;

                default:
                    LEDs[7:3] = 5'b00000;
            endcase

            // Calculation Status Indicators
            LEDs[8] = CalculationBusy;
            LEDs[9] = CalculationDone;
            LEDs[10] = ArithmeticError;
            LEDs[11] = Overflow;

            // Peripheral Activity Indicators
            LEDs[12] = KeypadActivity;
            LEDs[13] = DisplayActivity;

            // Reserved Indicator
            LEDs[14] = 1'b0;

            // Negative-Number Indicator
            // NegativeIndicator should be 0 during hexadecimal display.
            LEDs[15] = NegativeIndicator;
        end
    end    
    
endmodule
