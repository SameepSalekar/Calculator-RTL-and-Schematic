`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/26/2026 06:02:00 PM
// Design Name: 
// Module Name: FP16NormalizeClocked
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


// One-bit normalization steps preserve sticky information on right shifts.

module FP16NormalizeClocked
#(parameter W = 15)
( input wire clk,
  input wire reset,
  input wire start,
  input wire [W:0] raw,
  input wire signed [6:0] exponent,
  output reg done,
  output reg [W - 1:0] sig,
  output reg signed [6:0] exp);

      reg active;

      always @(posedge clk) begin
        if (reset) begin
            active <= 1'b0;
            done <= 1'b0;
        end
        else
        begin
            done <= 1'b0;

            if (!active) begin
                if (start) begin
                    active <= 1'b1;
                    sig <= raw[W] ? {raw[W:2], raw[1] | raw[0]} : raw[W - 1:0];
                    exp <= exponent + (raw[W] ? 7'sd1 : 7'sd0);
                end
            end
            else
                if (sig == 0) begin
                    exp <= -7'sd14;
                    done <= 1'b1;
                    active <= 1'b0;
                end
                else
                    if (exp < -7'sd14) begin
                        sig <= {1'b0, sig[W - 1:2], sig[1] | sig[0]};
                        exp <= exp + 7'sd1;
                    end
                    else
                        if (!sig[W - 1] && exp > -7'sd14) begin
                            sig <= sig << 1;
                            exp <= exp - 7'sd1;
                        end
                        else
                        begin
                            done <= 1'b1;
                            active <= 1'b0;
                        end
        end
      end
endmodule