`timescale 1ns/100ps

module W_generate_tb();
    
    reg clk_tb;
    reg rst_n_tb;
    reg [511:0]data_in_tb;
    wire [31:0]W_out_tb;
    
    initial begin
        clk_tb = 0;
        rst_n_tb = 0;
        data_in_tb = 512'h61626380_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000018;
        #10 rst_n_tb = 1;
        #1000 $stop;
    end
    
    W_generate W_generate_inst(
        .clk(clk_tb),
        .rst_n(rst_n_tb),
        .data_in(data_in_tb),
        .W_out(W_out_tb)
    );
    
    always#5 clk_tb = ~clk_tb;
    
endmodule