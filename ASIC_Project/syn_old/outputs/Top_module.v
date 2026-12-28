/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Fri Dec 25 01:27:21 2026
/////////////////////////////////////////////////////////////


module Top_module ( clk, rst_n, tx_start, tx_data, tx_busy, tx_link_out, 
        rx_link_in, rx_data, rx_valid, rx_error );
  input [10:0] tx_data;
  output [14:0] tx_link_out;
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n, tx_start;
  output tx_busy, rx_valid, rx_error;
  wire   TX_ins_next_state_1_, RX_ins_error_next, RX_ins_valid_next,
         RX_ins_next_state_0_, n86, n88, n89, n90, n91, n93, n94, n95, n96,
         n110, n111, n112, n113, n114, n115, n116, n117, n118, n119, n120,
         n121, n122, n123, n124, n125, n126, n127, n128, n129, n130, n131,
         n132, n133, n134, n135, n136, n137, n138, n139, n140, n141, n142,
         n143, n144, n145, n146, n147, n148, n149, n150, n151, n152, n153,
         n154, n155, n156, n157, n158, n159, n160, n161, n162, n163, n164,
         n165, n166, n167, n168, n169, n170, n171, n172, n173, n174, n175,
         n176, n177, n178, n179, n181, n182, n183, n184, n185, n186, n187,
         n188, n189, n190, n191, n192, n193, n194, n195, n196, n197, n198,
         n199, n200, n201, n202, n203, n204, n205, n206, n207, n208;
  wire   [1:0] TX_ins_current_state;
  wire   [10:0] TX_ins_data;

  DFFR_X1 TX_ins_current_state_reg_0_ ( .D(n197), .CK(clk), .RN(rst_n), .Q(
        TX_ins_current_state[0]), .QN(n188) );
  DFFR_X1 TX_ins_data_reg_0_ ( .D(n96), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[0]), .QN(n185) );
  DFFR_X1 TX_ins_data_reg_10_ ( .D(n95), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[10]), .QN(n195) );
  DFFR_X1 TX_ins_data_reg_9_ ( .D(n94), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[9]), .QN(n187) );
  DFFR_X1 TX_ins_data_reg_8_ ( .D(n93), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[8]), .QN(n193) );
  DFFR_X1 TX_ins_data_reg_6_ ( .D(n91), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[6]), .QN(n196) );
  DFFR_X1 TX_ins_data_reg_5_ ( .D(n90), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[5]), .QN(n194) );
  DFFR_X1 TX_ins_data_reg_4_ ( .D(n89), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[4]), .QN(n184) );
  DFFR_X1 TX_ins_data_reg_3_ ( .D(n88), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[3]), .QN(n189) );
  DFFR_X1 TX_ins_data_reg_1_ ( .D(n86), .CK(clk), .RN(rst_n), .Q(
        TX_ins_data[1]), .QN(n190) );
  DFFR_X1 TX_ins_current_state_reg_1_ ( .D(TX_ins_next_state_1_), .CK(clk), 
        .RN(rst_n), .Q(TX_ins_current_state[1]), .QN(n192) );
  DFFR_X1 RX_ins_current_state_reg_0_ ( .D(RX_ins_next_state_0_), .CK(clk), 
        .RN(rst_n), .Q(n182), .QN(n183) );
  DFFR_X1 RX_ins_rx_valid_reg ( .D(RX_ins_valid_next), .CK(clk), .RN(rst_n), 
        .Q(rx_valid) );
  DFFS_X1 RX_ins_rx_data_reg_10_ ( .D(n199), .CK(clk), .SN(rst_n), .QN(
        rx_data[10]) );
  DFFS_X1 RX_ins_rx_data_reg_9_ ( .D(n200), .CK(clk), .SN(rst_n), .QN(
        rx_data[9]) );
  DFFS_X1 RX_ins_rx_data_reg_8_ ( .D(n201), .CK(clk), .SN(rst_n), .QN(
        rx_data[8]) );
  DFFS_X1 RX_ins_rx_data_reg_7_ ( .D(n202), .CK(clk), .SN(rst_n), .QN(
        rx_data[7]) );
  DFFS_X1 RX_ins_rx_data_reg_6_ ( .D(n203), .CK(clk), .SN(rst_n), .QN(
        rx_data[6]) );
  DFFS_X1 RX_ins_rx_data_reg_5_ ( .D(n204), .CK(clk), .SN(rst_n), .QN(
        rx_data[5]) );
  DFFS_X1 RX_ins_rx_data_reg_4_ ( .D(n205), .CK(clk), .SN(rst_n), .QN(
        rx_data[4]) );
  DFFS_X1 RX_ins_rx_data_reg_3_ ( .D(n206), .CK(clk), .SN(rst_n), .QN(
        rx_data[3]) );
  DFFS_X1 RX_ins_rx_data_reg_2_ ( .D(n207), .CK(clk), .SN(rst_n), .QN(
        rx_data[2]) );
  DFFS_X1 RX_ins_rx_data_reg_1_ ( .D(n208), .CK(clk), .SN(rst_n), .QN(
        rx_data[1]) );
  DFFS_X1 RX_ins_rx_data_reg_0_ ( .D(n198), .CK(clk), .SN(rst_n), .QN(
        rx_data[0]) );
  DFFS_X1 TX_ins_data_reg_2_ ( .D(n181), .CK(clk), .SN(rst_n), .Q(n191), .QN(
        TX_ins_data[2]) );
  DFFRS_X1 RX_ins_rx_error_reg ( .D(RX_ins_error_next), .CK(clk), .RN(rst_n), 
        .SN(1'b1), .Q(rx_error) );
  DFFS_X1 TX_ins_data_reg_7_ ( .D(n179), .CK(clk), .SN(rst_n), .Q(n186), .QN(
        TX_ins_data[7]) );
  NAND2_X1 U118 ( .A1(n188), .A2(TX_ins_current_state[1]), .ZN(n178) );
  XNOR2_X2 U119 ( .A(n112), .B(TX_ins_data[3]), .ZN(n164) );
  INV_X1 U120 ( .A(rx_link_in[6]), .ZN(n152) );
  INV_X1 U121 ( .A(rx_link_in[10]), .ZN(n117) );
  XNOR2_X1 U122 ( .A(n120), .B(rx_link_in[6]), .ZN(n122) );
  INV_X1 U123 ( .A(rx_link_in[8]), .ZN(n120) );
  CLKBUF_X1 U124 ( .A(n164), .Z(n168) );
  INV_X1 U125 ( .A(n128), .ZN(n129) );
  XNOR2_X1 U126 ( .A(n138), .B(rx_link_in[4]), .ZN(n139) );
  INV_X1 U127 ( .A(rx_link_in[1]), .ZN(n134) );
  INV_X1 U128 ( .A(n154), .ZN(n155) );
  INV_X1 U129 ( .A(rx_link_in[10]), .ZN(n149) );
  XNOR2_X1 U130 ( .A(n193), .B(n189), .ZN(n160) );
  XOR2_X1 U131 ( .A(rx_link_in[6]), .B(rx_link_in[5]), .Z(n110) );
  XOR2_X1 U132 ( .A(rx_link_in[6]), .B(rx_link_in[5]), .Z(n141) );
  XNOR2_X1 U133 ( .A(n149), .B(rx_link_in[8]), .ZN(n111) );
  XNOR2_X1 U134 ( .A(n117), .B(rx_link_in[8]), .ZN(n135) );
  NAND3_X2 U135 ( .A1(n148), .A2(n147), .A3(n146), .ZN(RX_ins_error_next) );
  XOR2_X1 U136 ( .A(n194), .B(TX_ins_data[7]), .Z(n112) );
  OR2_X1 U137 ( .A1(n154), .A2(n182), .ZN(n113) );
  NAND2_X1 U138 ( .A1(n145), .A2(n144), .ZN(n114) );
  NAND2_X1 U139 ( .A1(n114), .A2(n142), .ZN(n147) );
  NOR2_X1 U140 ( .A1(n155), .A2(n182), .ZN(n156) );
  NAND2_X1 U141 ( .A1(n192), .A2(TX_ins_current_state[0]), .ZN(n177) );
  AND2_X1 U142 ( .A1(n188), .A2(tx_start), .ZN(n197) );
  MUX2_X1 U143 ( .A(TX_ins_data[7]), .B(tx_data[7]), .S(n197), .Z(n115) );
  INV_X1 U144 ( .A(n115), .ZN(n179) );
  MUX2_X1 U146 ( .A(TX_ins_data[2]), .B(tx_data[2]), .S(n197), .Z(n116) );
  INV_X1 U147 ( .A(n116), .ZN(n181) );
  XNOR2_X1 U148 ( .A(n141), .B(n135), .ZN(n119) );
  XOR2_X1 U149 ( .A(rx_link_in[4]), .B(rx_link_in[3]), .Z(n118) );
  XNOR2_X1 U150 ( .A(n119), .B(n118), .ZN(n131) );
  INV_X1 U151 ( .A(n131), .ZN(n127) );
  XNOR2_X1 U152 ( .A(rx_link_in[13]), .B(rx_link_in[2]), .ZN(n121) );
  XNOR2_X1 U153 ( .A(n122), .B(n121), .ZN(n125) );
  INV_X2 U154 ( .A(rx_link_in[7]), .ZN(n123) );
  XNOR2_X2 U155 ( .A(n123), .B(rx_link_in[9]), .ZN(n138) );
  INV_X1 U156 ( .A(n138), .ZN(n124) );
  XNOR2_X1 U157 ( .A(n125), .B(n124), .ZN(n130) );
  INV_X1 U158 ( .A(n130), .ZN(n126) );
  XNOR2_X1 U159 ( .A(rx_link_in[11]), .B(rx_link_in[14]), .ZN(n128) );
  NAND3_X1 U160 ( .A1(n127), .A2(n126), .A3(n128), .ZN(n133) );
  NAND3_X1 U161 ( .A1(n131), .A2(n130), .A3(n129), .ZN(n132) );
  NAND2_X1 U162 ( .A1(n133), .A2(n132), .ZN(n148) );
  XNOR2_X1 U163 ( .A(n111), .B(n134), .ZN(n137) );
  XNOR2_X1 U164 ( .A(rx_link_in[13]), .B(rx_link_in[7]), .ZN(n136) );
  XNOR2_X1 U165 ( .A(n137), .B(n136), .ZN(n145) );
  XOR2_X1 U166 ( .A(rx_link_in[0]), .B(rx_link_in[11]), .Z(n140) );
  XNOR2_X1 U167 ( .A(n140), .B(n139), .ZN(n144) );
  XNOR2_X1 U168 ( .A(n110), .B(rx_link_in[12]), .ZN(n143) );
  INV_X1 U169 ( .A(n143), .ZN(n142) );
  OAI21_X1 U170 ( .B1(n145), .B2(n144), .A(n143), .ZN(n146) );
  NAND3_X1 U171 ( .A1(rx_link_in[7]), .A2(rx_link_in[9]), .A3(rx_link_in[10]), 
        .ZN(n151) );
  NAND4_X1 U172 ( .A1(rx_link_in[13]), .A2(rx_link_in[11]), .A3(rx_link_in[14]), .A4(rx_link_in[12]), .ZN(n150) );
  NOR3_X1 U173 ( .A1(rx_link_in[8]), .A2(n151), .A3(n150), .ZN(n153) );
  NAND4_X1 U174 ( .A1(rx_link_in[4]), .A2(rx_link_in[5]), .A3(n153), .A4(n152), 
        .ZN(n154) );
  NOR2_X1 U175 ( .A1(RX_ins_error_next), .A2(n113), .ZN(RX_ins_next_state_0_)
         );
  NOR2_X1 U176 ( .A1(RX_ins_error_next), .A2(n156), .ZN(RX_ins_valid_next) );
  NOR2_X1 U177 ( .A1(n178), .A2(n191), .ZN(tx_link_out[6]) );
  OAI21_X1 U178 ( .B1(n178), .B2(n189), .A(n177), .ZN(tx_link_out[7]) );
  OAI21_X1 U179 ( .B1(n178), .B2(n190), .A(n177), .ZN(tx_link_out[5]) );
  INV_X1 U180 ( .A(n177), .ZN(TX_ins_next_state_1_) );
  MUX2_X1 U181 ( .A(TX_ins_data[8]), .B(tx_data[8]), .S(n197), .Z(n93) );
  MUX2_X1 U182 ( .A(TX_ins_data[5]), .B(tx_data[5]), .S(n197), .Z(n90) );
  MUX2_X1 U183 ( .A(TX_ins_data[0]), .B(tx_data[0]), .S(n197), .Z(n96) );
  MUX2_X1 U184 ( .A(TX_ins_data[1]), .B(tx_data[1]), .S(n197), .Z(n86) );
  MUX2_X1 U185 ( .A(TX_ins_data[3]), .B(tx_data[3]), .S(n197), .Z(n88) );
  XNOR2_X1 U186 ( .A(n164), .B(TX_ins_data[8]), .ZN(n157) );
  XNOR2_X1 U187 ( .A(TX_ins_data[2]), .B(TX_ins_data[1]), .ZN(n159) );
  XNOR2_X1 U188 ( .A(n159), .B(n185), .ZN(n174) );
  XNOR2_X1 U189 ( .A(n157), .B(n174), .ZN(n158) );
  NOR2_X1 U190 ( .A1(n158), .A2(n178), .ZN(tx_link_out[0]) );
  XNOR2_X1 U191 ( .A(n184), .B(TX_ins_data[6]), .ZN(n173) );
  XNOR2_X1 U192 ( .A(n173), .B(n159), .ZN(n162) );
  XNOR2_X1 U193 ( .A(n160), .B(TX_ins_data[9]), .ZN(n161) );
  XNOR2_X1 U194 ( .A(n161), .B(n162), .ZN(n163) );
  OAI21_X1 U195 ( .B1(n163), .B2(n178), .A(n177), .ZN(tx_link_out[1]) );
  XNOR2_X1 U196 ( .A(n184), .B(TX_ins_data[10]), .ZN(n166) );
  XNOR2_X1 U197 ( .A(n187), .B(TX_ins_data[2]), .ZN(n165) );
  XNOR2_X1 U198 ( .A(n166), .B(n165), .ZN(n167) );
  XNOR2_X1 U199 ( .A(n168), .B(n167), .ZN(n170) );
  INV_X1 U200 ( .A(n178), .ZN(n169) );
  NAND2_X1 U201 ( .A1(n170), .A2(n169), .ZN(n171) );
  NAND2_X1 U202 ( .A1(n171), .A2(n177), .ZN(tx_link_out[2]) );
  XNOR2_X1 U203 ( .A(n186), .B(TX_ins_data[10]), .ZN(n172) );
  XNOR2_X1 U204 ( .A(n173), .B(n172), .ZN(n175) );
  XNOR2_X1 U205 ( .A(n175), .B(n174), .ZN(n176) );
  OAI21_X1 U206 ( .B1(n176), .B2(n178), .A(n177), .ZN(tx_link_out[3]) );
  NOR2_X1 U207 ( .A1(n178), .A2(n184), .ZN(tx_link_out[8]) );
  OAI21_X1 U208 ( .B1(n178), .B2(n195), .A(n177), .ZN(tx_link_out[14]) );
  OAI21_X1 U209 ( .B1(n178), .B2(n187), .A(n177), .ZN(tx_link_out[13]) );
  OAI21_X1 U210 ( .B1(n193), .B2(n178), .A(n177), .ZN(tx_link_out[12]) );
  OAI21_X1 U211 ( .B1(n186), .B2(n178), .A(n177), .ZN(tx_link_out[11]) );
  OAI21_X1 U212 ( .B1(n178), .B2(n196), .A(n177), .ZN(tx_link_out[10]) );
  OAI21_X1 U213 ( .B1(n194), .B2(n178), .A(n177), .ZN(tx_link_out[9]) );
  OAI21_X1 U214 ( .B1(n185), .B2(n178), .A(n177), .ZN(tx_link_out[4]) );
  NAND2_X1 U215 ( .A1(n178), .A2(n177), .ZN(tx_busy) );
  MUX2_X1 U216 ( .A(TX_ins_data[10]), .B(tx_data[10]), .S(n197), .Z(n95) );
  MUX2_X1 U217 ( .A(TX_ins_data[9]), .B(tx_data[9]), .S(n197), .Z(n94) );
  MUX2_X1 U218 ( .A(TX_ins_data[6]), .B(tx_data[6]), .S(n197), .Z(n91) );
  MUX2_X1 U219 ( .A(TX_ins_data[4]), .B(tx_data[4]), .S(n197), .Z(n89) );
  OAI22_X1 U220 ( .A1(n183), .A2(rx_link_in[4]), .B1(rx_data[0]), .B2(n182), 
        .ZN(n198) );
  OAI22_X1 U221 ( .A1(n183), .A2(rx_link_in[14]), .B1(rx_data[10]), .B2(n182), 
        .ZN(n199) );
  OAI22_X1 U222 ( .A1(n183), .A2(rx_link_in[13]), .B1(rx_data[9]), .B2(n182), 
        .ZN(n200) );
  OAI22_X1 U223 ( .A1(n183), .A2(rx_link_in[12]), .B1(rx_data[8]), .B2(n182), 
        .ZN(n201) );
  OAI22_X1 U224 ( .A1(n183), .A2(rx_link_in[11]), .B1(rx_data[7]), .B2(n182), 
        .ZN(n202) );
  OAI22_X1 U225 ( .A1(n183), .A2(rx_link_in[10]), .B1(rx_data[6]), .B2(n182), 
        .ZN(n203) );
  OAI22_X1 U226 ( .A1(n183), .A2(rx_link_in[9]), .B1(rx_data[5]), .B2(n182), 
        .ZN(n204) );
  OAI22_X1 U227 ( .A1(n183), .A2(rx_link_in[8]), .B1(rx_data[4]), .B2(n182), 
        .ZN(n205) );
  OAI22_X1 U228 ( .A1(n183), .A2(rx_link_in[7]), .B1(rx_data[3]), .B2(n182), 
        .ZN(n206) );
  OAI22_X1 U229 ( .A1(n183), .A2(rx_link_in[6]), .B1(rx_data[2]), .B2(n182), 
        .ZN(n207) );
  OAI22_X1 U230 ( .A1(n183), .A2(rx_link_in[5]), .B1(rx_data[1]), .B2(n182), 
        .ZN(n208) );
endmodule

