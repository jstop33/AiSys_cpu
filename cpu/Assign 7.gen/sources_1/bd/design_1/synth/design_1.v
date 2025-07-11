//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
//Date        : Fri Jul 11 16:59:30 2025
//Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=4,numReposBlks=4,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,da_clkrst_cnt=1,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk_0,
    reset_0,
    rx_0,
    tx_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, ASSOCIATED_RESET reset_0, CLK_DOMAIN design_1_clk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input reset_0;
  input rx_0;
  output tx_0;

  wire [31:0]axi_core_0_interface_aximm_ARADDR;
  wire axi_core_0_interface_aximm_ARREADY;
  wire axi_core_0_interface_aximm_ARVALID;
  wire [31:0]axi_core_0_interface_aximm_AWADDR;
  wire axi_core_0_interface_aximm_AWREADY;
  wire axi_core_0_interface_aximm_AWVALID;
  wire axi_core_0_interface_aximm_BREADY;
  wire [1:0]axi_core_0_interface_aximm_BRESP;
  wire axi_core_0_interface_aximm_BVALID;
  wire [31:0]axi_core_0_interface_aximm_RDATA;
  wire axi_core_0_interface_aximm_RREADY;
  wire [1:0]axi_core_0_interface_aximm_RRESP;
  wire axi_core_0_interface_aximm_RVALID;
  wire [31:0]axi_core_0_interface_aximm_WDATA;
  wire axi_core_0_interface_aximm_WREADY;
  wire [3:0]axi_core_0_interface_aximm_WSTRB;
  wire axi_core_0_interface_aximm_WVALID;
  wire [15:0]axi_core_0_p_A;
  wire [15:0]axi_core_0_p_MEM_rs_data;
  wire [1:0]axi_core_0_p_MEM_valid;
  wire axi_core_0_p_branch;
  wire axi_core_0_p_buffer_decrease;
  wire axi_core_0_p_c_i_data_valid;
  wire axi_core_0_p_cpu_rx_valid;
  wire axi_core_0_p_dataStall;
  wire [15:0]axi_core_0_p_fill;
  wire [5:0]axi_core_0_p_func_code;
  wire [15:0]axi_core_0_p_i_address;
  wire axi_core_0_p_i_data_valid;
  wire [5:0]axi_core_0_p_in_addr;
  wire [15:0]axi_core_0_p_in_writeData;
  wire [15:0]axi_core_0_p_inc;
  wire axi_core_0_p_mem_ready;
  wire [15:0]axi_core_0_p_next_inc;
  wire [15:0]axi_core_0_p_num_inst;
  wire [3:0]axi_core_0_p_opcode;
  wire [15:0]axi_core_0_p_output_port;
  wire axi_core_0_p_output_valid;
  wire [63:0]axi_core_0_p_rf;
  wire [2:0]axi_core_0_p_state;
  wire [63:0]axi_core_0_p_t_cpu_i_data;
  wire [15:0]axi_core_0_p_w_mem_data;
  wire axi_core_0_p_w_mem_data_valid;
  wire [7:0]axi_core_0_p_x_num_q;
  wire axi_core_0_reset_n;
  wire axi_uartlite_0_tx;
  wire clk_0_1;
  wire reset_0_1;
  wire rx_0_1;

  assign clk_0_1 = clk_0;
  assign reset_0_1 = reset_0;
  assign rx_0_1 = rx_0;
  assign tx_0 = axi_uartlite_0_tx;
  design_1_axi_core_0_2 axi_core_0
       (.araddr(axi_core_0_interface_aximm_ARADDR),
        .arready(axi_core_0_interface_aximm_ARREADY),
        .arvalid(axi_core_0_interface_aximm_ARVALID),
        .awaddr(axi_core_0_interface_aximm_AWADDR),
        .awready(axi_core_0_interface_aximm_AWREADY),
        .awvalid(axi_core_0_interface_aximm_AWVALID),
        .bready(axi_core_0_interface_aximm_BREADY),
        .bresp(axi_core_0_interface_aximm_BRESP),
        .bvalid(axi_core_0_interface_aximm_BVALID),
        .clk(clk_0_1),
        .p_EX_rs_data(axi_core_0_p_MEM_rs_data),
        .p_MEM_valid(axi_core_0_p_MEM_valid),
        .p_branch(axi_core_0_p_branch),
        .p_buffer_decrease(axi_core_0_p_buffer_decrease),
        .p_c_i_data_valid(axi_core_0_p_c_i_data_valid),
        .p_cpu_rx_valid(axi_core_0_p_cpu_rx_valid),
        .p_dataStall(axi_core_0_p_dataStall),
        .p_fill(axi_core_0_p_fill),
        .p_func_code(axi_core_0_p_func_code),
        .p_i_address(axi_core_0_p_i_address),
        .p_i_data_valid(axi_core_0_p_i_data_valid),
        .p_in_addr(axi_core_0_p_in_addr),
        .p_in_writeData(axi_core_0_p_in_writeData),
        .p_inc(axi_core_0_p_inc),
        .p_mem_ready(axi_core_0_p_mem_ready),
        .p_next_A(axi_core_0_p_A),
        .p_next_inc(axi_core_0_p_next_inc),
        .p_num_inst(axi_core_0_p_num_inst),
        .p_opcode(axi_core_0_p_opcode),
        .p_output_port(axi_core_0_p_output_port),
        .p_output_valid(axi_core_0_p_output_valid),
        .p_rf(axi_core_0_p_rf),
        .p_state(axi_core_0_p_state),
        .p_t_cpu_i_data(axi_core_0_p_t_cpu_i_data),
        .p_w_mem_data(axi_core_0_p_w_mem_data),
        .p_w_mem_data_valid(axi_core_0_p_w_mem_data_valid),
        .p_x_num_q(axi_core_0_p_x_num_q),
        .rdata(axi_core_0_interface_aximm_RDATA),
        .reset(reset_0_1),
        .reset_n(axi_core_0_reset_n),
        .rready(axi_core_0_interface_aximm_RREADY),
        .rresp(axi_core_0_interface_aximm_RRESP),
        .rvalid(axi_core_0_interface_aximm_RVALID),
        .wdata(axi_core_0_interface_aximm_WDATA),
        .wready(axi_core_0_interface_aximm_WREADY),
        .wstrb(axi_core_0_interface_aximm_WSTRB),
        .wvalid(axi_core_0_interface_aximm_WVALID));
  design_1_axi_uartlite_0_0 axi_uartlite_0
       (.rx(rx_0_1),
        .s_axi_aclk(clk_0_1),
        .s_axi_araddr(axi_core_0_interface_aximm_ARADDR[3:0]),
        .s_axi_aresetn(axi_core_0_reset_n),
        .s_axi_arready(axi_core_0_interface_aximm_ARREADY),
        .s_axi_arvalid(axi_core_0_interface_aximm_ARVALID),
        .s_axi_awaddr(axi_core_0_interface_aximm_AWADDR[3:0]),
        .s_axi_awready(axi_core_0_interface_aximm_AWREADY),
        .s_axi_awvalid(axi_core_0_interface_aximm_AWVALID),
        .s_axi_bready(axi_core_0_interface_aximm_BREADY),
        .s_axi_bresp(axi_core_0_interface_aximm_BRESP),
        .s_axi_bvalid(axi_core_0_interface_aximm_BVALID),
        .s_axi_rdata(axi_core_0_interface_aximm_RDATA),
        .s_axi_rready(axi_core_0_interface_aximm_RREADY),
        .s_axi_rresp(axi_core_0_interface_aximm_RRESP),
        .s_axi_rvalid(axi_core_0_interface_aximm_RVALID),
        .s_axi_wdata(axi_core_0_interface_aximm_WDATA),
        .s_axi_wready(axi_core_0_interface_aximm_WREADY),
        .s_axi_wstrb(axi_core_0_interface_aximm_WSTRB),
        .s_axi_wvalid(axi_core_0_interface_aximm_WVALID),
        .tx(axi_uartlite_0_tx));
  design_1_ila_0_0 ila_0
       (.clk(clk_0_1),
        .probe0(axi_core_0_p_w_mem_data),
        .probe1(axi_core_0_p_w_mem_data_valid),
        .probe10(axi_core_0_p_opcode),
        .probe11(axi_core_0_p_func_code),
        .probe12(axi_core_0_p_branch),
        .probe13(axi_core_0_p_MEM_valid),
        .probe14(axi_core_0_p_c_i_data_valid),
        .probe15(axi_core_0_p_MEM_rs_data),
        .probe16(axi_core_0_p_A),
        .probe17(axi_core_0_p_rf),
        .probe18(axi_core_0_p_in_addr),
        .probe19(axi_core_0_p_in_writeData),
        .probe2(axi_core_0_p_state),
        .probe20(axi_core_0_p_inc),
        .probe21(axi_core_0_p_next_inc),
        .probe22(axi_core_0_p_num_inst),
        .probe23(axi_core_0_p_cpu_rx_valid),
        .probe24(axi_core_0_p_buffer_decrease),
        .probe25(axi_core_0_p_x_num_q),
        .probe26(axi_core_0_p_dataStall),
        .probe3(axi_core_0_p_t_cpu_i_data),
        .probe4(axi_core_0_p_i_data_valid),
        .probe5(axi_core_0_p_mem_ready),
        .probe6(axi_core_0_p_fill),
        .probe7(axi_core_0_p_i_address),
        .probe8(axi_core_0_p_output_valid),
        .probe9(axi_core_0_p_output_port));
  design_1_ila_1_0 ila_1
       (.clk(clk_0_1),
        .probe0(axi_core_0_interface_aximm_WREADY),
        .probe1(axi_core_0_interface_aximm_AWADDR),
        .probe10(axi_core_0_interface_aximm_RDATA),
        .probe11(axi_core_0_interface_aximm_AWVALID),
        .probe12(axi_core_0_interface_aximm_AWREADY),
        .probe13(axi_core_0_interface_aximm_RRESP),
        .probe14(axi_core_0_interface_aximm_WDATA),
        .probe15(axi_core_0_interface_aximm_WSTRB),
        .probe16(axi_core_0_interface_aximm_RVALID),
        .probe17({1'b0,1'b0,1'b0}),
        .probe18({1'b0,1'b0,1'b0}),
        .probe2(axi_core_0_interface_aximm_BRESP),
        .probe3(axi_core_0_interface_aximm_BVALID),
        .probe4(axi_core_0_interface_aximm_BREADY),
        .probe5(axi_core_0_interface_aximm_ARADDR),
        .probe6(axi_core_0_interface_aximm_RREADY),
        .probe7(axi_core_0_interface_aximm_WVALID),
        .probe8(axi_core_0_interface_aximm_ARVALID),
        .probe9(axi_core_0_interface_aximm_ARREADY));
endmodule
