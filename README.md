# SWYNEX VLSI Design Internship - Task 1
## Digital Controller: Specify Logic

This is a fictional practice exercise using only the user-provided practice table and field guide. No real client data, credentials, or production systems are used.

## Contents
- `logic_specification.md`: function, signal definitions, assumptions and limitations
- `working/truth_table.csv`: complete 16-row truth table derived from the supplied practice records
- `rtl/digital_controller.v`: synthesizable combinational Verilog
- `testbench/tb_digital_controller.v`: RTL testbench
- `validation/validation_results.csv`: three required validation cases
- `validation/evidence/`: text evidence for each data-validation case

## Tools
- Any text editor for source files
- Icarus Verilog (`iverilog` and `vvp`) or another Verilog simulator
- Spreadsheet software for CSV review

## Reproduction
From the project root, if Icarus Verilog is installed:

```sh
iverilog -g2012 -o controller_sim rtl/digital_controller.v testbench/tb_digital_controller.v
vvp controller_sim
```

Expected final simulator marker: `RTL_SIMULATION_PASS`.

## Validation approach
- T01: normal binary input; evaluate the Boolean function.
- T02: blank input; reject before logic evaluation.
- T03: value 2 for a binary input; reject before logic evaluation.
- The CSV records expected and observed results. Text evidence explains each result.

## Important distinction
T02 and T03 are input/data-validation tests, not values representable on a one-bit RTL port. They are checked before the RTL receives the signals. The RTL testbench validates valid binary combinations.

## Limitations and assumptions
- The supplied practice data does not include a clock, clock frequency, state sequence, or registered output requirement.
- The implementation is therefore combinational. No synchronous/asynchronous register reset is claimed.
- Active-high reset behavior is inferred from the supplied 16-row expected-output pattern.
- Missing and out-of-domain values are rejected by the validation process; no silent defaulting is performed.
- The provided practice table was supplied in the conversation as text. Keep the original downloaded file unchanged in the final hand-in and add it under `original/` if available.
- Simulator evidence must be generated on the reviewer's machine or in the chosen simulator. The text validation evidence here records deterministic logic/data-validation observations; it is not a screenshot of a simulator run.
