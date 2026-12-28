/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Sun Dec 27 19:37:00 2026
/////////////////////////////////////////////////////////////


module SNPS_CLOCK_GATE_HIGH_TX ( CLK, EN, ENCLK );
  input CLK, EN;
  output ENCLK;


  CLKGATE_X1 latch ( .CK(CLK), .E(EN), .GCK(ENCLK) );
endmodule


module SNPS_CLOCK_GATE_HIGH_RX ( CLK, EN, ENCLK );
  input CLK, EN;
  output ENCLK;


  CLKGATE_X1 latch ( .CK(CLK), .E(EN), .GCK(ENCLK) );
endmodule


module Top_module ( clk, rst_n, tx_start, tx_data, tx_busy, tx_link_out, 
        rx_link_in, rx_data, rx_valid, rx_error );
  input [10:0] tx_data;
  output [14:0] tx_link_out;
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n, tx_start;
  output tx_busy, rx_valid, rx_error;
  wire   TX_ins_net105, TX_ins_current_state_1_, RX_ins_net90,
         RX_ins_next_state_0_, RX_ins_current_state_0_, n80, n81, n82, n83,
         n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97,
         n98, n99, n100, n101, n102, n103, n104, n105, n106, n107, n108, n109,
         n110, n111, n112, n113, n114, n115, n116, n117, n118, n119, n120,
         n121, n122, n123, n124, n125, n126, n127, n128, n129, n130, n131,
         n132, n133, n134, n135, n136, n137, n138, n139, n140, n141, n142,
         n143, n145, n146, n147, n148, n149, n150, n151, n152, n153, n154,
         n155, n156, n157, n158;
  wire   [1:0] TX_ins_next_state;
  wire   [10:0] TX_ins_data;

  SNPS_CLOCK_GATE_HIGH_TX TX_ins_clk_gate_data_reg ( .CLK(clk), .EN(
        TX_ins_next_state[0]), .ENCLK(TX_ins_net105) );
  SNPS_CLOCK_GATE_HIGH_RX RX_ins_clk_gate_rx_data_reg ( .CLK(clk), .EN(
        RX_ins_current_state_0_), .ENCLK(RX_ins_net90) );
  DFFR_X1 TX_ins_current_state_reg_0_ ( .D(TX_ins_next_state[0]), .CK(clk), 
        .RN(rst_n), .QN(n145) );
  DFFR_X1 TX_ins_data_reg_10_ ( .D(tx_data[10]), .CK(TX_ins_net105), .RN(rst_n), .Q(TX_ins_data[10]), .QN(n152) );
  DFFR_X1 TX_ins_data_reg_9_ ( .D(tx_data[9]), .CK(TX_ins_net105), .RN(rst_n), 
        .Q(TX_ins_data[9]), .QN(n151) );
  DFFR_X1 TX_ins_data_reg_8_ ( .D(tx_data[8]), .CK(TX_ins_net105), .RN(rst_n), 
        .Q(TX_ins_data[8]), .QN(n146) );
  DFFR_X1 TX_ins_data_reg_6_ ( .D(tx_data[6]), .CK(TX_ins_net105), .RN(rst_n), 
        .QN(n155) );
  DFFR_X1 TX_ins_data_reg_5_ ( .D(tx_data[5]), .CK(TX_ins_net105), .RN(rst_n), 
        .QN(n157) );
  DFFR_X1 TX_ins_data_reg_4_ ( .D(tx_data[4]), .CK(TX_ins_net105), .RN(rst_n), 
        .Q(TX_ins_data[4]), .QN(n154) );
  DFFR_X1 TX_ins_data_reg_3_ ( .D(tx_data[3]), .CK(TX_ins_net105), .RN(rst_n), 
        .Q(TX_ins_data[3]), .QN(n153) );
  DFFR_X1 TX_ins_data_reg_2_ ( .D(tx_data[2]), .CK(TX_ins_net105), .RN(rst_n), 
        .Q(TX_ins_data[2]), .QN(n147) );
  DFFR_X1 TX_ins_data_reg_0_ ( .D(tx_data[0]), .CK(TX_ins_net105), .RN(rst_n), 
        .Q(TX_ins_data[0]), .QN(n149) );
  DFFR_X1 RX_ins_rx_data_reg_10_ ( .D(rx_link_in[14]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[10]) );
  DFFR_X1 RX_ins_rx_data_reg_9_ ( .D(rx_link_in[13]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[9]) );
  DFFR_X1 RX_ins_rx_data_reg_8_ ( .D(rx_link_in[12]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[8]) );
  DFFR_X1 RX_ins_rx_data_reg_7_ ( .D(rx_link_in[11]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[7]) );
  DFFR_X1 RX_ins_rx_data_reg_6_ ( .D(rx_link_in[10]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[6]) );
  DFFR_X1 RX_ins_rx_data_reg_5_ ( .D(rx_link_in[9]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[5]) );
  DFFR_X1 RX_ins_rx_data_reg_4_ ( .D(rx_link_in[8]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[4]) );
  DFFR_X1 RX_ins_rx_data_reg_3_ ( .D(rx_link_in[7]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[3]) );
  DFFR_X1 RX_ins_rx_data_reg_2_ ( .D(rx_link_in[6]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[2]) );
  DFFR_X1 RX_ins_rx_data_reg_1_ ( .D(rx_link_in[5]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[1]) );
  DFFR_X1 RX_ins_rx_data_reg_0_ ( .D(rx_link_in[4]), .CK(RX_ins_net90), .RN(
        rst_n), .Q(rx_data[0]) );
  DFFR_X1 RX_ins_rx_valid_reg ( .D(n102), .CK(clk), .RN(rst_n), .Q(rx_valid)
         );
  DFFR_X1 TX_ins_current_state_reg_1_ ( .D(TX_ins_next_state[1]), .CK(clk), 
        .RN(rst_n), .Q(TX_ins_current_state_1_) );
  DFFR_X1 TX_ins_data_reg_7_ ( .D(tx_data[7]), .CK(TX_ins_net105), .RN(rst_n), 
        .Q(TX_ins_data[7]), .QN(n158) );
  DFFR_X1 TX_ins_data_reg_1_ ( .D(tx_data[1]), .CK(TX_ins_net105), .RN(rst_n), 
        .Q(TX_ins_data[1]), .QN(n148) );
  DFFR_X1 RX_ins_current_state_reg_0_ ( .D(RX_ins_next_state_0_), .CK(clk), 
        .RN(rst_n), .Q(RX_ins_current_state_0_), .QN(n150) );
  DFFRS_X1 RX_ins_rx_error_reg ( .D(n156), .CK(clk), .RN(rst_n), .SN(1'b1), 
        .Q(rx_error) );
  NAND2_X1 U88 ( .A1(rx_link_in[9]), .A2(rx_link_in[7]), .ZN(n116) );
  INV_X1 U89 ( .A(TX_ins_next_state[1]), .ZN(n142) );
  OAI21_X2 U90 ( .B1(rx_link_in[9]), .B2(rx_link_in[7]), .A(n116), .ZN(n123)
         );
  XNOR2_X2 U91 ( .A(n108), .B(rx_link_in[6]), .ZN(n120) );
  INV_X2 U92 ( .A(rx_link_in[5]), .ZN(n108) );
  XNOR2_X1 U93 ( .A(n107), .B(n106), .ZN(n98) );
  INV_X1 U94 ( .A(rx_link_in[1]), .ZN(n106) );
  XNOR2_X1 U95 ( .A(rx_link_in[13]), .B(rx_link_in[7]), .ZN(n107) );
  XNOR2_X1 U96 ( .A(n97), .B(n104), .ZN(n112) );
  XNOR2_X1 U97 ( .A(n123), .B(rx_link_in[4]), .ZN(n97) );
  XNOR2_X1 U98 ( .A(TX_ins_data[9]), .B(TX_ins_data[3]), .ZN(n94) );
  XNOR2_X1 U99 ( .A(TX_ins_data[1]), .B(TX_ins_data[2]), .ZN(n135) );
  XNOR2_X1 U100 ( .A(TX_ins_data[4]), .B(n155), .ZN(n139) );
  XNOR2_X1 U101 ( .A(n135), .B(TX_ins_data[0]), .ZN(n140) );
  NAND2_X1 U102 ( .A1(TX_ins_current_state_1_), .A2(n145), .ZN(n143) );
  XNOR2_X1 U103 ( .A(n109), .B(n92), .ZN(n110) );
  INV_X1 U104 ( .A(rx_link_in[12]), .ZN(n92) );
  INV_X1 U105 ( .A(rx_link_in[6]), .ZN(n113) );
  OAI21_X1 U106 ( .B1(n112), .B2(n90), .A(n91), .ZN(n127) );
  INV_X1 U107 ( .A(n110), .ZN(n91) );
  XNOR2_X1 U108 ( .A(n89), .B(n80), .ZN(n88) );
  XNOR2_X1 U109 ( .A(n121), .B(n120), .ZN(n89) );
  XNOR2_X1 U110 ( .A(n129), .B(n157), .ZN(n132) );
  XNOR2_X1 U111 ( .A(n152), .B(TX_ins_data[9]), .ZN(n131) );
  NOR2_X1 U112 ( .A1(n99), .A2(n143), .ZN(tx_link_out[0]) );
  XNOR2_X1 U113 ( .A(n100), .B(n140), .ZN(n99) );
  XNOR2_X1 U114 ( .A(n132), .B(TX_ins_data[8]), .ZN(n100) );
  XNOR2_X1 U115 ( .A(n94), .B(n139), .ZN(n137) );
  XNOR2_X1 U116 ( .A(n140), .B(n95), .ZN(n141) );
  XNOR2_X1 U117 ( .A(n96), .B(n139), .ZN(n95) );
  NAND2_X1 U118 ( .A1(n111), .A2(n110), .ZN(n101) );
  AND2_X1 U119 ( .A1(n127), .A2(n119), .ZN(n124) );
  NAND2_X1 U120 ( .A1(n128), .A2(n150), .ZN(n119) );
  XOR2_X1 U121 ( .A(rx_link_in[4]), .B(rx_link_in[3]), .Z(n80) );
  XOR2_X1 U122 ( .A(rx_link_in[13]), .B(rx_link_in[2]), .Z(n81) );
  XOR2_X1 U123 ( .A(rx_link_in[14]), .B(rx_link_in[11]), .Z(n82) );
  NAND2_X1 U124 ( .A1(n84), .A2(n83), .ZN(n85) );
  NOR2_X2 U125 ( .A1(n87), .A2(n82), .ZN(n83) );
  XNOR2_X2 U126 ( .A(n93), .B(n81), .ZN(n87) );
  INV_X1 U127 ( .A(n88), .ZN(n84) );
  NAND2_X1 U128 ( .A1(n86), .A2(n85), .ZN(n126) );
  NAND3_X1 U129 ( .A1(n88), .A2(n87), .A3(n82), .ZN(n86) );
  NAND2_X1 U130 ( .A1(n112), .A2(n90), .ZN(n111) );
  XNOR2_X1 U131 ( .A(n98), .B(n121), .ZN(n90) );
  XNOR2_X2 U132 ( .A(n123), .B(n122), .ZN(n93) );
  XNOR2_X1 U133 ( .A(TX_ins_data[7]), .B(TX_ins_data[10]), .ZN(n96) );
  NOR2_X1 U134 ( .A1(n156), .A2(n103), .ZN(RX_ins_next_state_0_) );
  NAND3_X1 U135 ( .A1(n126), .A2(n101), .A3(n127), .ZN(n156) );
  XNOR2_X2 U136 ( .A(n105), .B(rx_link_in[8]), .ZN(n121) );
  AND3_X1 U137 ( .A1(n125), .A2(n124), .A3(n126), .ZN(n102) );
  OR2_X1 U138 ( .A1(n128), .A2(RX_ins_current_state_0_), .ZN(n103) );
  XNOR2_X1 U139 ( .A(n137), .B(n136), .ZN(n138) );
  NOR2_X1 U140 ( .A1(TX_ins_current_state_1_), .A2(n145), .ZN(
        TX_ins_next_state[1]) );
  XNOR2_X1 U142 ( .A(rx_link_in[11]), .B(rx_link_in[0]), .ZN(n104) );
  INV_X2 U143 ( .A(rx_link_in[10]), .ZN(n105) );
  CLKBUF_X1 U144 ( .A(n120), .Z(n109) );
  NAND2_X1 U145 ( .A1(n111), .A2(n110), .ZN(n125) );
  AND4_X1 U146 ( .A1(rx_link_in[10]), .A2(rx_link_in[14]), .A3(rx_link_in[11]), 
        .A4(n113), .ZN(n118) );
  INV_X1 U147 ( .A(rx_link_in[13]), .ZN(n115) );
  INV_X1 U148 ( .A(rx_link_in[4]), .ZN(n114) );
  NOR4_X1 U149 ( .A1(rx_link_in[8]), .A2(n116), .A3(n115), .A4(n114), .ZN(n117) );
  NAND4_X1 U150 ( .A1(rx_link_in[5]), .A2(rx_link_in[12]), .A3(n118), .A4(n117), .ZN(n128) );
  XNOR2_X2 U151 ( .A(rx_link_in[8]), .B(rx_link_in[6]), .ZN(n122) );
  AND2_X1 U152 ( .A1(tx_start), .A2(n145), .ZN(TX_ins_next_state[0]) );
  XNOR2_X1 U153 ( .A(n158), .B(n153), .ZN(n129) );
  NOR2_X1 U154 ( .A1(n143), .A2(n147), .ZN(tx_link_out[6]) );
  NOR2_X1 U155 ( .A1(n143), .A2(n154), .ZN(tx_link_out[8]) );
  OAI21_X1 U156 ( .B1(n143), .B2(n152), .A(n142), .ZN(tx_link_out[14]) );
  OAI21_X1 U157 ( .B1(n143), .B2(n151), .A(n142), .ZN(tx_link_out[13]) );
  OAI21_X1 U158 ( .B1(n146), .B2(n143), .A(n142), .ZN(tx_link_out[12]) );
  OAI21_X1 U159 ( .B1(n158), .B2(n143), .A(n142), .ZN(tx_link_out[11]) );
  OAI21_X1 U160 ( .B1(n143), .B2(n155), .A(n142), .ZN(tx_link_out[10]) );
  OAI21_X1 U161 ( .B1(n157), .B2(n143), .A(n142), .ZN(tx_link_out[9]) );
  OAI21_X1 U162 ( .B1(n153), .B2(n143), .A(n142), .ZN(tx_link_out[7]) );
  XNOR2_X1 U163 ( .A(TX_ins_data[2]), .B(TX_ins_data[4]), .ZN(n130) );
  XNOR2_X1 U164 ( .A(n131), .B(n130), .ZN(n133) );
  XOR2_X1 U165 ( .A(n133), .B(n132), .Z(n134) );
  OAI21_X1 U166 ( .B1(n143), .B2(n134), .A(n142), .ZN(tx_link_out[2]) );
  OAI21_X1 U167 ( .B1(n148), .B2(n143), .A(n142), .ZN(tx_link_out[5]) );
  XNOR2_X1 U168 ( .A(n135), .B(TX_ins_data[8]), .ZN(n136) );
  OAI21_X1 U169 ( .B1(n143), .B2(n138), .A(n142), .ZN(tx_link_out[1]) );
  OAI21_X1 U170 ( .B1(n149), .B2(n143), .A(n142), .ZN(tx_link_out[4]) );
  OAI21_X1 U171 ( .B1(n141), .B2(n143), .A(n142), .ZN(tx_link_out[3]) );
  NAND2_X1 U172 ( .A1(n143), .A2(n142), .ZN(tx_busy) );
endmodule

