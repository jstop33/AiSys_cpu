// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Fri Jul 11 17:17:18 2025
// Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axi_core_0_2_sim_netlist.v
// Design      : design_1_axi_core_0_2
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core
   (wdata,
    arvalid,
    rready,
    wvalid,
    awvalid,
    araddr,
    reset,
    clk,
    arready,
    rresp,
    bvalid,
    bresp,
    awready,
    wready,
    rvalid,
    rdata);
  output [0:0]wdata;
  output arvalid;
  output rready;
  output wvalid;
  output awvalid;
  output [0:0]araddr;
  input reset;
  input clk;
  input arready;
  input [1:0]rresp;
  input bvalid;
  input [1:0]bresp;
  input awready;
  input wready;
  input rvalid;
  input [1:0]rdata;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_10_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire \FSM_sequential_state[2]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_7_n_0 ;
  wire \FSM_sequential_state[2]_i_8_n_0 ;
  wire \FSM_sequential_state[2]_i_9_n_0 ;
  wire [0:0]araddr;
  wire arready;
  wire arvalid;
  wire awready;
  wire awvalid;
  wire [1:0]bresp;
  wire bvalid;
  wire clk;
  wire concat;
  wire concat_i_1_n_0;
  wire next_w_mem_data_valid;
  wire [15:0]num_of_read;
  wire \num_of_read[0]_i_1_n_0 ;
  wire \num_of_read[10]_i_1_n_0 ;
  wire \num_of_read[11]_i_1_n_0 ;
  wire \num_of_read[12]_i_1_n_0 ;
  wire \num_of_read[13]_i_1_n_0 ;
  wire \num_of_read[14]_i_1_n_0 ;
  wire \num_of_read[15]_i_2_n_0 ;
  wire \num_of_read[15]_i_3_n_0 ;
  wire \num_of_read[15]_i_4_n_0 ;
  wire \num_of_read[15]_i_5_n_0 ;
  wire \num_of_read[15]_i_6_n_0 ;
  wire \num_of_read[15]_i_7_n_0 ;
  wire \num_of_read[1]_i_1_n_0 ;
  wire \num_of_read[2]_i_1_n_0 ;
  wire \num_of_read[3]_i_1_n_0 ;
  wire \num_of_read[4]_i_1_n_0 ;
  wire \num_of_read[5]_i_1_n_0 ;
  wire \num_of_read[6]_i_1_n_0 ;
  wire \num_of_read[7]_i_1_n_0 ;
  wire \num_of_read[8]_i_1_n_0 ;
  wire \num_of_read[9]_i_1_n_0 ;
  wire \num_of_read_reg[12]_i_2_n_0 ;
  wire \num_of_read_reg[12]_i_2_n_1 ;
  wire \num_of_read_reg[12]_i_2_n_2 ;
  wire \num_of_read_reg[12]_i_2_n_3 ;
  wire \num_of_read_reg[12]_i_2_n_4 ;
  wire \num_of_read_reg[12]_i_2_n_5 ;
  wire \num_of_read_reg[12]_i_2_n_6 ;
  wire \num_of_read_reg[12]_i_2_n_7 ;
  wire \num_of_read_reg[15]_i_8_n_2 ;
  wire \num_of_read_reg[15]_i_8_n_3 ;
  wire \num_of_read_reg[15]_i_8_n_5 ;
  wire \num_of_read_reg[15]_i_8_n_6 ;
  wire \num_of_read_reg[15]_i_8_n_7 ;
  wire \num_of_read_reg[4]_i_2_n_0 ;
  wire \num_of_read_reg[4]_i_2_n_1 ;
  wire \num_of_read_reg[4]_i_2_n_2 ;
  wire \num_of_read_reg[4]_i_2_n_3 ;
  wire \num_of_read_reg[4]_i_2_n_4 ;
  wire \num_of_read_reg[4]_i_2_n_5 ;
  wire \num_of_read_reg[4]_i_2_n_6 ;
  wire \num_of_read_reg[4]_i_2_n_7 ;
  wire \num_of_read_reg[8]_i_2_n_0 ;
  wire \num_of_read_reg[8]_i_2_n_1 ;
  wire \num_of_read_reg[8]_i_2_n_2 ;
  wire \num_of_read_reg[8]_i_2_n_3 ;
  wire \num_of_read_reg[8]_i_2_n_4 ;
  wire \num_of_read_reg[8]_i_2_n_5 ;
  wire \num_of_read_reg[8]_i_2_n_6 ;
  wire \num_of_read_reg[8]_i_2_n_7 ;
  wire [1:0]rdata;
  wire reset;
  wire rready;
  wire [1:0]rresp;
  wire rvalid;
  wire [2:0]state;
  wire [0:0]wdata;
  wire wready;
  wire wvalid;
  wire wvalid_INST_0_i_1_n_0;
  wire wvalid_INST_0_i_2_n_0;
  wire \x_data_reg[0][15]_i_1_n_0 ;
  wire \x_data_reg[0][15]_i_2_n_0 ;
  wire \x_data_reg_reg[1][15]_srl22_n_0 ;
  wire \x_data_reg_reg[23][15]_srl32_n_1 ;
  wire [7:0]x_num_q;
  wire \x_num_q[3]_i_2_n_0 ;
  wire \x_num_q[3]_i_3_n_0 ;
  wire \x_num_q[3]_i_4_n_0 ;
  wire \x_num_q[3]_i_5_n_0 ;
  wire \x_num_q[3]_i_6_n_0 ;
  wire \x_num_q[7]_i_2_n_0 ;
  wire \x_num_q[7]_i_3_n_0 ;
  wire \x_num_q[7]_i_4_n_0 ;
  wire \x_num_q[7]_i_5_n_0 ;
  wire \x_num_q_reg[3]_i_1_n_0 ;
  wire \x_num_q_reg[3]_i_1_n_1 ;
  wire \x_num_q_reg[3]_i_1_n_2 ;
  wire \x_num_q_reg[3]_i_1_n_3 ;
  wire \x_num_q_reg[3]_i_1_n_4 ;
  wire \x_num_q_reg[3]_i_1_n_5 ;
  wire \x_num_q_reg[3]_i_1_n_6 ;
  wire \x_num_q_reg[3]_i_1_n_7 ;
  wire \x_num_q_reg[7]_i_1_n_1 ;
  wire \x_num_q_reg[7]_i_1_n_2 ;
  wire \x_num_q_reg[7]_i_1_n_3 ;
  wire \x_num_q_reg[7]_i_1_n_4 ;
  wire \x_num_q_reg[7]_i_1_n_5 ;
  wire \x_num_q_reg[7]_i_1_n_6 ;
  wire \x_num_q_reg[7]_i_1_n_7 ;
  wire [3:2]\NLW_num_of_read_reg[15]_i_8_CO_UNCONNECTED ;
  wire [3:3]\NLW_num_of_read_reg[15]_i_8_O_UNCONNECTED ;
  wire \NLW_x_data_reg_reg[1][15]_srl22_Q31_UNCONNECTED ;
  wire \NLW_x_data_reg_reg[23][15]_srl32_Q_UNCONNECTED ;
  wire [3:3]\NLW_x_num_q_reg[7]_i_1_CO_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h00FFDF00)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state[2]),
        .I1(arready),
        .I2(state[1]),
        .I3(\FSM_sequential_state[2]_i_3_n_0 ),
        .I4(state[0]),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(\FSM_sequential_state[1]_i_2_n_0 ),
        .I1(\FSM_sequential_state[1]_i_3_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(state[1]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h3C3C3C0CB0B0B0B0)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(arready),
        .I1(state[2]),
        .I2(state[1]),
        .I3(rresp[0]),
        .I4(rresp[1]),
        .I5(state[0]),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hC8CFC8C800000000)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(rdata[1]),
        .I1(state[2]),
        .I2(\num_of_read[15]_i_3_n_0 ),
        .I3(state[1]),
        .I4(rdata[0]),
        .I5(state[0]),
        .O(\FSM_sequential_state[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFCFFFFFA0A00000)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(state[0]),
        .I2(state[1]),
        .I3(arready),
        .I4(\FSM_sequential_state[2]_i_3_n_0 ),
        .I5(state[2]),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h8A8ACF00)) 
    \FSM_sequential_state[2]_i_10 
       (.I0(rvalid),
        .I1(state[1]),
        .I2(state[2]),
        .I3(arready),
        .I4(state[0]),
        .O(\FSM_sequential_state[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(\num_of_read[15]_i_3_n_0 ),
        .I1(state[0]),
        .I2(\FSM_sequential_state[2]_i_4_n_0 ),
        .I3(\FSM_sequential_state[2]_i_5_n_0 ),
        .I4(\FSM_sequential_state[2]_i_6_n_0 ),
        .I5(\FSM_sequential_state[2]_i_7_n_0 ),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFA8)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(\FSM_sequential_state[2]_i_8_n_0 ),
        .I1(wvalid_INST_0_i_2_n_0),
        .I2(\FSM_sequential_state[2]_i_9_n_0 ),
        .I3(\x_data_reg[0][15]_i_2_n_0 ),
        .I4(\FSM_sequential_state[2]_i_10_n_0 ),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000100000000)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(num_of_read[11]),
        .I1(num_of_read[12]),
        .I2(num_of_read[13]),
        .I3(num_of_read[14]),
        .I4(num_of_read[15]),
        .I5(concat),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(num_of_read[1]),
        .I1(num_of_read[2]),
        .I2(num_of_read[0]),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0400)) 
    \FSM_sequential_state[2]_i_6 
       (.I0(num_of_read[5]),
        .I1(num_of_read[6]),
        .I2(num_of_read[3]),
        .I3(num_of_read[4]),
        .O(\FSM_sequential_state[2]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h0100)) 
    \FSM_sequential_state[2]_i_7 
       (.I0(num_of_read[10]),
        .I1(num_of_read[9]),
        .I2(num_of_read[8]),
        .I3(num_of_read[7]),
        .O(\FSM_sequential_state[2]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \FSM_sequential_state[2]_i_8 
       (.I0(state[0]),
        .I1(awready),
        .I2(wready),
        .I3(state[2]),
        .I4(state[1]),
        .O(\FSM_sequential_state[2]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_9 
       (.I0(x_num_q[7]),
        .I1(x_num_q[6]),
        .I2(x_num_q[2]),
        .I3(x_num_q[1]),
        .O(\FSM_sequential_state[2]_i_9_n_0 ));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]),
        .R(reset));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]),
        .R(reset));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state[2]),
        .R(reset));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \araddr[3]_INST_0 
       (.I0(state[2]),
        .I1(state[1]),
        .O(araddr));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    arvalid_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(arvalid));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h2)) 
    bready_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .O(awvalid));
  LUT6 #(
    .INIT(64'hFFFFBFFF00004000)) 
    concat_i_1
       (.I0(\num_of_read[15]_i_3_n_0 ),
        .I1(state[0]),
        .I2(rvalid),
        .I3(state[1]),
        .I4(state[2]),
        .I5(concat),
        .O(concat_i_1_n_0));
  FDRE concat_reg
       (.C(clk),
        .CE(1'b1),
        .D(concat_i_1_n_0),
        .Q(concat),
        .R(reset));
  LUT5 #(
    .INIT(32'h0000FFFE)) 
    \num_of_read[0]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(num_of_read[0]),
        .O(\num_of_read[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[10]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[12]_i_2_n_6 ),
        .O(\num_of_read[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[11]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[12]_i_2_n_5 ),
        .O(\num_of_read[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[12]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[12]_i_2_n_4 ),
        .O(\num_of_read[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[13]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[15]_i_8_n_7 ),
        .O(\num_of_read[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[14]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[15]_i_8_n_6 ),
        .O(\num_of_read[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0400000000000000)) 
    \num_of_read[15]_i_1 
       (.I0(\num_of_read[15]_i_3_n_0 ),
        .I1(concat),
        .I2(state[2]),
        .I3(state[1]),
        .I4(rvalid),
        .I5(state[0]),
        .O(next_w_mem_data_valid));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[15]_i_2 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[15]_i_8_n_5 ),
        .O(\num_of_read[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \num_of_read[15]_i_3 
       (.I0(rresp[1]),
        .I1(rresp[0]),
        .O(\num_of_read[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \num_of_read[15]_i_4 
       (.I0(num_of_read[12]),
        .I1(num_of_read[5]),
        .I2(num_of_read[11]),
        .I3(num_of_read[10]),
        .O(\num_of_read[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \num_of_read[15]_i_5 
       (.I0(num_of_read[15]),
        .I1(num_of_read[1]),
        .I2(num_of_read[13]),
        .I3(num_of_read[3]),
        .O(\num_of_read[15]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \num_of_read[15]_i_6 
       (.I0(num_of_read[2]),
        .I1(num_of_read[4]),
        .I2(num_of_read[7]),
        .I3(num_of_read[0]),
        .O(\num_of_read[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFEF)) 
    \num_of_read[15]_i_7 
       (.I0(num_of_read[8]),
        .I1(num_of_read[9]),
        .I2(num_of_read[6]),
        .I3(num_of_read[14]),
        .O(\num_of_read[15]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[1]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[4]_i_2_n_7 ),
        .O(\num_of_read[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[2]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[4]_i_2_n_6 ),
        .O(\num_of_read[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[3]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[4]_i_2_n_5 ),
        .O(\num_of_read[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[4]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[4]_i_2_n_4 ),
        .O(\num_of_read[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[5]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[8]_i_2_n_7 ),
        .O(\num_of_read[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[6]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[8]_i_2_n_6 ),
        .O(\num_of_read[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[7]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[8]_i_2_n_5 ),
        .O(\num_of_read[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[8]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[8]_i_2_n_4 ),
        .O(\num_of_read[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0000)) 
    \num_of_read[9]_i_1 
       (.I0(\num_of_read[15]_i_4_n_0 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .I2(\num_of_read[15]_i_6_n_0 ),
        .I3(\num_of_read[15]_i_7_n_0 ),
        .I4(\num_of_read_reg[12]_i_2_n_7 ),
        .O(\num_of_read[9]_i_1_n_0 ));
  FDRE \num_of_read_reg[0] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[0]_i_1_n_0 ),
        .Q(num_of_read[0]),
        .R(reset));
  FDRE \num_of_read_reg[10] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[10]_i_1_n_0 ),
        .Q(num_of_read[10]),
        .R(reset));
  FDRE \num_of_read_reg[11] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[11]_i_1_n_0 ),
        .Q(num_of_read[11]),
        .R(reset));
  FDRE \num_of_read_reg[12] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[12]_i_1_n_0 ),
        .Q(num_of_read[12]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \num_of_read_reg[12]_i_2 
       (.CI(\num_of_read_reg[8]_i_2_n_0 ),
        .CO({\num_of_read_reg[12]_i_2_n_0 ,\num_of_read_reg[12]_i_2_n_1 ,\num_of_read_reg[12]_i_2_n_2 ,\num_of_read_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\num_of_read_reg[12]_i_2_n_4 ,\num_of_read_reg[12]_i_2_n_5 ,\num_of_read_reg[12]_i_2_n_6 ,\num_of_read_reg[12]_i_2_n_7 }),
        .S(num_of_read[12:9]));
  FDRE \num_of_read_reg[13] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[13]_i_1_n_0 ),
        .Q(num_of_read[13]),
        .R(reset));
  FDRE \num_of_read_reg[14] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[14]_i_1_n_0 ),
        .Q(num_of_read[14]),
        .R(reset));
  FDRE \num_of_read_reg[15] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[15]_i_2_n_0 ),
        .Q(num_of_read[15]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \num_of_read_reg[15]_i_8 
       (.CI(\num_of_read_reg[12]_i_2_n_0 ),
        .CO({\NLW_num_of_read_reg[15]_i_8_CO_UNCONNECTED [3:2],\num_of_read_reg[15]_i_8_n_2 ,\num_of_read_reg[15]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_num_of_read_reg[15]_i_8_O_UNCONNECTED [3],\num_of_read_reg[15]_i_8_n_5 ,\num_of_read_reg[15]_i_8_n_6 ,\num_of_read_reg[15]_i_8_n_7 }),
        .S({1'b0,num_of_read[15:13]}));
  FDRE \num_of_read_reg[1] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[1]_i_1_n_0 ),
        .Q(num_of_read[1]),
        .R(reset));
  FDRE \num_of_read_reg[2] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[2]_i_1_n_0 ),
        .Q(num_of_read[2]),
        .R(reset));
  FDRE \num_of_read_reg[3] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[3]_i_1_n_0 ),
        .Q(num_of_read[3]),
        .R(reset));
  FDRE \num_of_read_reg[4] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[4]_i_1_n_0 ),
        .Q(num_of_read[4]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \num_of_read_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\num_of_read_reg[4]_i_2_n_0 ,\num_of_read_reg[4]_i_2_n_1 ,\num_of_read_reg[4]_i_2_n_2 ,\num_of_read_reg[4]_i_2_n_3 }),
        .CYINIT(num_of_read[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\num_of_read_reg[4]_i_2_n_4 ,\num_of_read_reg[4]_i_2_n_5 ,\num_of_read_reg[4]_i_2_n_6 ,\num_of_read_reg[4]_i_2_n_7 }),
        .S(num_of_read[4:1]));
  FDRE \num_of_read_reg[5] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[5]_i_1_n_0 ),
        .Q(num_of_read[5]),
        .R(reset));
  FDRE \num_of_read_reg[6] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[6]_i_1_n_0 ),
        .Q(num_of_read[6]),
        .R(reset));
  FDRE \num_of_read_reg[7] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[7]_i_1_n_0 ),
        .Q(num_of_read[7]),
        .R(reset));
  FDRE \num_of_read_reg[8] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[8]_i_1_n_0 ),
        .Q(num_of_read[8]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \num_of_read_reg[8]_i_2 
       (.CI(\num_of_read_reg[4]_i_2_n_0 ),
        .CO({\num_of_read_reg[8]_i_2_n_0 ,\num_of_read_reg[8]_i_2_n_1 ,\num_of_read_reg[8]_i_2_n_2 ,\num_of_read_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\num_of_read_reg[8]_i_2_n_4 ,\num_of_read_reg[8]_i_2_n_5 ,\num_of_read_reg[8]_i_2_n_6 ,\num_of_read_reg[8]_i_2_n_7 }),
        .S(num_of_read[8:5]));
  FDRE \num_of_read_reg[9] 
       (.C(clk),
        .CE(next_w_mem_data_valid),
        .D(\num_of_read[9]_i_1_n_0 ),
        .Q(num_of_read[9]),
        .R(reset));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hD0)) 
    rready_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(rready));
  LUT3 #(
    .INIT(8'h08)) 
    wvalid_INST_0
       (.I0(wvalid_INST_0_i_1_n_0),
        .I1(state[2]),
        .I2(state[1]),
        .O(wvalid));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    wvalid_INST_0_i_1
       (.I0(x_num_q[1]),
        .I1(x_num_q[2]),
        .I2(x_num_q[6]),
        .I3(x_num_q[7]),
        .I4(wvalid_INST_0_i_2_n_0),
        .O(wvalid_INST_0_i_1_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    wvalid_INST_0_i_2
       (.I0(x_num_q[3]),
        .I1(x_num_q[0]),
        .I2(x_num_q[4]),
        .I3(x_num_q[5]),
        .O(wvalid_INST_0_i_2_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    \x_data_reg[0][15]_i_1 
       (.I0(\x_data_reg[0][15]_i_2_n_0 ),
        .I1(reset),
        .O(\x_data_reg[0][15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000010000000)) 
    \x_data_reg[0][15]_i_2 
       (.I0(bresp[0]),
        .I1(bresp[1]),
        .I2(state[0]),
        .I3(bvalid),
        .I4(state[2]),
        .I5(state[1]),
        .O(\x_data_reg[0][15]_i_2_n_0 ));
  FDRE \x_data_reg_reg[0][15] 
       (.C(clk),
        .CE(\x_data_reg[0][15]_i_1_n_0 ),
        .D(\x_data_reg_reg[1][15]_srl22_n_0 ),
        .Q(wdata),
        .R(1'b0));
  SRLC32E \x_data_reg_reg[1][15]_srl22 
       (.A({1'b1,1'b0,1'b1,1'b0,1'b1}),
        .CE(\x_data_reg[0][15]_i_1_n_0 ),
        .CLK(clk),
        .D(\x_data_reg_reg[23][15]_srl32_n_1 ),
        .Q(\x_data_reg_reg[1][15]_srl22_n_0 ),
        .Q31(\NLW_x_data_reg_reg[1][15]_srl22_Q31_UNCONNECTED ));
  SRLC32E \x_data_reg_reg[23][15]_srl32 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CE(\x_data_reg[0][15]_i_1_n_0 ),
        .CLK(clk),
        .D(1'b0),
        .Q(\NLW_x_data_reg_reg[23][15]_srl32_Q_UNCONNECTED ),
        .Q31(\x_data_reg_reg[23][15]_srl32_n_1 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFBFFF)) 
    \x_num_q[3]_i_2 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(bvalid),
        .I3(state[0]),
        .I4(bresp[1]),
        .I5(bresp[0]),
        .O(\x_num_q[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[3]_i_3 
       (.I0(x_num_q[2]),
        .I1(x_num_q[3]),
        .O(\x_num_q[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[3]_i_4 
       (.I0(x_num_q[1]),
        .I1(x_num_q[2]),
        .O(\x_num_q[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_num_q[3]_i_5 
       (.I0(\x_data_reg[0][15]_i_2_n_0 ),
        .I1(x_num_q[1]),
        .O(\x_num_q[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_num_q[3]_i_6 
       (.I0(\x_data_reg[0][15]_i_2_n_0 ),
        .I1(x_num_q[0]),
        .O(\x_num_q[3]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_2 
       (.I0(x_num_q[7]),
        .I1(x_num_q[6]),
        .O(\x_num_q[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_3 
       (.I0(x_num_q[5]),
        .I1(x_num_q[6]),
        .O(\x_num_q[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_4 
       (.I0(x_num_q[4]),
        .I1(x_num_q[5]),
        .O(\x_num_q[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_5 
       (.I0(x_num_q[3]),
        .I1(x_num_q[4]),
        .O(\x_num_q[7]_i_5_n_0 ));
  FDRE \x_num_q_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_7 ),
        .Q(x_num_q[0]),
        .R(reset));
  FDRE \x_num_q_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_6 ),
        .Q(x_num_q[1]),
        .R(reset));
  FDRE \x_num_q_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_5 ),
        .Q(x_num_q[2]),
        .R(reset));
  FDRE \x_num_q_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_4 ),
        .Q(x_num_q[3]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \x_num_q_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\x_num_q_reg[3]_i_1_n_0 ,\x_num_q_reg[3]_i_1_n_1 ,\x_num_q_reg[3]_i_1_n_2 ,\x_num_q_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({x_num_q[2:1],\x_num_q[3]_i_2_n_0 ,x_num_q[0]}),
        .O({\x_num_q_reg[3]_i_1_n_4 ,\x_num_q_reg[3]_i_1_n_5 ,\x_num_q_reg[3]_i_1_n_6 ,\x_num_q_reg[3]_i_1_n_7 }),
        .S({\x_num_q[3]_i_3_n_0 ,\x_num_q[3]_i_4_n_0 ,\x_num_q[3]_i_5_n_0 ,\x_num_q[3]_i_6_n_0 }));
  FDRE \x_num_q_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_7 ),
        .Q(x_num_q[4]),
        .R(reset));
  FDRE \x_num_q_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_6 ),
        .Q(x_num_q[5]),
        .R(reset));
  FDRE \x_num_q_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_5 ),
        .Q(x_num_q[6]),
        .R(reset));
  FDRE \x_num_q_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_4 ),
        .Q(x_num_q[7]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \x_num_q_reg[7]_i_1 
       (.CI(\x_num_q_reg[3]_i_1_n_0 ),
        .CO({\NLW_x_num_q_reg[7]_i_1_CO_UNCONNECTED [3],\x_num_q_reg[7]_i_1_n_1 ,\x_num_q_reg[7]_i_1_n_2 ,\x_num_q_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,x_num_q[5:3]}),
        .O({\x_num_q_reg[7]_i_1_n_4 ,\x_num_q_reg[7]_i_1_n_5 ,\x_num_q_reg[7]_i_1_n_6 ,\x_num_q_reg[7]_i_1_n_7 }),
        .S({\x_num_q[7]_i_2_n_0 ,\x_num_q[7]_i_3_n_0 ,\x_num_q[7]_i_4_n_0 ,\x_num_q[7]_i_5_n_0 }));
endmodule

(* CHECK_LICENSE_TYPE = "design_1_axi_core_0_2,axi_core,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "axi_core,Vivado 2023.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (araddr,
    arready,
    arvalid,
    awaddr,
    awready,
    awvalid,
    bready,
    bresp,
    bvalid,
    rdata,
    rready,
    rresp,
    rvalid,
    wdata,
    wready,
    wstrb,
    wvalid,
    clk,
    reset,
    reset_n);
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARADDR" *) output [31:0]araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARREADY" *) input arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARVALID" *) output arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWADDR" *) output [31:0]awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWREADY" *) input awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWVALID" *) output awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BREADY" *) output bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BRESP" *) input [1:0]bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BVALID" *) input bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RDATA" *) input [31:0]rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RREADY" *) output rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RRESP" *) input [1:0]rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RVALID" *) input rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WDATA" *) output [31:0]wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WREADY" *) input wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WSTRB" *) output [3:0]wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interface_aximm, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_clk_0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) output wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_aximm, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output reset_n;

  wire \<const0> ;
  wire \<const1> ;
  wire [3:3]\^araddr ;
  wire arready;
  wire arvalid;
  wire awready;
  wire awvalid;
  wire [1:0]bresp;
  wire bvalid;
  wire clk;
  wire [31:0]rdata;
  wire reset;
  wire reset_n;
  wire rready;
  wire [1:0]rresp;
  wire rvalid;
  wire [14:14]\^wdata ;
  wire wready;
  wire wvalid;

  assign araddr[31] = \<const0> ;
  assign araddr[30] = \<const1> ;
  assign araddr[29] = \<const0> ;
  assign araddr[28] = \<const0> ;
  assign araddr[27] = \<const0> ;
  assign araddr[26] = \<const0> ;
  assign araddr[25] = \<const0> ;
  assign araddr[24] = \<const0> ;
  assign araddr[23] = \<const0> ;
  assign araddr[22] = \<const1> ;
  assign araddr[21] = \<const1> ;
  assign araddr[20] = \<const0> ;
  assign araddr[19] = \<const0> ;
  assign araddr[18] = \<const0> ;
  assign araddr[17] = \<const0> ;
  assign araddr[16] = \<const0> ;
  assign araddr[15] = \<const0> ;
  assign araddr[14] = \<const0> ;
  assign araddr[13] = \<const0> ;
  assign araddr[12] = \<const0> ;
  assign araddr[11] = \<const0> ;
  assign araddr[10] = \<const0> ;
  assign araddr[9] = \<const0> ;
  assign araddr[8] = \<const0> ;
  assign araddr[7] = \<const0> ;
  assign araddr[6] = \<const0> ;
  assign araddr[5] = \<const0> ;
  assign araddr[4] = \<const0> ;
  assign araddr[3] = \^araddr [3];
  assign araddr[2] = \<const0> ;
  assign araddr[1] = \<const0> ;
  assign araddr[0] = \<const0> ;
  assign awaddr[31] = \<const0> ;
  assign awaddr[30] = \<const1> ;
  assign awaddr[29] = \<const0> ;
  assign awaddr[28] = \<const0> ;
  assign awaddr[27] = \<const0> ;
  assign awaddr[26] = \<const0> ;
  assign awaddr[25] = \<const0> ;
  assign awaddr[24] = \<const0> ;
  assign awaddr[23] = \<const0> ;
  assign awaddr[22] = \<const1> ;
  assign awaddr[21] = \<const1> ;
  assign awaddr[20] = \<const0> ;
  assign awaddr[19] = \<const0> ;
  assign awaddr[18] = \<const0> ;
  assign awaddr[17] = \<const0> ;
  assign awaddr[16] = \<const0> ;
  assign awaddr[15] = \<const0> ;
  assign awaddr[14] = \<const0> ;
  assign awaddr[13] = \<const0> ;
  assign awaddr[12] = \<const0> ;
  assign awaddr[11] = \<const0> ;
  assign awaddr[10] = \<const0> ;
  assign awaddr[9] = \<const0> ;
  assign awaddr[8] = \<const0> ;
  assign awaddr[7] = \<const0> ;
  assign awaddr[6] = \<const0> ;
  assign awaddr[5] = \<const0> ;
  assign awaddr[4] = \<const0> ;
  assign awaddr[3] = \<const0> ;
  assign awaddr[2] = \<const1> ;
  assign awaddr[1] = \<const0> ;
  assign awaddr[0] = \<const0> ;
  assign bready = awvalid;
  assign wdata[31] = \<const0> ;
  assign wdata[30] = \<const0> ;
  assign wdata[29] = \<const0> ;
  assign wdata[28] = \<const0> ;
  assign wdata[27] = \<const0> ;
  assign wdata[26] = \<const0> ;
  assign wdata[25] = \<const0> ;
  assign wdata[24] = \<const0> ;
  assign wdata[23] = \<const0> ;
  assign wdata[22] = \<const0> ;
  assign wdata[21] = \<const0> ;
  assign wdata[20] = \<const0> ;
  assign wdata[19] = \<const0> ;
  assign wdata[18] = \<const0> ;
  assign wdata[17] = \<const0> ;
  assign wdata[16] = \<const0> ;
  assign wdata[15] = \^wdata [14];
  assign wdata[14] = \^wdata [14];
  assign wdata[13] = \^wdata [14];
  assign wdata[12] = \^wdata [14];
  assign wdata[11] = \^wdata [14];
  assign wdata[10] = \^wdata [14];
  assign wdata[9] = \^wdata [14];
  assign wdata[8] = \^wdata [14];
  assign wdata[7] = \^wdata [14];
  assign wdata[6] = \^wdata [14];
  assign wdata[5] = \^wdata [14];
  assign wdata[4] = \^wdata [14];
  assign wdata[3] = \^wdata [14];
  assign wdata[2] = \^wdata [14];
  assign wdata[1] = \^wdata [14];
  assign wdata[0] = \^wdata [14];
  assign wstrb[3] = \<const1> ;
  assign wstrb[2] = \<const1> ;
  assign wstrb[1] = \<const1> ;
  assign wstrb[0] = \<const1> ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core inst
       (.araddr(\^araddr ),
        .arready(arready),
        .arvalid(arvalid),
        .awready(awready),
        .awvalid(awvalid),
        .bresp(bresp),
        .bvalid(bvalid),
        .clk(clk),
        .rdata({rdata[3],rdata[0]}),
        .reset(reset),
        .rready(rready),
        .rresp(rresp),
        .rvalid(rvalid),
        .wdata(\^wdata ),
        .wready(wready),
        .wvalid(wvalid));
  LUT1 #(
    .INIT(2'h1)) 
    reset_n_INST_0
       (.I0(reset),
        .O(reset_n));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
