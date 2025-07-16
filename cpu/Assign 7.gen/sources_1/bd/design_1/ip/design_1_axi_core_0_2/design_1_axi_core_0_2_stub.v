// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Wed Jul 16 14:35:39 2025
// Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub {/home/jstop33/Desktop/AiSys_cpu/cpu/Assign
//               7.gen/sources_1/bd/design_1/ip/design_1_axi_core_0_2/design_1_axi_core_0_2_stub.v}
// Design      : design_1_axi_core_0_2
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axi_core,Vivado 2023.2" *)
module design_1_axi_core_0_2(araddr, arready, arvalid, awaddr, awready, awvalid, 
  bready, bresp, bvalid, rdata, rready, rresp, rvalid, wdata, wready, wstrb, wvalid, clk, reset, reset_n, 
  p_next_inc, output_port, p_i_address, p_i_data_valid, p_c_i_address, p_c_i_data, p_A, p_B, 
  p_ALUOp, p_addr, p_rf, p_output_valid, p_d_readM, p_c_d_readM, p_hit, p_ls, p_data_bank, p_valid, 
  p_address, queue, p_x_num_q, p_cpu_rx_valid, p_buffer_decrease, p_branch, p_ctrl_is_halted)
/* synthesis syn_black_box black_box_pad_pin="araddr[31:0],arready,arvalid,awaddr[31:0],awready,awvalid,bready,bresp[1:0],bvalid,rdata[31:0],rready,rresp[1:0],rvalid,wdata[31:0],wready,wstrb[3:0],wvalid,reset,reset_n,p_next_inc[15:0],output_port[15:0],p_i_address[15:0],p_i_data_valid,p_c_i_address[15:0],p_c_i_data[15:0],p_A[15:0],p_B[15:0],p_ALUOp[15:0],p_addr[5:0],p_rf[63:0],p_output_valid,p_d_readM,p_c_d_readM,p_hit,p_ls[1:0],p_data_bank[255:0],p_valid[3:0],p_address[15:0],queue[159:0],p_x_num_q[7:0],p_cpu_rx_valid,p_buffer_decrease,p_branch,p_ctrl_is_halted" */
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
  output [15:0]p_next_inc;
  output [15:0]output_port;
  output [15:0]p_i_address;
  output p_i_data_valid;
  output [15:0]p_c_i_address;
  output [15:0]p_c_i_data;
  output [15:0]p_A;
  output [15:0]p_B;
  output [15:0]p_ALUOp;
  output [5:0]p_addr;
  output [63:0]p_rf;
  output p_output_valid;
  output p_d_readM;
  output p_c_d_readM;
  output p_hit;
  output [1:0]p_ls;
  output [255:0]p_data_bank;
  output [3:0]p_valid;
  output [15:0]p_address;
  output [159:0]queue;
  output [7:0]p_x_num_q;
  output p_cpu_rx_valid;
  output p_buffer_decrease;
  output p_branch;
  output p_ctrl_is_halted;
endmodule
