`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/06/23 12:18:40
// Design Name: 
// Module Name: cpu_top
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
`define WORD_SIZE 16

module cpu_top(
    input clk,
    input reset_n,
    output [`WORD_SIZE-1:0] output_port,
    output output_valid,
    output [`WORD_SIZE-1:0] num_inst,
    
    input [`WORD_SIZE -1: 0] w_mem_data,
    input w_mem_data_valid,
    output [15:0] p_next_inc,
    // for probing
    output [15:0] p_i_address,
    output  p_i_data_valid,
    // probing
        output [15:0] p_c_i_address,
        output [15:0] p_c_i_data,
        output [15:0] p_A,
        output [15:0] p_B,
        output [15:0] p_ALUOp,
        output [5:0] p_addr,
        output [63:0] p_rf,
        
        output p_d_readM,
        output p_c_d_readM,
        
        output p_hit,
        output [1:0] p_ls,
        output [16* `WORD_SIZE - 1: 0] p_data_bank,
        output [3:0] p_valid,
        output [`WORD_SIZE-1:0] p_address,
        output p_branch,
        output p_ctrl_is_halted
    );
	
	// Instruction memory interface
	wire i_readM;
	wire i_writeM;
	wire [`WORD_SIZE-1:0] i_address;
	wire [4*`WORD_SIZE-1:0] f_cpu_i_data;		
	wire [4*`WORD_SIZE-1:0] t_cpu_i_data;	
	
	// Data memory interface
	wire d_readM;
	wire d_writeM;
	wire [`WORD_SIZE-1:0] d_address;
	wire [4*`WORD_SIZE-1:0] f_cpu_d_data;
	wire [4*`WORD_SIZE-1:0] t_cpu_d_data;
    wire i_data_valid;
    wire d_data_valid; 
    wire mem_ready;
    
	// for debuging purpose
	//wire [`WORD_SIZE-1:0] num_inst;		// number of instruction during execution
	//wire [`WORD_SIZE-1:0] output_port;	// this will be used for a "WWD" instruction
	wire is_halted;				// set if the cpu is halted
	assign p_i_data_valid = i_data_valid;
	assign p_i_address = i_address;
	assign p_d_readM = d_readM;

	// instantiate the unit under test
	cpu UUT (clk, mem_ready, i_readM, i_writeM, i_address, t_cpu_i_data, f_cpu_i_data, i_data_valid, d_readM, d_writeM, d_address, t_cpu_d_data,f_cpu_d_data, 
	d_data_valid, num_inst, output_port,output_valid, is_halted,  p_next_inc, p_c_i_address, p_c_i_data, p_A, p_B,p_ALUOp, p_addr,p_rf, p_c_d_readM, p_hit, p_ls, p_data_bank, p_valid, p_address, p_branch, p_ctrl_is_halted);
	Memory NUUT(clk, reset_n, i_readM, i_writeM, i_address, f_cpu_i_data, t_cpu_i_data, i_data_valid, d_readM, d_writeM, d_address, f_cpu_d_data, t_cpu_d_data, d_data_valid, w_mem_data, w_mem_data_valid, mem_ready);		
   
endmodule
