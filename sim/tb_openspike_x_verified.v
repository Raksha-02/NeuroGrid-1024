`timescale 1ns/1ps

module tb_openspike_x_verified;
  reg         clk;
  reg         rst_n;
  reg  [15:0] cluster_en_mask;
  reg         clear_acc;
  reg         load_pot_en;
  reg  [15:0] pending_update_mask;
  reg  [7:0]  in_spk_byte;
  reg  [15:0] weights_word;
  reg  [15:0] prev_pot_word;
  reg  [15:0] beta_word;
  reg  [7:0]  thresh_high;
  reg  [7:0]  thresh_low;
  reg  [7:0]  spkbty_byte;
  reg         out_select;

  wire [15:0] out_spikes_cluster;
  wire [15:0] spkbty_out_cluster;
  wire [15:0] wake_req_mask;
  wire [15:0] active_mask;
  wire [15:0] next_pot_folded;

  openspike_x_chip dut (
    .clk                 (clk),
    .rst_n               (rst_n),
    .cluster_en_mask     (cluster_en_mask),
    .clear_acc           (clear_acc),
    .load_pot_en         (load_pot_en),
    .pending_update_mask (pending_update_mask),
    .in_spk_byte         (in_spk_byte),
    .weights_word        (weights_word),
    .prev_pot_word       (prev_pot_word),
    .beta_word           (beta_word),
    .thresh_high         (thresh_high),
    .thresh_low          (thresh_low),
    .spkbty_byte         (spkbty_byte),
    .out_select          (out_select),
    .out_spikes_cluster  (out_spikes_cluster),
    .spkbty_out_cluster  (spkbty_out_cluster),
    .wake_req_mask       (wake_req_mask),
    .active_mask         (active_mask),
    .next_pot_folded     (next_pot_folded)
  );

  initial clk = 1'b0;
  always #20 clk = ~clk;

  integer cycle_cnt, x_errors, i;
  integer p1_spikes, p2_spikes, p3_spikes;
  integer p1_active, p2_active, p3_active;

  task drive_inputs(input [7:0] activity_pct, input [15:0] cl_mask);
    integer k;
    begin
      cluster_en_mask     = cl_mask;
      clear_acc           = 1'b0;
      load_pot_en         = 1'b0;
      pending_update_mask = $random;
      thresh_high         = 8'd140;
      thresh_low          = 8'd40;
      beta_word           = 16'h8888;
      weights_word        = 16'hFFFF;
      prev_pot_word       = $random;
      spkbty_byte         = $random;
      out_select          = 1'b1;
      for (k = 0; k < 8; k = k + 1)
        in_spk_byte[k] = (({$random} % 100) < activity_pct);
    end
  endtask

  initial begin
    $dumpfile("/tmp/openspike_x_verified.vcd");
    $dumpvars(0, tb_openspike_x_verified);
    cycle_cnt = 0; x_errors = 0;
    p1_spikes = 0; p2_spikes = 0; p3_spikes = 0;
    p1_active = 0; p2_active = 0; p3_active = 0;

    rst_n = 1'b0;
    cluster_en_mask = 16'd0; clear_acc = 1'b0; load_pot_en = 1'b0;
    pending_update_mask = 16'd0; in_spk_byte = 8'd0; weights_word = 16'd0;
    prev_pot_word = 16'd0; beta_word = 16'd0; thresh_high = 8'd0;
    thresh_low = 8'd0; spkbty_byte = 8'd0; out_select = 1'b0;

    #200; rst_n = 1'b1; #80;

    repeat (100) begin
      @(negedge clk); drive_inputs(8'd0, 16'h0000); @(posedge clk); #1;
      if (^out_spikes_cluster === 1'bx || ^active_mask === 1'bx) x_errors = x_errors + 1;
      for (i = 0; i < 16; i = i + 1) begin p1_spikes = p1_spikes + out_spikes_cluster[i]; p1_active = p1_active + active_mask[i]; end
      cycle_cnt = cycle_cnt + 1;
    end

    repeat (200) begin
      @(negedge clk); drive_inputs(8'd10, 16'h000F); @(posedge clk); #1;
      if (^out_spikes_cluster === 1'bx || ^active_mask === 1'bx) x_errors = x_errors + 1;
      for (i = 0; i < 16; i = i + 1) begin p2_spikes = p2_spikes + out_spikes_cluster[i]; p2_active = p2_active + active_mask[i]; end
      cycle_cnt = cycle_cnt + 1;
    end

    repeat (200) begin
      @(negedge clk); drive_inputs(8'd50, 16'hFFFF); @(posedge clk); #1;
      if (^out_spikes_cluster === 1'bx || ^active_mask === 1'bx) x_errors = x_errors + 1;
      for (i = 0; i < 16; i = i + 1) begin p3_spikes = p3_spikes + out_spikes_cluster[i]; p3_active = p3_active + active_mask[i]; end
      cycle_cnt = cycle_cnt + 1;
    end

    $display("Cycles: %0d | X-Errors: %0d | P1 Spikes: %0d | P2 Spikes: %0d | P3 Spikes: %0d", cycle_cnt, x_errors, p1_spikes, p2_spikes, p3_spikes);
    $finish;
  end
endmodule
