`default_nettype none
`timescale 1ns/1ns

module openspike_x_chip (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [15:0] cluster_en_mask,
    input  wire        clear_acc,
    input  wire        load_pot_en,
    input  wire        out_select,
    input  wire [15:0] pending_update_mask,

    input  wire [7:0]  in_spk_byte,
    input  wire [15:0] weights_word,
    input  wire [15:0] prev_pot_word,
    input  wire [15:0] beta_word,
    input  wire [7:0]  spkblty_byte,
    input  wire [7:0]  thresh_high,
    input  wire [7:0]  thresh_low,

    output wire [15:0] out_spikes_cluster,
    output wire [15:0] next_pot_folded,
    output wire [15:0] spkblty_out_cluster,
    output wire [15:0] active_mask,
    output wire [15:0] wake_req_mask
);

    wire [15:0] pot_0,  pot_1,  pot_2,  pot_3;
    wire [15:0] pot_4,  pot_5,  pot_6,  pot_7;
    wire [15:0] pot_8,  pot_9,  pot_10, pot_11;
    wire [15:0] pot_12, pot_13, pot_14, pot_15;

    snn_cluster_macro u_tile_0  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[0]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[0]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[0]),  .next_pot_folded(pot_0),  .spkblty_out_folded(spkblty_out_cluster[0]),  .active_flag(active_mask[0]),  .wake_req(wake_req_mask[0]));
    snn_cluster_macro u_tile_1  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[1]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[1]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[1]),  .next_pot_folded(pot_1),  .spkblty_out_folded(spkblty_out_cluster[1]),  .active_flag(active_mask[1]),  .wake_req(wake_req_mask[1]));
    snn_cluster_macro u_tile_2  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[2]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[2]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[2]),  .next_pot_folded(pot_2),  .spkblty_out_folded(spkblty_out_cluster[2]),  .active_flag(active_mask[2]),  .wake_req(wake_req_mask[2]));
    snn_cluster_macro u_tile_3  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[3]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[3]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[3]),  .next_pot_folded(pot_3),  .spkblty_out_folded(spkblty_out_cluster[3]),  .active_flag(active_mask[3]),  .wake_req(wake_req_mask[3]));
    snn_cluster_macro u_tile_4  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[4]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[4]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[4]),  .next_pot_folded(pot_4),  .spkblty_out_folded(spkblty_out_cluster[4]),  .active_flag(active_mask[4]),  .wake_req(wake_req_mask[4]));
    snn_cluster_macro u_tile_5  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[5]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[5]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[5]),  .next_pot_folded(pot_5),  .spkblty_out_folded(spkblty_out_cluster[5]),  .active_flag(active_mask[5]),  .wake_req(wake_req_mask[5]));
    snn_cluster_macro u_tile_6  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[6]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[6]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[6]),  .next_pot_folded(pot_6),  .spkblty_out_folded(spkblty_out_cluster[6]),  .active_flag(active_mask[6]),  .wake_req(wake_req_mask[6]));
    snn_cluster_macro u_tile_7  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[7]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[7]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[7]),  .next_pot_folded(pot_7),  .spkblty_out_folded(spkblty_out_cluster[7]),  .active_flag(active_mask[7]),  .wake_req(wake_req_mask[7]));
    snn_cluster_macro u_tile_8  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[8]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[8]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[8]),  .next_pot_folded(pot_8),  .spkblty_out_folded(spkblty_out_cluster[8]),  .active_flag(active_mask[8]),  .wake_req(wake_req_mask[8]));
    snn_cluster_macro u_tile_9  (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[9]),  .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[9]),  .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[9]),  .next_pot_folded(pot_9),  .spkblty_out_folded(spkblty_out_cluster[9]),  .active_flag(active_mask[9]),  .wake_req(wake_req_mask[9]));
    snn_cluster_macro u_tile_10 (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[10]), .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[10]), .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[10]), .next_pot_folded(pot_10), .spkblty_out_folded(spkblty_out_cluster[10]), .active_flag(active_mask[10]), .wake_req(wake_req_mask[10]));
    snn_cluster_macro u_tile_11 (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[11]), .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[11]), .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[11]), .next_pot_folded(pot_11), .spkblty_out_folded(spkblty_out_cluster[11]), .active_flag(active_mask[11]), .wake_req(wake_req_mask[11]));
    snn_cluster_macro u_tile_12 (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[12]), .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[12]), .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[12]), .next_pot_folded(pot_12), .spkblty_out_folded(spkblty_out_cluster[12]), .active_flag(active_mask[12]), .wake_req(wake_req_mask[12]));
    snn_cluster_macro u_tile_13 (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[13]), .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[13]), .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[13]), .next_pot_folded(pot_13), .spkblty_out_folded(spkblty_out_cluster[13]), .active_flag(active_mask[13]), .wake_req(wake_req_mask[13]));
    snn_cluster_macro u_tile_14 (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[14]), .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[14]), .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[14]), .next_pot_folded(pot_14), .spkblty_out_folded(spkblty_out_cluster[14]), .active_flag(active_mask[14]), .wake_req(wake_req_mask[14]));
    snn_cluster_macro u_tile_15 (.clk(clk), .rst_n(rst_n), .cluster_en(cluster_en_mask[15]), .clear_acc(clear_acc), .load_pot_en(load_pot_en), .out_select(out_select), .pending_update(pending_update_mask[15]), .in_spk_byte(in_spk_byte), .weights_word(weights_word), .prev_pot_word(prev_pot_word), .beta_word(beta_word), .spkblty_byte(spkblty_byte), .thresh_high(thresh_high), .thresh_low(thresh_low), .out_spikes_folded(out_spikes_cluster[15]), .next_pot_folded(pot_15), .spkblty_out_folded(spkblty_out_cluster[15]), .active_flag(active_mask[15]), .wake_req(wake_req_mask[15]));

    assign next_pot_folded = pot_0  ^ pot_1  ^ pot_2  ^ pot_3  ^
                             pot_4  ^ pot_5  ^ pot_6  ^ pot_7  ^
                             pot_8  ^ pot_9  ^ pot_10 ^ pot_11 ^
                             pot_12 ^ pot_13 ^ pot_14 ^ pot_15;

endmodule
`default_nettype wire
