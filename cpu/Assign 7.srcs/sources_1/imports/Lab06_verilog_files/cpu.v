`timescale 1ns/1ns
`define WORD_SIZE 16    // data and address word size

`include "opcodes.v"

module cpu(
        input Clk, 
        input Reset_N, 

	// Instruction memory interface
        output i_readM, 
        output i_writeM, 
        output [`WORD_SIZE-1:0] i_address, 
        input [4*`WORD_SIZE-1:0] in_i_data, 
        output [4*`WORD_SIZE-1:0] out_i_data, 
        input i_data_valid,

	// Data memory interface
        output d_readM, 
        output d_writeM, 
        output [`WORD_SIZE-1:0] d_address, 
        input [4*`WORD_SIZE-1:0] in_d_data, 
        output [4*`WORD_SIZE-1:0] out_d_data, 
        input d_data_valid,
        
        output [`WORD_SIZE-1:0] num_inst, 
        output [`WORD_SIZE-1:0] output_port, 
        output output_valid,
        output is_halted,      
        output [15:0] p_next_inc,
        
        // probing
        output [15:0] p_c_i_address,
        output [15:0] p_c_i_data,
        output [15:0] p_A,
        output [15:0] p_B,
        output [15:0] p_ALUOp,
        output [5:0] p_addr,
        output [63:0] p_rf,
        
        output p_c_d_readM,
        
        output p_hit,
        output [1:0] p_ls,
        output [16* `WORD_SIZE - 1: 0] p_data_bank,
        output [3:0] p_valid,
        output [`WORD_SIZE-1:0] p_address,
        output p_branch,
        output p_ctrl_is_halted
);
    // Datapath - control Unit
    wire [3:0] opcode;
    wire [5:0] func_code;
    wire isWWD;
    wire [1:0] PCSource;

    wire [4:0] ALUOp;
    wire ALUSrc;
    wire [1:0] RegDest;
    wire [1:0] whichtoReg;
    wire d_MemWrite;
    wire d_MemRead;
    wire RegWrite1;
    wire [1:0] writeReg1;
    wire RegWrite2;
    wire [1:0] writeReg2;
    wire RegWrite3;
    wire [1:0] writeReg3;
    wire [1:0] rs;
    wire [1:0] rt;
    wire dataStall; 
    wire ctrl_is_halted;
    wire branch;
    wire [15:0] c_f_cpu_i_data;
    wire [15:0] c_t_cpu_i_data;
    wire [15:0] c_i_address;
    wire [15:0] c_f_cpu_d_data;
    wire [15:0] c_t_cpu_d_data;
    wire [15:0] c_d_address;
    wire c_d_readM;
    wire c_d_writeM;
    wire c_i_readM;
    wire c_i_writeM;
    wire c_i_data_valid;
    wire c_d_data_valid;
    wire [1:0] IF_valid;
    
    assign p_c_i_address = c_i_address;
    assign p_c_i_data = c_t_cpu_i_data;
    assign p_c_d_readM = c_d_readM;
    assign p_branch = branch;
    assign p_ctrl_is_halted = ctrl_is_halted;
    
    
    
 control_unit Control(

    .opcode(opcode),
    .func_code(func_code),
    .branch(branch),
    .IF_valid(IF_valid),
    
    .ctrl_is_halted(ctrl_is_halted),
    
    .IFflush(IFflush),
    .ALUOperation(ALUOp),
    .ALUSrc(ALUSrc),
    .whichtoReg(whichtoReg),
    .PCSource(PCSource),
    .RegDest(RegDest),
    .RegWrite(RegWrite),
    .d_MemRead(d_MemRead),
    .d_MemWrite(d_MemWrite),
    .isWWD(isWWD)
    );
        
    datapath #(.WORD_SIZE (`WORD_SIZE)) 
        DP (
        .clk(Clk),
        .reset_n (Reset_N),
        .num_inst(num_inst),
        .output_port (output_port),
        .output_valid (output_valid),
        .d_ReadM(c_d_readM),
        .d_WriteM(c_d_writeM),
        .i_ReadM(c_i_readM),
        .i_WriteM(c_i_writeM),
        .is_halted(is_halted),
        
        
        .ctrl_is_halted(ctrl_is_halted),
        
        .IFflush(IFflush),
        .ALUOperation(ALUOp),
        .ALUSrc(ALUSrc),
        .whichtoReg(whichtoReg),
        .PCSource(PCSource),
        .RegDest(RegDest),
        .RegWrite(RegWrite),
        .d_MemRead(d_MemRead),
        .d_MemWrite(d_MemWrite),
        .isWWD(isWWD),

        
        .opcode(opcode),
        .func_code (func_code),
        .branch(branch),
        
        .i_address(c_i_address),
        .in_i_data(c_t_cpu_i_data),
        .out_i_data(c_f_cpu_i_data),
        .i_data_valid(c_i_data_valid),
        .d_address(c_d_address),
        .in_d_data(c_t_cpu_d_data),
        .out_d_data(c_f_cpu_d_data),
        .d_data_valid(c_d_data_valid),
        
        .RegWrite1(RegWrite1),
        .writeReg1(writeReg1),
        .RegWrite2(RegWrite2),
        .writeReg2(writeReg2),
        .RegWrite3(RegWrite3), 
        .writeReg3(writeReg3),
        .rs(rs), 
        .rt(rt),
        
        .dataStall(dataStall),
        .p_next_inc(p_next_inc),
        .c_IF_valid(IF_valid),
        .p_A(p_A),
        .p_B(p_B),
        .p_ALUOp(p_ALUOp),
        .p_addr(p_addr),
        .p_rf(p_rf)
        );    
    datastall_unit 
        DS_UNIT(
        .RegWrite1(RegWrite1),
        .writeReg1(writeReg1),
        .RegWrite2(RegWrite2),
        .writeReg2(writeReg2),
        .RegWrite3(RegWrite3), 
        .writeReg3(writeReg3),
        .rs(rs), 
        .rt(rt),
        .opcode(opcode),
        .func_code(func_code),
        
        .dataStall(dataStall)
        );
    cache 
        I_CACHE(
            .f_cpu_address(c_i_address),
            .f_cpu_Read(c_i_readM),
            .f_cpu_Write(c_i_writeM),
            .clk(Clk),
            .reset_n(Reset_N),
            .t_mem_address(i_address),
            .t_mem_Read(i_readM),
            .t_mem_Write(i_writeM),           
            .f_cpu_data(c_f_cpu_i_data),
            .t_cpu_data(c_t_cpu_i_data),
            .t_cpu_data_valid(c_i_data_valid),
            .f_mem_data(in_i_data),   
            .t_mem_data(out_i_data),  
            .mem_data_valid(i_data_valid)
        );
    cache 
        D_CACHE(
            .f_cpu_address(c_d_address),
            .f_cpu_Read(c_d_readM),
            .f_cpu_Write(c_d_writeM),
            .clk(Clk),
            .reset_n(Reset_N),
            .t_mem_address(d_address),
            .t_mem_Read(d_readM),
            .t_mem_Write(d_writeM),
            
            .f_cpu_data(c_f_cpu_d_data),
            .t_cpu_data(c_t_cpu_d_data),
            .t_cpu_data_valid(c_d_data_valid),
            .f_mem_data(in_d_data),   
            .t_mem_data(out_d_data),   
            .mem_data_valid(d_data_valid),
            .p_hit(p_hit),
            .p_ls(p_ls),
            .p_data_bank(p_data_bank),
            .p_valid(p_valid),
            .p_address(p_address)
        );
endmodule
