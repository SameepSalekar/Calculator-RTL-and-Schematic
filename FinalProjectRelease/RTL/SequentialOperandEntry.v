`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/25/2026 09:31:25 PM
// Design Name: 
// Module Name: SequentialOperandEntry
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: One confirmed operand per transaction. Outputs are qualified by Done.
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module SequentialOperandEntry
#(parameter WIDTH = 8,
  parameter FRACTIONAL_BITS = 4)
( input wire clk,
  input wire reset,
  input wire cancel,
  input wire start,
  input wire [63:0] entry_buffer,
  input wire [4:0] entry_length,
  input wire negative_in,
  input wire [1:0] mode_in,
  input wire signed_in,
  output reg done,
  output reg [15:0] encoded,
  output reg valid,
  output reg error,
  output reg overflow,
  output reg underflow,
  output reg inexact);

      localparam PARAM_OK = WIDTH >= 2 && WIDTH <= 16 && FRACTIONAL_BITS >= 0 && FRACTIONAL_BITS < WIDTH;
      localparam W = PARAM_OK ? WIDTH : 8;
      localparam F = PARAM_OK ? FRACTIONAL_BITS : 0;

      localparam [4:0] IDLE = 5'b00000;
      localparam [4:0] DIGIT = 5'b00001;
      localparam [4:0] ADD_DIGIT = 5'b00010;
      localparam [4:0] PREPARE = 5'b00011;
      localparam [4:0] EXP_COMPARE = 5'b00100;
      localparam [4:0] EXP_UPDATE = 5'b00101;
      localparam [4:0] DIV_PREPARE = 5'b00110;
      localparam [4:0] DIV_LOW = 5'b00111;
      localparam [4:0] DIV_HIGH = 5'b01000;
      localparam [4:0] DIV_COMMIT = 5'b01001;
      localparam [4:0] ROUND_COMPARE = 5'b01010;
      localparam [4:0] ROUND_ADD = 5'b01011;
      localparam [4:0] FORMAT = 5'b01100;
      localparam [4:0] PUBLISH = 5'b01101;

      wire [32:0] next_magnitude;
      wire [53:0] divisor_x10;
      wire [59:0] shifted_rem;
      wire [30:0] high_subtract;

      wire [56:0] limit;
      wire [56:0] selected_magnitude;
      wire [W - 1:0] magnitude_bits;
      wire [W - 1:0] signed_bits;
      wire [4:0] stored_exp;

      reg [4:0] state;
      reg [63:0] buffer;
      reg [4:0] remaining;

      reg negative;
      reg signed_mode;
      reg point_seen;
      reg digit_seen;

      reg [1:0] mode;

      reg [31:0] magnitude;
      reg [32:0] times_ten;
      reg [3:0] digit;

      reg [53:0] divisor;
      reg [53:0] divisor_x8;

      reg [69:0] exp_left;
      reg [69:0] exp_right;

      reg signed [5:0] trial_exp;
      reg signed [5:0] exponent;

      reg exp_ge;

      reg [4:0] left_shift;
      reg [2:0] right_shift;

      reg [55:0] dividend;
      reg [55:0] quotient;
      reg [55:0] remainder;

      reg [58:0] denominator;
      reg [5:0] bit_count;

      reg [30:0] low_difference;
      reg [29:0] high_difference;
      reg borrow;

      reg fraction_lost;
      reg round_up;

      reg [56:0] rounded;

      assign next_magnitude = times_ten + digit;

      assign divisor_x10 = divisor_x8 + (divisor << 1);

      assign shifted_rem = {3'b000, remainder, dividend[55]};

      assign high_subtract = {1'b0, shifted_rem[59:30]} - {2'b00, denominator[58:30]} - low_difference[30];

      assign limit = signed_mode ?
                     ((57'd1 << (W - 1)) - (negative ? 57'd0 : 57'd1)) :
                     ((57'd1 << W) - 57'd1);

      assign selected_magnitude = (mode == 2'b00) ? {1'b0, quotient} : rounded;

      assign magnitude_bits = selected_magnitude[W - 1:0];

      assign signed_bits = negative ? -magnitude_bits : magnitude_bits;

      assign stored_exp = exponent + 6'sb001111 + (rounded >= 2048); // Exponent bias = 15

      always @(posedge clk) begin
        if (reset || cancel) begin
            state <= IDLE;
            done <= 1'b0;
            encoded <= 16'b0000000000000000;
            valid <= 1'b0;
            error <= 1'b0;
            overflow <= 1'b0;
            underflow <= 1'b0;
            inexact <= 1'b0;
        end
        else
        begin
            done <= 1'b0;

            case (state)
                IDLE:
                    if (start) begin
                        buffer <= entry_buffer;
                        remaining <= entry_length;
                        negative <= negative_in;
                        signed_mode <= signed_in;
                        mode <= mode_in;
                        point_seen <= 1'b0;
                        digit_seen <= 1'b0;
                        magnitude <= {32{1'b0}};
                        divisor <= {{53{1'b0}}, 1'b1};
                        encoded <= 16'b0000000000000000;
                        valid <= 1'b0;
                        error <= !PARAM_OK || entry_length == 0 || entry_length > 16 || mode_in == 2'b11;
                        overflow <= 1'b0;
                        underflow <= 1'b0;
                        inexact <= 1'b0;
                        state <= (!PARAM_OK || entry_length == 0 || entry_length > 16 || mode_in == 2'b11) ? PUBLISH : DIGIT;
                    end

                DIGIT: begin
                    if (remaining == 0)
                        state <= PREPARE;
                    else
                    begin
                        buffer <= buffer >> 4;
                        remaining <= remaining - 1'b1;
                        if (buffer[3:0] == 4'b1010 && !point_seen) // Decimal point
                            point_seen <= 1'b1;
                        else
                            if (buffer[3:0] > 4'b1001) begin
                                error <= 1'b1;
                                state <= PUBLISH;
                            end
                            else
                            begin
                                digit_seen <= 1'b1;
                                digit <= buffer[3:0];
                                times_ten <= ({1'b0, magnitude} << 3) + ({1'b0, magnitude} << 1);
                                divisor_x8 <= divisor << 3;
                                state <= ADD_DIGIT;
                            end
                    end
                end

                ADD_DIGIT: begin
                    if (magnitude > 32'd429496729 || (magnitude == 32'd429496729 && digit > 4'b0101)) begin
                        error <= 1'b1;
                        state <= PUBLISH;
                    end
                    else
                    begin
                        magnitude <= next_magnitude[31:0];
                        if (point_seen)
                            divisor <= divisor_x10;
                        state <= DIGIT;
                    end
                end

                PREPARE: begin
                    // Match the original parser's normalization of negative zero.
                    negative <= negative && magnitude != 0;
                    left_shift <= (mode == 2'b01) ? F : 0;
                    right_shift <= 3'b000;
                    if (!digit_seen || (mode != 2'b10 && negative && magnitude != 0 && !signed_mode)) begin
                        error <= 1'b1;
                        state <= PUBLISH;
                    end
                    else
                        if (mode == 2'b10 && magnitude != 0) begin
                            trial_exp <= -6'sb001110; // -14
                            exponent <= -6'sb001111; // -15
                            exp_left <= {{24{1'b0}}, magnitude, {14{1'b0}}};
                            exp_right <= {{16{1'b0}}, divisor};
                            state <= EXP_COMPARE;
                        end
                        else
                            state <= DIV_PREPARE;
                end

                EXP_COMPARE: begin
                    exp_ge <= exp_left >= exp_right;
                    state <= EXP_UPDATE;
                end

                EXP_UPDATE: begin
                    if (trial_exp == 16 && exp_ge) begin
                        overflow <= 1'b1;
                        error <= 1'b1;
                        state <= PUBLISH;
                    end
                    else
                        if (!exp_ge || trial_exp == 16) begin
                            if (exponent == -6'sb001111) // -15
                                left_shift <= 5'b11000; // 24
                            else
                                if (exponent <= 6'sb001010) // 10
                                    left_shift <= 6'sb001010 - exponent;
                                else
                                    right_shift <= exponent - 6'sb001010;
                            state <= DIV_PREPARE;
                        end
                        else
                        begin
                            exponent <= trial_exp;
                            if (trial_exp < 0)
                                exp_left <= exp_left >> 1;
                            else
                                exp_right <= exp_right << 1;
                            trial_exp <= trial_exp + 1'b1;
                            state <= EXP_COMPARE;
                        end
                end

                DIV_PREPARE: begin
                    dividend <= {{24{1'b0}}, magnitude} << left_shift;
                    denominator <= {5'b00000, divisor} << right_shift;
                    quotient <= {56{1'b0}};
                    remainder <= {56{1'b0}};
                    bit_count <= 6'b111000; // 56
                    state <= DIV_LOW;
                end

                DIV_LOW: begin
                    low_difference <= {1'b0, shifted_rem[29:0]} - {1'b0, denominator[29:0]};
                    state <= DIV_HIGH;
                end

                DIV_HIGH: begin
                    {borrow, high_difference} <= high_subtract;
                    state <= DIV_COMMIT;
                end

                DIV_COMMIT: begin
                    remainder <= borrow ? shifted_rem[55:0] : {high_difference[25:0], low_difference[29:0]};
                    quotient <= {quotient[54:0], !borrow};
                    dividend <= dividend << 1;
                    bit_count <= bit_count - 1'b1;
                    state <= (bit_count == 1) ? ROUND_COMPARE : DIV_LOW;
                end

                ROUND_COMPARE: begin
                    fraction_lost <= remainder != 0;
                    round_up <= ({3'b000, remainder, 1'b0} > {1'b0, denominator}) ||
                                (({3'b000, remainder, 1'b0} == {1'b0, denominator}) && quotient[0]);
                    state <= ROUND_ADD;
                end

                ROUND_ADD: begin
                    rounded <= {1'b0, quotient} + round_up;
                    state <= FORMAT;
                end

                FORMAT: begin
                    if (mode == 2'b00 && fraction_lost)
                        error <= 1'b1;
                    else
                        if (mode != 2'b10) begin
                            inexact <= mode == 2'b01 && fraction_lost;
                            if (selected_magnitude > limit) begin
                                overflow <= 1'b1;
                                error <= 1'b1;
                            end
                            else
                            begin
                                encoded <= {{(16 - W){1'b0}}, signed_bits};
                                valid <= 1'b1;
                                underflow <= mode == 2'b01 && magnitude != 0 && selected_magnitude == 0;
                            end
                        end
                        else
                        begin
                            inexact <= fraction_lost;
                            if (magnitude == 0) begin
                                encoded <= 16'b0000000000000000;
                                valid <= 1'b1;
                            end
                            else
                                if (exponent == -6'sb001111) begin // -15
                                    encoded <= (rounded >= 1024) ? {negative, 5'b00001, 10'b0000000000} : {negative, 5'b00000, rounded[9:0]};
                                    underflow <= rounded < 1024 && fraction_lost;
                                    valid <= 1'b1;
                                end
                                else
                                    if (exponent == 6'sb001111 && rounded >= 2048) begin // 15
                                        overflow <= 1'b1;
                                        error <= 1'b1;
                                    end
                                    else
                                    begin
                                        encoded <= {negative, stored_exp, rounded[9:0]};
                                        valid <= 1'b1;
                                    end
                        end
                    state <= PUBLISH;
                end

                PUBLISH: begin
                    done <= 1'b1;
                    state <= IDLE;
                end

                default:
                    state <= IDLE;
            endcase
        end
      end
endmodule