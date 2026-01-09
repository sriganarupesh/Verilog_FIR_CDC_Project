module tb_top;

    reg clk_adc = 0;
    reg clk_proc = 0;
    reg rst = 1;
    reg signed [15:0] adc_data;
    wire [31:0] final_out;

    top_module DUT (
        .clk_adc(clk_adc),
        .clk_proc(clk_proc),
        .rst(rst),
        .adc_data(adc_data),
        .final_out(final_out)
    );

    always #5 clk_adc = ~clk_adc;     // 100 MHz
    always #8 clk_proc = ~clk_proc;   // ~62.5 MHz

    initial begin
        adc_data = 0;
        #20 rst = 0;

        repeat (20) begin
            #10 adc_data = adc_data + 1;
        end

        #200 $finish;
    end

endmodule
