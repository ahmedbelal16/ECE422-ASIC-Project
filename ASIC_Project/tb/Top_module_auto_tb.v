`timescale 1ns/1ps

// Automated testbench (BONUS) : reads test_vectors.txt from MATLAB

module Top_module_auto_tb;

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

// one line of test_vectors.txt
reg [10:0] data ;
reg [14:0] exp_codeword ;
reg [14:0] rx_hdr ;
reg [14:0] rx_pay ;
reg [3:0]  exp_hdr ;
reg [3:0]  exp_pay ;
reg [10:0] exp_rx_data ;

reg [10:0] last_data ;          // rx_data must keep this value when the packet is ignored

integer file ;
integer r ;
integer line   = 0 ;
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
//            (prints only when there is an error)
// ---------------------------------------------------------------
task check_tx ;
    begin
        checks = checks + 1 ;
        if (tx_link_out !== expected_link || tx_busy !== expected_busy) begin
            errors = errors + 1 ;
            $display("Line %0d  TX ERROR : tx_link_out = %h (expected %h) , tx_busy = %b (expected %b)",
                    line , tx_link_out , expected_link , tx_busy , expected_busy);
        end
    end
endtask

// ---------------------------------------------------------------
// check_rx : compare RX outputs with the expected values
//            (prints only when there is an error)
// ---------------------------------------------------------------
task check_rx ;
    begin
        checks = checks + 1 ;
        if (rx_valid !== expected_valid || rx_error !== expected_error || rx_data !== expected_data) begin
            errors = errors + 1 ;
            $display("Line %0d  RX ERROR : rx_valid = %b (expected %b) , rx_error = %b (expected %b) , rx_data = %h (expected %h)",
                    line , rx_valid , expected_valid , rx_error , expected_error , rx_data , expected_data);
        end
    end
endtask

initial begin
    // ------------------------- reset -------------------------
    rst_n      = 0 ;
    tx_start   = 0 ;
    tx_data    = 0 ;
    rx_link_in = 0 ;
    last_data  = 0 ;
    repeat (2) @(negedge clk) ;
    rst_n = 1 ;

    // ------------------------- open the file -------------------------
    // change the path if your test_vectors.txt is somewhere else
    file = $fopen("E:/ASU_ENG/Semester_7/ASIC/Project/matlab/test_vectors.txt", "r") ;
    if (file == 0) begin
        $display("ERROR : cannot open test_vectors.txt , check the path");
        $stop ;
    end

    // ------------------------- one packet per line -------------------------
    while (!$feof(file)) begin
        r = $fscanf(file, "%h %h %h %h %h %h %h\n",
                    data , exp_codeword , rx_hdr , rx_pay , exp_hdr , exp_pay , exp_rx_data) ;

        if (r == 7) begin
            line = line + 1 ;

            // cycle 0 : start TX with the data of this line
            tx_data  = data ;
            tx_start = 1 ;

            // cycle 1 : TX sends the header , RX receives rx_hdr
            @(negedge clk) ;
            tx_start   = 0 ;
            rx_link_in = rx_hdr ;
            expected_link = 15'h7EBE ; expected_busy = 1 ;
            check_tx ;

            // cycle 2 : TX sends the payload , RX receives rx_pay , header result is ready
            @(negedge clk) ;
            rx_link_in = rx_pay ;
            expected_link = exp_codeword ; expected_busy = 1 ;
            check_tx ;

            if (exp_hdr == 0) begin             // good header
                expected_valid = 1 ; expected_error = 0 ;
            end
            else begin                          // bad header
                expected_valid = 0 ; expected_error = 1 ;
            end
            expected_data = last_data ;          // rx_data not changed yet
            check_rx ;

            // cycle 3 : TX back to idle , payload result is ready
            @(negedge clk) ;
            rx_link_in = 15'h0000 ;
            expected_link = 15'h0000 ; expected_busy = 0 ;
            check_tx ;

            if (exp_pay == 0) begin             // good payload
                expected_valid = 1 ; expected_error = 0 ; expected_data = exp_rx_data ;
                last_data = exp_rx_data ;
            end
            else if (exp_pay == 1) begin        // bad payload
                expected_valid = 0 ; expected_error = 1 ; expected_data = exp_rx_data ;
                last_data = exp_rx_data ;
            end
            else begin                          // payload ignored (header was bad)
                expected_valid = 0 ; expected_error = 0 ; expected_data = last_data ;
            end
            check_rx ;
        end
    end

    $fclose(file) ;

    // ------------------------- summary -------------------------
    $display("====================================================");
    $display(" Lines tested : %0d", line);
    $display(" Checks       : %0d", checks);
    if (errors == 0)
        $display(" TEST PASSED : %0d / %0d checks OK", checks, checks);
    else
        $display(" TEST FAILED : %0d errors in %0d checks", errors, checks);
    $display("====================================================");
    $stop ;
end

endmodule
