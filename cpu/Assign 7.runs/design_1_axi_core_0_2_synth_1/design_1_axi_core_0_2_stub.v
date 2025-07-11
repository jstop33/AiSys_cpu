// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Fri Jul 11 17:17:18 2025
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
  bready, bresp, bvalid, rdata, rready, rresp, rvalid, wdata, wready, wstrb, wvalid, clk, reset, reset_n)
/* synthesis syn_black_box black_box_pad_pin="araddr[31:0],arready,arvalid,awaddr[31:0],awready,awvalid,bready,bresp[1:0],bvalid,rdata[31:0],rready,rresp[1:0],rvalid,wdata[31:0],wready,wstrb[3:0],wvalid,reset,reset_n" */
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
endmodule
