// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2025 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:axi_core:1.0
// IP Revision: 1

(* X_CORE_INFO = "axi_core,Vivado 2023.2" *)
(* CHECK_LICENSE_TYPE = "design_1_axi_core_0_2,axi_core,{}" *)
(* CORE_GENERATION_INFO = "design_1_axi_core_0_2,axi_core,{x_ipProduct=Vivado 2023.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=axi_core,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,READ_STAT_ADDR_Rx=000,READ_STAT_DATA_Rx=001,INPUT_ADDR=010,INPUT_DATA=011,IDLE=100,TRANSMITTING=101,READ_STAT_ADDR=110,READ_STAT_DATA=111}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_1_axi_core_0_2 (
  araddr,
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
  reset_n,
  p_w_mem_data,
  p_w_mem_data_valid,
  p_state,
  p_t_cpu_i_data,
  p_i_data_valid,
  p_mem_ready,
  p_fill,
  p_i_address,
  p_output_valid,
  p_output_port,
  p_opcode,
  p_func_code,
  p_branch,
  p_MEM_valid,
  p_c_i_data_valid,
  p_EX_rs_data,
  p_next_A,
  p_rf,
  p_in_addr,
  p_in_writeData,
  p_inc,
  p_next_inc,
  p_num_inst,
  p_cpu_rx_valid,
  p_buffer_decrease,
  p_x_num_q,
  p_dataStall
);

(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARADDR" *)
output wire [31 : 0] araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARREADY" *)
input wire arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARVALID" *)
output wire arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWADDR" *)
output wire [31 : 0] awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWREADY" *)
input wire awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWVALID" *)
output wire awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BREADY" *)
output wire bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BRESP" *)
input wire [1 : 0] bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BVALID" *)
input wire bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RDATA" *)
input wire [31 : 0] rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RREADY" *)
output wire rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RRESP" *)
input wire [1 : 0] rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RVALID" *)
input wire rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WDATA" *)
output wire [31 : 0] wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WREADY" *)
input wire wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WSTRB" *)
output wire [3 : 0] wstrb;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interface_aximm, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_clk_0, NUM_READ_THREADS 1, NUM_WRITE_THRE\
ADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WVALID" *)
output wire wvalid;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_aximm, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
input wire clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *)
input wire reset;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *)
output wire reset_n;
output wire [15 : 0] p_w_mem_data;
output wire p_w_mem_data_valid;
output wire [2 : 0] p_state;
output wire [63 : 0] p_t_cpu_i_data;
output wire p_i_data_valid;
output wire p_mem_ready;
output wire [15 : 0] p_fill;
output wire [15 : 0] p_i_address;
output wire p_output_valid;
output wire [15 : 0] p_output_port;
output wire [3 : 0] p_opcode;
output wire [5 : 0] p_func_code;
output wire p_branch;
output wire [1 : 0] p_MEM_valid;
output wire p_c_i_data_valid;
output wire [15 : 0] p_EX_rs_data;
output wire [15 : 0] p_next_A;
output wire [63 : 0] p_rf;
output wire [5 : 0] p_in_addr;
output wire [15 : 0] p_in_writeData;
output wire [15 : 0] p_inc;
output wire [15 : 0] p_next_inc;
output wire [15 : 0] p_num_inst;
output wire p_cpu_rx_valid;
output wire p_buffer_decrease;
output wire [7 : 0] p_x_num_q;
output wire p_dataStall;

  axi_core #(
    .READ_STAT_ADDR_Rx(3'B000),
    .READ_STAT_DATA_Rx(3'B001),
    .INPUT_ADDR(3'B010),
    .INPUT_DATA(3'B011),
    .IDLE(3'B100),
    .TRANSMITTING(3'B101),
    .READ_STAT_ADDR(3'B110),
    .READ_STAT_DATA(3'B111)
  ) inst (
    .araddr(araddr),
    .arready(arready),
    .arvalid(arvalid),
    .awaddr(awaddr),
    .awready(awready),
    .awvalid(awvalid),
    .bready(bready),
    .bresp(bresp),
    .bvalid(bvalid),
    .rdata(rdata),
    .rready(rready),
    .rresp(rresp),
    .rvalid(rvalid),
    .wdata(wdata),
    .wready(wready),
    .wstrb(wstrb),
    .wvalid(wvalid),
    .clk(clk),
    .reset(reset),
    .reset_n(reset_n),
    .p_w_mem_data(p_w_mem_data),
    .p_w_mem_data_valid(p_w_mem_data_valid),
    .p_state(p_state),
    .p_t_cpu_i_data(p_t_cpu_i_data),
    .p_i_data_valid(p_i_data_valid),
    .p_mem_ready(p_mem_ready),
    .p_fill(p_fill),
    .p_i_address(p_i_address),
    .p_output_valid(p_output_valid),
    .p_output_port(p_output_port),
    .p_opcode(p_opcode),
    .p_func_code(p_func_code),
    .p_branch(p_branch),
    .p_MEM_valid(p_MEM_valid),
    .p_c_i_data_valid(p_c_i_data_valid),
    .p_EX_rs_data(p_EX_rs_data),
    .p_next_A(p_next_A),
    .p_rf(p_rf),
    .p_in_addr(p_in_addr),
    .p_in_writeData(p_in_writeData),
    .p_inc(p_inc),
    .p_next_inc(p_next_inc),
    .p_num_inst(p_num_inst),
    .p_cpu_rx_valid(p_cpu_rx_valid),
    .p_buffer_decrease(p_buffer_decrease),
    .p_x_num_q(p_x_num_q),
    .p_dataStall(p_dataStall)
  );
endmodule
