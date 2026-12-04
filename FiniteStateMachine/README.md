# Finite State Machines

State diagrams and design notes for the controllers in the Proteus FPGA calculator.

## Production documentation updates

| Controller | States | Production responsibility |
|---|---:|---|
| DecimalResultFormatter | 14 | Convert arithmetic results to decimal ASCII |
| SevenSegmentDecimalFormatter | 3 | Format decimal characters for four display digits inside topModule.v |
| FP16SequentialMultiplier | 5 | Sequential significand multiplication, normalization, rounding and packing |
| ExpressionEvaluator | 9 | Expression reduction and comparison classification |
| LCDTransactionCoordinator | 12 | LCD initialization and expression or decimal result row transactions |

The StateDiagram.puml files in these five directories describe the updated production controllers. The updated PNG exports are StateDiagram.png in each of these five directories. Older differently named PNGs are historical. Other controller documentation is retained.

FinalProjectRelease/RTL contains the authoritative production implementation. Standalone development and verification artifacts elsewhere in the repository are preserved.
