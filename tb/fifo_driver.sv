class fifo_driver #(parameter DATA_WIDTH = 32);

    //------------------------------------------------------------
    // Virtual Interface
    //------------------------------------------------------------
    virtual fifo_if.DRIVER vif;

    //------------------------------------------------------------
    // Mailbox
    //------------------------------------------------------------
    mailbox #(fifo_transaction #(DATA_WIDTH)) drv_mbx;

    //------------------------------------------------------------
    // Constructor
    //------------------------------------------------------------
    function new(
        virtual fifo_if.DRIVER vif,
        mailbox #(fifo_transaction #(DATA_WIDTH)) drv_mbx
    );

        this.vif     = vif;
        this.drv_mbx = drv_mbx;

    endfunction

    //------------------------------------------------------------
    // Reset DUT
    //------------------------------------------------------------
    task reset();

        vif.wr_rst_n <= 0;
        vif.rd_rst_n <= 0;

        vif.wr_cb.wr_en <= 0;
        vif.rd_cb.rd_en <= 0;

        vif.wr_cb.din   <= '0;

        repeat (5)
            @(vif.wr_cb);
            @(vif.rd_cb);

        vif.wr_rst_n <= 1;
        vif.rd_rst_n <= 1;

        $display("[%0t] DRIVER : Reset Complete", $time);

    endtask

    //------------------------------------------------------------
    // Idle
    //------------------------------------------------------------
    task idle(int cycles);

        repeat(cycles)
            @(vif.wr_cb);

    endtask

    //------------------------------------------------------------
    // Drive Write Transaction
    //------------------------------------------------------------
    task drive_write(
        fifo_transaction #(DATA_WIDTH) tr
    );

        while (vif.wr_cb.full)
            @(vif.wr_cb);

        vif.wr_cb.din   <= tr.data;
        vif.wr_cb.wr_en <= 1;

        @(vif.wr_cb);

        vif.wr_cb.wr_en <= 0;

        $display("[%0t] DRIVER : WRITE %h",
                  $time,
                  tr.data);

    endtask

    //------------------------------------------------------------
    // Drive Read Transaction
    //------------------------------------------------------------
    task drive_read();

        while (vif.rd_cb.empty)
            @(vif.rd_cb);

        vif.rd_cb.rd_en <= 1;

        @(vif.rd_cb);

        vif.rd_cb.rd_en <= 0;

        $display("[%0t] DRIVER : READ",
                 $time);

    endtask

    //------------------------------------------------------------
    // Execute Transaction
    //------------------------------------------------------------
    task execute(
        fifo_transaction #(DATA_WIDTH) tr
    );

        case (tr.type)

            WRITE:
                drive_write(tr);

            READ:
                drive_read();

            default:
                $error("[%0t] DRIVER : Unknown transaction type.",
                       $time);

        endcase

    endtask

    //------------------------------------------------------------
    // Main Driver Loop
    //------------------------------------------------------------
    task run();

        fifo_transaction #(DATA_WIDTH) tr;

        forever begin

            drv_mbx.get(tr);

            execute(tr);

        end

    endtask

endclass