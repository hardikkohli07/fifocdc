class fifo_base_test #(parameter DATA_WIDTH = 32);

    //------------------------------------------------------------
    // Environment
    //------------------------------------------------------------

    fifo_env #(DATA_WIDTH) env;

    //------------------------------------------------------------
    // Virtual Interface
    //------------------------------------------------------------

    virtual fifo_if vif;

    //------------------------------------------------------------
    // Constructor
    //------------------------------------------------------------

    function new(

        virtual fifo_if vif

    );

        this.vif = vif;

        env = new(vif);

    endfunction

    //------------------------------------------------------------
    // Build
    //------------------------------------------------------------

    task build();

        env.build();

    endtask

    //------------------------------------------------------------
    // Run
    //------------------------------------------------------------

    task run();

        build();

        env.run();

        env.reset();

        run_test();

        #100;

        env.report();

        $finish;

    endtask

    //------------------------------------------------------------
    // Actual Test
    //------------------------------------------------------------

    virtual task run_test();

        $display("Running Base Test");

        env.generator.write(32'h11111111);

        env.generator.write(32'h22222222);

        env.generator.write(32'h33333333);

        env.generator.read();

        env.generator.read();

        env.generator.read();

    endtask

endclass