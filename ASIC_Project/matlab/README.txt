=====================================================================
 Part I - MATLAB golden model, Hamming(15,11) transceiver
=====================================================================

REQUIREMENT
  Communications Toolbox (for encode, gen2par, hammgen).
  Check in MATLAB with:   ver comm

HOW TO RUN
  1. Put all the .m files in one folder and make it MATLAB's current folder.
  2. Run  part1_main   -> results for the Part I report (Command Window + 1 figure)
  3. Run  gen_vectors  -> creates test_vectors.txt for the Verilog testbench (BONUS)

FILES
  ham_params.m      builds matrices G and H from the brief's 4 parity equations
  ham_encode.m      TX : data -> codeword        (built-in encode with our G)
  ham_check.m       RX : word -> syndrome S, word_err
  ham_encode_xor.m  TX written by hand with XOR, only to cross-check ham_encode
  packet_model.m    one packet: data + words received by RX -> expected results
  build_cases.m     the list of test packets (the required test cases)
  pick_data.m       fixed "random-looking" data values for the tests
  part1_main.m      RUN: Part I results
  gen_vectors.m     RUN: writes test_vectors.txt (BONUS)

---------------------------------------------------------------------
 WHAT part1_main SHOWS (check that you get these numbers)
---------------------------------------------------------------------
  1) Bit-ordering check : project codeword of 11'h123 = 0x1234
                          (MATLAB's default 'hamming' code gives 0x2123)
  2) Cross-check        : 2048 / 2048 match, 0 clean words flagged
  3) Test cases, examples:
        Case                    data TX sends | rx_hdr rx_pay | header    payload   rx_data
        Clean packet             123     1234 |   7EBE   1234 | rx_valid  rx_valid      123
        1-bit error in header    123     1234 |   7CBE   1234 | rx_error  (ignored)       -
        1-bit error in payload   123     1234 |   7EBE   1235 | rx_valid  rx_error      123
        2-bit error in header    123     1234 |   7EBD   1234 | rx_error  (ignored)       -
        2-bit error in payload   123     1234 |   7EBE   1035 | rx_valid  rx_error      103
        Payload = header (7EB)   7EB     7EBE |   7EBE   7EBE | rx_valid  rx_valid      7EB
     Full set:  header errors 0/15/0/105/0/0, payload errors 0/0/15/0/105/15
  4) Error statistics   : about 0% / 100% / 100% / 92% detected for 0/1/2/3 bit errors
  5) Syndrome table     : 15 different, non-zero syndromes

---------------------------------------------------------------------
 test_vectors.txt  -  FORMAT
---------------------------------------------------------------------
  One line per packet, 7 HEX fields separated by spaces, no header line:

     data  exp_codeword  rx_hdr  rx_pay  exp_hdr  exp_pay  exp_rx_data
     |---- TX test ---|  |------------- RX test ------------------|

  TX test (drive tx_data, check tx_link_out):
    data          11-bit payload to put on tx_data                    (3 hex)
    exp_codeword  payload word TX must put on tx_link_out             (4 hex)
                  (the header TX sends is always 7EBE)

  RX test (drive rx_link_in, check rx_valid / rx_error / rx_data):
    rx_hdr        header word to put on rx_link_in   (7EBE = no error) (4 hex)
    rx_pay        payload word to put on rx_link_in                   (4 hex)
    exp_hdr       0 = header OK  -> expect rx_valid
                  1 = header bad -> expect rx_error
    exp_pay       0 = payload OK  -> expect rx_valid
                  1 = payload bad -> expect rx_error
                  2 = do NOT check the payload (header was bad, RX ignores it)
    exp_rx_data   expected rx_data after the payload                  (3 hex)
                  (000 and not checked when exp_pay = 2)

  LINES (2308 in total)
     1    - 2048 : clean packets, every data value 000..7FF  -> tests TX for all data
     2049 - 2063 : 1-bit error in header  (each bit 0..14)
     2064 - 2078 : 1-bit error in payload (each bit 0..14)
     2079 - 2183 : 2-bit error in header  (all 105 bit pairs)
     2184 - 2288 : 2-bit error in payload (all 105 bit pairs)
     2289 - 2308 : payload = 7EB (5 clean + each 1-bit payload error)

  SAMPLE LINES (your file must contain exactly these)
     line    1 : 000 0000 7EBE 0000 0 0 000
     line  292 : 123 1234 7EBE 1234 0 0 123
     line 2049 : 080 080D 7EBF 080D 1 2 000
     line 2073 : 198 1987 7EBE 1B87 0 1 1B8
     line 2289 : 7EB 7EBE 7EBE 7EBE 0 0 7EB
     line 2308 : 7EB 7EBE 7EBE 3EBE 0 1 3EB

---------------------------------------------------------------------
 HOW THE TESTBENCH USES ONE LINE (idea only - you write the code)
---------------------------------------------------------------------
  TX : tx_data = data, pulse tx_start, check tx_link_out = 7EBE then exp_codeword
  RX : put rx_hdr on rx_link_in for one cycle, then rx_pay for one cycle;
       check rx_valid / rx_error against exp_hdr, then exp_pay
       (skip the payload check when exp_pay = 2), and rx_data = exp_rx_data
  Count pass/fail for every line and print the totals at the end.

---------------------------------------------------------------------
 RX RULES USED FOR THE EXPECTED VALUES
---------------------------------------------------------------------
  - Good header (exactly 7EBE)  -> rx_valid
  - Good payload                -> rx_valid again (brief, literally)
  - Bad header                  -> rx_error, RX ignores the payload and keeps
                                   searching for the next header
  - Bad payload                 -> rx_error, rx_data = data field as received
