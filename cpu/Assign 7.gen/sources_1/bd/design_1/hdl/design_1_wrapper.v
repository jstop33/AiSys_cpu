//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
//Date        : Fri Jul 18 10:44:33 2025
//Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (clk_0,
    clk_ref_i,
    reset_0,
    rx_0,
    sys_clk_i,
    tx_0);
  input clk_0;
  input clk_ref_i;
  input reset_0;
  input rx_0;
  input sys_clk_i;
  output tx_0;

  wire clk_0;
  wire clk_ref_i;
  wire reset_0;
  wire rx_0;
  wire sys_clk_i;
  wire tx_0;

  design_1 design_1_i
       (.clk_0(clk_0),
        .clk_ref_i(clk_ref_i),
        .reset_0(reset_0),
        .rx_0(rx_0),
        .sys_clk_i(sys_clk_i),
        .tx_0(tx_0));
endmodule
