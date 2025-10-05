`timescale 1ns/100ps

module top_2(
    clk,
    rst_n,
    start
);
    input clk;
    input rst_n;
    input start;
    
    wire read_en_SRAM;                  //SM给SRAM的读使能信号，连接SM的read_en_SRAM和SM的SM_read_en
    wire [5:0]read_addr_SRAM;           //SM给SRAM的读地址信号，连接SM的read_addr_SRAM和SM的SM_read_addr
    wire [31:0]read_data_SM;            //SRAM给SM的32位数据信号，连接SRAM的read_data_SM和SM的SRAM_data_in
    wire read_ready_SM;                 //SRAM给SM的数据使能信号，连接SRAM的read_ready_SM和SM的SRAM_data_ready
    wire [511:0]data_out_sha1;          //SM给sha1_top的512位明文数据，连接SM的data_out_sha1和sha1_top的SM_data_in
    wire data_ready_sha1;               //SM给sha1_top的数据使能信号，连接SM的data_ready_sha1和sha1_top的SM_data_ready
    wire [159:0]data_out_SM;            //sha1_top给SM的160位加密结果，连接sha1_top的data_out_SM和SM的sha1_data_in
    wire data_ready_SM;                 //sha1_top给SM的数据使能信号，连接sha1_top的data_ready_SM和SM的sha1_data_ready
    wire write_en_SRAM;                 //SM给SRAM的写入使能信号，连接SM的write_en_SRAM和SRAM的SM_write_en
    wire [5:0]write_addr_SRAM;          //SM给SRAM的写地址信号，连接SM的write_addr_SRAM和SRAM的SM_write_addr
    wire [31:0]write_data_SRAM;         //SM给SRAM的写入数据信号，连接SM的write_data_SRAM和SRAM的SM_write_data
    
    SM_2 SM_2_inst(
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .SRAM_data_in(read_data_SM),
        .SRAM_data_ready(read_ready_SM),
        .sha1_data_in(data_out_SM),
        .sha1_data_ready(data_ready_SM),
        .data_out_sha1(data_out_sha1),
        .data_ready_sha1(data_ready_sha1),
        .read_en_SRAM(read_en_SRAM),
        .read_addr_SRAM(read_addr_SRAM),
        .write_en_SRAM(write_en_SRAM),
        .write_addr_SRAM(write_addr_SRAM),
        .write_data_SRAM(write_data_SRAM)
    );
    
    SRAM SRAM_inst(
        .clk(clk),
        .rst_n(rst_n),
        .SM_write_en(write_en_SRAM),
        .SM_write_addr(write_addr_SRAM),
        .SM_write_data(write_data_SRAM),
        .SM_read_en(read_en_SRAM),
        .SM_read_addr(read_addr_SRAM),
        .read_data_SM(read_data_SM),
        .read_ready_SM(read_ready_SM)
    );
    
    sha1_top sha1_top_inst(
        .clk(clk),
        .rst_n(rst_n),
        .SM_data_in(data_out_sha1),
        .SM_data_ready(data_ready_sha1),
        .data_out_SM(data_out_SM),
        .data_ready_SM(data_ready_SM)
    );

endmodule