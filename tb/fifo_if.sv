interface fifo_if #(
    parameter DATA_WIDTH = 32
);

    //----------------------------------------------------
    // DUT Signals
    //----------------------------------------------------

    logic wr_clk;
    logic rd_clk;

    logic wr_rst_n;
    logic rd_rst_n;

    logic wr_en;
    logic rd_en;

    logic [DATA_WIDTH-1:0] din;
    logic [DATA_WIDTH-1:0] dout;

    logic full;
    logic empty;

    //----------------------------------------------------
    // Write Clocking Block
    //----------------------------------------------------

    clocking wr_cb @(posedge wr_clk);

        default input #1step output #1step;

        output wr_en;
        output din;

        input full;
        input  wr_rst_n;

    endclocking

    //----------------------------------------------------
    // Read Clocking Block
    //----------------------------------------------------

    clocking rd_cb @(posedge rd_clk);

        default input #1step output #1step;

        output rd_en;

        input dout;
        input empty;
        input rd_rst_n;

    endclocking

    //----------------------------------------------------
    // Driver
    //----------------------------------------------------

    modport DRIVER(

        clocking wr_cb,
        clocking rd_cb,

        output wr_rst_n,
        output rd_rst_n

    );

    //----------------------------------------------------
    // Monitor
    //----------------------------------------------------

    modport MONITOR(

        clocking wr_cb,
        clocking rd_cb,
        
        input wr_clk,
        input rd_clk,

        input wr_rst_n,
        input rd_rst_n,

        input wr_en,
        input rd_en,

        input din,
        input dout,

        input full,
        input empty

    );

    //----------------------------------------------------
    // DUT
    //----------------------------------------------------

    modport DUT(

        input wr_clk,
        input rd_clk,

        input wr_rst_n,
        input rd_rst_n,

        input wr_en,
        input rd_en,

        input din,

        output dout,

        output full,
        output empty

    );

endinterface