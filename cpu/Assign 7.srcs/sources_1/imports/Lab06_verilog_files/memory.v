`timescale 1ns/1ns
`define PERIOD1 100
`define MEMORY_SIZE 256	//	size of memory is 2^8 words (reduced size)
`define WORD_SIZE 16	//	instead of 2^16 words to reduce memory
`define NUM_TEST 58
			//	requirements in the Active-HDL simulator 
/***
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
***/
module Memory(input clk, 
              input reset_n, 
              input i_readM, 
              input i_writeM, 
              input [`WORD_SIZE-1:0] i_address, 
              input [4*`WORD_SIZE-1:0] in_i_data,
              output [4*`WORD_SIZE-1:0] out_i_data, 
              input i_data_valid,  
              input d_readM, 
              input d_writeM, 
              input [`WORD_SIZE-1:0] d_address, 
              input [4*`WORD_SIZE-1:0] in_d_data, 
              output [4*`WORD_SIZE-1:0] out_d_data, 
              output d_data_valid, 
              input [`WORD_SIZE-1:0] w_mem_data, 
              input w_mem_data_valid, 
              output mem_ready,
              
              // write address
              output [3:0] awid,
              output [27:0] awaddr,
              output [7:0] awlen,
              output [2:0] awsize,
              output [1:0] awburst,
              output awlock,
              output [3:0] awcache,
              output [2:0] awprot,
              output [3:0] awqos,
              output awvalid,
              input awready,
              // write 
              output [127:0] wdata,
              output [15:0] wstrb, 
              output wlast,
              output wvalid,
              input wready,
              
              // write response
              output bready,
              input [3:0] bid,
              input [1:0] bresp,
              input bvalid,
              
              // read address
              output [3:0] arid,
              output [27:0] araddr,
              output [7:0] arlen,
              output [2:0] arsize,
              output [1:0] arburst,
              output arlock,
              output  [3:0] arcache,
              output [2:0] arprot,
              output arvalid,
              
              // read
              output rready,
              input arready,
              input [3:0] rid,
              input [127:0] rdata,             
              input [1:0] rresp,
              input rlast, 
              input rvalid

              );


	

	
	
	reg [`WORD_SIZE-1:0] memory [0:`MEMORY_SIZE-1];
	reg [4*`WORD_SIZE-1:0] i_outputData;
	reg [4*`WORD_SIZE-1:0] d_outputData;
	reg [4*`WORD_SIZE-1:0] next_i_outputData;
	reg [4*`WORD_SIZE-1:0] next_d_outputData;
	
	assign out_i_data =  i_outputData;
	assign out_d_data =  d_outputData;

	reg r_d_data_valid;
	reg r_i_data_valid;
	reg next_r_d_data_valid;
	reg next_r_i_data_valid;
	
	reg r_mem_ready;
	reg next_r_mem_ready;
	reg [`WORD_SIZE - 1:0] fill;
	reg [`WORD_SIZE - 1:0] next_fill;
	
	assign d_data_valid = r_d_data_valid;
	assign i_data_valid = r_i_data_valid;
	assign mem_ready = r_mem_ready;
	
    reg [3:0] state;
    reg [3:0] next_state;
       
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
    
              // write address
    reg [3:0] r_awid;
    reg [27:0] r_awaddr;
    reg [7:0] r_awlen;
    reg [2:0] r_awsize;
    reg [1:0] r_awburst;
    reg r_awlock;
    reg [3:0] r_awcache;
    reg [2:0] r_awprot;
    reg [3:0] r_awqos;
    reg r_awvalid;
              // write 
    reg [127:0] r_wdata;
    reg [15:0] r_wstrb;
    reg r_wlast;
    reg r_wvalid;

              
              // write response
    reg r_bready;
 
             
              // read address
    reg [3:0] r_arid;
    reg [27:0] r_araddr;
    reg [7:0] r_arlen;
    reg [2:0] r_arsize;
    reg [1:0] r_arburst;
    reg r_arlock;
    reg [3:0] r_arcache;
    reg [2:0] r_arprot;
    reg r_arvalid;             
              // read
    reg r_rready;
    
    reg [15:0] num_of_read;
    reg [15:0] next_num_of_read;

    reg append;
    reg next_append;
    reg [1:0] four_word;
    reg [1:0] next_four_word;
    reg [4*`WORD_SIZE-1:0] mem_data;
    reg [4*`WORD_SIZE-1:0] next_mem_data;
    reg i_read_cont; 
    reg next_i_read_cont;
    reg d_read_cont;
    reg next_d_read_cont;
    
    
    
    parameter IDLE = 4'd0;  
    parameter READ_STAT_ADDR_Rx = 4'd1;
    parameter READ_STAT_DATA_Rx = 4'd2;
    parameter INPUT_ADDR = 4'd3;
    parameter INPUT_DATA = 4'd4;
    
    parameter READ_STAT_ADDR_Tx = 4'd5;
    parameter READ_STAT_DATA_Tx = 4'd6;
    parameter OUTPUT_ADDR= 4'd7;
    parameter OUTPUT_DATA= 4'd8;
    
    
             // write address
    assign awid = r_awid;
    assign awaddr = r_awaddr;
    assign awlen = r_awlen;
    assign awsize = r_awsize;
    assign awburst =  r_awburst;
    assign awlock =  r_awlock;
    assign awcache = r_awcache;
    assign awprot =  r_awprot;
    reg [3:0] r_awqos;
    reg r_awvalid;
              // write 
    reg [127:0] r_wdata;
    reg [15:0] r_wstrb;
    reg r_wlast;
    reg r_wvalid;

              
              // write response
    reg r_bready;
 
             
              // read address
    reg [3:0] r_arid;
    reg [27:0] r_araddr;
    reg [7:0] r_arlen;
    reg [2:0] r_arsize;
    reg [1:0] r_arburst;
    reg r_arlock;
    reg [3:0] r_arcache;
    reg [2:0] r_arprot;
    reg r_arvalid;             
              // read
    reg r_rready;
    
    // todo: which_one_first?
    
    always @(*) begin // next_state and buffer for next edge
        buffer_decrease = 0;
        next_state = state;
        next_num_of_read = num_of_read;
        next_i_read_cont = i_read_cont;
        next_d_read_cont = d_read_cont;
        next_i_outputData = i_outputData;
        next_d_outputData = d_outputData;
        next_r_d_data_valid = 0;
        next_r_i_data_valid = 0;
        case(state) 
        IDLE: begin // split from here
            if(x_num_q >=  8'd1) begin // write first
                if(awready && wready) begin
                    next_state = READ_STAT_ADDR_Tx;   
                end
            end
            else begin // then Read
                if (i_readM) begin 
                   next_i_read_cont = 1;
                   next_state = READ_STAT_ADDR_Rx; 
                end
                else if(d_readM) begin 
                   next_d_read_cont = 1;
                   next_state = READ_STAT_ADDR_Rx;
                end              
            end
        end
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
                    next_state = IDLE;   
                    if(i_read_cont) begin 
                        next_i_read_cont = 0;
                        next_r_i_data_valid = 1;
                        next_i_outputData= rdata;
                    end
                    else if (d_read_cont) begin
                        next_d_read_cont = 0;
                        next_r_d_data_valid = 1;
                        next_d_outputData = rdata;
                    end
                end
                else begin 
                    next_state = INPUT_ADDR;
                end 
            end
        end
        
        //write transaction
        
        READ_STAT_ADDR_Tx: begin
            if(arready) begin 
               next_state = READ_STAT_DATA_Tx;
            end
        end
        READ_STAT_DATA_Tx: begin 
            if(rvalid) begin                
               if(!rdata[3] && rresp == 2'b00) begin 
                   next_state = IDLE;
               end 
               else begin 
                   next_state = READ_STAT_ADDR_Tx;
               end 
            end
        end
        OUTPUT_ADDR: begin 
            if(awready && wready) begin
                next_state = OUTPUT_DATA;   
            end
        end
        OUTPUT_DATA: begin 
            if(bvalid) begin 
                if(bresp == 2'b00 ) begin
                    next_state = IDLE;            
                    buffer_decrease = 1;        
                end
            end
        end        
        endcase
        // buffer decrease edit
              
       next_mem_data = mem_data;
       if(w_mem_data_valid) begin 
          case(four_word) 
             2'b00: begin
                next_mem_data[`WORD_SIZE - 1: 0] = w_mem_data;
                next_four_word = 2'b01;
                next_append = 0;
             end
             2'b01: begin 
                next_mem_data[2*`WORD_SIZE - 1: `WORD_SIZE] = w_mem_data;
                next_four_word = 2'b10;
                next_append = 0;
             end
             2'b10: begin 
                next_mem_data[3*`WORD_SIZE - 1: 2*`WORD_SIZE] = w_mem_data;
                next_four_word = 2'b11;
                next_append = 0;
             end
             2'b11: begin 
                next_mem_data[4*`WORD_SIZE - 1: 3*`WORD_SIZE] = w_mem_data;
                next_four_word = 2'b00;
                next_append = 1;
             end
             default: begin // meaningless 
                next_four_word = 2'b00;
                next_append = 0;
             end
          endcase
       end
       else if(d_writeM) begin // during write, add to buffer
           next_mem_data = in_d_data;
           next_append = 1;
           next_four_word = four_word;
       end     
       else begin 
           next_four_word = four_word;
           next_append = 0;
       end
       
       next_x_num_q = x_num_q + append - buffer_decrease;
       
       if(buffer_decrease && append) begin 
           for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
           end
           next_x_data_reg[x_num_q - 1] = mem_data;      
       end
       else if (buffer_decrease) begin 
           for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
           end
       end
       else if(append) begin 
           for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i];
           end
           next_x_data_reg[x_num_q] = mem_data;  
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
      // read transactions
          IDLE: begin                   
              r_bready = 0;
              r_arvalid = 0;  
              r_awvalid = 0;    
              r_rready = 0;   
              r_wvalid = 0;                    
          end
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
          OUTPUT_ADDR: begin 
              r_bready = 1;
              r_arvalid = 0;  
              r_awvalid = 1;    
              r_rready = 0;   
              r_wvalid = 1;
          end
        // write transactions
          OUTPUT_DATA: begin       
              r_bready = 1;  
              r_arvalid = 0; 
              r_awvalid = 1;         
              r_rready = 0; 
              r_wvalid = 1;   
          end
          READ_STAT_ADDR_Rx: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
          end
          READ_STAT_DATA_Tx: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;
          end
      endcase
   end

    always @(*) begin // cpu_output decode
            
    end
    always @(posedge clk) begin 
        if(!reset_n) begin 
            state <= IDLE; 
            x_num_q <= 8'd0; 
            last_p_next_inc <= 16'd0;
            num_of_read <= 16'h0;
            num_output <= 8'd0;
            append <= 0;
        end
        else begin 
            state <= next_state;
            x_num_q <= next_x_num_q;
            append <= next_append;
            mem_data <= next_mem_data;
            for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                x_data_reg[i] <= next_x_data_reg[i];
            end
            i_outputData <= next_i_outputData;
            d_outputData <= next_d_outputData;
            r_i_data_valid <= next_r_i_data_valid;
            r_d_data_valid <= next_r_d_data_valid;
        end  
    end
endmodule
