set ::env(DESIGN_NAME) "snn_cluster_macro"

set ::env(VERILOG_FILES) [glob $::env(DESIGN_DIR)/src/*.v]

set ::env(CLOCK_PORT) "clk"
set ::env(CLOCK_PERIOD) "40.0"

set ::env(FP_SIZING) "absolute"
set ::env(DIE_AREA) "0 0 650 650"
set ::env(PL_TARGET_DENSITY) 0.42
set ::env(GRT_ADJUSTMENT) 0.15

set ::env(RT_MAX_LAYER) "met5"
set ::env(ROUTING_CORES) 1
set ::env(DRT_OPT_ITERS) 10
set ::env(SYNTH_STRATEGY) "AREA 0"
set ::env(RUN_KLAYOUT_XOR) 0
set ::env(RUN_KLAYOUT_DRC) 0
