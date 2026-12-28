# ECE422 ASIC Project – RTL-to-GDSII Error-Detecting Packet Transceiver

**Course:** ECE422 ASIC Design and Automation, Fall 2026 – Faculty of Engineering, Ain Shams University (ICHEP), Electronics and Communications Engineering  
**Team:** Ahmed Belal (23P0007), Alaa Mostafa (23P0331)  
**Supervised by:** Dr. Ahmed Hamza, Eng. Abdelrahman Abdelghany

A Hamming(15,11) error-detecting packet transceiver taken from a MATLAB golden model to GDSII (45 nm, Nangate Open Cell Library).

## Repository structure

```
ECE422_Project_Report.pdf   Project report
ASIC_Project/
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
└── pnr/                    Part IV – placement and routing
```

## Status

| Part | Content | Status |
|---|---|---|
| I | Literature review, MATLAB golden model, test vectors (bonus) | Done |
| II | RTL, FSMs, directed TB (32/32 pass), automated TB vs MATLAB (11540/11540 pass) | Done |
| III | Synthesis (588 MHz, 258.55 µm², 79.26 µW), formal verification (56/56), gate-level simulation (32/32), STA at five corners (no setup violations) | Done |
| IV | Placement and routing | – |

## Running Part III

The scripts use the Nangate library path of our machine (`/home/ICer/ASIC/standard_cell_libraries/...`), so change it to your own path first. The library itself is not in this repository. Run the steps in this order, starting each one from `ASIC_Project/`:

```
cd syn       && mkdir -p work && dc_shell -f scripts/syn.tcl
cd formality && fm_shell -f scripts/formal.tcl
cd gls       && vsim -do run_gls.do
cd sta       && pt_shell -f scripts/pt.tcl
```
