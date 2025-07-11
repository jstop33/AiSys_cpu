// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Fri Jul 11 17:00:41 2025
// Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axi_core_0_2_stub.v
// Design      : design_1_axi_core_0_2
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axi_core,Vivado 2023.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(araddr, arready, arvalid, awaddr, awready, awvalid, 
  bready, bresp, bvalid, rdata, rready, rresp, rvalid, wdata, wready, wstrb, wvalid, clk, reset, reset_n, 
  p_w_mem_data, p_w_mem_data_valid, p_state, p_t_cpu_i_data, p_i_data_valid, p_mem_ready, 
  p_fill, p_i_address, p_output_valid, p_output_port, p_opcode, p_func_code, p_branch, 
  p_MEM_valid, p_c_i_data_valid, p_EX_rs_data, p_next_A, p_rf, p_in_addr, p_in_writeData, p_inc, 
  p_next_inc, p_num_inst, p_cpu_rx_valid, p_buffer_decrease, p_x_num_q, p_dataStall)
/* synthesis syn_black_box black_box_pad_pin="araddr[31:0],arready,arvalid,awaddr[31:0],awready,awvalid,bready,bresp[1:0],bvalid,rdata[31:0],rready,rresp[1:0],rvalid,wdata[31:0],wready,wstrb[3:0],wvalid,reset,reset_n,p_w_mem_data[15:0],p_w_mem_data_valid,p_state[2:0],p_t_cpu_i_data[63:0],p_i_data_valid,p_mem_ready,p_fill[15:0],p_i_address[15:0],p_output_valid,p_output_port[15:0],p_opcode[3:0],p_func_code[5:0],p_branch,p_MEM_valid[1:0],p_c_i_data_valid,p_EX_rs_data[15:0],p_next_A[15:0],p_rf[63:0],p_in_addr[5:0],p_in_writeData[15:0],p_inc[15:0],p_next_inc[15:0],p_num_inst[15:0],p_cpu_rx_valid,p_buffer_decrease,p_x_num_q[7:0],p_dataStall" */
/* synthesis syn_force_seq_prim="clk" */;
  output [31:0]araddr;
  input arready;
  output arvalid;
  output [31:0]awaddr;
  input awready;
  output awvalid;
  output bready;
  input [1:0]bresp;
  input bvalid;
  input [31:0]rdata;
  output rready;
  input [1:0]rresp;
  input rvalid;
  output [31:0]wdata;
  input wready;
  output [3:0]wstrb;
  output wvalid;
  input clk /* synthesis syn_isclock = 1 */;
  input reset;
  output reset_n;
  output [15:0]p_w_mem_data;
  output p_w_mem_data_valid;
  output [2:0]p_state;
  output [63:0]p_t_cpu_i_data;
  output p_i_data_valid;
  output p_mem_ready;
  output [15:0]p_fill;
  output [15:0]p_i_address;
  output p_output_valid;
  output [15:0]p_output_port;
  output [3:0]p_opcode;
  output [5:0]p_func_code;
  output p_branch;
  output [1:0]p_MEM_valid;
  output p_c_i_data_valid;
  output [15:0]p_EX_rs_data;
  output [15:0]p_next_A;
  output [63:0]p_rf;
  output [5:0]p_in_addr;
  output [15:0]p_in_writeData;
  output [15:0]p_inc;
  output [15:0]p_next_inc;
  output [15:0]p_num_inst;
  output p_cpu_rx_valid;
  output p_buffer_decrease;
  output [7:0]p_x_num_q;
  output p_dataStall;
endmodule
