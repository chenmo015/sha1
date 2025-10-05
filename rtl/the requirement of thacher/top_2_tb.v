`timescale 1ns/100ps

module top_2_tb();
    reg clk_tb;
    reg rst_n_tb;
    reg start_tb;
    
    top_2 top_2_inst(
        .clk(clk_tb),
        .rst_n(rst_n_tb),
        .start(start_tb)
    );
    
    initial begin
        clk_tb = 0;
        rst_n_tb = 0;
        #10 rst_n_tb = 1;
        #10 start_tb = 1;
        #10 start_tb = 0;
        #2500 start_tb = 1;
        #10 start_tb = 0;
        #2500 start_tb = 1;
        #10 start_tb = 0;
        #2500 $stop;
    end
    
    always#5 clk_tb = ~clk_tb;
    
endmodule