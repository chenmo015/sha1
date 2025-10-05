`timescale 1ns/100ps

module spell_tb();
    reg clk_tb;
    reg rst_n_tb;
    reg [31:0]SRAM_data_in_tb;
    reg SRAM_data_ready_tb;
    wire [511:0]data_out_tb;
    wire data_ready_tb;
    
    spell spell_inst(
        .clk(clk_tb),
        .rst_n(rst_n_tb),
        .SRAM_data_in(SRAM_data_in_tb),
        .SRAM_data_ready(SRAM_data_ready_tb),
        .data_out(data_out_tb),
        .data_ready(data_ready_tb)
    );
    
    initial begin
        clk_tb = 0;
        rst_n_tb = 0;
        #10 rst_n_tb = 1;
        #30 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #10 SRAM_data_in_tb = 32'h61626380;
            SRAM_data_ready_tb = 1;
        #30 $stop;
    end
    
    always#5 clk_tb = ~clk_tb;
    
endmodule