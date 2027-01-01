# ECE422 ASIC Project – RTL-to-GDSII Error-Detecting Packet Transceiver

**Course:** ECE422 ASIC Design and Automation, Fall 2026 – Faculty of Engineering, Ain Shams University (ICHEP), Electronics and Communications Engineering  
**Team:** Ahmed Belal (23P0007), Alaa Mostafa (23P0331)  
**Supervised by:** Dr. Ahmed Hamza, Eng. Abdelrahman Abdelghany

A Hamming(15,11) error-detecting packet transceiver taken from a MATLAB golden model to GDSII (45 nm, Nangate Open Cell Library).

## Repository structure

```
ECE422_Project_Report.pdf   Project report
ASIC_Project/
├── Makefile                Bonus – runs the whole flow and checks the result of every step
├── matlab/                 Part I – MATLAB golden model
│   ├── *.m                 model, experiments (part1_main.m), vector generator (gen_vectors.m)
│   ├── test_vectors.txt    Bonus – 2308 test packets with expected outputs for the RTL testbench
│   ├── results/            MATLAB output screenshots and detection-rate chart
│   └── README.txt          how to run, file format of test_vectors.txt
├── rtl/                    Part II – RTL: parity_gen.v, TX.v, RX.v, Top_module.v + FSM diagrams
├── tb/                     Part II – Top_module_tb.v (directed), Top_module_auto_tb.v (bonus, reads test_vectors.txt), results/
├── syn/                    Part III – synthesis with clock gating (final): scripts, constraints, netlist, reports, results/
├── syn_old/                Part III – synthesis before clock gating, kept for the comparison
├── formality/              Part III – formal verification, RTL vs netlist
├── gls/                    Part III – gate-level simulation with SDF delays (same directed testbench)
├── sta/                    Part III – static timing analysis at five corners
└── pnr/                    Part IV – placement and routing (ICC2): scripts, reports, GDS, SPEF, post-layout timing, results/
```

## Status

| Part | Content | Status |
|---|---|---|
| I | Literature review, MATLAB golden model, test vectors (bonus) | Done |
| II | RTL, FSMs, directed TB (32/32 pass), automated TB vs MATLAB (11540/11540 pass) | Done |
| III | Synthesis (588 MHz, 258.55 µm², 79.26 µW), formal verification (56/56), gate-level simulation (32/32), STA at five corners (no setup violations) | Done |
| IV | Placement and routing (utilization 94.5%, core 284.09 µm², 89.0 µW, 588 MHz), DRC and LVS clean, RC extraction, IR drop, post-layout timing at five corners (no setup or hold violations) | Done |
| Bonus | Makefile for the whole flow | Done |

## Running the flow

The scripts use the Nangate library path of our machine (`/home/ICer/ASIC/standard_cell_libraries/...`), so change it to your own path first. The library itself is not in this repository. Then, from `ASIC_Project/`:

```
make help       # list of all the commands
make all        # RTL simulation, synthesis, formal verification, GLS, STA, placement and routing, post-layout timing
make summary    # show the main results
```

Each step can also run alone: `make sim`, `make syn`, `make formal`, `make gls`, `make sta`, `make pnr`, `make pt`. `make clean` deletes only the temporary files. `make clean_all` also deletes all the results.

Tools: MATLAB, QuestaSim, Design Compiler, Formality, PrimeTime and IC Compiler II.
