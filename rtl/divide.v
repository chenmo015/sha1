`timescale 1ns/100ps

//数据拆分模块，将sha1算好的160位数据拆分为5个32位数据
module divide(
    clk,
    rst_n,
    sha1_data_in,
    sha1_data_ready,
    data_out,
    data_ready
);
    input clk;
    input rst_n;
    input [159:0]sha1_data_in;      //160位数据输入
    input sha1_data_ready;          //使能端输入，接收到脉冲信号后开始进行数据拆分
    output reg [31:0]data_out;      //32位数据输出
    output reg data_ready;          //使能端输出，每拆好1个数据发送1个使能脉冲
    
    reg [2:0]cnt;               
    
    reg state_divide;               //状态信号，state_divide=1时，数据进行拆分
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            state_divide <= #1 0;
        else if(sha1_data_ready)
            state_divide <= #1 1;
        else if(cnt == 5)
            state_divide <= #1 0;
    end
    
    reg [159:0]sha1_data_in_copy;   //对160位输入数据采样，打1拍
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            sha1_data_in_copy <= #1 0;
        else if(sha1_data_ready)
            sha1_data_in_copy <= #1 sha1_data_in;
    end
    
    //cnt[2:0]计数器，拆好1个加1次数
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt <= #1 0;
        else if(state_divide)
            cnt <= #1 cnt + 1;
        else if(!state_divide)
            cnt <= #1 0;
    end
    
    //拆分数据
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            data_out <= #1 0;
        else if(state_divide)
            case(cnt)
                0:data_out <= #1 sha1_data_in_copy[159:159-31];
                1:data_out <= #1 sha1_data_in_copy[159-32:159-32-31];
                2:data_out <= #1 sha1_data_in_copy[159-32*2:159-32*2-31];
                3:data_out <= #1 sha1_data_in_copy[159-32*3:159-32*3-31];
                4:data_out <= #1 sha1_data_in_copy[159-32*4:159-32*4-31];
                default:data_out <= #1 data_out;
            endcase
    end
    
    //data_ready使能输出端，每拆出来1个数据发送1个脉冲
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            data_ready <= #1 0;
        else if(state_divide)
            case(cnt)
                0:data_ready <= #1 1;
                1:data_ready <= #1 1;
                2:data_ready <= #1 1;
                3:data_ready <= #1 1;
                4:data_ready <= #1 1;
                5:data_ready <= #1 0;
                default:data_ready <= #1 0;
            endcase
    end
    
endmodule