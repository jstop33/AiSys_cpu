`timescale 1ns/1ns
`define PERIOD1 100
`define MEMORY_SIZE 256	//	size of memory is 2^8 words (reduced size)
`define WORD_SIZE 16	//	instead of 2^16 words to reduce memory
			//	requirements in the Active-HDL simulator 

module Memory(clk, reset_n, i_readM, i_writeM, i_address, in_i_data, out_i_data, i_data_valid,  d_readM, d_writeM, d_address, in_d_data, out_d_data, d_data_valid, w_mem_data, w_mem_data_valid, mem_ready);
	input clk;
	wire clk;
	input reset_n;
	wire reset_n;
	
	// Instruction memory interface
	input i_readM;
	wire i_readM;
	input i_writeM;
	wire i_writeM;
	input [`WORD_SIZE-1:0] i_address;
	wire [`WORD_SIZE-1:0] i_address;
	input in_i_data;
	output [4*`WORD_SIZE-1:0] out_i_data; 
	wire [4*`WORD_SIZE-1:0] in_i_data;
	
	// Data memory interface
	input d_readM;
	wire d_readM;
	input d_writeM;
	wire d_writeM;
	input [`WORD_SIZE-1:0] d_address;
	wire [`WORD_SIZE-1:0] d_address;
	input in_d_data;
	output [4*`WORD_SIZE-1:0] out_d_data;
	wire [4*`WORD_SIZE-1:0] in_d_data;
    output i_data_valid;
	output d_data_valid;
	
	input [`WORD_SIZE-1:0] w_mem_data;
	input w_mem_data_valid;
	output mem_ready;
	
	
	reg [`WORD_SIZE-1:0] memory [0:`MEMORY_SIZE-1];
	reg [4*`WORD_SIZE-1:0] i_outputData;
	reg [4*`WORD_SIZE-1:0] d_outputData;
	
	assign out_i_data =  i_outputData;
	assign out_d_data =  d_outputData;
	reg [1:0] i_mem_latency;
	reg [1:0] next_i_mem_latency;
	
	reg [1:0] d_mem_latency;
	reg [1:0] next_d_mem_latency;
	reg r_d_data_valid;
	reg r_i_data_valid;
	
	reg r_mem_ready;
	reg next_r_mem_ready;
	reg [`WORD_SIZE - 1:0] fill;
	reg [`WORD_SIZE - 1:0] next_fill;
	
	assign d_data_valid = r_d_data_valid;
	assign i_data_valid = r_i_data_valid;
	assign mem_ready = r_mem_ready;
	
	always @(*) begin
	   if(i_readM || i_writeM) begin 
           if(i_mem_latency < 2'b11) begin 
               next_i_mem_latency = i_mem_latency + 1;        
           end
           else begin 
               next_i_mem_latency = 2'b00;
           end 
       end 
       else begin 
            next_i_mem_latency = 2'b00;
       end 
	end 	
	
	always @(*) begin
	   if(d_readM || d_writeM) begin 
           if(d_mem_latency < 2'b11) begin 
               next_d_mem_latency = d_mem_latency + 1;        
           end
           else begin 
               next_d_mem_latency = 2'b00;
           end 
       end
       else begin 
            next_d_mem_latency = 2'b00;
       end 
	end 
	
	always@(posedge clk)
		if(!reset_n)
			begin
			   r_mem_ready <= 0;
			   fill = 16'h0;
			   i_mem_latency <= 2'b00;
			   d_mem_latency <= 2'b00;
			   r_i_data_valid <= 0;
			   r_d_data_valid <= 0;			   
			end
		else 
			begin 
			    // pre set-up
			    if(fill <= 16'hd5) begin 
                    if(w_mem_data_valid) begin 
                       memory[fill] <= w_mem_data;
                       fill <= fill + 1;
                    end 
			    end
			    else begin 
			       r_mem_ready <= 1;
			       fill <= 16'h0;
			    end
			    
			    i_mem_latency <= next_i_mem_latency;
			    d_mem_latency <= next_d_mem_latency;
			    
				if(i_mem_latency == 2'b10) begin 
				    r_i_data_valid <= 1;
				    i_outputData[`WORD_SIZE-1:0]  <= memory[i_address];
				    i_outputData[2*`WORD_SIZE-1:`WORD_SIZE]  <= memory[i_address + 1];
				    i_outputData[3*`WORD_SIZE-1: 2*`WORD_SIZE]  <= memory[i_address + 2];
				    i_outputData[4*`WORD_SIZE-1: 3*`WORD_SIZE]  <= memory[i_address + 3];
				end 
				else begin 
				    r_i_data_valid <= 0;
				    //i_outputData <= {4{`WORD_SIZE'bz}};
				end
				if(i_writeM) begin 
				    memory[i_address] <= in_i_data[`WORD_SIZE-1:0];
				    memory[i_address+1] <= in_i_data[2*`WORD_SIZE-1:`WORD_SIZE];
				    memory[i_address+2] <= in_i_data[3*`WORD_SIZE-1:2*`WORD_SIZE];
				    memory[i_address+3] <= in_i_data[4*`WORD_SIZE-1:3*`WORD_SIZE];
				end 
				if(d_mem_latency == 2'b10) begin 
				    r_d_data_valid <= 1;
				    d_outputData[`WORD_SIZE-1:0]  <= memory[d_address];
				    d_outputData[2*`WORD_SIZE-1:`WORD_SIZE]  <= memory[d_address + 1];
				    d_outputData[3*`WORD_SIZE-1: 2*`WORD_SIZE]  <= memory[d_address + 2];
				    d_outputData[4*`WORD_SIZE-1: 3*`WORD_SIZE]  <= memory[d_address + 3];
				end 
				else begin 
				    r_d_data_valid <= 0;
				    //d_outputData <= {4{`WORD_SIZE'bz}};
				end
				if(d_writeM) begin 				    
				    memory[d_address] <= in_d_data[`WORD_SIZE-1:0];
				    memory[d_address+1] <= in_d_data[2*`WORD_SIZE-1:`WORD_SIZE];
				    memory[d_address+2] <= in_d_data[3*`WORD_SIZE-1:2*`WORD_SIZE];
				    memory[d_address+3] <= in_d_data[4*`WORD_SIZE-1:3*`WORD_SIZE];
				end 
			end
endmodule
