`timescale 1ns/100ps

//状态机，把各个变量的变化分到不同的always块里
module SM_2(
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
    
    //状态转移
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            state <= #1 IDLE;
        else begin
            case(state)
                IDLE:if(start)
                    state <= #1 TAKE;
                TAKE:if(data_ready_sha1)
                    state <= #1 SHA1;
                SHA1:if(sha1_data_ready)
                    state <= #1 SAVE;
                SAVE:if(cnt_write == 5) 
                    state <= #1 IDLE;
            endcase
        end
    end
    
    //操作次数计数器，每进行1次操作，cnt加1
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt <= #1 0;
        else if(cnt_write == 5) begin
            if(cnt == 2)
                cnt <= #1 0;
            else
                cnt <= #1 cnt + 1;
        end
    end
    
    //取数据计数器cnt_take
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt_take <= #1 0;
        else begin
            case(state)
                IDLE:if(start)  cnt_take <= #1 1;
                TAKE:begin
                    if(cnt_take == 16)
                        cnt_take <= #1 0;
                    else if(!cnt_take)
                        cnt_take <= #1 0;
                    else 
                        cnt_take <= #1 cnt_take + 1;
                end
                SHA1:cnt_take <= #1 0;
                SAVE:cnt_take <= #1 0;
            endcase
        end
    end
    
    //拼接计数器cnt_spell
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt_spell <= #1 0;
        else begin
             case(state)
                IDLE:cnt_spell <= #1 0;
                TAKE:begin
                    if(cnt_spell == 16)
                        cnt_spell <= #1 0;
                    else if(SRAM_data_ready)
                        cnt_spell <= #1 cnt_spell + 1;
                end
                SHA1:cnt_spell <= #1 0;
                SAVE:cnt_spell <= #1 0;
             endcase
        end
    end
    
    //向SRAM发送读使能信号read_en_SRAM
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            read_en_SRAM <= #1 0;
        else begin
            case(state)
                IDLE:if(start)
                        read_en_SRAM <= #1 1;
                TAKE:if(cnt_take == 16)
                        read_en_SRAM <= #1 0;
                SHA1:   read_en_SRAM <= #1 0;
                SAVE:   read_en_SRAM <= #1 0;
            endcase
        end
    end
    
    //向SRAM发送读地址信号read_addr_SRAM
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            read_addr_SRAM <= #1 0;
        else begin
            case(state)
                IDLE:if(start)
                        read_addr_SRAM <= #1 (63-cnt_take-16*cnt);
                TAKE:   read_addr_SRAM <= #1 (63-cnt_take-16*cnt);
                SHA1:   read_addr_SRAM <= #1 0;
                SAVE:   read_addr_SRAM <= #1 0;
            endcase
        end
    end
    
    //向sha1发送使能脉冲信号data_ready_sha1
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            data_ready_sha1 <= #1 0;
        else begin
            case(state)
                IDLE:   data_ready_sha1 <= #1 0;
                TAKE:begin
                    if(cnt_spell == 16)
                        data_ready_sha1 <= #1 1;
                    else 
                        data_ready_sha1 <= #1 0;
                end
                SHA1:   data_ready_sha1 <= #1 0;
                SAVE:   data_ready_sha1 <= #1 0;
            endcase
        end
    end
    
    //向sha1发送512位数据信号data_out_sha1
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            data_out_sha1 <= #1 0;
        else begin
            case(state)
                IDLE:   data_out_sha1 <= #1 0;
                TAKE:begin
                    if(SRAM_data_ready) begin
                        case(cnt_spell)
                            0:data_out_sha1[(511-32*0) : (511-32*0-31)] <= #1 SRAM_data_in;
                            1:data_out_sha1[(511-32*1) : (511-32*1-31)] <= #1 SRAM_data_in;
                            2:data_out_sha1[(511-32*2) : (511-32*2-31)] <= #1 SRAM_data_in;
                            3:data_out_sha1[(511-32*3) : (511-32*3-31)] <= #1 SRAM_data_in;
                            4:data_out_sha1[(511-32*4) : (511-32*4-31)] <= #1 SRAM_data_in;
                            5:data_out_sha1[(511-32*5) : (511-32*5-31)] <= #1 SRAM_data_in;
                            6:data_out_sha1[(511-32*6) : (511-32*6-31)] <= #1 SRAM_data_in;
                            7:data_out_sha1[(511-32*7) : (511-32*7-31)] <= #1 SRAM_data_in;
                            8:data_out_sha1[(511-32*8) : (511-32*8-31)] <= #1 SRAM_data_in;
                            9:data_out_sha1[(511-32*9) : (511-32*9-31)] <= #1 SRAM_data_in;
                            10:data_out_sha1[(511-32*10) : (511-32*10-31)] <= #1 SRAM_data_in;
                            11:data_out_sha1[(511-32*11) : (511-32*11-31)] <= #1 SRAM_data_in;
                            12:data_out_sha1[(511-32*12) : (511-32*12-31)] <= #1 SRAM_data_in;
                            13:data_out_sha1[(511-32*13) : (511-32*13-31)] <= #1 SRAM_data_in;
                            14:data_out_sha1[(511-32*14) : (511-32*14-31)] <= #1 SRAM_data_in;
                            15:data_out_sha1[(511-32*15) : (511-32*15-31)] <= #1 SRAM_data_in;
                            default:data_out_sha1 <= #1 data_out_sha1;
                        endcase
                    end
                end
                SHA1:   data_out_sha1 <= #1 0;
                SAVE:   data_out_sha1 <= #1 0;
            endcase
        end
    end
//以上步骤把数据取出再拼接完成，就可以交给sha1计算，接下来接收sha1输出的160位数据将其拆分发送给SRAM即可
    
    //写入数据计数器cnt_write，每写入1个数据加1，0~5
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt_write <= #1 0;
        else begin
            case(state)
                IDLE:   cnt_write <= #1 0;
                TAKE:   cnt_write <= #1 0;
                SHA1:if(sha1_data_ready)
                        cnt_write <= #1 cnt_write + 1;
                SAVE:begin
                    if(cnt_write == 5)
                        cnt_write <= #1 0;
                    else 
                        cnt_write <= #1 cnt_write + 1;
                end
            endcase
        end
    end
    
    //给SRAM的写使能信号write_en_SRAM
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            write_en_SRAM <= #1 0;
        else begin
            case(state)
                IDLE:write_en_SRAM <= #1 0;
                TAKE:write_en_SRAM <= #1 0;
                SHA1:if(sha1_data_ready)
                        write_en_SRAM <= #1 1;
                SAVE:if(cnt_write == 5)
                        write_en_SRAM <= #1 0;
            endcase
        end
    end
    
    //给SRAM的写地址信号write_addr_SRAM
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            write_addr_SRAM <= #1 0;
        else begin
            case(state)
                IDLE:   write_addr_SRAM <= #1 0;
                TAKE:   write_addr_SRAM <= #1 0;
                SHA1:if(sha1_data_ready)
                        write_addr_SRAM <= #1 (14-cnt_write-5*cnt);
                SAVE:   write_addr_SRAM <= #1 (14-cnt_write-5*cnt);
            endcase
        end
    end
    
    //给SRAM的32位写入数据信号write_data_SRAM
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            write_data_SRAM <= #1 0;
        else begin
            case(state)
                IDLE:   write_data_SRAM <= #1 0;
                TAKE:   write_data_SRAM <= #1 0;
                SHA1:if(sha1_data_ready)
                        case(cnt_write)
                            0:write_data_SRAM <= #1 sha1_data_in[(159-32*0) : (159-32*0-31)];
                            1:write_data_SRAM <= #1 sha1_data_in[(159-32*1) : (159-32*1-31)];
                            2:write_data_SRAM <= #1 sha1_data_in[(159-32*2) : (159-32*2-31)];
                            3:write_data_SRAM <= #1 sha1_data_in[(159-32*3) : (159-32*3-31)];
                            4:write_data_SRAM <= #1 sha1_data_in[(159-32*4) : (159-32*4-31)];
                            default:write_data_SRAM <= #1 0;
                        endcase
                SAVE:begin
                        case(cnt_write)
                            0:write_data_SRAM <= #1 sha1_data_in[(159-32*0) : (159-32*0-31)];
                            1:write_data_SRAM <= #1 sha1_data_in[(159-32*1) : (159-32*1-31)];
                            2:write_data_SRAM <= #1 sha1_data_in[(159-32*2) : (159-32*2-31)];
                            3:write_data_SRAM <= #1 sha1_data_in[(159-32*3) : (159-32*3-31)];
                            4:write_data_SRAM <= #1 sha1_data_in[(159-32*4) : (159-32*4-31)];
                            default:write_data_SRAM <= #1 0;
                        endcase
                end
            endcase
        end
    end

endmodule