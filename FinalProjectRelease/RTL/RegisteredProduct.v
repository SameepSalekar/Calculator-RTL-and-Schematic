`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/26/2026 06:36:58 PM
// Design Name: 
// Module Name: RegisteredProduct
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

module RegisteredProduct
#(parameter WIDTH = 8)
( input wire clk,
  input wire reset,
  input wire start,
  input wire signed_mode,
  input wire [WIDTH - 1:0] a,
  input wire [WIDTH - 1:0] b,
  output wire busy,
  output reg done,
  output reg [(2 * WIDTH) - 1:0] product);

      reg pending;
      reg signed [WIDTH:0] a_hold;
      reg signed [WIDTH:0] b_hold;

      assign busy = pending;

      always @(posedge clk) begin
        if (reset) begin
            pending <= 1'b0;
            done <= 1'b0;
            product <= {(2 * WIDTH){1'b0}};
        end
        else
        begin
            done <= pending;

            if (pending) begin
                product <= a_hold * b_hold;
                pending <= 1'b0;
            end
            else
                if (start) begin
                    a_hold <= {signed_mode && a[WIDTH - 1], a};
                    b_hold <= {signed_mode && b[WIDTH - 1], b};
                    pending <= 1'b1;
                end
        end
      end
endmodule