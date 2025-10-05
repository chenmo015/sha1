`timescale 1ns/100ps

module divide_tb();
    reg clk_tb;
    reg rst_n_tb;
    reg [159:0]sha1_data_in_tb;
    reg sha1_data_ready_tb;
    wire [31:0]data_out_tb;
    wire data_ready_tb;
    
    divide divide_inst(
        .clk(clk_tb),
        .rst_n(rst_n_tb),
        .sha1_data_in(sha1_data_in_tb),
        .sha1_data_ready(sha1_data_ready_tb),
        .data_out(data_out_tb),
        .data_ready(data_ready_tb)
    );
    
    initial begin
        clk_tb = 0;
        rst_n_tb = 0;
        #10 rst_n_tb = 1;
        #20 sha1_data_in_tb = 160'ha9993e364706816aba3e25717850c26c9cd0d89d;
            sha1_data_ready_tb = 1;
        #10 sha1_data_ready_tb = 0;
        #100 $stop;
    end
    
    always#5 clk_tb = ~clk_tb;
    
endmodule