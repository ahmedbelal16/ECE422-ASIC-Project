module Top_module(clk , rst_n , tx_start , tx_data , tx_busy , tx_link_out ,
                  rx_link_in , rx_data , rx_valid , rx_error);

input rst_n ;
input clk ;

input tx_start ;
input [10:0] tx_data ;
output tx_busy ;
output [14:0] tx_link_out ;

input [14:0] rx_link_in ;
output [10:0] rx_data ;
output rx_valid ;
output rx_error ;


TX TX_ins ( .clk(clk), 
            .rst_n(rst_n),
            .tx_start(tx_start),
            .tx_data(tx_data),
            .tx_busy(tx_busy),
            .tx_link_out(tx_link_out)
        );

RX RX_ins(  .clk(clk),
            .rst_n(rst_n),
            .rx_link_in(rx_link_in),
            .rx_data(rx_data),
            .rx_valid(rx_valid),
            .rx_error(rx_error)
        );


endmodule