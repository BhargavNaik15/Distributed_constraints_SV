# Weighted Constraint Assignment – SystemVerilog

## Overview
This project demonstrates the use of **constraints** and **weighted constraints** in SystemVerilog by modeling a `transaction` class for a simple bus protocol.  
The goal is to understand:
- Applying basic constraints on random variables
- Enforcing conditions between multiple variables
- Using weighted constraints to control probability distribution of random values

## Problem Statement
The `transaction` class must:
1. Contain:
   - `addr` (8-bit, random)
   - `data` (16-bit, random)
   - `burst_len` (4-bit, random)
2. Follow these rules:
   - `addr` is **aligned to 4 bytes** (divisible by 4)
   - `burst_len` is between **1 and 8**
   - `addr` and `burst_len` should not **both be maximum values** at the same time
3. **Weighted Constraint**:
   - `burst_len` is more likely to be **4** than other values  
4. Include:
   - A `display()` method to print generated values
   - Testbench that randomizes and prints **15 transactions**
   - If randomization fails, print `"Randomization failed"`

## Learning Outcomes
- Defining and applying **SystemVerilog constraints**
- Controlling random value distribution with **weighted constraints**
- Writing effective **display methods** for debugging
- Structuring a **SystemVerilog testbench**

## Files
- `transaction.sv` – Class definition and constraints  
- `tb_transaction.sv` – Testbench to generate and display transactions (or combined in one file)  
- `README.md` – Project documentation

## How to Run
1. Compile the file(s) using your SV-compatible simulator. Example (tool-specific):
   - ModelSim/Questa: `vlog transaction.sv tb_transaction.sv`
   - Synopsys VCS: `vcs transaction.sv tb_transaction.sv -o simv`
2. Run the simulation:
   - Questa: `vsim tb` then `run -all`
   - VCS: `./simv` then view console output
3. Observe the console output which prints randomized `addr`, `data`, and `burst_len` for 15 transactions. If randomization fails for any transaction, `Randomization failed` will be printed.

## Notes & Tips
- `addr` and `burst_len` constraints are used to avoid invalid transactions (e.g., overflow situations).
- Weighted constraints (`dist`) bias the randomization toward specific values — useful to mimic real traffic patterns.
- If your address space should never wrap, consider adding an explicit non-overflow constraint (e.g., `addr + burst_len <= 256`).
- This example is intended for simulation only (non-synthesizable).

## Author
Bhargav Naik — SystemVerilog learning & verification practice
