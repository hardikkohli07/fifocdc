class fifo_monitor #(parameter DATA_WIDTH = 32);

    //------------------------------------------------------------
    // Virtual Interface
    //------------------------------------------------------------

    virtual fifo_if.MONITOR vif;

    //------------------------------------------------------------
    // Scoreboard Handle
    //------------------------------------------------------------

    fifo_scoreboard #(DATA_WIDTH) sb;

    //------------------------------------------------------------
    // Constructor
    //------------------------------------------------------------

    function new(
        virtual fifo_if.MONITOR vif,
        fifo_scoreboard #(DATA_WIDTH) sb
    );

        this.vif = vif;
        this.sb  = sb;

    endfunction

    //------------------------------------------------------------
    // Write Monitor
    //------------------------------------------------------------

    task monitor_write();

        fifo_transaction #(DATA_WIDTH) tr;

        forever begin

            @(vif.wr_cb);

            if (vif.wr_cb.wr_en && !vif.wr_cb.full) begin

                tr = new();

                tr.type      = WRITE;
                tr.data      = vif.wr_cb.din;
                tr.timestamp = $time;

                sb.record_write(tr);

            end

        end

    endtask

    //------------------------------------------------------------
    // Read Monitor
    //------------------------------------------------------------

    task monitor_read();

        fifo_transaction #(DATA_WIDTH) tr;

        forever begin

            @(vif.rd_cb);

            if (vif.rd_cb.rd_en && !vif.rd_cb.empty) begin

                tr = new();

                tr.type      = READ;
                tr.data      = vif.rd_cb.dout;
                tr.timestamp = $time;

                sb.check_read(tr);

            end

        end

    endtask

    //------------------------------------------------------------
    // Reset Monitor
    //------------------------------------------------------------

    task monitor_reset();

        forever begin

            @(negedge vif.wr_rst_n or negedge vif.rd_rst_n);

            sb.reset();

        end

    endtask

    //------------------------------------------------------------
    // Run
    //------------------------------------------------------------

    task run();

        fork

            monitor_write();

            monitor_read();

            monitor_reset();

        join

    endtask

endclass