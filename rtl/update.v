`timescale 1ns/100ps

module update(
    clk,
    rst_n,
    W_in,
    key_en,
    data_out,
    data_ready
);
    input clk;              //时钟信号
    input rst_n;            //复位信号
    input [31:0]W_in;       //输入数据信号
    input key_en;           //输入使能信号，1个脉冲
    output wire [159:0]data_out;//输出数据信号
    output reg data_ready;
 
    reg flag_en;
//    reg data_ready;         //输出数据标志信号，对flag_en打1拍，1个脉冲
    reg [7:0]t;             //0~79计数，表示80轮计算
    reg flag;               //标志信号，空闲状态下为1，计算时为0
    reg [31:0]H0,H1,H2,H3,H4;
    
    parameter K1 = 32'h5a82_7999;
    parameter K2 = 32'h6ed9_eba1;
    parameter K3 = 32'h8f1b_bcdc;
    parameter K4 = 32'hca62_c1d6;
    reg [31:0]K;

    wire [31:0]f;
    assign f = ft(B,C,D,t);             //函数值
    
    //key_en_copy;对key_en采样，打1拍
    reg key_en_copy;                    
    always@(posedge clk or negedge rst_n) begin
      
        if(!rst_n)
      
            key_en_copy <= #1 0;
    
        else 
    
            key_en_copy <= #1 key_en;
    end
    
    //t80计数，从0计数到79后保持，key_en信号到来时变为0
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            t <= 0;
        else if(key_en_copy)
            t <= 0;
        else if(t == 79)
            t <= t;
        else
            t <= t + 1;
    end
    
    //flag标志信号赋值
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            flag = #1 0;
        else if(key_en_copy)
            flag = #1 0;
        else if(t == 79)
            flag = #1 1;
        else 
            flag = #1 0;
    end
    
    //flag_en
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
          flag_en = #1 0;
        else if(key_en_copy)
          flag_en = #1 0;
        else if(t == 79 && flag == 0)
          flag_en = #1 1;
        else
          flag_en = 0;
    end
    
    //data_ready赋值，data_ready=1表示信号计算完成，可以进行后续操作
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            data_ready <= 0;
        else 
            data_ready <= flag_en;
    end
    
    //K赋值
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            K <= K1;
       else if(key_en_copy)
            K <= K1;
        else if(t < 19)
            K <= K1;
        else if(t < 39)
            K <= K2;
        else if(t < 59)
            K <= K3;
        else if(t < 79)
            K <= K4;
        else if(t == 79)
            K <= K1;
    end
    
    
    //temp,A,B,C,D,E赋值
    reg [31:0]temp;
    reg [31:0]A;
    reg [31:0]B;
    reg [31:0]C;
    reg [31:0]D;
    reg [31:0]E;
    
    //temp,A,B,C,D,E
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            temp = 32'h0000_0000;
            A = H0;
            B = H1;
            C = H2;
            D = H3;
            E = H4;
        end
        else if(key_en_copy) begin
            temp = 32'h0000_0000;
            A = H0;
            B = H1;
            C = H2;
            D = H3;
            E = H4;
        end
        else if (!flag) begin
            temp = {A[26:0],A[31:27]} + ft(B,C,D,t) + E + W_in + K;
            E = D;
            D = C;
            C = E;
            C = {B[1:0],B[31:2]};
            B = A;
            A = temp;
        end

    end
    
    
    
    //函数ft，根据BCDt计算出ft的值
    function    [31:0]ft;
        input [31:0]B;
        input [31:0]C;
        input [31:0]D;
        input [7:0]t;
        
        begin
            if(t < 20)
                ft = (B & C) | ((~B) & D);
            else if(t < 40)
                ft = B ^ C ^ D;
            else if(t < 60)
                ft = (B & C) | (B & D) | (C & D);
            else 
                ft = B ^ C ^ D;
        end
    endfunction
    
    
    //H0,H1,H2,H3,H4更新
    
    
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            H0 = 32'h6745_2301;
            H1 = 32'hefcd_ab89;
            H2 = 32'h98ba_dcfe;
            H3 = 32'h1032_5476;
            H4 = 32'hc3d2_e1f0;
        end
        else if(key_en) begin
            H0 = 32'h6745_2301;
            H1 = 32'hefcd_ab89;
            H2 = 32'h98ba_dcfe;
            H3 = 32'h1032_5476;
            H4 = 32'hc3d2_e1f0;
        end
        else if(flag_en) begin
            H0 = H0 + A;
            H1 = H1 + B;
            H2 = H2 + C;
            H3 = H3 + D;
            H4 = H4 + E;
        end
    end
    
    //输出data_out
    assign data_out = {H0,H1,H2,H3,H4};

endmodule