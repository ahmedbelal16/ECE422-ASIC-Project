module RX(clk , rst_n , rx_link_in , rx_data , rx_valid , rx_error);

localparam RX_MONITOR = 2'b00 ;
localparam RX_DATA = 2'b01 ;
localparam HEADER = 11'h7EB ;   // Here the header without parity

input clk ;
input rst_n ;
input [14:0] rx_link_in ;
output reg [10:0] rx_data ;
output reg rx_valid ;
output reg rx_error ;

wire [3:0] parity_bits ;
reg [1:0] current_state , next_state ;
reg valid_next , error_next ;   // Internal signals to drive main signals in there sequential block

wire [3:0] S = parity_bits ^ rx_link_in[3:0] ;   // syndrome
wire word_err = (S != 4'b0000) ;                 // 1 = error detected

parity_gen parity_ins (.data(rx_link_in [14:4]) , .parity_bits(parity_bits)) ;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        current_state <= RX_MONITOR ;
        rx_valid <= 0 ;
        rx_error <= 0 ;
    end
    else begin
        current_state <= next_state ;
        rx_valid <= valid_next ;
        rx_error <= error_next ; 
    end
end

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        rx_data <= 0 ;
    else if (current_state == RX_DATA)
        rx_data <= rx_link_in[14:4] ;
end

always @(*) begin

    next_state = RX_MONITOR ;
    valid_next = 0 ;
    error_next = 0 ;

    case (current_state)

        RX_MONITOR : begin

            if (rx_link_in [14:4] == HEADER) begin         // Check that the header is correct

                if (!word_err) begin   // Check that the parity of header is correct
                    valid_next = 1 ;
                    next_state = RX_DATA ;
                end
                else begin
                    error_next = 1 ;
                    next_state = RX_MONITOR ;
                end
            end
            else if (word_err)
                error_next = 1 ;

        end

        RX_DATA : begin

            if (!word_err)
                valid_next = 1 ;
            else
                error_next = 1 ;

            next_state = RX_MONITOR ;

        end
        
        default : next_state = RX_MONITOR ;

    endcase
    
end

endmodule
