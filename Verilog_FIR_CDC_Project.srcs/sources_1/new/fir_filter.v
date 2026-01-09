module fir_filter (
    input clk,
    input rst,
    input signed [15:0] din,
    output reg signed [31:0] dout
);

    reg signed [15:0] x1, x2;
    wire signed [31:0] y;

    assign y = din + x1 + x2;

    always @(posedge clk) begin
        if (rst) begin
            x1 <= 0;
            x2 <= 0;
            dout <= 0;
        end else begin
            x2 <= x1;
            x1 <= din;
            dout <= y;
        end
    end
endmodule
