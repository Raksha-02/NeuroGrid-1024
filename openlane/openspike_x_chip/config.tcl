set ::env(DESIGN_NAME) "openspike_x_chip"

set ::env(VERILOG_FILES) [list     "$::env(DESIGN_DIR)/src/openspike_x_chip.v" ]
set ::env(VERILOG_FILES_BLACKBOX) [list     "$::env(DESIGN_DIR)/src/snn_cluster_macro_bb.v" ]

set ::env(EXTRA_LEFS) [list     "/openlane/designs/snn_cluster_macro/runs/tile_64n/results/final/lef/snn_cluster_macro.lef" ]
set ::env(EXTRA_GDS_FILES) [list     "/openlane/designs/snn_cluster_macro/runs/tile_64n/results/final/gds/snn_cluster_macro.gds" ]
set ::env(EXTRA_LIBS) [list     "/openlane/designs/snn_cluster_macro/runs/tile_64n/results/final/lib/snn_cluster_macro.lib" ]

set ::env(MACRO_PLACEMENT_CFG) "$::env(DESIGN_DIR)/macro_placement.cfg"

set ::env(CLOCK_PORT) "clk"
set ::env(CLOCK_PERIOD) "40.0"

set ::env(FP_SIZING) "absolute"
set ::env(DIE_AREA) "0 0 3100 3100"
set ::env(PL_TARGET_DENSITY) 0.25

set ::env(FP_PDN_CORE_RING) 1
set ::env(FP_PDN_CHECK_NODES) 0
set ::env(RUN_IRDROP_REPORT) 0
set ::env(FP_PDN_MACRO_HOOKS) "     u_tile_0 VPWR VGND VPWR VGND,     u_tile_1 VPWR VGND VPWR VGND,     u_tile_2 VPWR VGND VPWR VGND,     u_tile_3 VPWR VGND VPWR VGND,     u_tile_4 VPWR VGND VPWR VGND,     u_tile_5 VPWR VGND VPWR VGND,     u_tile_6 VPWR VGND VPWR VGND,     u_tile_7 VPWR VGND VPWR VGND,     u_tile_8 VPWR VGND VPWR VGND,     u_tile_9 VPWR VGND VPWR VGND,     u_tile_10 VPWR VGND VPWR VGND,     u_tile_11 VPWR VGND VPWR VGND,     u_tile_12 VPWR VGND VPWR VGND,     u_tile_13 VPWR VGND VPWR VGND,     u_tile_14 VPWR VGND VPWR VGND,     u_tile_15 VPWR VGND VPWR VGND"

set ::env(RT_MAX_LAYER) "met5"
set ::env(ROUTING_CORES) 1
set ::env(RUN_KLAYOUT_XOR) 0
set ::env(RUN_KLAYOUT_DRC) 0
