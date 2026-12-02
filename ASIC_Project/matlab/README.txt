=====================================================================
 Part I - MATLAB golden model, Hamming(15,11) transceiver
=====================================================================

REQUIREMENT
  Communications Toolbox (for encode, gen2par, hammgen).
  Check in MATLAB with:   ver comm

HOW TO RUN
  1. Put all the .m files in one folder and make it MATLAB's current folder.
  2. Run  part1_main   -> results for the Part I report (Command Window + 1 figure)
  3. Run  gen_vectors  -> creates test_vectors.txt for your Verilog testbench

FILES
  ham_params.m      builds matrices G and H from the brief's 4 parity equations
  ham_encode.m      TX : data -> codeword        (built-in encode with our G)
  ham_check.m       RX : word -> syndrome, word_err
  ham_encode_xor.m  TX written by hand with XOR, only to cross-check ham_encode
  packet_model.m    one packet: TX -> noisy link -> RX, gives the expected results
  build_cases.m     the list of test packets (the doctor's 5 cases)
  pick_data.m       fixed "random-looking" data values for the tests
  part1_main.m      RUN: Part I results
  gen_vectors.m     RUN: writes test_vectors.txt

---------------------------------------------------------------------
 WHAT part1_main SHOWS (check that you get these numbers)
---------------------------------------------------------------------
  1) Bit-ordering check : project codeword of 11'h123 = 0x1234
                          (MATLAB's default 'hamming' code gives a different word)
  2) Cross-check        : 2048 / 2048 match, 0 clean words flagged
  3) Test cases, examples:
        Clean packet          rx_hdr 7EBE  rx_pay 1234  -> rx_valid  rx_valid  123
        1-bit error header    rx_hdr 7CBE  rx_pay 1234  -> rx_error  (ignored)  -
        1-bit error payload   rx_hdr 7EBE  rx_pay 1235  -> rx_valid  rx_error  123
        2-bit error header    rx_hdr 7EBD  rx_pay 1234  -> rx_error  (ignored)  -
        2-bit error payload   rx_hdr 7EBE  rx_pay 1035  -> rx_valid  rx_error  103
        Payload = header      rx_hdr 7EBE  rx_pay 7EBE  -> rx_valid  rx_valid  7EB
     Full set:  header errors 0/15/0/105/0/0, payload errors 0/0/15/0/105/15
  4) Error statistics   : about 0% / 100% / 100% / 92% detected for 0/1/2/3 bit errors
                          (exact theory for 3 bits: 420 of 455 patterns = 92.3%)
  5) Syndrome table     : 15 different, non-zero syndromes

---------------------------------------------------------------------
 test_vectors.txt  -  FORMAT
---------------------------------------------------------------------
  One line per packet, 7 HEX fields separated by spaces, no header line:

     data hdr_flip pay_flip exp_codeword exp_hdr exp_pay exp_rx_data
     |------ inputs -----| |------------ expected outputs ----------|

  data          11-bit payload to send on tx_data                     (3 hex)
  hdr_flip      bits to flip in the HEADER word on the link           (4 hex)
                (XOR mask, 0000 = no error)
  pay_flip      bits to flip in the PAYLOAD word on the link          (4 hex)
  exp_codeword  payload word TX must put on tx_link_out (before flip) (4 hex)
  exp_hdr       0 = header OK  -> expect rx_valid
                1 = header bad -> expect rx_error
  exp_pay       0 = payload OK  -> expect rx_valid
                1 = payload bad -> expect rx_error
                2 = do NOT check the payload (header was bad, RX ignores it)
  exp_rx_data   expected rx_data after the payload                    (3 hex)
                (000 and not checked when exp_pay = 2)

  The header word TX sends is always 15'h7EBE (7EB + its parity).

  LINES (2308 in total)
     1    - 2048 : clean packets, every data value 000..7FF  -> tests TX for all data
     2049 - 2063 : 1-bit error in header  (every bit 0..14)
     2064 - 2078 : 1-bit error in payload (every bit 0..14)
     2079 - 2183 : 2-bit error in header  (all 105 bit pairs)
     2184 - 2288 : 2-bit error in payload (all 105 bit pairs)
     2289 - 2308 : payload = 7EB (5 clean + every 1-bit payload error)

  SAMPLE LINES (your file must contain exactly these)
     line    1 : 000 0000 0000 0000 0 0 000
     line    2 : 001 0000 0000 0019 0 0 001
     line  292 : 123 0000 0000 1234 0 0 123
     line 2049 : 080 0001 0000 080D 1 2 000
     line 2064 : 62F 0000 0001 62F5 0 1 62F
     line 2184 : 3A7 0000 0003 3A70 0 1 3A7
     line 2289 : 7EB 0000 0000 7EBE 0 0 7EB
     line 2308 : 7EB 0000 4000 7EBE 0 1 3EB

---------------------------------------------------------------------
 HOW THE TESTBENCH USES ONE LINE (idea only - you write the code)
---------------------------------------------------------------------
  wire: rx_link_in = tx_link_out XOR flip
  1. read the 7 fields
  2. tx_data = data, pulse tx_start
  3. while the HEADER is on the link : flip = hdr_flip, then check RX vs exp_hdr
  4. while the PAYLOAD is on the link: check tx_link_out == exp_codeword,
     flip = pay_flip, then (only if exp_pay != 2) check RX vs exp_pay and
     rx_data vs exp_rx_data
  5. flip = 0, count pass/fail, next line; print PASS/FAIL totals at the end

---------------------------------------------------------------------
 RX RULES USED FOR THE EXPECTED VALUES (as agreed)
---------------------------------------------------------------------
  - Good header (exactly 7EBE)        -> rx_valid
  - Good payload                      -> rx_valid again (brief, literally)
  - Bad header                        -> rx_error, RX ignores the payload and
                                         keeps searching for the next header
  - Bad payload                       -> rx_error
  - exp_rx_data on a bad payload = the data field as received. If your RX
    does not update rx_data on a payload error, skip the rx_data check when
    exp_pay = 1.
  If your TA decides differently, change packet_model.m and run gen_vectors again.
