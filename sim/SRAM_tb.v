`timescale 1ns/100ps

module SRAM_tb();
    reg clk_tb;
    reg rst_n_tb;
    reg SM_write_en_tb;
    reg [31:0]SM_write_data_tb;
    reg [5:0]SM_write_addr_tb;
    reg SM_read_en_tb;
    reg [5:0]SM_read_addr_tb;
    wire [31:0]read_data_tb;
    wire read_ready_tb;
    
    initial begin
        clk_tb = 0;
        rst_n_tb = 0;
        #10 rst_n_tb = 1;
        #10 SM_read_en_tb = 1;
        SM_write_en_tb = 1;
        SM_write_addr_tb = 0;
        SM_write_data_tb = 32'h12345678;
        SM_read_addr_tb = 6'd63;
        #10 SM_read_en_tb = 0;
        SM_read_addr_tb = 0;
        #10 SM_read_en_tb = 1;
        SM_read_addr_tb = 6'd62;
        #10 SM_read_en_tb = 0; 
        #10 SM_read_en_tb = 1;
        SM_read_addr_tb = 0;
        #10 SM_read_addr_tb = 31;
        #10 SM_read_addr_tb = 16;
        #10 SM_read_addr_tb = 32;
        #20 $stop;
    end
    
    always#5 clk_tb = ~clk_tb;
    
    SRAM SRAM_inst(
        .clk(clk_tb),
        .rst_n(rst_n_tb),
        .SM_write_en(SM_read_en_tb),
        .SM_write_data(SM_write_data_tb),
        .SM_write_addr(SM_write_addr_tb),
        .SM_read_en(SM_read_en_tb),
        .SM_read_addr(SM_read_addr_tb),
        .read_data(read_data_tb),
        .read_ready(read_ready_tb)
    );
    
endmodule