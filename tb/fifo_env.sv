class fifo_env #(parameter DATA_WIDTH = 32);

    virtual fifo_if vif;
    fifo_generator   #(DATA_WIDTH) generator;
    fifo_driver      #(DATA_WIDTH) driver;
    fifo_monitor     #(DATA_WIDTH) monitor;
    fifo_scoreboard  #(DATA_WIDTH) scoreboard;

    mailbox #(fifo_transaction #(DATA_WIDTH)) drv_mbx;

    //------------------------------------------------------------
    // Constructor
    //------------------------------------------------------------

    function new(
        virtual fifo_if vif
    );

        this.vif = vif;

    endfunction

    //------------------------------------------------------------
    // Build Phase
    //------------------------------------------------------------

    task build();

        drv_mbx = new();
        scoreboard = new();
        driver     = new(vif.DRIVER, drv_mbx);
        monitor    = new(vif.MONITOR, scoreboard);
        generator  = new(drv_mbx);

    endtask

    //------------------------------------------------------------
    // Run Phase
    //------------------------------------------------------------

    task run();

        fork
            driver.run();
            monitor.run();
        join_none

    endtask

    //------------------------------------------------------------
    // Reset
    //------------------------------------------------------------

    task reset();

        driver.reset();

    endtask

    //------------------------------------------------------------
    // Send Transaction
    //------------------------------------------------------------

    task send(
        fifo_transaction #(DATA_WIDTH) tr
    );

        drv_mbx.put(tr);

    endtask

    //------------------------------------------------------------
    // Report
    //------------------------------------------------------------

    task report();

        scoreboard.report();

    endtask

endclass