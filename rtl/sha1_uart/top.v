`timescale 1ns/100ps

module top(
    clk,
    rst_n,
    start_en,
    uart_tx,
    uart_state
);
    input clk;
    input rst_n;
    input start_en;
    output wire uart_tx;
    output wire uart_state;
    
    wire read_en_SRAM;                  //SM给SRAM的读使能信号，连接SM的read_en_SRAM和SRAM的SM_read_en
    wire [5:0]read_addr_SRAM;           //SM给SRAM的读地址信号，连接SM的read_addr_SRAM和SRAM的SM_read_addr
    wire read_ready_SM;                 //SRAM给SM的数据使能信号，连接SRAM的read_ready_SM和SM的SRAM_data_ready
    wire [31:0]read_data_SM;            //SRAM给SM的32位数据信号，连接SRAM的read_data_SM和SM的SRAM_data_in
    wire data_ready_sha1;               //SM给sha1的使能信号，连接SM的data_ready_sha1和sha1的SM_data_ready
    wire [511:0]data_out_sha1;          //SM给sha1的512位明文数据，连接SM的data_out_sha1和sha1的SM_data_in
    wire data_ready_SM;                 //sha1给SM的使能信号，连接sha1的data_ready_SM和SM的sha1_data_ready
    wire [159:0]data_out_SM;            //sha1给SM的160位数据，连接sha1的data_out_SM和SM的sha1_data_in
    wire data_ready_uart;               //SM给uart的使能信号，连接SM的data_ready_uart和uart的send_en
    wire [7:0]data_out_uart;            //SM给uart的1帧数据信号，连接SM的data_out_uart和uart的data_byte
    wire tx_done;                       //uart给SM的使能信号，连接uart的tx_done和SM的uart_ready
    
    SM SM_inst(
        .clk(clk),
        .rst_n(rst_n),
        .start_en(start_en),
        .read_en_SRAM(read_en_SRAM),
        .read_addr_SRAM(read_addr_SRAM),
        .SRAM_data_in(read_data_SM),
        .SRAM_data_ready(read_ready_SM),
        .data_out_sha1(data_out_sha1),
        .data_ready_sha1(data_ready_sha1),
        .sha1_data_ready(data_ready_SM),
        .sha1_data_in(data_out_SM),
        .uart_ready(tx_done),
        .data_out_uart(data_out_uart),
        .data_ready_uart(data_ready_uart)
    );
    
    SRAM SRAM_inst(
        .clk(clk),
        .rst_n(rst_n),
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
    
    uart_byte_tx uart_byte_tx_inst(
        .clk(clk),
        .reset_n(rst_n),
        .data_byte(data_out_uart),
        .send_en(data_ready_uart),
        .uart_tx(uart_tx),
        .tx_done(tx_done),
        .uart_state(uart_state)
    );

endmodule