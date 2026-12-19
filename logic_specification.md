# Logic Specification

## Function
The output is asserted only when reset is inactive and enable, input_a, and input_b are all 1.

Boolean expression:

`output_y = (~reset) & enable & input_a & input_b`

## Signal definitions
| Signal | Direction | Width | Meaning |
|---|---|---:|---|
| reset | Input | 1 | Active-high output inhibit |
| enable | Input | 1 | Active-high enable |
| input_a | Input | 1 | Binary data input A |
| input_b | Input | 1 | Binary data input B |
| output_y | Output | 1 | Controller output |

## Truth table
See `working/truth_table.csv` (all 16 combinations).

## Clock and reset assumptions
- No clock signal or sequential behavior is present in the supplied practice fields.
- Therefore, the specified implementation is combinational and has no clock edge/frequency assumption.
- `reset` is interpreted as active-high and has priority by forcing `output_y` low whenever it is 1.
- This is a combinational reset-inhibit condition, not a synchronous or asynchronous reset of a register.
- If the evaluator expects a clocked controller, a clocked requirement/state behavior must be supplied before changing the design.

## Input assumptions
- `reset`, `enable`, `input_a`, and `input_b` must each be exactly binary 0 or 1.
- `case_id` is text and must be preserved as text.
- Missing or out-of-domain values are rejected by the data-validation stage; they are not silently replaced.
- `expected_output` is the supplied expected value used for comparison, not an additional control input.
