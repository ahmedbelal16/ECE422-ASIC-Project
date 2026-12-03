# ECE422 ASIC Project – RTL-to-GDSII Error-Detecting Packet Transceiver

**Course:** ECE422 ASIC Design and Automation, Fall 2026 – Faculty of Engineering, Ain Shams University (ICHEP), Electronics and Communications Engineering  
**Team:** Ahmed Belal (23P0007), Alaa Mostafa (23P0331)  
**Supervised by:** Dr. Ahmed Hamza, Eng. Abdelrahman Abdelghany

A Hamming(15,11) error-detecting packet transceiver taken from a MATLAB golden model to GDSII (45 nm, Nangate Open Cell Library).

## Repository structure

```
ASIC_Project/
├── matlab/                 Part I – MATLAB golden model
│   ├── *.m                 model, experiments (part1_main.m), vector generator (gen_vectors.m)
│   ├── test_vectors.txt    Bonus – 2308 test packets with expected outputs for the RTL testbench
│   ├── results/            MATLAB output screenshots and detection-rate chart
│   └── README.txt          how to run, file format of test_vectors.txt
├── rtl/                    Part II – RTL: parity_gen.v, TX.v, RX.v, Top_module.v + FSM diagrams
├── tb/                     Part II – Top_module_tb.v (directed), Top_module_auto_tb.v (bonus, reads test_vectors.txt), results/
├── syn/                    Part III – synthesis, STA, formal verification
└── pnr/                    Part IV – placement and routing
```

## Status

| Part | Content | Status |
|---|---|---|
| I | Literature review, MATLAB golden model, test vectors (bonus) | Done |
| II | RTL, FSMs, directed TB (32/32 pass), automated TB vs MATLAB (11540/11540 pass) | Done |
| III | Synthesis | – |
| IV | Placement and routing | – |
