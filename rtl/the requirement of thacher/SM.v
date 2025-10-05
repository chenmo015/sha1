`timescale 1ns/100ps

//状态机2.0版本
module SM(
    clk,
    rst_n,
    start,
    SRAM_data_in,
    SRAM_data_ready,
    sha1_data_in,
    sha1_data_ready,
    data_out_sha1,
    data_ready_sha1,
    write_data_SRAM,
    write_addr_SRAM,
    write_en_SRAM,
    read_en_SRAM,
    read_addr_SRAM
);

    input clk;
    input rst_n;
    input start;                        //起始信号
    input [31:0]SRAM_data_in;           //从SRAM中读出32位数据
    input SRAM_data_ready;              //SRAM中读出数据使能
    input [159:0]sha1_data_in;          //从sha1模块接收160位数据
    input sha1_data_ready;              //sha1输出使能信号
    output reg [511:0]data_out_sha1;    //传给sha1模块的512位明文数据
    output reg data_ready_sha1;         //使能信号，启动sha1计算模块
    output reg write_en_SRAM;           //写入SRAM使能信号
    output reg [5:0]write_addr_SRAM;    //写入SRAM地址信号
    output reg [31:0]write_data_SRAM;   //写入SRAM数据信号
    output reg read_en_SRAM;            //从SRAM中读出使能信号
    output reg [5:0]read_addr_SRAM;     //从SRAM中读出地址信号
    
    //定义4个状态：空闲状态IDLE、取数加拼接状态TAKE、计算状态SHA1、存入状态SAVE
    parameter IDLE = 2'b00;
    parameter TAKE = 2'b01;
    parameter SHA1 = 2'b10;
    parameter SAVE = 2'b11;
    
    reg [1:0]state;         //定义状态变量state
    
    reg [4:0]cnt_take;      //定义取数计数器cnt_take，每取出1个数据加1，0~16
    reg [4:0]cnt_spell;     //定义拼接计数器，每拼入1个数据加1，0~16
    reg [2:0]cnt_write;     //定义写入计数器，每写入1个数据加1，0~5
    reg [1:0]cnt;           //定义次数计数器cnt，每进行完1次操作加1，0~2
    
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            state <= IDLE;
            cnt_take <= 0;
            cnt_spell <= 0;
            cnt_write <= 0;
            cnt <= 0;
            read_en_SRAM <= 0;
            read_addr_SRAM <= 0;
            data_out_sha1 <= 0;
            data_ready_sha1 <= 0;
            write_en_SRAM <= 0;
            write_addr_SRAM <= 0;
            write_data_SRAM <= 0;
        end
        else begin
            case(state)
                IDLE:begin                      //IDLE状态下，start脉冲到来后，改变的是state、cnt_take、read_en_SRAM、read_addr_SRAM
                    if(start) begin
                        state <= #1 TAKE;
                        cnt_take <= #1 cnt + 1;
                        read_en_SRAM <= #1 1;
                        read_addr_SRAM <= #1 (63 - cnt_take - 32*cnt);
                    end
                TAKE:begin                      //TAKE状态下，可能发生改变的是read_addr_SRAM、read_en_SRAM、cnt_take、cnt_spell、data_out_sha1、data_ready_sha1
                    if(data_ready_sha1) begin
                        state <= #1 SHA1;
                    end
                    else if(cnt_take == 16)
                        cnt_take <= #1 0;
                    if(SRAM_data_ready) begin
                        cnt_spell <= #1 cnt_spell + 1;
                        case(cnt_spell)
                            0:data_out_sha1[511-32*0 : (511-32*0-31)] <= #1 SRAM_data_in;
                            1:data_out_sha1[511-32*1 : (511-32*1-31)] <= #1 SRAM_data_in;
                            2:data_out_sha1[511-32*2 : (511-32*2-31)] <= #1 SRAM_data_in;
                            3:data_out_sha1[511-32*3 : (511-32*3-31)] <= #1 SRAM_data_in;
                            4:data_out_sha1[511-32*4 : (511-32*4-31)] <= #1 SRAM_data_in;
                            5:data_out_sha1[511-32*5 : (511-32*5-31)] <= #1 SRAM_data_in;
                            6:data_out_sha1[511-32*6 : (511-32*6-31)] <= #1 SRAM_data_in;
                            7:data_out_sha1[511-32*7 : (511-32*7-31)] <= #1 SRAM_data_in;
                            8:data_out_sha1[511-32*8 : (511-32*8-31)] <= #1 SRAM_data_in;
                            9:data_out_sha1[511-32*9 : (511-32*9-31)] <= #1 SRAM_data_in;
                            10:data_out_sha1[511-32*10 : (511-32*10-31)] <= #1 SRAM_data_in;
                            11:data_out_sha1[511-32*11 : (511-32*11-31)] <= #1 SRAM_data_in;
                            12:data_out_sha1[511-32*12 : (511-32*12-31)] <= #1 SRAM_data_in;
                            13:data_out_sha1[511-32*13 : (511-32*13-31)] <= #1 SRAM_data_in;
                            14:data_out_sha1[511-32*14 : (511-32*14-31)] <= #1 SRAM_data_in;
                            15:data_out_sha1[511-32*15 : (511-32*15-31)] <= #1 SRAM_data_in; 
                        endcase
                    end
                end
                end
            endcase
        end
    end

endmodule