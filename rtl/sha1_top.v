`timescale 1ns/100ps

//顶层模块，调用W_generate和update
module sha1_top(
    clk,
    rst_n,
    spell_data_in,
    spell_data_ready,
    data_out,
    data_ready
);
    input clk;
    input rst_n;
    input [511:0]spell_data_in;
    input spell_data_ready;
    output wire [159:0]data_out;
    output wire data_ready;
    
    wire [31:0]W;
    
    W_generate W_generate_inst(
        .clk(clk),
        .rst_n(rst_n),
        .data_in(spell_data_in),
        .key_en(spell_data_ready),
        .W_out(W)
    );
    
    update update_inst(
        .clk(clk),
        .rst_n(rst_n),
        .W_in(W),
        .key_en(spell_data_ready),
        .data_out(data_out),
        .data_ready(data_ready)
    );

endmodule