class fifo_generator #(parameter DATA_WIDTH = 32);

    //------------------------------------------------------------
    // Mailbox
    //------------------------------------------------------------

    mailbox #(fifo_transaction #(DATA_WIDTH)) drv_mbx;

    //------------------------------------------------------------
    // Constructor
    //------------------------------------------------------------

    function new(
        mailbox #(fifo_transaction #(DATA_WIDTH)) drv_mbx
    );

        this.drv_mbx = drv_mbx;

    endfunction

    //------------------------------------------------------------
    // Primitive Sender
    //------------------------------------------------------------

    task send(
        fifo_transaction #(DATA_WIDTH) tr
    );

        drv_mbx.put(tr);

    endtask

    //------------------------------------------------------------
    // Directed Write
    //------------------------------------------------------------

    task write(
        logic [DATA_WIDTH-1:0] data
    );

        fifo_transaction #(DATA_WIDTH) tr;

        tr = new();

        assert(tr.randomize() with {
            type == WRITE;
            data == local::data;
        });

        send(tr);

    endtask

    //------------------------------------------------------------
    // Directed Read
    //------------------------------------------------------------

    task read();

        fifo_transaction #(DATA_WIDTH) tr;

        tr = new();

        assert(tr.randomize() with {
            type == READ;
        });

        send(tr);

    endtask

    //------------------------------------------------------------
    // Random Write
    //------------------------------------------------------------

    task random_write();

        fifo_transaction #(DATA_WIDTH) tr;

        tr = new();

        assert(tr.randomize() with {
            type == WRITE;
        });

        send(tr);

    endtask

    //------------------------------------------------------------
    // Random Read
    //------------------------------------------------------------

    task random_read();

        fifo_transaction #(DATA_WIDTH) tr;

        tr = new();

        assert(tr.randomize() with {
            type == READ;
        });

        send(tr);

    endtask

    //------------------------------------------------------------
    // Mixed Random Traffic
    //------------------------------------------------------------

    task random_mixed(int count);

        fifo_transaction #(DATA_WIDTH) tr;

        repeat(count) begin

            tr = new();

            assert(tr.randomize());

            send(tr);

        end

    endtask

    //------------------------------------------------------------
    // Directed Burst Write
    //------------------------------------------------------------

    task burst_write(
        logic [DATA_WIDTH-1:0] data_q[$]
    );

        foreach(data_q[i])

            write(data_q[i]);

    endtask

    //------------------------------------------------------------
    // Directed Burst Read
    //------------------------------------------------------------

    task burst_read(
        int count
    );

        repeat(count)

            read();

    endtask

endclass