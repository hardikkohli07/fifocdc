module wptr_handler #(
    parameter ADDR_WIDTH = 4
)(
    input  logic                  wr_clk,
    input  logic                  wr_rst_n,
    input  logic                  wr_en,

    input  logic [ADDR_WIDTH:0]   rptr_gray_sync,

    output logic [ADDR_WIDTH-1:0] waddr,
    output logic [ADDR_WIDTH:0]   wptr_gray,
    output logic                  full
);

    logic [ADDR_WIDTH:0] wbin;
    logic [ADDR_WIDTH:0] wbin_next;

    logic [ADDR_WIDTH:0] wgray_next;

    logic write_allow;
    logic full_next;

    assign write_allow = wr_en && !full;

    assign wbin_next = wbin + write_allow;

    assign wgray_next = (wbin_next >> 1) ^ wbin_next;

    assign waddr = wbin[ADDR_WIDTH-1:0];

    assign full_next =
        (wgray_next ==
         {
            ~rptr_gray_sync[ADDR_WIDTH:ADDR_WIDTH-1],
             rptr_gray_sync[ADDR_WIDTH-2:0]
         });

    always_ff @(posedge wr_clk or negedge wr_rst_n)
    begin
        if(!wr_rst_n)
        begin
            wbin      <= '0;
            wptr_gray <= '0;
            full      <= 1'b0;
        end
        else
        begin
            wbin      <= wbin_next;
            wptr_gray <= wgray_next;
            full      <= full_next;
        end
    end

endmodule