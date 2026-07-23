module fifo_mem #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 4
)(
    input  logic                     wr_clk,
    input  logic                     rd_clk,

    input  logic                     wr_en,
    input  logic                     rd_en,

    input  logic                     full,
    input  logic                     empty,

    input  logic [ADDR_WIDTH-1:0]    waddr,
    input  logic [ADDR_WIDTH-1:0]    raddr,

    input  logic [DATA_WIDTH-1:0]    din,

    output logic [DATA_WIDTH-1:0]    dout
);

    localparam DEPTH = (1 << ADDR_WIDTH);

    logic [DATA_WIDTH-1:0] mem [0:DEPTH-1];
    logic wr_valid = wr_en && !full;
    logic rd_valid = rd_en && !empty;

    //--------------------------------------------------
    // Write Port
    //--------------------------------------------------

    always_ff @(posedge wr_clk)
    begin
        if(wr_en && !full)
            mem[waddr] <= din;
    end

    //--------------------------------------------------
    // Read Port
    //--------------------------------------------------

    always_ff @(posedge rd_clk)
    begin
        if(rd_en && !empty)
            dout <= mem[raddr];
    end

endmodule