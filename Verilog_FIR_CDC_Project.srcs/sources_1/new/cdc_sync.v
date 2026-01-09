module cdc_sync (
    input clk_dst,
    input rst,
    input [31:0] data_in,
    output reg [31:0] data_out
);

    reg [31:0] sync1, sync2;

    always @(posedge clk_dst) begin
        if (rst) begin
            sync1 <= 0;
            sync2 <= 0;
        end else begin
            sync1 <= data_in;
            sync2 <= sync1;
        end
    end

    always @(*) begin
        data_out = sync2;
    end
endmodule
