// IC Compiler II Verilog Writer
// Generated on 01/01/2027 at 04:46:23
// Library Name: Top_module.dlib
// Block Name: Top_module
// User Label: 
// Write Command: write_verilog -hierarchy all -exclude { scalar_wire_declarations leaf_module_declarations empty_modules } ./output/Top_module_pg.v
module SNPS_CLOCK_GATE_HIGH_RX ( CLK , EN , ENCLK , VDD , VSS ) ;
input  CLK ;
input  EN ;
output ENCLK ;
input  VDD ;
input  VSS ;

supply1 VDD ;
supply0 VSS ;

CLKGATE_X4 latch ( .CK ( CLK ) , .E ( EN ) , .GCK ( ENCLK ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


module SNPS_CLOCK_GATE_HIGH_TX ( CLK , EN , ENCLK , VDD , VSS ) ;
input  CLK ;
input  EN ;
output ENCLK ;
input  VDD ;
input  VSS ;

supply1 VDD ;
supply0 VSS ;

CLKGATE_X4 latch ( .CK ( CLK ) , .E ( EN ) , .GCK ( ENCLK ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


module Top_module ( clk , rst_n , tx_start , tx_data , tx_busy , tx_link_out , 
    rx_link_in , rx_data , rx_valid , rx_error , VDD , VSS ) ;
input  clk ;
input  rst_n ;
input  tx_start ;
input  [10:0] tx_data ;
output tx_busy ;
output [14:0] tx_link_out ;
input  [14:0] rx_link_in ;
output [10:0] rx_data ;
output rx_valid ;
output rx_error ;
input  VDD ;
input  VSS ;

wire [1:0] TX_ins_next_state ;
supply1 VDD ;
supply0 VSS ;

SNPS_CLOCK_GATE_HIGH_TX TX_ins_clk_gate_data_reg ( .CLK ( clk ) , 
    .EN ( TX_ins_next_state[0] ) , .ENCLK ( TX_ins_net105 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SNPS_CLOCK_GATE_HIGH_RX RX_ins_clk_gate_rx_data_reg ( .CLK ( clk ) , 
    .EN ( copt_net_10 ) , .ENCLK ( RX_ins_net90 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_current_state_reg_0_ ( .D ( TX_ins_next_state[0] ) , 
    .CK ( ctsbuf_net_13 ) , .RN ( copt_net_22 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_1 ) , .QN ( n145 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_10_ ( .D ( tx_data[10] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[10] ) , .QN ( n152 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_9_ ( .D ( tx_data[9] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[9] ) , .QN ( n151 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_8_ ( .D ( tx_data[8] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[8] ) , .QN ( n146 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_6_ ( .D ( tx_data[6] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( SYNOPSYS_UNCONNECTED_2 ) , .QN ( n155 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_5_ ( .D ( tx_data[5] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( SYNOPSYS_UNCONNECTED_3 ) , .QN ( n157 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_4_ ( .D ( tx_data[4] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[4] ) , .QN ( n154 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_3_ ( .D ( tx_data[3] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[3] ) , .QN ( n153 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_2_ ( .D ( tx_data[2] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[2] ) , .QN ( n147 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_0_ ( .D ( tx_data[0] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[0] ) , .QN ( n149 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_10_ ( .D ( rx_link_in[14] ) , 
    .CK ( RX_ins_net90 ) , .RN ( copt_net_22 ) , .Q ( rx_data[10] ) , 
    .QN ( SYNOPSYS_UNCONNECTED_4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_9_ ( .D ( rx_link_in[13] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[9] ) , .QN ( SYNOPSYS_UNCONNECTED_5 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_8_ ( .D ( rx_link_in[12] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[8] ) , .QN ( SYNOPSYS_UNCONNECTED_6 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_7_ ( .D ( rx_link_in[11] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_15 ) , .Q ( rx_data[7] ) , .QN ( SYNOPSYS_UNCONNECTED_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_6_ ( .D ( rx_link_in[10] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[6] ) , .QN ( SYNOPSYS_UNCONNECTED_8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_5_ ( .D ( rx_link_in[9] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[5] ) , .QN ( SYNOPSYS_UNCONNECTED_9 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_4_ ( .D ( rx_link_in[8] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[4] ) , 
    .QN ( SYNOPSYS_UNCONNECTED_10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_3_ ( .D ( rx_link_in[7] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[3] ) , 
    .QN ( SYNOPSYS_UNCONNECTED_11 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_2_ ( .D ( rx_link_in[6] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[2] ) , 
    .QN ( SYNOPSYS_UNCONNECTED_12 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_1_ ( .D ( rx_link_in[5] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[1] ) , 
    .QN ( SYNOPSYS_UNCONNECTED_13 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_data_reg_0_ ( .D ( rx_link_in[4] ) , .CK ( RX_ins_net90 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_data[0] ) , 
    .QN ( SYNOPSYS_UNCONNECTED_14 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_rx_valid_reg ( .D ( n102 ) , .CK ( ctsbuf_net_13 ) , 
    .RN ( copt_net_22 ) , .Q ( rx_valid ) , .QN ( SYNOPSYS_UNCONNECTED_15 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_current_state_reg_1_ ( .D ( TX_ins_next_state[1] ) , 
    .CK ( ctsbuf_net_13 ) , .RN ( copt_net_15 ) , 
    .Q ( TX_ins_current_state_1_ ) , .QN ( SYNOPSYS_UNCONNECTED_16 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_7_ ( .D ( tx_data[7] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[7] ) , .QN ( n158 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 TX_ins_data_reg_1_ ( .D ( tx_data[1] ) , .CK ( TX_ins_net105 ) , 
    .RN ( copt_net_15 ) , .Q ( \TX_ins_data[1] ) , .QN ( n148 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 RX_ins_current_state_reg_0_ ( .D ( RX_ins_next_state_0_ ) , 
    .CK ( ctsbuf_net_13 ) , .RN ( copt_net_16 ) , 
    .Q ( RX_ins_current_state_0_ ) , .QN ( n150 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
DFFRS_X1 RX_ins_rx_error_reg ( .D ( n156 ) , .CK ( ctsbuf_net_13 ) , 
    .RN ( copt_net_16 ) , .SN ( optlc_net_5 ) , .Q ( rx_error ) , 
    .QN ( SYNOPSYS_UNCONNECTED_17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 U88 ( .A1 ( rx_link_in[9] ) , .A2 ( rx_link_in[7] ) , .ZN ( n116 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U89 ( .A ( TX_ins_next_state[1] ) , .ZN ( n142 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI21_X1 U90 ( .B1 ( rx_link_in[9] ) , .B2 ( rx_link_in[7] ) , .A ( n116 ) , 
    .ZN ( n123 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U91 ( .A ( n108 ) , .B ( rx_link_in[6] ) , .ZN ( n120 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U92 ( .A ( rx_link_in[5] ) , .ZN ( n108 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U93 ( .A ( n107 ) , .B ( n106 ) , .ZN ( n98 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INV_X1 U94 ( .A ( rx_link_in[1] ) , .ZN ( n106 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U95 ( .A ( rx_link_in[13] ) , .B ( rx_link_in[7] ) , .ZN ( n107 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U96 ( .A ( n97 ) , .B ( n104 ) , .ZN ( n112 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U97 ( .A ( n123 ) , .B ( rx_link_in[4] ) , .ZN ( n97 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U98 ( .A ( \TX_ins_data[9] ) , .B ( \TX_ins_data[3] ) , .ZN ( n94 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U99 ( .A ( \TX_ins_data[1] ) , .B ( \TX_ins_data[2] ) , 
    .ZN ( n135 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U100 ( .A ( \TX_ins_data[4] ) , .B ( n155 ) , .ZN ( n139 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U101 ( .A ( n135 ) , .B ( \TX_ins_data[0] ) , .ZN ( n140 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 U102 ( .A1 ( copt_net_14 ) , .A2 ( copt_net_6 ) , .ZN ( n143 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U103 ( .A ( n120 ) , .B ( n92 ) , .ZN ( n110 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INV_X1 U104 ( .A ( rx_link_in[12] ) , .ZN ( n92 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INV_X1 U105 ( .A ( rx_link_in[6] ) , .ZN ( n113 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI21_X1 U106 ( .B1 ( n112 ) , .B2 ( n90 ) , .A ( n91 ) , .ZN ( n127 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U107 ( .A ( n110 ) , .ZN ( n91 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U108 ( .A ( n89 ) , .B ( n80 ) , .ZN ( n88 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U109 ( .A ( n121 ) , .B ( n120 ) , .ZN ( n89 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U110 ( .A ( n129 ) , .B ( n157 ) , .ZN ( n132 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U111 ( .A ( n152 ) , .B ( \TX_ins_data[9] ) , .ZN ( n131 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2_X1 U112 ( .A1 ( n99 ) , .A2 ( n143 ) , .ZN ( tx_link_out[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U113 ( .A ( n100 ) , .B ( n140 ) , .ZN ( n99 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U114 ( .A ( n132 ) , .B ( \TX_ins_data[8] ) , .ZN ( n100 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U115 ( .A ( n94 ) , .B ( n139 ) , .ZN ( n137 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U116 ( .A ( n140 ) , .B ( n95 ) , .ZN ( n141 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U117 ( .A ( n96 ) , .B ( n139 ) , .ZN ( n95 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND2_X1 U118 ( .A1 ( n111 ) , .A2 ( n110 ) , .ZN ( n101 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AND2_X1 U119 ( .A1 ( n127 ) , .A2 ( n119 ) , .ZN ( n124 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND2_X1 U120 ( .A1 ( n128 ) , .A2 ( copt_net_11 ) , .ZN ( n119 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U121 ( .A ( rx_link_in[4] ) , .B ( rx_link_in[3] ) , .Z ( n80 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U122 ( .A ( rx_link_in[13] ) , .B ( rx_link_in[2] ) , .Z ( n81 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U123 ( .A ( rx_link_in[14] ) , .B ( rx_link_in[11] ) , .Z ( n82 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 U124 ( .A1 ( n84 ) , .A2 ( n83 ) , .ZN ( n85 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2_X1 U125 ( .A1 ( n87 ) , .A2 ( n82 ) , .ZN ( n83 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U126 ( .A ( n93 ) , .B ( n81 ) , .ZN ( n87 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INV_X1 U127 ( .A ( n88 ) , .ZN ( n84 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 U128 ( .A1 ( n86 ) , .A2 ( n85 ) , .ZN ( n126 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND3_X1 U129 ( .A1 ( n88 ) , .A2 ( n87 ) , .A3 ( n82 ) , .ZN ( n86 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 U130 ( .A1 ( n112 ) , .A2 ( n90 ) , .ZN ( n111 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U131 ( .A ( n98 ) , .B ( n121 ) , .ZN ( n90 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U132 ( .A ( n123 ) , .B ( n122 ) , .ZN ( n93 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U133 ( .A ( \TX_ins_data[7] ) , .B ( \TX_ins_data[10] ) , 
    .ZN ( n96 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2_X1 U134 ( .A1 ( n156 ) , .A2 ( n103 ) , .ZN ( RX_ins_next_state_0_ ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND3_X1 U135 ( .A1 ( n126 ) , .A2 ( n101 ) , .A3 ( n127 ) , .ZN ( n156 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U136 ( .A ( n105 ) , .B ( rx_link_in[8] ) , .ZN ( n121 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND3_X1 U137 ( .A1 ( n125 ) , .A2 ( n124 ) , .A3 ( n126 ) , .ZN ( n102 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OR2_X1 U138 ( .A1 ( n128 ) , .A2 ( copt_net_9 ) , .ZN ( n103 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U139 ( .A ( n137 ) , .B ( n136 ) , .ZN ( n138 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2_X1 U140 ( .A1 ( copt_net_14 ) , .A2 ( copt_net_6 ) , 
    .ZN ( TX_ins_next_state[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U142 ( .A ( rx_link_in[11] ) , .B ( rx_link_in[0] ) , .ZN ( n104 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U143 ( .A ( rx_link_in[10] ) , .ZN ( n105 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
LOGIC0_X1 CTS_optlc_73 ( .Z ( optlc_net_4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 U145 ( .A1 ( n111 ) , .A2 ( n110 ) , .ZN ( n125 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AND4_X1 U146 ( .A1 ( rx_link_in[10] ) , .A2 ( rx_link_in[14] ) , 
    .A3 ( rx_link_in[11] ) , .A4 ( n113 ) , .ZN ( n118 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INV_X1 U147 ( .A ( rx_link_in[13] ) , .ZN ( n115 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INV_X1 U148 ( .A ( rx_link_in[4] ) , .ZN ( n114 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR4_X1 U149 ( .A1 ( rx_link_in[8] ) , .A2 ( n116 ) , .A3 ( n115 ) , 
    .A4 ( n114 ) , .ZN ( n117 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4_X1 U150 ( .A1 ( rx_link_in[5] ) , .A2 ( rx_link_in[12] ) , 
    .A3 ( n118 ) , .A4 ( n117 ) , .ZN ( n128 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U151 ( .A ( rx_link_in[8] ) , .B ( rx_link_in[6] ) , .ZN ( n122 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2_X1 U152 ( .A1 ( tx_start ) , .A2 ( copt_net_6 ) , 
    .ZN ( TX_ins_next_state[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U153 ( .A ( n158 ) , .B ( n153 ) , .ZN ( n129 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2_X1 U154 ( .A1 ( n143 ) , .A2 ( n147 ) , .ZN ( tx_link_out[6] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2_X1 U155 ( .A1 ( n143 ) , .A2 ( n154 ) , .ZN ( tx_link_out[8] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U156 ( .B1 ( n143 ) , .B2 ( n152 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[14] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U157 ( .B1 ( n143 ) , .B2 ( n151 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[13] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U158 ( .B1 ( n146 ) , .B2 ( n143 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[12] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U159 ( .B1 ( n158 ) , .B2 ( n143 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[11] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U160 ( .B1 ( n143 ) , .B2 ( n155 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[10] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U161 ( .B1 ( n157 ) , .B2 ( n143 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[9] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U162 ( .B1 ( n153 ) , .B2 ( n143 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U163 ( .A ( \TX_ins_data[2] ) , .B ( \TX_ins_data[4] ) , 
    .ZN ( n130 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U164 ( .A ( n131 ) , .B ( n130 ) , .ZN ( n133 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U165 ( .A ( n133 ) , .B ( n132 ) , .Z ( n134 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI21_X1 U166 ( .B1 ( n143 ) , .B2 ( n134 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U167 ( .B1 ( n148 ) , .B2 ( n143 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U168 ( .A ( n135 ) , .B ( \TX_ins_data[8] ) , .ZN ( n136 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U169 ( .B1 ( n143 ) , .B2 ( n138 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U170 ( .B1 ( n149 ) , .B2 ( n143 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U171 ( .B1 ( n141 ) , .B2 ( n143 ) , .A ( n142 ) , 
    .ZN ( tx_link_out[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 U172 ( .A1 ( n143 ) , .A2 ( n142 ) , .ZN ( tx_busy ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND2_X1 spareCells_0 ( .A1 ( optlc_net_4 ) , .A2 ( optlc_net_4 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TAP tapfiller_TAP_0 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
TAP tapfiller_TAP_1 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
TAP tapfiller_TAP_2 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
TAP tapfiller_TAP_3 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
TAP tapfiller_TAP_4 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
TAP tapfiller_TAP_5 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
TAP tapfiller_TAP_6 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 spareCells_1 ( .A1 ( optlc_net_4 ) , .A2 ( optlc_net_4 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2_X1 spareCells_0_0 ( .A1 ( optlc_net_4 ) , .A2 ( optlc_net_4 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2_X1 spareCells_0_1 ( .A1 ( optlc_net_4 ) , .A2 ( optlc_net_4 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
LOGIC1_X1 CTS_optlc_74 ( .Z ( optlc_net_5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_95 ( .A ( copt_net_8 ) , .Z ( copt_net_6 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X2 CTS_cts_buf_5963 ( .A ( clk ) , .Z ( ctsbuf_net_13 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_96 ( .A ( n145 ) , .Z ( copt_net_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_97 ( .A ( copt_net_7 ) , .Z ( copt_net_8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_98 ( .A ( copt_net_10 ) , .Z ( copt_net_9 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_99 ( .A ( RX_ins_current_state_0_ ) , 
    .Z ( copt_net_10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_100 ( .A ( n150 ) , .Z ( copt_net_11 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_102 ( .A ( TX_ins_current_state_1_ ) , 
    .Z ( copt_net_13 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_103 ( .A ( copt_net_13 ) , .Z ( copt_net_14 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_104 ( .A ( copt_net_16 ) , .Z ( copt_net_15 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_105 ( .A ( copt_net_23 ) , .Z ( copt_net_16 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_106 ( .A ( copt_net_18 ) , .Z ( copt_net_17 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_107 ( .A ( copt_net_19 ) , .Z ( copt_net_18 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_108 ( .A ( copt_net_20 ) , .Z ( copt_net_19 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_109 ( .A ( copt_net_21 ) , .Z ( copt_net_20 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_110 ( .A ( rst_n ) , .Z ( copt_net_21 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_111 ( .A ( copt_net_16 ) , .Z ( copt_net_22 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
CLKBUF_X1 CTS_copt_h_inst_112 ( .A ( copt_net_17 ) , .Z ( copt_net_23 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X4 xofiller_FILLCELL_X4_x41400y30000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x49000y30000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x50900y30000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x166800y30000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x183900y30000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x185800y30000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x187700y30000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x197200y30000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x45200y44000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X4 xofiller_FILLCELL_X4_x30000y58000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x37600y58000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x189600y58000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x52800y86000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x195300y86000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x197200y86000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x52800y100000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x172500y100000 ( .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x60400y114000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x183900y114000 ( .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x155400y142000 ( .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x189600y170000 ( .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x37600y184000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x39500y184000 ( .VDD ( VDD ) , .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x136400y184000 ( .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x138300y184000 ( .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x140200y184000 ( .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
FILLCELL_X2 xofiller_FILLCELL_X2_x191500y184000 ( .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


