`timescale 1ns/100ps

module spell(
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
    output reg [511:0]data_out;
    output reg data_ready;
    
    reg [3:0]cnt;            //计数器，0~15计数，用来记录接受了多少位32进制数据SRAM_data_ready
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt <= #1 0;
        else if(SRAM_data_ready)
            cnt <= #1 cnt + 1;
        else if(cnt == 4'd15)
            cnt <= #1 0;
    end
    
    wire [511:0]data_bit1;
    wire [511:0]data_bit2;
    
    assign data_bit1 = 511 - cnt*32;
    assign data_bit2 = 511 - (cnt+1)*32 + 1;
    
    //data_out数据拼接
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            data_out <= #1 0;
        else if(SRAM_data_ready) begin
            case(cnt)
                0:data_out[(511-32*0):(511-31)] <= #1 SRAM_data_in;
                1:data_out[(511-32*1):(511-32*1-31)] <= #1 SRAM_data_in;
                2:data_out[(511-32*2):(511-32*2-31)] <= #1 SRAM_data_in;
                3:data_out[(511-32*3):(511-32*3-31)] <= #1 SRAM_data_in;
                4:data_out[(511-32*4):(511-32*4-31)] <= #1 SRAM_data_in;
                5:data_out[(511-32*5):(511-32*5-31)] <= #1 SRAM_data_in;
                6:data_out[(511-32*6):(511-32*6-31)] <= #1 SRAM_data_in;
                7:data_out[(511-32*7):(511-32*7-31)] <= #1 SRAM_data_in;
                8:data_out[(511-32*8):(511-32*8-31)] <= #1 SRAM_data_in;
                9:data_out[(511-32*9):(511-32*9-31)] <= #1 SRAM_data_in;
                10:data_out[(511-32*10):(511-32*10-31)] <= #1 SRAM_data_in;
                11:data_out[(511-32*11):(511-32*11-31)] <= #1 SRAM_data_in;
                12:data_out[(511-32*12):(511-32*12-31)] <= #1 SRAM_data_in;
                13:data_out[(511-32*13):(511-32*13-31)] <= #1 SRAM_data_in;
                14:data_out[(511-32*14):(511-32*14-31)] <= #1 SRAM_data_in;
                15:data_out[(511-32*15):(511-32*15-31)] <= #1 SRAM_data_in;
            endcase
        end
//            data_out[data_bit1 : data_bit1-31] <= #1 SRAM_data_in;
    end
    
    //data_ready输出标志信号，数据拼接完成后产生1个脉冲
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            data_ready <= #1 0;
        else if(cnt == 15)
            data_ready <= #1 1;
        else 
            data_ready <= #1 0;
    end

endmodule 