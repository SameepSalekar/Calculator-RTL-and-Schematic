`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/26/2026 02:07:39 AM
// Design Name: 
// Module Name: FP16AddSubClocked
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

`include "FP16Definitions.vh"

module FP16AddSubClocked(
    input wire clk,
    input wire reset,
    input wire start,
    input wire subtract,
    input wire [15:0] a,
    input wire [15:0] b,
    output wire busy,
    output reg done,
    output reg [15:0] result,
    output reg [4:0] flags
    );
    
    localparam [3:0] IDLE = 4'b0000;
    localparam [3:0] DECODE = 4'b0001;
    localparam [3:0] ORDER = 4'b0010;
    localparam [3:0] DIFF = 4'b0011;
    localparam [3:0] ALIGN = 4'b0100;
    localparam [3:0] SUM = 4'b0101;
    localparam [3:0] NORMALIZE = 4'b0110;
    localparam [3:0] WAIT_NORM = 4'b0111;
    localparam [3:0] ROUND = 4'b1000;
    localparam [3:0] PACK = 4'b1001;

    reg [3:0] state;

    reg [15:0] a_hold;
    reg [15:0] b_hold;
    reg sub_hold;

    wire sa;
    wire sb;

    wire signed [6:0] ea;
    wire signed [6:0] eb;
    wire [10:0] ma;
    wire [10:0] mb;

    wire special;
    wire invalid;
    wire [15:0] special_result;

    reg signed [6:0] exp_a;
    reg signed [6:0] exp_b;
    reg signed [6:0] large_exp;
    reg signed [6:0] small_exp;
    reg [10:0] sig_a;
    reg [10:0] sig_b;
    reg sign_a;
    reg sign_b;
    reg large_sign;
    reg small_sign;

    wire a_larger;

    reg [14:0] large_sig;
    reg [14:0] small_sig;
    reg [14:0] aligned_sig;

    reg [5:0] delta;

    wire [14:0] aligned;

    reg [15:0] sum;
    reg sum_sign;

    wire norm_done;
    wire [14:0] normalized;
    wire signed [6:0] norm_exp;

    wire round_sign;
    wire over;
    wire under;
    wire inexact;

    wire [4:0] round_exp;
    wire [9:0] round_fraction;
    wire [2:0] round_class;

    reg packed_sign;
    reg [4:0] packed_exp;
    reg [9:0] packed_fraction;
    reg [2:0] packed_class;
    reg [4:0] packed_flags;

    wire [15:0] packed_result;

    assign busy = state != IDLE;

    assign a_larger = exp_a > exp_b || (exp_a == exp_b && sig_a >= sig_b);

    FP16Unpacker UnpackA (.Value(a_hold), .Sign(sa), .UnbiasedExponent(ea), .Significand(ma));

    FP16Unpacker UnpackB (.Value(b_hold), .Sign(sb), .UnbiasedExponent(eb), .Significand(mb));

    FP16SpecialCaseResolver Special (.OperandA(a_hold), .OperandB(b_hold),
                                     .Operation(sub_hold ? `FP16_OP_SUBTRACT : `FP16_OP_ADD),
                                     .SpecialCaseDetected(special), .SpecialResult(special_result), 
                                     .InvalidOperation(invalid));

      FP16RightShiftJam #(.WIDTH(15), .SHIFT_AMOUNT_WIDTH(6))
      Alignment (.Value(small_sig), .ShiftAmount(delta), .ShiftedValue(aligned));

      FP16NormalizeClocked Normalizer (.clk(clk), .reset(reset), .start(state == NORMALIZE), .raw(sum), .exponent(large_exp), 
                                       .done(norm_done), .sig(normalized), .exp(norm_exp));

      FP16Rounder Rounder (.Sign(sum_sign), .ExponentIn(norm_exp), .SignificandIn({normalized[14:2], |normalized[1:0]}),
                           .ResultSign(round_sign), .StoredExponent(round_exp), .Fraction(round_fraction),
                           .Classification(round_class), .Overflow(over), .Underflow(under), .Inexact(inexact));

      FP16Packer Packer (.Sign(packed_sign), .StoredExponent(packed_exp), .Fraction(packed_fraction),
                         .Classification(packed_class), .PackedValue(packed_result));

      always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            done <= 1'b0;
            result <= 16'b0000000000000000;
            flags <= 5'b00000;
        end
        else
        begin
            done <= 1'b0;

            case (state)
                IDLE: if (start) begin
                    a_hold <= a;
                    b_hold <= b;
                    sub_hold <= subtract;
                    state <= DECODE;
                end

                DECODE: if (special) begin
                    result <= special_result;
                    flags <= {invalid, 4'b0000};
                    done <= 1'b1;
                    state <= IDLE;
                end
                else
                begin
                    exp_a <= ea;
                    exp_b <= eb;
                    sig_a <= ma;
                    sig_b <= mb;
                    sign_a <= sa;
                    sign_b <= sb ^ sub_hold;
                    state <= ORDER;
                end

                ORDER: begin
                    large_exp <= a_larger ? exp_a : exp_b;
                    small_exp <= a_larger ? exp_b : exp_a;
                    large_sig <= {a_larger ? sig_a : sig_b, 4'b0000};
                    small_sig <= {a_larger ? sig_b : sig_a, 4'b0000};
                    large_sign <= a_larger ? sign_a : sign_b;
                    small_sign <= a_larger ? sign_b : sign_a;
                    state <= DIFF;
                end

                DIFF: begin
                    delta <= large_exp - small_exp;
                    state <= ALIGN;
                end

                ALIGN: begin
                    aligned_sig <= aligned;
                    state <= SUM;
                end

                SUM: begin
                    sum <= (large_sign == small_sign) ? {1'b0, large_sig} + {1'b0, aligned_sig} : {1'b0, large_sig} - {1'b0, aligned_sig};

                    sum_sign <= (large_sign == small_sign || large_sig != aligned_sig) ? large_sign : 1'b0;

                    state <= NORMALIZE;
                end

                NORMALIZE:
                    state <= WAIT_NORM;

                WAIT_NORM: if (norm_done)
                    state <= ROUND;

                ROUND: begin
                    packed_sign <= round_sign;
                    packed_exp <= round_exp;
                    packed_fraction <= round_fraction;
                    packed_class <= round_class;
                    packed_flags <= {2'b00, over, under, inexact};
                    state <= PACK;
                end

                PACK: begin
                    result <= packed_result;
                    flags <= packed_flags;
                    done <= 1'b1;
                    state <= IDLE;
                end

                default:
                    state <= IDLE;
            endcase
        end
      end
    
endmodule