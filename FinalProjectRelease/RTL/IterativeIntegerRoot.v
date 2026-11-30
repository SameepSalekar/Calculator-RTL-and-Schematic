`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/26/2026 05:41:51 PM
// Design Name: 
// Module Name: IterativeIntegerRoot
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


module IterativeIntegerRoot
#(parameter WIDTH = 16)
( input wire clk,
  input wire reset,
  input wire start,
  input wire [WIDTH - 1:0] radicand,
  output reg busy,
  output reg done,
  output reg [((WIDTH + 1) / 2) - 1:0] root);

      localparam N = (WIDTH + 1) / 2;
      localparam COUNT_WIDTH = $clog2(N + 1);

      reg [(2 * N) - 1:0] digits;
      reg [N - 1:0] partial_root;
      reg [N + 1:0] remainder;
      reg [COUNT_WIDTH - 1:0] left;

      wire [N + 1:0] shifted;
      wire [N + 1:0] trial;
      wire [N + 2:0] difference;
      wire take;
      wire [N - 1:0] next_root;

      // Before the last iteration the partial root has at most N-1 bits, so its remainder is at most 2*partial_root < 2**N.

      assign shifted = {remainder[N - 1:0], digits[(2 * N) - 1:(2 * N) - 2]};
      assign trial = {partial_root, 2'b01};
      assign difference = {1'b0, shifted} - {1'b0, trial};
      assign take = !difference[N + 2];
      assign next_root = (partial_root << 1) | take;

      always @(posedge clk) begin
        if (reset) begin
            busy <= 1'b0;
            done <= 1'b0;
            root <= {N{1'b0}};
        end
        else
        begin
            done <= 1'b0;

            if (busy) begin
                remainder <= take ? difference[N + 1:0] : shifted;
                partial_root <= next_root;
                digits <= digits << 2;
                left <= left - 1'b1;

                if (left == 1) begin
                    root <= next_root;
                    busy <= 1'b0;
                    done <= 1'b1;
                end
            end
            else
                if (start) begin
                    digits <= {{((2 * N) - WIDTH){1'b0}}, radicand};
                    partial_root <= {N{1'b0}};
                    remainder <= {(N + 2){1'b0}};
                    left <= N;
                    busy <= 1'b1;
                end
        end
      end
endmodule
