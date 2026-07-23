module async_fifo #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 4
)(
    input  logic wr_clk,
    input  logic rd_clk,
    input  logic wr_rst_n,
    input  logic rd_rst_n,
    input  logic wr_en,
    input  logic rd_en,
    input  logic [DATA_WIDTH-1:0] din,
    output logic [DATA_WIDTH-1:0] dout,
    output logic full,
    output logic empty
);

    logic [ADDR_WIDTH:0] wptr_gray, rptr_gray;
    logic [ADDR_WIDTH:0] wptr_gray_sync, rptr_gray_sync;
    logic [ADDR_WIDTH-1:0] waddr, raddr;

    logic wr_valid, rd_valid;

    assign wr_valid = wr_en && !full;
    assign rd_valid = rd_en && !empty;

    wptr_handler #(
        .ADDR_WIDTH(ADDR_WIDTH)
    ) u_wptr (
        .wr_clk(wr_clk),
        .wr_rst_n(wr_rst_n),
        .wr_en(wr_en),
        .rptr_gray_sync(rptr_gray_sync),
        .waddr(waddr),
        .wptr_gray(wptr_gray),
        .full(full)
    );

    rptr_handler #(
        .ADDR_WIDTH(ADDR_WIDTH)
    ) u_rptr (
        .rd_clk(rd_clk),
        .rd_rst_n(rd_rst_n),
        .rd_en(rd_en),
        .wptr_gray_sync(wptr_gray_sync),
        .raddr(raddr),
        .rptr_gray(rptr_gray),
        .empty(empty)
    );

    sync_ptr #(
        .PTR_WIDTH(ADDR_WIDTH+1)
    ) u_sync_w2r (
        .clk(rd_clk),
        .rst_n(rd_rst_n),
        .async_ptr(wptr_gray),
        .sync_ptr(wptr_gray_sync)
    );

    sync_ptr #(
        .PTR_WIDTH(ADDR_WIDTH+1)
    ) u_sync_r2w (
        .clk(wr_clk),
        .rst_n(wr_rst_n),
        .async_ptr(rptr_gray),
        .sync_ptr(rptr_gray_sync)
    );

    fifo_mem #(
        .DATA_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) u_mem (
        .wr_clk(wr_clk),
        .rd_clk(rd_clk),
        .wr_en(wr_valid),
        .rd_en(rd_valid),
        .waddr(waddr),
        .raddr(raddr),
        .din(din),
        .dout(dout)
    );

endmodule