# NeuroGrid-1024: 1,024-Neuron Event-Driven Neuromorphic Accelerator (SkyWater 130 nm)

**NeuroGrid-1024** is an ultra-low-power, event-driven Spiking Neural Network (SNN) ASIC implemented from Verilog RTL to GDSII on the open-source **SkyWater 130 nm (sky130A)** process via **OpenLane**.

## Key Highlights
* **Hierarchical 4 x 4 Macro Grid:** 16 hardened 64-neuron tiles (snn_cluster_macro) = **1,024 Leaky Integrate-and-Fire (LIF) neurons** (openspike_x_chip).
* **Event-Driven Power Gating:** Integrated activity_detector freezes idle tiles (compute_en = 0), reducing full-chip typical power to **~47.4 uW** (~46.3 nW/neuron) at **25 MHz**.
* **Zero X-Propagation:** Deterministic zero-masked routing and beta-clamping eliminate all 128'bx and 4'bx hazards.
* **Foundry-Clean Signoff (sky130A):** **0 Magic DRC**, **0 TritonRoute DRV**, **Netgen LVS Clean** (9,077 macro nets + 1,658 top nets), and **0.00 ns WNS/TNS** across a **3100 x 3100 um (9.61 mm2)** die.

## Quick Simulation (Icarus Verilog + GTKWave)
    iverilog -g2012 -o /tmp/sim_neurogrid_1024 rtl/openspike_x_chip/openspike_x_chip.v rtl/snn_cluster_macro/snn_cluster_macro.v sim/tb_openspike_x_verified.v
    vvp /tmp/sim_neurogrid_1024
    gtkwave /tmp/openspike_x_verified.vcd &
