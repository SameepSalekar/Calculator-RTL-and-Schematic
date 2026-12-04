# Seven-Segment Decimal Formatter

This three-state controller is implemented inside topModule.v rather than as a standalone RTL module. It converts the twelve-character DecimalResultText buffer into four display digits, decimal-point flags and digit-enable flags.

| State | Encoding (binary) | Function |
|---|---|---|
| DISPLAY_IDLE | 00 | Capture text on DecimalConversionDone and initialize working registers |
| DISPLAY_SCAN | 01 | Process one ASCII character per cycle, for twelve cycles |
| DISPLAY_COMPLETE | 10 | Publish formatted digits and masks, or EEEE on format error |

A leading minus sign is skipped without consuming a digit. LED15 independently indicates a negative valid result. Spaces are ignored. The decimal point is attached to the preceding digit. Additional fractional digits are truncated; excess integer digits, unsupported characters, invalid decimal points and empty digit sequences produce EEEE.

SystemReset returns the controller to DISPLAY_IDLE. The published outputs feed SevenSegmentDriver.

The system regression checks formatted digits and masks, not independently decoded physical segment pins.
