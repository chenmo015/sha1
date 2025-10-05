`timescale 1ns/100ps

//状态机
module SM(
    clk,
    rst_n,
    start,
    divide_data_ready,
    divide_data_in,
    write_en,
    write_data,
    write_addr,
    read_addr,
    read_en
);
    input clk;
    input rst_n;
    input start;
    input divide_data_ready;
    input [31:0]divide_data_in;
    output reg write_en;
    output reg [31:0]write_data;
    output reg [5:0]write_addr;
    output reg [5:0]read_addr;
    output reg read_en;
    
    reg [4:0]cnt_read;          //读地址计数0~16，记录给出了多少个32位数据
    reg [2:0]cnt_write;          //写地址计数0~5，记录写入了多少个32位数据
//    reg read_en;                //读使能信号，传给SRAM
    
    //定义状态IDLE和FETCH
    parameter IDLE = 1'b0;          //IDLE空闲状态，此状态下接收start信号，进入FETCH状态        
    parameter FETCH = 1'b1;         //FETCH工作状态，取数、拼接、运算、拆分都在此状态下进行
    
    //定义状态变量state
    reg state;
    
    //divide_data_ready_en检测divide_data_ready的下降沿，脉冲信号
    reg divide_data_ready_copy;
    wire divide_data_ready_en;
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            divide_data_ready_copy <= 0;
        else 
            divide_data_ready_copy <= divide_data_ready;
    end
    assign divide_data_ready_en = (~divide_data_ready) && divide_data_ready_copy;
    
    
    reg [1:0]cnt;               //计数器，记录进行了多少次操作，从而确定目前应该取出哪个数据和写入到哪，记录divide_data_ready的下降沿
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt <= #1 0;
        else if(divide_data_ready_en) begin
            if(cnt == 2)
                cnt <= #1 0;
            else 
                cnt <= cnt + 1;             //开始时为0，等1次操作全部完成后，检测到divide_data_ready下降沿，cnt加1，0~2计数
        end
    end
    
    
    
    //状态转移
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            state = IDLE;
        else
            case(state)
                IDLE:begin
                        if(start)
                            state = #1 FETCH;           //检测到start脉冲信号后，进入FETCH状态
                    end
                FETCH:begin
                        if(divide_data_ready_en)        //检测到divide_data_ready的下降沿后，进入IDLE状态
                            state = #1 IDLE;
                    end
            endcase
    end
    
    //读状态信号read_state，read_state=1时，才会进行读，cnt_read加1,read_en=1，
    reg read_state;
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            read_state <= #1 0;
        else if(start)
            read_state <= #1 1;
        else if(cnt_read == 15)
            read_state <= #1 0;
    end
    
    //读地址计数cnt_read[4:0]
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt_read <= #1 0;
        else if(cnt_read == 16)
            cnt_read <= #1 0;
        else if(read_state)
            cnt_read <= cnt_read + 1;
    end
    
    //输出赋值
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            read_en <= #1 0;
            read_addr <= #1 0;
        end
        else if(state == IDLE) begin
            read_en <= #1 0;
            read_addr <= #1 0;
        end
        else if(state == FETCH) begin
            if(read_state) begin
                read_en <= #1 1;
                read_addr <= #1 (63 - cnt_read - 16*cnt); 
            end
            else if(!read_state) begin
                read_en <= #1 0;
                read_addr <= #1 0;
            end
        end
    end
    
/*   
    //读使能信号read_en输出赋值
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            read_en <= #1 0;
        else if(state == IDLE)
            read_en <= #1 0;
        else if(state == FETCH) begin
            if(read_state)
                read_en <= #1 1;
            else if(!read_state)
                read_en <= #1 0;
        end
    end
    
    //读地址信号read_addr输出赋值
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            read_addr <= #1 0;
        else if(state == IDLE)
            read_addr <= #1 0;
        else if(state == FETCH)
            if(read_state)
                read_addr <= #1 (63 - cnt_read - 16*cnt);
    end
*/
//以上读信号read_addr和read_en赋值完成
    
    
    //写入数据计数器cnt_write，0~5，每写入1个32位数据，cnt_write加1
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt_write <= #1 0;
        else if(divide_data_ready)
            cnt_write <= #1 cnt_write + 1;
        else if(!divide_data_ready)
            cnt_write <= #1 0;
    end
    
    //写信号输出赋值
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            write_en <= #1 0;                       //复位和IDLE状态下，输出都为0，无影响
            write_data <= #1 0;
            write_addr <= #1 0;
        end
        else if(state == IDLE) begin
            write_en <= #1 0;
            write_data <= #1 0;
            write_addr <= #1 0;
        end
        else if(state == FETCH) begin
            write_en <= #1 divide_data_ready;           //写使能，对divide_data_ready打1拍
            write_data <= #1 divide_data_in;            //写入数据
            write_addr <= #1 (14 - cnt_write - 5*cnt);  //写地址
        end
    end
    

endmodule