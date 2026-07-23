module sync_ptr #(
    parameter int PTR_WIDTH = 5
)(
    input  logic                 clk,
    input  logic                 rst_n,

    input  logic [PTR_WIDTH-1:0] async_ptr,

    output logic [PTR_WIDTH-1:0] sync_ptr
);

    // First synchronization stage
    logic [PTR_WIDTH-1:0] sync_ff1;

    // Second synchronization stage
    logic [PTR_WIDTH-1:0] sync_ff2;

    always_ff @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin
            sync_ff1 <= '0;
            sync_ff2 <= '0;
        end
        else begin
            sync_ff1 <= async_ptr;
            sync_ff2 <= sync_ff1;
        end

    end

    assign sync_ptr = sync_ff2;

endmodule