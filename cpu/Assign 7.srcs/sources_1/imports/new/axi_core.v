`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/30/2025 10:59:22 AM
// Design Name: 
// Module Name: axi_core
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
`define NUM_TEST 58
`define WORD_SIZE 16

    
module axi_core (
    output [31:0] araddr,
    input arready, 
    output arvalid,
    output [31:0] awaddr,
    input awready,
    output awvalid,    
    output bready,
    input [1:0] bresp,
    input bvalid,
    input [31:0] rdata,
    output rready,
    input [1:0] rresp,
    input rvalid,
    output [31:0] wdata, 
    input wready,
    output [3:0] wstrb, 
    output wvalid,
    
    input clk,
    input reset,
    output reset_n,
    
    // for probing
    output [15:0] p_next_inc,
    output [15:0] output_port,
    // for probing
    output [15:0] p_i_address,
    output p_i_data_valid,
    // probing
    output [15:0] p_c_i_address,
    output [15:0] p_c_i_data,
    output [15:0] p_A,
    output [15:0] p_B,
    output [15:0] p_ALUOp,
    output [5:0] p_addr,
    output [63:0] p_rf,
    output p_output_valid,
      
    output p_d_readM,
    output p_c_d_readM,
      
    output p_hit,
    output [1:0] p_ls,
    output [16* `WORD_SIZE - 1: 0] p_data_bank,
    output [3:0] p_valid,
    output [`WORD_SIZE-1:0] p_address,
    
    output [`WORD_SIZE*10 - 1:0] queue,  
    output [7:0] p_x_num_q,
    output p_cpu_rx_valid,
    output p_buffer_decrease,
    output p_branch,
    output p_ctrl_is_halted
        );
    
    
    
    reg [2:0] state;
    reg [2:0] next_state;
       
    reg cpu_rx_valid;
    reg [7:0] data_to_xmit; // treat it as output for core
    reg [7:0] next_data_to_xmit;
    reg buffer_decrease;
    
    reg [15:0] x_data_reg [`NUM_TEST-1:0];
    
    reg [15:0] next_x_data_reg [`NUM_TEST-1:0];
    
    reg [7:0] x_num_q;
    reg [7:0] next_x_num_q;
    reg [7:0] num_output;
    reg [7:0] next_num_output;
    wire [15:0] num_inst;
    wire output_valid;
    reg [15:0] last_p_next_inc;
    integer i;
    
    reg r_awvalid;
    reg r_wvalid;
    reg [31:0] r_wdata;
    reg [31:0] r_awaddr;
    reg r_bready;
    // channels that i don't care about
    reg r_arvalid;
    reg [3:0] r_wstrb;
    
    reg [31:0] r_araddr;
    reg r_rready;
    reg [1:0] r_state;
    
    reg [15:0] num_of_read;
    reg [15:0] next_num_of_read;
    reg concat;
    reg next_concat;
    reg [15:0] w_mem_data;
    reg w_mem_data_valid;
    reg [15:0] next_w_mem_data;
    reg next_w_mem_data_valid;
    reg [`WORD_SIZE*10 - 1:0] r_queue;

    cpu_top CPU(clk, !reset, output_port, output_valid, num_inst, w_mem_data, w_mem_data_valid, p_next_inc
    ,p_i_address, p_i_data_valid, p_c_i_address, p_c_i_data, p_A, p_B,p_ALUOp, p_addr,p_rf,p_d_readM, p_c_d_readM, p_hit, p_ls, p_data_bank
    , p_valid, p_address, p_branch, p_ctrl_is_halted);
    
    
    
    parameter READ_STAT_ADDR_Rx = 3'b000;
    parameter READ_STAT_DATA_Rx = 3'b001;
    parameter INPUT_ADDR = 3'b010;
    parameter INPUT_DATA = 3'b011;
    
    parameter IDLE = 3'b100;
    parameter TRANSMITTING = 3'b101;
    parameter READ_STAT_ADDR = 3'b110;
    parameter READ_STAT_DATA = 3'b111;
    
    assign awvalid = r_awvalid;
    assign wvalid = r_wvalid;
    assign wdata = r_wdata;
    assign awaddr = r_awaddr;
    assign bready = r_bready;
    assign arvalid = r_arvalid;
    assign reset_n = ~ reset;
    assign wstrb = r_wstrb;
    assign araddr = r_araddr;
    assign rready = r_rready;
    
    assign p_w_mem_data = w_mem_data;
    assign p_w_mem_data_valid = w_mem_data_valid;
    assign p_state = state;
    assign p_output_port = output_port;
    assign p_output_valid = output_valid;
    assign p_num_inst = num_inst;
    assign p_cpu_rx_valid = cpu_rx_valid;
    assign p_buffer_decrease = buffer_decrease;
    assign p_x_num_q = x_num_q;
    assign queue = r_queue;
    
    
    always @(*) begin       
       r_queue [ 1*`WORD_SIZE - 1: 0*`WORD_SIZE] = x_data_reg[0];
       r_queue [ 2*`WORD_SIZE - 1: 1*`WORD_SIZE] = x_data_reg[1];
       r_queue [ 3*`WORD_SIZE - 1: 2*`WORD_SIZE] = x_data_reg[2];
       r_queue [ 4*`WORD_SIZE - 1: 3*`WORD_SIZE] = x_data_reg[3];
       r_queue [ 5*`WORD_SIZE - 1: 4*`WORD_SIZE] = x_data_reg[4];
       r_queue [ 6*`WORD_SIZE - 1: 5*`WORD_SIZE] = x_data_reg[5];
       r_queue [ 7*`WORD_SIZE - 1: 6*`WORD_SIZE] = x_data_reg[6];
       r_queue [ 8*`WORD_SIZE - 1: 7*`WORD_SIZE] = x_data_reg[7];
       r_queue [ 9*`WORD_SIZE - 1: 8*`WORD_SIZE] = x_data_reg[8];
       r_queue [ 10*`WORD_SIZE - 1: 9*`WORD_SIZE] = x_data_reg[9];
    end 
    
    always @(*) begin // next_state and buffer for next edge
        buffer_decrease = 0;
        next_state = state;
        next_num_of_read = num_of_read;
        next_w_mem_data = w_mem_data;
        next_w_mem_data_valid = 0;
        next_concat = concat;
        case(state) 
        READ_STAT_ADDR_Rx: begin 
            if(arready) begin 
               next_state = READ_STAT_DATA_Rx;
            end
        end
        READ_STAT_DATA_Rx: begin
            if(rvalid) begin                
               if(rdata[0] && rresp == 2'b00) begin 
                   next_state =  INPUT_ADDR;
               end 
               else begin 
                   next_state = READ_STAT_ADDR_Rx;
               end 
            end
        end
        INPUT_ADDR: begin 
            if(arready) begin
                next_state = INPUT_DATA;
            end
        end
        INPUT_DATA: begin 
            if(rvalid) begin 
                if(rresp == 2'b00) begin 
                    if(concat) begin 
                        next_w_mem_data_valid = 1;
                        next_w_mem_data = { rdata[7:0],w_mem_data[7:0]};
                        if(num_of_read == 16'hd5) begin 
                            next_state = IDLE;
                            next_num_of_read = 16'h0;
                        end
                        else begin 
                            next_state = READ_STAT_ADDR_Rx;   
                            next_num_of_read = num_of_read + 16'h1;
                        end
                        next_concat = 0;
                    end
                    else begin 
                        next_w_mem_data = { 8'b0, rdata[7:0]};
                        next_state = READ_STAT_ADDR_Rx; 
                        next_concat = 1;
                    end
                end
                else begin 
                    next_state = INPUT_ADDR;
                end 
            end
        end
        IDLE: begin 
            if(x_num_q >=  8'd1) begin
                if(awready && wready) begin
                    next_state = TRANSMITTING;   
                end
            end
        end
        TRANSMITTING: begin 
            if(bvalid) begin 
                if(bresp == 2'b00 ) begin
                    next_state = READ_STAT_ADDR;            
                     buffer_decrease = 1;        
                end
            end
        end
        READ_STAT_ADDR: begin
            if(arready) begin 
               next_state = READ_STAT_DATA;
            end
        end
        READ_STAT_DATA: begin 
            if(rvalid) begin                
               if(!rdata[3] && rresp == 2'b00) begin 
                   next_state = IDLE;
               end 
               else begin 
                   next_state = READ_STAT_ADDR;
               end 
            end
        end
        endcase
        // buffer decrease edit
       cpu_rx_valid = output_valid && (last_p_next_inc != p_next_inc) && (num_output <= 8'd58);
       next_num_output = num_output + cpu_rx_valid;
       next_x_num_q = x_num_q + cpu_rx_valid - buffer_decrease;
       
       if(buffer_decrease && cpu_rx_valid) begin 
           for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
           end
           next_x_data_reg[x_num_q - 1] = output_port;      
       end
       else if (buffer_decrease) begin 
           for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
           end
       end
       else if(cpu_rx_valid) begin 
           for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i];
           end
           next_x_data_reg[x_num_q] = output_port;  
       end
       else begin 
           for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i];
           end
       end
   end
      
    
   // output decode
   always @(*) begin // output decode     
      r_wdata = {16'b0, x_data_reg[0]};
      r_awaddr = 32'h4060_0004;
      r_araddr = 32'h4060_0008;     
      r_wstrb = 4'b1111;    
      case(state)
          READ_STAT_ADDR_Rx: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
          end
          READ_STAT_DATA_Rx: begin
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;
          end
          INPUT_ADDR: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
              r_araddr = 32'h4060_0000;   
          end
          INPUT_DATA: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;
              r_araddr = 32'h4060_0000;               
          end
          IDLE:  begin                   
              r_bready = 1;
              r_arvalid = 0;  
              r_awvalid = 1;    
              r_rready = 0;   
              if(x_num_q > 8'd0) begin 
                 r_wvalid = 1;
              end
              else begin
                 r_wvalid = 0;
              end                      
          end
          TRANSMITTING: begin       
              r_bready = 1;  
              r_arvalid = 0; 
              r_awvalid = 1;         
              r_rready = 0; 
              if(x_num_q > 8'd0) begin 
                 r_wvalid = 1;
              end
              else begin
                 r_wvalid = 0;
              end     
          end
          READ_STAT_ADDR: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
          end
          READ_STAT_DATA: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;
          end
      endcase
   end

 
    always @(posedge clk) begin 
        if(reset) begin 
            state <= READ_STAT_ADDR_Rx; 
            x_num_q <= 8'd0; 
            last_p_next_inc <= 16'd0;
            concat <= 0;
            w_mem_data_valid = 0;    
            num_of_read <= 16'h0;
            num_output <= 8'd0;
        end
        else begin 
            state <= next_state;
            x_num_q <= next_x_num_q;
            last_p_next_inc <= p_next_inc;
            for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                x_data_reg[i] <= next_x_data_reg[i];
            end
            w_mem_data <= next_w_mem_data;
            w_mem_data_valid <= next_w_mem_data_valid;
            concat <= next_concat;
            num_of_read <= next_num_of_read;
            num_output <= next_num_output;
        end  
    end
     
endmodule
