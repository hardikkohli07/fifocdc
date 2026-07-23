module rptr_handler #(
    parameter ADDR_WIDTH = 4
)(
    input  logic                  rd_clk,
    input  logic                  rd_rst_n,
    input  logic                  rd_en,

    input  logic [ADDR_WIDTH:0]   wptr_gray_sync,

    output logic [ADDR_WIDTH-1:0] raddr,
    output logic [ADDR_WIDTH:0]   rptr_gray,
    output logic                  empty
);

    logic [ADDR_WIDTH:0] rbin;
    logic [ADDR_WIDTH:0] rbin_next;

    logic [ADDR_WIDTH:0] rgray_next;

    logic read_allow;
    logic empty_next;

    assign read_allow = rd_en && !empty;

    assign rbin_next = rbin + read_allow;

    assign rgray_next = (rbin_next >> 1) ^ rbin_next;

    assign raddr = rbin[ADDR_WIDTH-1:0];

    assign empty_next =
        (rgray_next == wptr_gray_sync);

    always_ff @(posedge rd_clk or negedge rd_rst_n)
    begin
        if(!rd_rst_n)
        begin
            rbin      <= '0;
            rptr_gray <= '0;
            empty     <= 1'b1;
        end
        else
        begin
            rbin      <= rbin_next;
            rptr_gray <= rgray_next;
            empty     <= empty_next;
        end
    end

endmodule