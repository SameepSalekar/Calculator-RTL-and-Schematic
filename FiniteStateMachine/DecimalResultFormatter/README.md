# Decimal Result Formatter

The production DecimalResultFormatter converts native arithmetic results into a twelve-character ASCII buffer for display. It captures the request on START, asserts BUSY during conversion and pulses DONE when DecimalText is published.

## State organization

| State | Encoding (binary) | Function |
|---|---|---|
| STATE_IDLE | 0000 | Capture request |
| STATE_DECODE | 0001 | Decode numerical mode, comparisons and special values |
| STATE_PREPARE | 0010 | Separate integer and fractional magnitudes |
| STATE_BINARY_TO_BCD | 0011 | Perform sixteen double-dabble iterations |
| STATE_SIGN | 0100 | Insert negative sign when required |
| STATE_INTEGER_DIGITS | 0101 | Emit integer digits without leading zeros |
| STATE_DECIMAL_POINT | 0110 | Insert decimal point |
| STATE_FRACTION_MULTIPLY | 0111 | Multiply binary fraction by ten |
| STATE_FRACTION_DIGIT | 1000 | Emit fractional digit or locate scientific significand |
| STATE_SCIENTIFIC_POINT | 1001 | Insert scientific significand decimal point |
| STATE_EXPONENT_MARKER | 1010 | Insert E |
| STATE_EXPONENT_SIGN | 1011 | Insert negative exponent sign |
| STATE_EXPONENT_DIGIT | 1100 | Emit exponent digit |
| STATE_COMPLETE | 1101 | Publish text and pulse DONE |

## Numerical representation

Finite FP16 magnitudes are represented exactly internally using a 40-bit unsigned magnitude with 24 fractional bits. Integer and fixed-point inputs use the low eight result bits. Comparison results are decoded as Boolean values independently of numerical mode. Error and FP16 special-value strings bypass digit conversion.

Fractional output is truncated at six fractional digits or the available character capacity. Small nonzero FP16 magnitudes below approximately 0.001 use scientific notation.

## Verification scope

The final system-level regression exercises representative decimal conversion and display transactions. It does not establish exhaustive coverage of every formatter state or every FP16 encoding.
