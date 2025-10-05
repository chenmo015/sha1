`timescale 1ns/100ps

module sha1_top_tb();
    reg clk_tb;
    reg rst_n_tb;
    reg [511:0]spell_data_in_tb;
    reg spell_data_ready_tb;
    wire [159:0]data_out_tb;
    wire data_ready;
    
    initial begin
        clk_tb = 0;
        rst_n_tb = 0;
        spell_data_ready_tb = 0;
        spell_data_in_tb = 512'h61626380_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000018;
        #10 rst_n_tb = 1;
        #16 spell_data_ready_tb = 1;
        #10 spell_data_ready_tb = 0; 
        #1000 spell_data_ready_tb = 1;
        #10 spell_data_ready_tb = 0;
        #1000 $stop;
    end
    
    always#5 clk_tb = ~clk_tb;
    
    sha1_top sha1_top_inst(
        .clk(clk_tb),
        .rst_n(rst_n_tb),
        .spell_data_in(spell_data_in_tb),
        .spell_data_ready(spell_data_ready_tb),
        .data_out(data_out_tb),
        .data_ready(data_ready_tb)
    );

endmodule