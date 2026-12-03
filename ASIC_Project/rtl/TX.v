module TX(clk , rst_n , tx_start , tx_data , tx_busy , tx_link_out);

localparam TX_IDLE = 2'b00 ;
localparam TX_HDR = 2'b01 ;
localparam TX_PAYLOAD = 2'b10 ;
localparam HEADER = 15'h7EBE ;  //  Here the header with its parity

input rst_n ;
input clk ;
input tx_start ;
input [10:0] tx_data ;
output reg tx_busy ;
output reg [14:0] tx_link_out ;

reg [10:0] data ;
wire [3:0] parity_bits ;
reg [1:0] current_state , next_state ;

parity_gen parity_ins (.data(data) , .parity_bits(parity_bits)) ;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        current_state <= TX_IDLE ;
    else
        current_state <= next_state ;
end

// This block to upload data and it is done alone to prevent latch formation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        data <= 0 ;
    else if (tx_start && (current_state == TX_IDLE || current_state == TX_PAYLOAD))
        data <= tx_data ;
end

always @(*) begin
    
    next_state  = TX_IDLE ;
    tx_busy     = 0 ;
    tx_link_out = 0 ;

    case (current_state)

        TX_IDLE : begin
            tx_busy = 0 ;
            tx_link_out = 0 ;

            if (tx_start)        
                next_state = TX_HDR ;
            else
                next_state = TX_IDLE ;
        end

        TX_HDR : begin
            tx_busy = 1 ;
            tx_link_out = HEADER ;

            next_state = TX_PAYLOAD ;
        end

        TX_PAYLOAD : begin
            tx_busy = 1 ;

            tx_link_out = {data , parity_bits} ;

            if (tx_start)
                next_state = TX_HDR ;                
            else
                next_state = TX_IDLE ;
        end

        default : next_state = TX_IDLE ;
            
    endcase

end
endmodule