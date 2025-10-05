`timescale 1ns/100ps

//计算的顶层模块，调用spell、sha1_top、divide三个模块，输入16个32位，输出5个32位
module sha1(
    clk,
    rst_n,
    SRAM_data_in,
    SRAM_data_ready,
    data_out,
    data_ready
);
    input clk;
    input rst_n;
    input [31:0]SRAM_data_in;
    input SRAM_data_ready;
    output wire[31:0]data_out;
    output wire data_ready;
    
    wire [511:0]data_spell_sha1;
    wire data_ready_spell_sha1;
    
    wire [159:0]data_sha1_divide;
    wire data_ready_sha1_divide;
    
    spell spell_inst(
        .clk(clk),
        .rst_n(rst_n),
        .SRAM_data_in(SRAM_data_in),
        .SRAM_data_ready(SRAM_data_ready),
        .data_out(data_spell_sha1),
        .data_ready(data_ready_spell_sha1)
    );
    
    sha1_top sha1_top_inst(
        .clk(clk),
        .rst_n(rst_n),
        .spell_data_in(data_spell_sha1),
        .spell_data_ready(data_ready_spell_sha1),
        .data_out(data_sha1_divide),
        .data_ready(data_ready_sha1_divide)
    );
    
    divide divide_inst(
        .clk(clk),
        .rst_n(rst_n),
        .sha1_data_in(data_sha1_divide),
        .sha1_data_ready(data_ready_sha1_divide),
        .data_out(data_out),
        .data_ready(data_ready)
    );

endmodule