`timescale 1ns / 1ps
`define WORD_SIZE 16  
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/24 15:00:20
// Design Name: 
// Module Name: cache
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
// C = 16 words B = 4 words C/B = 4 idx = 2bit, bo = 2bit, G = 1, t = 12

module cache(
    input [15:0] f_cpu_address,
    input f_cpu_Read,
    input f_cpu_Write,
    input clk,
    input reset_n,
   
    output [`WORD_SIZE - 1:0] t_mem_address,
    output t_mem_Read,
    output t_mem_Write,
    
    input [`WORD_SIZE - 1:0] f_cpu_data,
    output [`WORD_SIZE - 1:0] t_cpu_data,
    output t_cpu_data_valid,
    input [4*`WORD_SIZE - 1:0] f_mem_data,
    output [4*`WORD_SIZE - 1:0] t_mem_data,
    input mem_data_valid,
    
    output p_hit,
    output [1:0] p_ls,
    output [16* `WORD_SIZE - 1: 0] p_data_bank,
    output [3:0] p_valid,
    output [`WORD_SIZE - 1:0] p_address
    );
    reg [15:0] addr_store [0:5];
    reg [15:0] data_store [0:5];
    
    reg [11:0] tag_bank [0:3];
    reg valid [0:3];
    reg dirty [0:3];
    reg [4*`WORD_SIZE-1:0] data_bank [0:3];
    wire [3:2] idx;
    wire [11:0] tag;
    wire [1:0] bo;
    reg hit;
    reg [4*`WORD_SIZE-1:0] data_line;
    
    reg r_t_mem_Read;
    reg r_t_mem_Write;
    reg [`WORD_SIZE - 1:0] r_cpu_data;
    reg [`WORD_SIZE - 1:0] next_r_cpu_data;
    reg [4*`WORD_SIZE - 1:0] r_mem_data;
    reg [4*`WORD_SIZE - 1:0] next_r_mem_data;
    reg next_t_mem_Write;
    reg next_t_mem_Read;
    reg next_dirty;
    reg [4*`WORD_SIZE - 1:0] next_data_bank;
    reg [11:0] next_tag;
    reg [`WORD_SIZE - 1:0] r_t_mem_address;
    reg [`WORD_SIZE - 1:0] next_r_t_mem_address;
    reg next_valid;
    
    reg [2:0] num_q;
    reg [2:0] next_num_q;
    reg [`WORD_SIZE - 1:0] address;
    reg [`WORD_SIZE - 1:0] data;
    reg [`WORD_SIZE - 1:0]  next_data_store [0:5];
    reg [`WORD_SIZE - 1:0]  next_addr_store [0:5];
    
    reg block; 
    reg next_block;
    
    reg [1:0] ls; // 0 -> load, 1 -> store, 2 -> idle 
    //reg writeReady;
    reg push;
    reg append;
    
    reg [15:0] num_access;
    reg [15:0] num_miss;
    reg [15:0] next_num_access;
    reg [15:0] next_num_miss;
    
    reg r_t_cpu_data_valid;
    
    parameter [1:0] LOAD = 2'b00;
    parameter [1:0] STORE = 2'b01;
    parameter [1:0] IDLE = 2'b10;
    
    assign tag = address [15:4];
    assign idx = address [3:2];
    assign bo = address [1:0];
    assign t_cpu_data = r_cpu_data;
    assign t_mem_data = r_mem_data;
    assign t_mem_address = r_t_mem_address;
    assign t_mem_Read = r_t_mem_Read;
    assign t_mem_Write = r_t_mem_Write;
    assign t_cpu_data_valid = r_t_cpu_data_valid;
    
    assign p_hit = hit;
    assign p_ls = ls;
    assign p_data_bank = {data_bank[3], data_bank[2], data_bank[1], data_bank[0]};
    assign p_valid = {valid[3], valid[2], valid[1], valid[0]};
    assign p_address = address;
    
    
    always @(*) begin 
        
        if (block == 0) begin 
            ls = IDLE;
            if(num_q == 3'd0) begin 
                if(f_cpu_Read) begin    
                    address = f_cpu_address;
                    ls = LOAD;
                end 
            end
            else begin 
                address = addr_store[0];
                data = data_store[0];
                ls = STORE;
            end     
        end       
    end

    
    
    always @(*) begin 
            if (ls != IDLE) begin 
                hit = (tag_bank[idx] == tag) && valid[idx];
            end
            else begin 
                hit = 0;
            end
            data_line = data_bank[idx];
            case (bo)
                2'b00: r_cpu_data = data_line[`WORD_SIZE-1:0];
                2'b01: r_cpu_data = data_line[2*`WORD_SIZE-1:`WORD_SIZE];
                2'b10: r_cpu_data = data_line[3*`WORD_SIZE-1:2*`WORD_SIZE];     
                2'b11: r_cpu_data = data_line[4*`WORD_SIZE-1:3*`WORD_SIZE];                 
            endcase
    end 
    // hit && miss ��� (initial)
    
    always @(*) begin 
        next_num_access = num_access;
        if (hit == 1 ) begin
            next_num_access = num_access + 1;
        end 
    end 
    always @(*) begin 
        next_num_miss = num_miss;
        if (t_mem_Read && mem_data_valid) begin 
            next_num_miss = num_miss + 1;
        end 
    end 
    always @(*) begin 
        next_data_bank = data_line;
        next_dirty = dirty[idx];
        next_t_mem_Write = 0;
        next_t_mem_Read = 0;
        next_valid = valid[idx];
        next_tag = tag_bank[idx];
        next_r_t_mem_address = {address[15:2],2'b00};
        next_block = block;
        
        next_data_store[0] = data_store[0];
        next_data_store[1] = data_store[1];
        next_data_store[2] = data_store[2];
        next_data_store[3] = data_store[3];
        next_data_store[4] = data_store[4];
        next_data_store[5] = data_store[5];
            
        next_addr_store[0] = addr_store[0];
        next_addr_store[1] = addr_store[1];
        next_addr_store[2] = addr_store[2];
        next_addr_store[3] = addr_store[3];
        next_addr_store[4] = addr_store[4];
        next_addr_store[5] = addr_store[5];
        if (hit) begin          
            if(ls == STORE) begin 
                next_dirty = 1;  
                next_data_bank = data_bank[idx];               
               
                case (bo)                  
                    2'b00: next_data_bank[`WORD_SIZE-1:0] = data;
                    2'b01: next_data_bank[2*`WORD_SIZE-1:`WORD_SIZE] = data;
                    2'b10: next_data_bank[3*`WORD_SIZE-1:2*`WORD_SIZE] = data;     
                    2'b11: next_data_bank[4*`WORD_SIZE-1:3*`WORD_SIZE] = data;                 
                endcase
                
                if(num_q != 3'd0) begin 
                    next_data_store[0] = data_store[1];
                    next_data_store[1] = data_store[2];
                    next_data_store[2] = data_store[3];
                    next_data_store[3] = data_store[4];
                    next_data_store[4] = data_store[5];
                
                    next_addr_store[0] = addr_store[1];
                    next_addr_store[1] = addr_store[2];
                    next_addr_store[2] = addr_store[3];
                    next_addr_store[3] = addr_store[4];
                    next_addr_store[4] = addr_store[5];
                end                
            end
            next_block = 0;
        end
       
        else if (!hit && (ls != IDLE)) begin 
           next_block = 1;
           if (dirty[idx]) begin 
                next_r_t_mem_address = {tag_bank[idx],idx,2'b00};
                next_r_mem_data = data_bank[idx];
                next_t_mem_Write = 1;
                next_dirty = 0; 
                next_t_mem_Read = 0;               
            end
            else begin 
                next_t_mem_Write = 0;
                next_t_mem_Read = 1;
                
            end 
        end
        
        // f_cpu_write �׻� ���
        if(f_cpu_Write && (hit && (ls == STORE) &&(num_q != 3'd0))) begin 
            next_data_store[num_q - 1] = f_cpu_data;
            next_addr_store[num_q - 1] = f_cpu_address;
            next_num_q = num_q;                  
        end
        else if (f_cpu_Write) begin 
            next_data_store[num_q] = f_cpu_data;
            next_addr_store[num_q] = f_cpu_address;  
            next_num_q = num_q + 1;   
        end
        else if (hit && (ls == STORE) &&(num_q != 3'd0)) begin 
            next_num_q = num_q - 1;
        end 
        else begin 
            next_num_q = num_q;
        end 
        
        // read �ö���� �� ���
        if (t_mem_Read) begin 
            if(mem_data_valid) begin 
                next_data_bank = f_mem_data;
                next_dirty = 0;
                next_tag = t_mem_address[15:4];
                next_valid = 1;
                next_t_mem_Write = 0;
                next_t_mem_Read = 0;
                if(ls == IDLE) begin 
                    next_block = 0;                   
                end
            end
        end
    end
    always @(*) begin 
        r_t_cpu_data_valid = (hit&&(ls == LOAD));  
    end
    always @(posedge clk) begin 
        if(!reset_n) begin 
            valid[2'b00] <= 0;
            valid[2'b01] <= 0;
            valid[2'b10] <= 0;
            valid[2'b11] <= 0;  
                   
            dirty[2'b00] <= 0;
            dirty[2'b01] <= 0;
            dirty[2'b10] <= 0;
            dirty[2'b11] <= 0;  
            block <= 0;
            num_q <= 3'd0; 
            num_miss <= 16'd0;
            num_access <= 16'd0;
            r_t_mem_Read <=  0;
            r_t_mem_Write <= 0;
        end
        else begin 
                num_access <= next_num_access;
                num_miss <= next_num_miss;
                data_bank[idx] <= next_data_bank;
                r_t_mem_Write <= next_t_mem_Write;
                r_t_mem_Read <= next_t_mem_Read;
                dirty[idx] <= next_dirty; // 
                tag_bank[idx] <= next_tag;
                r_mem_data <= next_r_mem_data;
                valid[idx] <= next_valid;   
                block <= next_block;
                num_q <= next_num_q;
                r_t_mem_address <= next_r_t_mem_address;
                data_store[5] <= next_data_store[5];
                data_store[4] <= next_data_store[4];
                data_store[3] <= next_data_store[3];
                data_store[2] <= next_data_store[2];
                data_store[1] <= next_data_store[1];
                data_store[0] <= next_data_store[0];
                                       
                addr_store[5] <= next_addr_store[5];
                addr_store[4] <= next_addr_store[4];
                addr_store[3] <= next_addr_store[3];
                addr_store[2] <= next_addr_store[2];
                addr_store[1] <= next_addr_store[1];
                addr_store[0] <= next_addr_store[0];
        end
    end
endmodule
