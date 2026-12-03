`timescale 1ns/1ps

module Top_module_tb;

reg clk ;
reg rst_n ;

reg tx_start ;
reg [10:0] tx_data ;
wire tx_busy ;
wire [14:0] tx_link_out ;

reg [14:0] rx_link_in ;
wire [10:0] rx_data ;
wire rx_valid ;
wire rx_error ;

// expected outputs (set before each check)
reg [14:0] expected_link ;
reg        expected_busy ;
reg        expected_valid ;
reg        expected_error ;
reg [10:0] expected_data ;

integer errors = 0 ;
integer checks = 0 ;


Top_module Top_module_ins(clk , rst_n , tx_start , tx_data , tx_busy , tx_link_out ,
                  rx_link_in , rx_data , rx_valid , rx_error);

initial begin
    clk = 0 ;
    forever #5 clk = ~clk ;
end

// ---------------------------------------------------------------
// check_tx : compare TX outputs with the expected values
// ---------------------------------------------------------------
task check_tx ;
    begin
        checks = checks + 1 ;
        if (tx_link_out == expected_link && tx_busy == expected_busy)
            $display("TX OK    : tx_link_out = %h , tx_busy = %b",tx_link_out , tx_busy);
        else begin
            errors = errors + 1 ;
            $display("TX ERROR : tx_link_out = %h (expected %h) , tx_busy = %b (expected %b)",
                    tx_link_out, expected_link, tx_busy, expected_busy);
        end
    end
endtask

// ---------------------------------------------------------------
// check_rx : compare RX outputs with the expected values
// ---------------------------------------------------------------
task check_rx ;
    begin
        checks = checks + 1 ;
        if (rx_valid == expected_valid && rx_error == expected_error && rx_data == expected_data)
            $display("RX OK    : rx_valid = %b , rx_error = %b , rx_data = %h", rx_valid , rx_error , rx_data);
        else begin
            errors = errors + 1 ;
            $display("RX ERROR : rx_valid = %b (expected %b) , rx_error = %b (expected %b) , rx_data = %h (expected %h)",
                    rx_valid , expected_valid , rx_error , expected_error , rx_data , expected_data);
        end
    end
endtask

initial begin
    // ------------------------- reset -------------------------
    rst_n      = 0 ;
    tx_start   = 0 ;
    tx_data    = 0 ;
    rx_link_in = 0 ;
    repeat (2) @(negedge clk) ;
    rst_n = 1 ;

    // =========================================================
    //                        TX TESTS
    // =========================================================

    // ---------------- TX1 : clean packet, data = 123 ----------------
    $display("---------- TX1 : clean packet, data = 123 ----------");
    tx_data  = 11'h123 ;
    tx_start = 1 ;
    @(negedge clk) ;
    tx_start = 0 ;
    expected_link = 15'h7EBE ; expected_busy = 1 ;      // header
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h1234 ; expected_busy = 1 ;      // payload
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h0000 ; expected_busy = 0 ;      // idle
    check_tx ;

    // ---------------- TX2 : payload = header, data = 7EB ----------------
    $display("---------- TX2 : payload = header, data = 7EB ----------");
    tx_data  = 11'h7EB ;
    tx_start = 1 ;
    @(negedge clk) ;
    tx_start = 0 ;
    expected_link = 15'h7EBE ; expected_busy = 1 ;      // header
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h7EBE ; expected_busy = 1 ;      // payload (same as header)
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h0000 ; expected_busy = 0 ;      // idle
    check_tx ;

    // ---------------- TX3 : data = 000 (payload looks like idle) ----------------
    $display("---------- TX3 : data = 000 ----------");
    tx_data  = 11'h000 ;
    tx_start = 1 ;
    @(negedge clk) ;
    tx_start = 0 ;
    expected_link = 15'h7EBE ; expected_busy = 1 ;      // header
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h0000 ; expected_busy = 1 ;      // payload = 0000 but busy = 1
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h0000 ; expected_busy = 0 ;      // idle
    check_tx ;

    // ---------------- TX4 : back-to-back, 456 then 2AA ----------------
    $display("---------- TX4 : back-to-back, 456 then 2AA ----------");
    tx_data  = 11'h456 ;
    tx_start = 1 ;
    @(negedge clk) ;
    tx_start = 0 ;
    expected_link = 15'h7EBE ; expected_busy = 1 ;      // header 1
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h456C ; expected_busy = 1 ;      // payload 1
    check_tx ;
    tx_data  = 11'h2AA ;                                // new request during payload
    tx_start = 1 ;

    @(negedge clk) ;
    tx_start = 0 ;
    expected_link = 15'h7EBE ; expected_busy = 1 ;      // header 2 (no gap)
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h2AA2 ; expected_busy = 1 ;      // payload 2
    check_tx ;

    @(negedge clk) ;
    expected_link = 15'h0000 ; expected_busy = 0 ;      // idle
    check_tx ;

    // =========================================================
    //                        RX TESTS
    //  RX outputs are registered: the result of a word is
    //  checked one clock cycle after the word is applied
    // =========================================================

    // ---------------- RX1 : clean packet ----------------
    $display("---------- RX1 : clean packet (7EBE , 1234) ----------");
    rx_link_in = 15'h7EBE ;                             // header
    @(negedge clk) ;
    rx_link_in = 15'h1234 ;                             // payload
    expected_valid = 1 ; expected_error = 0 ; expected_data = 11'h000 ;   // header result
    check_rx ;

    @(negedge clk) ;
    rx_link_in = 15'h0000 ;                             // idle
    expected_valid = 1 ; expected_error = 0 ; expected_data = 11'h123 ;   // payload result
    check_rx ;

    repeat (2) @(negedge clk) ;
    expected_valid = 0 ; expected_error = 0 ; expected_data = 11'h123 ;   // idle: no flags
    check_rx ;

    // ---------------- RX2 : 1-bit error in header ----------------
    $display("---------- RX2 : 1-bit error in header (7CBE , 1234) ----------");
    rx_link_in = 15'h7CBE ;
    @(negedge clk) ;
    rx_link_in = 15'h1234 ;
    expected_valid = 0 ; expected_error = 1 ; expected_data = 11'h123 ;   // header error
    check_rx ;

    @(negedge clk) ;
    rx_link_in = 15'h0000 ;
    expected_valid = 0 ; expected_error = 0 ; expected_data = 11'h123 ;   // payload ignored
    check_rx ;

    repeat (2) @(negedge clk) ;
    expected_valid = 0 ; expected_error = 0 ; expected_data = 11'h123 ;
    check_rx ;

    // ---------------- RX3 : 1-bit error in payload ----------------
    $display("---------- RX3 : 1-bit error in payload (7EBE , 1235) ----------");
    rx_link_in = 15'h7EBE ;
    @(negedge clk) ;
    rx_link_in = 15'h1235 ;
    expected_valid = 1 ; expected_error = 0 ; expected_data = 11'h123 ;   // header valid
    check_rx ;

    @(negedge clk) ;
    rx_link_in = 15'h0000 ;
    expected_valid = 0 ; expected_error = 1 ; expected_data = 11'h123 ;   // payload error
    check_rx ;

    repeat (2) @(negedge clk) ;
    expected_valid = 0 ; expected_error = 0 ; expected_data = 11'h123 ;
    check_rx ;

    // ---------------- RX4 : 2-bit error in header ----------------
    $display("---------- RX4 : 2-bit error in header (7EBD , 1234) ----------");
    rx_link_in = 15'h7EBD ;
    @(negedge clk) ;
    rx_link_in = 15'h1234 ;
    expected_valid = 0 ; expected_error = 1 ; expected_data = 11'h123 ;   // header error
    check_rx ;

    @(negedge clk) ;
    rx_link_in = 15'h0000 ;
    expected_valid = 0 ; expected_error = 0 ; expected_data = 11'h123 ;   // payload ignored
    check_rx ;

    repeat (2) @(negedge clk) ;
    expected_valid = 0 ; expected_error = 0 ; expected_data = 11'h123 ;
    check_rx ;

    // ---------------- RX5 : 2-bit error in payload ----------------
    $display("---------- RX5 : 2-bit error in payload (7EBE , 1035) ----------");
    rx_link_in = 15'h7EBE ;
    @(negedge clk) ;
    rx_link_in = 15'h1035 ;
    expected_valid = 1 ; expected_error = 0 ; expected_data = 11'h123 ;   // header valid
    check_rx ;

    @(negedge clk) ;
    rx_link_in = 15'h0000 ;
    expected_valid = 0 ; expected_error = 1 ; expected_data = 11'h103 ;   // payload error, data as received
    check_rx ;

    repeat (2) @(negedge clk) ;
    expected_valid = 0 ; expected_error = 0 ; expected_data = 11'h103 ;
    check_rx ;

    // ---------------- RX6 : payload = header ----------------
    $display("---------- RX6 : payload = header (7EBE , 7EBE) ----------");
    rx_link_in = 15'h7EBE ;
    @(negedge clk) ;
    rx_link_in = 15'h7EBE ;
    expected_valid = 1 ; expected_error = 0 ; expected_data = 11'h103 ;   // header valid
    check_rx ;

    @(negedge clk) ;
    rx_link_in = 15'h0000 ;
    expected_valid = 1 ; expected_error = 0 ; expected_data = 11'h7EB ;   // payload valid, no false trigger
    check_rx ;

    repeat (2) @(negedge clk) ;
    expected_valid = 0 ; expected_error = 0 ; expected_data = 11'h7EB ;
    check_rx ;

    // ------------------------- summary -------------------------
    $display("====================================================");
    if (errors == 0)
        $display(" TEST PASSED : %0d / %0d checks OK", checks, checks);
    else
        $display(" TEST FAILED : %0d errors in %0d checks", errors, checks);
    $display("====================================================");
    $stop ;
end

endmodule
