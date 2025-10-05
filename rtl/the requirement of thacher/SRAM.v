`timescale 1ns/100ps

module SRAM(
    clk,
    rst_n,
    SM_write_en,
    SM_write_data,
    SM_write_addr,
    SM_read_en,
    SM_read_addr,
    read_data_SM,
    read_ready_SM
);
    input clk;
    input rst_n;
    input SM_write_en;
    input [31:0]SM_write_data;
    input [5:0]SM_write_addr;
    input SM_read_en;
    input [5:0]SM_read_addr;
    output reg [31:0]read_data_SM;
    output reg read_ready_SM;
    
    reg [31:0]data[63:0];
    
    //复位状态下赋初值,写入信号有效时写入数据
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            {data[63],data[62],data[61],data[60],data[59],data[58],data[57],data[56],data[55],data[54],data[53],data[52],data[51],data[50],data[49],data[48]} <= 512'h61626380_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000018;
            {data[47],data[46],data[45],data[44],data[43],data[42],data[41],data[40],data[39],data[38],data[37],data[36],data[35],data[34],data[33],data[32]} <= 512'h64656680_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000018;
            {data[31],data[30],data[29],data[28],data[27],data[26],data[25],data[24],data[23],data[22],data[21],data[20],data[19],data[18],data[17],data[16]} <= 512'h67686980_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000_00000018;
            data[15] <= 32'h0000_0000;
            data[14] <= 32'h0000_0000;
            data[13] <= 32'h0000_0000;
            data[12] <= 32'h0000_0000;
            data[11] <= 32'h0000_0000;
            data[10] <= 32'h0000_0000;
            data[9] <= 32'h0000_0000;
            data[8] <= 32'h0000_0000;
            data[7] <= 32'h0000_0000;
            data[6] <= 32'h0000_0000;
            data[5] <= 32'h0000_0000;
            data[4] <= 32'h0000_0000;
            data[3] <= 32'h0000_0000;
            data[2] <= 32'h0000_0000;
            data[1] <= 32'h0000_0000;
            data[0] <= 32'h0000_0000;
        end
        else if(SM_write_en)
            data[SM_write_addr] <= SM_write_data;
    end
    
    //读出数据
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            read_data_SM <= #1 0;
            read_ready_SM <= #1 0;
        end
        else if(SM_read_en) begin
            read_data_SM <= #1 data[SM_read_addr];
            read_ready_SM <= #1 1;
        end
        else
            read_ready_SM <= #1 0;
    end
/*   
    //定义计数器cnt_SRAM，对输出的数据进行计数0~16，输出1个数据加1
    reg [4:0]cnt_SRAM;
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt_SRAM <= #1 0;
        else if(cnt_SRAM == 16)
            cnt_SRAM <= #1 0;
        else if(SM_read_en)
            cnt_SRAM <= cnt_SRAM + 1;
    end
    
    //定义1个变量flag，脉冲信号，给SM状态机，计数器cnt=14时，产生脉冲，SM检测到flag=1后便不再发送read_en
*/    

endmodule