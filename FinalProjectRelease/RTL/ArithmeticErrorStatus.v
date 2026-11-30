`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/06/2026 04:50:55 PM
// Design Name: 
// Module Name: ArithmeticErrorStatus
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


module ArithmeticErrorStatus
#(parameter EXCEPTION_WIDTH = 5)
( input wire clk,
  input wire reset,
  input wire CaptureStatus,
  input wire ClearStatus,
  input wire ArithmeticErrorIn,
  input wire OverflowIn,
  input wire [EXCEPTION_WIDTH - 1:0] ExceptionVectorIn,
  output reg ArithmeticError,
  output reg InvalidOperation,
  output reg DivideByZero,
  output reg Overflow,
  output reg Underflow,
  output reg Inexact,
  output reg [EXCEPTION_WIDTH - 1:0] ExceptionVector,
  output reg ErrorValid,
  output wire AnyError);

      assign AnyError = ArithmeticError | InvalidOperation | DivideByZero | Overflow | Underflow | Inexact;

      always @(posedge clk) begin
        if (reset) begin
            ArithmeticError <= 1'b0;
            InvalidOperation <= 1'b0;
            DivideByZero <= 1'b0;
            Overflow <= 1'b0;
            Underflow <= 1'b0;
            Inexact <= 1'b0;
            ExceptionVector <= {EXCEPTION_WIDTH{1'b0}};
            ErrorValid <= 1'b0;
        end
        else
            if (CaptureStatus) begin
                ArithmeticError <= ArithmeticErrorIn;
                InvalidOperation <= ExceptionVectorIn[4];
                DivideByZero <= ExceptionVectorIn[3];
                Overflow <= OverflowIn | ExceptionVectorIn[2];
                Underflow <= ExceptionVectorIn[1];
                Inexact <= ExceptionVectorIn[0];
                ExceptionVector <= ExceptionVectorIn;
                ErrorValid <= 1'b1;
            end
            else
                if (ClearStatus) begin
                    ArithmeticError <= 1'b0;
                    InvalidOperation <= 1'b0;
                    DivideByZero <= 1'b0;
                    Overflow <= 1'b0;
                    Underflow <= 1'b0;
                    Inexact <= 1'b0;
                    ExceptionVector <= {EXCEPTION_WIDTH{1'b0}};
                    ErrorValid <= 1'b0;
                end
      end
endmodule