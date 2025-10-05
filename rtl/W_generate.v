`timescale 1ns/100ps

//W_generate 生成W[t]数据
module  W_generate(
    clk,
    rst_n,
    data_in,
    key_en,
    W_out
);
    input clk;
    input rst_n;
    input [511:0] data_in;
    input key_en;
    output wire [31:0] W_out;
    
    reg [6:0]t;
    reg [31:0] W_store [15:0];
    
    wire [31:0] W_next;
    
    assign W_next = W_store[13]^W_store[8]^W_store[2]^W_store[0];
  
    //key_en_copy
    reg key_en_copy;
    always@(posedge clk or negedge rst_n) begin
      if(!rst_n)
        key_en_copy <= #1 0;
      else
        key_en_copy <= #1 key_en;
    end
    
    //t
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n)
            t <= 0;
        else if(key_en_copy == 1)
            t <= 0;
        else if(t == 79)
            t <= t;
        else
            t <= t + 1;
    end
    //W_store
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            W_store[15] <= data_in[31:0];
            W_store[14] <= data_in[63:32];
            W_store[13] <= data_in[95:64];
            W_store[12] <= data_in[127:96];
            W_store[11] <= data_in[159:128];
            W_store[10] <= data_in[192:160];
            W_store[9] <= data_in[223:191];
            W_store[8] <= data_in[255:224];
            W_store[7] <= data_in[287:256];
            W_store[6] <= data_in[319:288];
            W_store[5] <= data_in[351:320];
            W_store[4] <= data_in[383:352];
            W_store[3] <= data_in[415:384];
            W_store[2] <= data_in[447:416];
            W_store[1] <= data_in[479:448];
            W_store[0] <= data_in[511:480];
        end
        else if(key_en_copy == 1) begin
            W_store[15] <= data_in[31:0];
            W_store[14] <= data_in[63:32];
            W_store[13] <= data_in[95:64];
            W_store[12] <= data_in[127:96];
            W_store[11] <= data_in[159:128];
            W_store[10] <= data_in[192:160];
            W_store[9] <= data_in[223:191];
            W_store[8] <= data_in[255:224];
            W_store[7] <= data_in[287:256];
            W_store[6] <= data_in[319:288];
            W_store[5] <= data_in[351:320];
            W_store[4] <= data_in[383:352];
            W_store[3] <= data_in[415:384];
            W_store[2] <= data_in[447:416];
            W_store[1] <= data_in[479:448];
            W_store[0] <= data_in[511:480];
        end
        else if(t < 79) begin
            W_store[0] <= W_store[1];
            W_store[1] <= W_store[2];
            W_store[2] <= W_store[3];
            W_store[3] <= W_store[4];
            W_store[4] <= W_store[5];
            W_store[5] <= W_store[6];
            W_store[6] <= W_store[7];
            W_store[7] <= W_store[8];
            W_store[8] <= W_store[9];
            W_store[9] <= W_store[10];
            W_store[10] <= W_store[11];
            W_store[11] <= W_store[12];
            W_store[12] <= W_store[13];
            W_store[13] <= W_store[14];
            W_store[14] <= W_store[15];
            W_store[15] <= {W_next[30:0],W_next[31]};
        end
        else begin
            W_store[0] <= W_store[0];
            W_store[1] <= W_store[1];
            W_store[2] <= W_store[2];
            W_store[3] <= W_store[3];
            W_store[4] <= W_store[4];
            W_store[5] <= W_store[5];
            W_store[6] <= W_store[6];
            W_store[7] <= W_store[7];
            W_store[8] <= W_store[8];
            W_store[9] <= W_store[9];
            W_store[10] <= W_store[10];
            W_store[11] <= W_store[11];
            W_store[12] <= W_store[12];
            W_store[13] <= W_store[13];
            W_store[14] <= W_store[14];
            W_store[15] <= W_store[15];
        end        
    end
    
    assign W_out = W_store[0];

endmodule