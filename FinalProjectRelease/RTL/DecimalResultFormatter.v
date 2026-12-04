`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 03:39:50 AM
// Design Name: 
// Module Name: DecimalResultFormatter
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


module DecimalResultFormatter(
    input wire clk,
    input wire reset,
    input wire START,
    input wire [31:0] ResultIn,
    input wire [1:0] NumericalMode,
    input wire SignedMode,
    input wire ComparisonResult,
    input wire ResultError,
    output reg [95:0] DecimalText,
    output reg BUSY,
    output reg DONE
    );
    
localparam MODE_INTEGER     = 2'b00;
    localparam MODE_FIXED_POINT = 2'b01;
    localparam MODE_FP16        = 2'b10;

    localparam STATE_IDLE              = 4'b0000;
    localparam STATE_DECODE            = 4'b0001;
    localparam STATE_PREPARE           = 4'b0010;
    localparam STATE_BINARY_TO_BCD     = 4'b0011;
    localparam STATE_SIGN              = 4'b0100;
    localparam STATE_INTEGER_DIGITS    = 4'b0101;
    localparam STATE_DECIMAL_POINT     = 4'b0110;
    localparam STATE_FRACTION_MULTIPLY = 4'b0111;
    localparam STATE_FRACTION_DIGIT    = 4'b1000;
    localparam STATE_SCIENTIFIC_POINT  = 4'b1001;
    localparam STATE_EXPONENT_MARKER   = 4'b1010;
    localparam STATE_EXPONENT_SIGN     = 4'b1011;
    localparam STATE_EXPONENT_DIGIT    = 4'b1100;
    localparam STATE_COMPLETE         = 4'b1101;

    localparam ASCII_SPACE = 8'b00100000;
    localparam ASCII_ZERO  = 8'b00110000;
    localparam ASCII_MINUS = 8'b00101101;
    localparam ASCII_POINT = 8'b00101110;
    localparam ASCII_E     = 8'b01000101;

    localparam [3:0] MAX_FRACTION_DIGITS = 4'b0110;
    localparam [3:0] MAX_TEXT_LENGTH = 4'b1100;

    // State and Input Registers

    reg [3:0] CurrentState;

    reg [31:0] HeldResult;
    reg [1:0] HeldNumericalMode;
    reg HeldSignedMode;
    reg HeldComparisonResult;
    reg HeldResultError;

    // Numerical Representation Registers

    reg NegativeResult;

    // The upper sixteen bits contain the integer magnitude.
    // The lower twenty-four bits contain the binary fraction.

    reg [39:0] ScaledMagnitude;

    reg [15:0] IntegerShiftRegister;
    reg [23:0] FractionRegister;

    // Binary-to-BCD Conversion Registers

    reg [19:0] BCDRegister;
    reg [19:0] AdjustedBCD;

    reg [4:0] ConversionCount;
    reg [2:0] IntegerDigitIndex;

    // Decimal Character Generation Registers

    reg [95:0] WorkingText;
    reg [3:0] CharacterIndex;
    reg [3:0] FractionDigitCount;
    reg LeadingDigitWritten;

    reg [27:0] FractionProductRegister;

    // Scientific Notation Registers

    reg ScientificNotation;
    reg ScientificDigitWritten;
    reg [3:0] ScientificExponent;

    // Numerical Decoding Signals

    wire IntegerNegative;
    wire [7:0] IntegerMagnitude;

    wire FP16Sign;
    wire [4:0] FP16Exponent;
    wire [9:0] FP16Fraction;
    wire [10:0] FP16Significand;
    wire [39:0] FP16ScaledMagnitude;

    // Decimal Conversion Signals

    wire [3:0] CurrentIntegerDigit;
    wire [3:0] CurrentFractionDigit;
    wire [27:0] ExtendedFraction;
    wire [27:0] FractionProduct;

    integer DigitIndex;

    // Signed Integer and Fixed-Point Magnitude

    assign IntegerNegative = HeldSignedMode && HeldResult[7];
    assign IntegerMagnitude = IntegerNegative ? (~HeldResult[7:0] + 8'b00000001) : HeldResult[7:0];

    // IEEE 754 Binary16 Field Extraction

    assign FP16Sign = HeldResult[15];
    assign FP16Exponent = HeldResult[14:10];
    assign FP16Fraction = HeldResult[9:0];

    assign FP16Significand = {(FP16Exponent != 5'b00000), FP16Fraction};

    // Scaling the FP16 magnitude by 2^24 allows every finite binary16
    // value to be represented exactly using an unsigned 40-bit number.
    //
    // Subnormal: Significand * 2^(-24)
    // Normal:    Significand * 2^(Exponent - 25)

    assign FP16ScaledMagnitude = (FP16Exponent == 5'b00000) ? {29'b0, FP16Significand} : ({29'b0, FP16Significand} << (FP16Exponent - 5'b00001));

    // Decimal Digit Extraction

    assign CurrentIntegerDigit = BCDRegister[{IntegerDigitIndex, 2'b00} +: 4];
    assign CurrentFractionDigit = FractionProductRegister[27:24];

    // Multiplication by ten using shift-and-add arithmetic.

    assign ExtendedFraction = {4'b0000, FractionRegister};
    assign FractionProduct = (ExtendedFraction << 2'b11) + (ExtendedFraction << 1'b1);

    // Double Dabble Adjustment

    always @(*) begin
        AdjustedBCD = BCDRegister;

        for (DigitIndex = 0; DigitIndex < 5; DigitIndex = DigitIndex + 1) begin
            if (BCDRegister[(DigitIndex * 4) +: 4] >= 4'b0101) begin
                AdjustedBCD[(DigitIndex * 4) +: 4] = BCDRegister[(DigitIndex * 4) +: 4] + 4'b0011;
            end
        end
    end

    // Sequential Decimal Conversion Controller

    always @(posedge clk) begin
        if (reset) begin
            CurrentState <= STATE_IDLE;

            HeldResult <= 32'b0;
            HeldNumericalMode <= MODE_INTEGER;
            HeldSignedMode <= 1'b0;
            HeldComparisonResult <= 1'b0;
            HeldResultError <= 1'b0;

            NegativeResult <= 1'b0;
            ScaledMagnitude <= 40'b0;

            IntegerShiftRegister <= 16'b0;
            FractionRegister <= 24'b0;

            BCDRegister <= 20'b0;
            ConversionCount <= 5'b00000;
            IntegerDigitIndex <= 3'b100;

            WorkingText <= {12{ASCII_SPACE}};
            DecimalText <= {12{ASCII_SPACE}};

            CharacterIndex <= 4'b0000;
            FractionDigitCount <= 4'b0000;
            LeadingDigitWritten <= 1'b0;

            FractionProductRegister <= 28'b0;

            ScientificNotation <= 1'b0;
            ScientificDigitWritten <= 1'b0;
            ScientificExponent <= 4'b0000;

            BUSY <= 1'b0;
            DONE <= 1'b0;
        end
        else
        begin
            DONE <= 1'b0;

            case (CurrentState)

                // Accept and Store a New Conversion Request

                STATE_IDLE: begin
                    BUSY <= 1'b0;

                    if (START) begin
                        HeldResult <= ResultIn;
                        HeldNumericalMode <= NumericalMode;
                        HeldSignedMode <= SignedMode;
                        HeldComparisonResult <= ComparisonResult;
                        HeldResultError <= ResultError;

                        WorkingText <= {12{ASCII_SPACE}};

                        NegativeResult <= 1'b0;
                        ScaledMagnitude <= 40'b0;

                        CharacterIndex <= 4'b0000;
                        FractionDigitCount <= 4'b0000;
                        LeadingDigitWritten <= 1'b0;

                        ScientificNotation <= 1'b0;
                        ScientificDigitWritten <= 1'b0;
                        ScientificExponent <= 4'b0000;

                        BUSY <= 1'b1;
                        CurrentState <= STATE_DECODE;
                    end
                end

                // Decode the Arithmetic Result

                STATE_DECODE: begin
                    if (HeldResultError) begin
                        WorkingText[39:0] <= 40'b0101001001001111010100100101001001000101; // ERROR
                        CurrentState <= STATE_COMPLETE;
                    end
                    else
                    begin
                        if (HeldComparisonResult) begin
                            NegativeResult <= 1'b0;
                            ScaledMagnitude <= {15'b0, HeldResult[0], 24'b0};

                            CurrentState <= STATE_PREPARE;
                        end
                        else
                        begin
                            case (HeldNumericalMode)

                                MODE_INTEGER: begin
                                    NegativeResult <= IntegerNegative;
                                    ScaledMagnitude <= {8'b0, IntegerMagnitude, 24'b0};

                                    CurrentState <= STATE_PREPARE;
                                end

                                MODE_FIXED_POINT: begin
                                    NegativeResult <= IntegerNegative;
                                    ScaledMagnitude <= {12'b0, IntegerMagnitude, 20'b0};

                                    CurrentState <= STATE_PREPARE;
                                end

                                MODE_FP16: begin
                                    if (FP16Exponent == 5'b11111) begin
                                        if (FP16Fraction != 10'b0) begin
                                            WorkingText[23:0] <= 24'b010011100110000101001110; // NaN
                                        end
                                        else
                                        begin
                                            if (FP16Sign) begin
                                                WorkingText[31:0] <= 32'b01000110010011100100100100101101; // -INF
                                            end
                                            else
                                            begin
                                                WorkingText[23:0] <= 24'b010001100100111001001001; // INF
                                            end
                                        end

                                        CurrentState <= STATE_COMPLETE;
                                    end
                                    else
                                    begin
                                        NegativeResult <= FP16Sign;
                                        ScaledMagnitude <= FP16ScaledMagnitude;

                                        // Use scientific notation below approximately 0.001.

                                        ScientificNotation <= (FP16ScaledMagnitude != 40'b0) && (FP16ScaledMagnitude < 40'b0000000000000000000000000100000110001001);

                                        CurrentState <= STATE_PREPARE;
                                    end
                                end

                                default: begin
                                    WorkingText[39:0] <= 40'b0101001001001111010100100101001001000101; // ERROR
                                    CurrentState <= STATE_COMPLETE;
                                end

                            endcase
                        end
                    end
                end

                // Separate Integer and Fractional Magnitudes

                STATE_PREPARE: begin
                    IntegerShiftRegister <= ScaledMagnitude[39:24];
                    FractionRegister <= ScaledMagnitude[23:0];

                    BCDRegister <= 20'b0;
                    ConversionCount <= 5'b00000;

                    IntegerDigitIndex <= 3'b100;

                    CurrentState <= STATE_BINARY_TO_BCD;
                end

                // Sequential Binary-to-BCD Conversion

                STATE_BINARY_TO_BCD: begin
                    BCDRegister <= {AdjustedBCD[18:0], IntegerShiftRegister[15]};
                    IntegerShiftRegister <= {IntegerShiftRegister[14:0], 1'b0};

                    if (ConversionCount == 5'b01111) begin
                        CurrentState <= STATE_SIGN;
                    end
                    else
                    begin
                        ConversionCount <= ConversionCount + 1'b1;
                    end
                end

                // Insert the Negative Sign

                STATE_SIGN: begin
                    if (NegativeResult) begin
                        WorkingText[7:0] <= ASCII_MINUS;
                        CharacterIndex <= 4'b0001;
                    end

                    if (ScientificNotation) begin
                        CurrentState <= STATE_FRACTION_MULTIPLY;
                    end
                    else
                    begin
                        CurrentState <= STATE_INTEGER_DIGITS;
                    end
                end

                // Generate Integer Decimal Characters

                STATE_INTEGER_DIGITS: begin
                    if ((CurrentIntegerDigit != 4'b0000) || LeadingDigitWritten || (IntegerDigitIndex == 3'b000)) begin
                        WorkingText[{CharacterIndex, 3'b000} +: 8] <= ASCII_ZERO + {4'b0000, CurrentIntegerDigit};

                        CharacterIndex <= CharacterIndex + 1'b1;
                        LeadingDigitWritten <= 1'b1;
                    end

                    if (IntegerDigitIndex == 3'b000) begin
                        if (FractionRegister == 24'b0) begin
                            CurrentState <= STATE_COMPLETE;
                        end
                        else
                        begin
                            CurrentState <= STATE_DECIMAL_POINT;
                        end
                    end
                    else
                    begin
                        IntegerDigitIndex <= IntegerDigitIndex - 1'b1;
                    end
                end

                // Insert the Decimal Point

                STATE_DECIMAL_POINT: begin
                    WorkingText[{CharacterIndex, 3'b000} +: 8] <= ASCII_POINT;
                    CharacterIndex <= CharacterIndex + 1'b1;

                    CurrentState <= STATE_FRACTION_MULTIPLY;
                end

                // Generate the Next Fractional Decimal Digit

                STATE_FRACTION_MULTIPLY: begin
                    FractionProductRegister <= FractionProduct;

                    CurrentState <= STATE_FRACTION_DIGIT;
                end

                STATE_FRACTION_DIGIT: begin
                    FractionRegister <= FractionProductRegister[23:0];

                    if (ScientificNotation && !ScientificDigitWritten) begin
                        ScientificExponent <= ScientificExponent + 1'b1;

                        if (CurrentFractionDigit != 4'b0000) begin
                            WorkingText[{CharacterIndex, 3'b000} +: 8] <= ASCII_ZERO + {4'b0000, CurrentFractionDigit};

                            CharacterIndex <= CharacterIndex + 1'b1;
                            ScientificDigitWritten <= 1'b1;

                            if (FractionProductRegister[23:0] == 24'b0) begin
                                CurrentState <= STATE_EXPONENT_MARKER;
                            end
                            else
                            begin
                                CurrentState <= STATE_SCIENTIFIC_POINT;
                            end
                        end
                        else
                        begin
                            CurrentState <= STATE_FRACTION_MULTIPLY;
                        end
                    end
                    else
                    begin
                        WorkingText[{CharacterIndex, 3'b000} +: 8] <= ASCII_ZERO + {4'b0000, CurrentFractionDigit};

                        CharacterIndex <= CharacterIndex + 1'b1;
                        FractionDigitCount <= FractionDigitCount + 1'b1;

                        if (ScientificNotation) begin
                            if ((FractionProductRegister[23:0] == 24'b0) || (FractionDigitCount == MAX_FRACTION_DIGITS - 1'b1) || (CharacterIndex == MAX_TEXT_LENGTH - 4'b0100)) begin
                                CurrentState <= STATE_EXPONENT_MARKER;
                            end
                            else
                            begin
                                CurrentState <= STATE_FRACTION_MULTIPLY;
                            end
                        end
                        else
                        begin
                            if ((FractionProductRegister[23:0] == 24'b0) || (FractionDigitCount == MAX_FRACTION_DIGITS - 1'b1) || (CharacterIndex == MAX_TEXT_LENGTH - 1'b1)) begin
                                CurrentState <= STATE_COMPLETE;
                            end
                            else
                            begin
                                CurrentState <= STATE_FRACTION_MULTIPLY;
                            end
                        end
                    end
                end

                // Scientific Notation Character Generation

                STATE_SCIENTIFIC_POINT: begin
                    WorkingText[{CharacterIndex, 3'b000} +: 8] <= ASCII_POINT;
                    CharacterIndex <= CharacterIndex + 1'b1;

                    CurrentState <= STATE_FRACTION_MULTIPLY;
                end

                STATE_EXPONENT_MARKER: begin
                    WorkingText[{CharacterIndex, 3'b000} +: 8] <= ASCII_E;
                    CharacterIndex <= CharacterIndex + 1'b1;

                    CurrentState <= STATE_EXPONENT_SIGN;
                end

                STATE_EXPONENT_SIGN: begin
                    WorkingText[{CharacterIndex, 3'b000} +: 8] <= ASCII_MINUS;
                    CharacterIndex <= CharacterIndex + 1'b1;

                    CurrentState <= STATE_EXPONENT_DIGIT;
                end

                STATE_EXPONENT_DIGIT: begin
                    WorkingText[{CharacterIndex, 3'b000} +: 8] <= ASCII_ZERO + {4'b0000, ScientificExponent};

                    CurrentState <= STATE_COMPLETE;
                end

                // Publish the Completed Decimal Character Buffer

                STATE_COMPLETE: begin
                    DecimalText <= WorkingText;

                    BUSY <= 1'b0;
                    DONE <= 1'b1;

                    CurrentState <= STATE_IDLE;
                end

                default: begin
                    CurrentState <= STATE_IDLE;

                    BUSY <= 1'b0;
                    DONE <= 1'b0;
                end

            endcase
        end
    end

endmodule