module top_module (
    input clk_adc,
    input clk_proc,
    input rst,
    input signed [15:0] adc_data,
    output [31:0] final_out
);

    wire signed [31:0] fir_out;

    fir_filter u_fir (
        .clk(clk_adc),
        .rst(rst),
        .din(adc_data),
        .dout(fir_out)
    );

    cdc_sync u_cdc (
        .clk_dst(clk_proc),
        .rst(rst),
        .data_in(fir_out),
        .data_out(final_out)
    );
endmodule
