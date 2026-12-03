module parity_gen(data , parity_bits);
    
input [10:0] data ;
output wire [3:0] parity_bits ;

wire P3 , P2 , P1 , P0 ;

    assign P3 = data[0] ^ data[1] ^ data[2] ^ data[4] ^ data[6] ^ data[7] ^ data[10] ;
    assign P2 = data[2] ^ data[3] ^ data[4] ^ data[5] ^ data[7] ^ data[9] ^ data[10] ;
    assign P1 = data[1] ^ data[2] ^ data[3] ^ data[4] ^ data[6] ^ data[8] ^ data[9];
    assign P0 = data[0] ^ data[1] ^ data[2] ^ data[3] ^ data[5] ^ data[7] ^ data[8];

    assign parity_bits = {P3 , P2 , P1 , P0} ;


endmodule