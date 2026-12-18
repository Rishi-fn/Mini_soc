#!/bin/bash

# Step 1: Compile with Verilator
verilator --binary --trace --timing -Wno-fatal --top-module mini_soc_tb mini_soc_tb.v mini_soc.v counter.v alu.v mux2x1.v || { echo "Compilation failed"; exit 1; }

# Step 2: Run the simulation
./obj_dir/Vmini_soc_tb || { echo "Simulation failed"; exit 1; }

# Step 3: Open the waveform in GTKWave
gtkwave waveform.vcd &
