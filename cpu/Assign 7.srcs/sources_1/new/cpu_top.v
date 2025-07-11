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
    output num_inst,
    
    input [`WORD_SIZE -1: 0] w_mem_data,
    input w_mem_data_valid,
    output [4*`WORD_SIZE -1 : 0] p_t_cpu_i_data,
    output p_i_data_valid,
    output p_mem_ready,
    output [`WORD_SIZE -1: 0] p_fill,
    output [`WORD_SIZE-1:0] p_i_address,
    output [3:0] p_opcode,
    output [5:0] p_func_code,
    output p_branch,
    output [1:0] p_MEM_valid,
    output p_c_i_data_valid,
    output [`WORD_SIZE-1:0] p_EX_rs_data,
    output [`WORD_SIZE-1:0] p_next_A,
    output [63:0] p_rf,
    output [5:0] p_in_addr,
    output [15:0] p_in_writeData,
    output [15:0] p_inc,
    output [15:0] p_next_inc,
    output p_dataStall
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
	assign p_t_cpu_i_data = t_cpu_i_data;
	assign p_i_data_valid = i_data_valid;
	assign p_mem_ready = mem_ready;
	assign p_i_address = i_address;

	// instantiate the unit under test
	cpu UUT (clk, mem_ready, i_readM, i_writeM, i_address, t_cpu_i_data, f_cpu_i_data, i_data_valid, d_readM, d_writeM, d_address, t_cpu_d_data,f_cpu_d_data, d_data_valid, num_inst, output_port,output_valid, is_halted, p_opcode, p_func_code, p_branch, p_MEM_valid, p_c_i_data_valid, p_EX_rs_data, p_next_A, p_rf,p_in_addr, p_in_writeData, p_inc, p_next_inc, p_dataStall);
	Memory NUUT(clk, reset_n, i_readM, i_writeM, i_address, f_cpu_i_data, t_cpu_i_data, i_data_valid, d_readM, d_writeM, d_address, f_cpu_d_data, t_cpu_d_data, d_data_valid, w_mem_data, w_mem_data_valid, mem_ready, p_fill);		
   
endmodule
