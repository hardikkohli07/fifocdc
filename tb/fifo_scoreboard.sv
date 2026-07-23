class fifo_scoreboard #(parameter DATA_WIDTH = 32);

    //------------------------------------------------------------
    // Golden Reference FIFO
    //------------------------------------------------------------

    fifo_transaction #(DATA_WIDTH) expected_q[$];

    int unsigned total_writes;
    int unsigned total_reads;
    int unsigned total_matches;
    int unsigned total_errors;

    //------------------------------------------------------------
    // Constructor
    //------------------------------------------------------------

    function new();

        total_writes  = 0;
        total_reads   = 0;
        total_matches = 0;
        total_errors  = 0;

    endfunction

    //------------------------------------------------------------
    // Reset Scoreboard
    //------------------------------------------------------------

    task reset();

        expected_q.delete();

        $display("[%0t] SCOREBOARD RESET", $time);

    endtask

    //------------------------------------------------------------
    // Record Successful Write Transaction
    //------------------------------------------------------------

    task record_write(
        fifo_transaction #(DATA_WIDTH) tr
    );

        fifo_transaction #(DATA_WIDTH) tr_copy;

        tr_copy = tr.copy();

        expected_q.push_back(tr_copy);

        total_writes++;

        $display("[%0t] SB WRITE : Data = %h | Queue Depth = %0d",
                 $time,
                 tr_copy.data,
                 expected_q.size());

    endtask

    //------------------------------------------------------------
    // Check Successful Read Transaction
    //------------------------------------------------------------

    task check_read(
        fifo_transaction #(DATA_WIDTH) tr
    );

        fifo_transaction #(DATA_WIDTH) expected;

        total_reads++;

        //--------------------------------------------------------
        // Underflow inside reference model
        //--------------------------------------------------------

        if (expected_q.size() == 0) begin

            $error("[%0t] SCOREBOARD UNDERFLOW", $time);

            total_errors++;

            return;

        end

        //--------------------------------------------------------
        // Compare
        //--------------------------------------------------------

        expected = expected_q.pop_front();

        if (tr.data !== expected.data) begin

            $error("[%0t] DATA MISMATCH  Expected=%h  Actual=%h",
                    $time,
                    expected.data,
                    tr.data);

            total_errors++;

        end
        else begin

            total_matches++;

            $display("[%0t] SB MATCH : Data = %h | Queue Depth = %0d",
                     $time,
                     tr.data,
                     expected_q.size());

        end

    endtask

    //------------------------------------------------------------
    // End-of-Test Report
    //------------------------------------------------------------

    task report();

        $display("");
        $display("==========================================");
        $display("        FIFO SCOREBOARD REPORT");
        $display("==========================================");
        $display("Successful Writes : %0d", total_writes);
        $display("Successful Reads  : %0d", total_reads);
        $display("Matches           : %0d", total_matches);
        $display("Errors            : %0d", total_errors);
        $display("Remaining Entries : %0d", expected_q.size());
        $display("==========================================");

        if (total_errors == 0)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

    endtask

endclass