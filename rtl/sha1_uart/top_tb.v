`timescale 1ns/100ps

module top_tb();
    reg clk_tb;
    reg rst_n_tb;
    reg start_en_tb;
    wire uart_tx_tb;
    wire uart_state_tb;
    
    top top_inst(
        .clk(clk_tb),
        .rst_n(rst_n_tb),
        .start_en(start_en_tb),
        .uart_tx(uart_tx_tb),
        .uart_state(uart_state_tb)
    );
    
    initial begin
        clk_tb = 0;
        rst_n_tb = 0;
        start_en_tb = 1;
        #10 rst_n_tb = 1;
        #10 start_en_tb = 0;
        #20 start_en_tb = 1;
        #100 start_en_tb = 0;
        #100 start_en_tb = 1;
        #50000 ;
        #100 $stop;
    end
    
    always#5 clk_tb = ~clk_tb;
    
endmodule