`timescale 1ns/100ps

module top(
    clk,
    rst_n,
    start,
);
    input clk;
    input rst_n;
    input start;
    
    wire write_en;              //SRAM写使能，连接SM的write_en和SRAM的SM_write_en
    wire [31:0]write_data;      //写数据，连接SM的write_data和SRAM的SM_write_data
    wire [5:0]write_addr;       //写地址，连接SM的write_addr和SRAM的SM_write_addr
    wire [5:0]read_addr;        //读地址，连接SM的read_addr和SRAM的SM_read_addr
    wire read_en;               //读使能，连接SM的read_en和SRAM的SM_read_en
    
    wire [31:0]read_data;       //SRAM中读出的32位数据，连接SRAM的read_data和sha1的SRAM_data_in
    wire read_ready;            //SRAM的读出脉冲信号，连接SRAM的read_ready和sha1的SRAM_data_ready
    
    wire [31:0]data_out;        //sha1输出32位数据信号，连接sha1的data_out和SM的divide_data_in
    wire data_ready;            //sha1输出脉冲信号，连接sha1的data_ready和SM的divide_data_ready
    
    SM SM_inst(
        .start(start),
        .rst_n(rst_n),
        .clk(clk),
        .write_en(write_en),
        .write_data(write_data),
        .write_addr(write_addr),
        .read_addr(read_addr),
        .read_en(read_en),
        .divide_data_in(data_out),
        .divide_data_ready(data_ready)
    );
    
    SRAM SRAM_inst(
        .clk(clk),
        .rst_n(rst_n),
        .SM_write_en(write_en),
        .SM_write_data(write_data),
        .SM_write_addr(write_addr),
        .SM_read_addr(read_addr),
        .SM_read_en(read_en),
        .read_data(read_data),
        .read_ready(read_ready)
    );
    
    sha1 sha1_inst(
        .clk(clk),
        .rst_n(rst_n),
        .SRAM_data_in(read_data),
        .SRAM_data_ready(read_ready),
        .data_out(data_out),
        .data_ready(data_ready)
    );

endmodule