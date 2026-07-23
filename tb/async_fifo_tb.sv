`timescale 1ns/1ps

module async_fifo_tb;

    //------------------------------------------------------------
    // Parameters
    //------------------------------------------------------------
    parameter DATA_WIDTH = 32;
    parameter ADDR_WIDTH = 4;

    //------------------------------------------------------------
    // Interface
    //------------------------------------------------------------
    fifo_if #(
        .DATA_WIDTH(DATA_WIDTH)
    ) fifo_vif();

    //------------------------------------------------------------
    // DUT
    //------------------------------------------------------------
    async_fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) dut (
        .wr_clk   (fifo_vif.wr_clk),
        .rd_clk   (fifo_vif.rd_clk),
        .wr_rst_n (fifo_vif.wr_rst_n),
        .rd_rst_n (fifo_vif.rd_rst_n),
        .wr_en    (fifo_vif.wr_en),
        .rd_en    (fifo_vif.rd_en),
        .din      (fifo_vif.din),
        .dout     (fifo_vif.dout),
        .full     (fifo_vif.full),
        .empty    (fifo_vif.empty)
    );

    //------------------------------------------------------------
    // Test
    //------------------------------------------------------------
    fifo_base_test #(DATA_WIDTH) test;

    //------------------------------------------------------------
    // Clock Generation
    //------------------------------------------------------------
    int wr_clk_period = 10;
    int rd_clk_period = 14;

    initial begin
        fifo_vif.wr_clk = 0;
        fifo_vif.rd_clk = 0;
    end

    always #(wr_clk_period/2.0)
        fifo_vif.wr_clk = ~fifo_vif.wr_clk;

    always #(rd_clk_period/2.0)
        fifo_vif.rd_clk = ~fifo_vif.rd_clk;

    //------------------------------------------------------------
    // Execute Test
    //------------------------------------------------------------
    initial begin

        test = new(fifo_vif);

        test.run();

    end

    //------------------------------------------------------------
    // Wave Dump
    //------------------------------------------------------------
    initial begin
        $dumpfile("async_fifo.vcd");
        $dumpvars(0, async_fifo_tb);
    end

    //------------------------------------------------------------
    // Timeout
    //------------------------------------------------------------
    initial begin

        #5000;

        $fatal(1,"Simulation Timed Out");

    end

endmodule