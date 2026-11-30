`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/26/2026 07:12:10 PM
// Design Name: 
// Module Name: Basys3_top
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


module Basys3_top(
    input wire clk,
    input wire btnC,
    input wire sw0,
    input wire [3:0] keypad_col,
    output wire [3:0] keypad_row,
    output wire [6:0] seg,
    output wire dp,
    output wire [3:0] an,
    output wire [15:0] led,
    output wire lcd_scl,
    inout wire lcd_sda
    );
    
    // Basys3 physical-pin wrapper
    
    // JA1-JA4: keypad columns
    // JA7-JA10: keypad rows
    // JB1: I2C SCL
    // JB2: I2C SDA
    // 3.3V electrical compatibility
    
    topModule #(.CLOCK_FREQUENCY(100000000), .WIDTH(8), .FRACTIONAL_BITS(4), .RESULT_WIDTH(32))
    Proteus (.clk(clk), .reset(btnC), .SignedModeSwitch(sw0), .KeypadColumns(keypad_col), .KeypadRows(keypad_row),
            .Segments(seg), .DecimalPoint(dp), .Anodes(an), .LCD_SCL(lcd_scl), .LCD_SDA(lcd_sda), .LEDs(led),
            .ArithmeticResult(), .ArithmeticResultValid(), .ArithmeticBusy(), .ArithmeticDone(), .ArithmeticError(),
            .EncodingError(), .ActiveNumericalMode(), .ActiveOperation(), .ActiveSignedMode(), .OperandAValue(), 
            .OperandBValue(), .LCDInitialized(), .LCDBusy(), .LCDDone(), .LCDError());
    
endmodule
