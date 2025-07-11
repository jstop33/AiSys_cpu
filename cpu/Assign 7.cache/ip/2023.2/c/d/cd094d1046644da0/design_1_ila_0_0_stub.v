// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Fri Jul 11 16:10:12 2025
// Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_ila_0_0_stub.v
// Design      : design_1_ila_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ila,Vivado 2023.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(clk, probe0, probe1, probe2, probe3, probe4, probe5, 
  probe6, probe7, probe8, probe9, probe10, probe11, probe12, probe13, probe14, probe15, probe16, probe17, 
  probe18, probe19, probe20, probe21, probe22, probe23, probe24, probe25, probe26, probe27, probe28, 
  probe29)
/* synthesis syn_black_box black_box_pad_pin="probe0[15:0],probe1[0:0],probe2[2:0],probe3[63:0],probe4[0:0],probe5[0:0],probe6[15:0],probe7[15:0],probe8[0:0],probe9[15:0],probe10[3:0],probe11[5:0],probe12[0:0],probe13[1:0],probe14[0:0],probe15[15:0],probe16[15:0],probe17[63:0],probe18[5:0],probe19[15:0],probe20[15:0],probe21[15:0],probe22[15:0],probe23[0:0],probe24[0:0],probe25[7:0],probe26[159:0],probe27[0:0],probe28[15:0],probe29[15:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  input clk /* synthesis syn_isclock = 1 */;
  input [15:0]probe0;
  input [0:0]probe1;
  input [2:0]probe2;
  input [63:0]probe3;
  input [0:0]probe4;
  input [0:0]probe5;
  input [15:0]probe6;
  input [15:0]probe7;
  input [0:0]probe8;
  input [15:0]probe9;
  input [3:0]probe10;
  input [5:0]probe11;
  input [0:0]probe12;
  input [1:0]probe13;
  input [0:0]probe14;
  input [15:0]probe15;
  input [15:0]probe16;
  input [63:0]probe17;
  input [5:0]probe18;
  input [15:0]probe19;
  input [15:0]probe20;
  input [15:0]probe21;
  input [15:0]probe22;
  input [0:0]probe23;
  input [0:0]probe24;
  input [7:0]probe25;
  input [159:0]probe26;
  input [0:0]probe27;
  input [15:0]probe28;
  input [15:0]probe29;
endmodule
