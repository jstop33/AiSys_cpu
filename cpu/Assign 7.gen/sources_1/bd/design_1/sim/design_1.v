//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
//Date        : Thu Jul 17 11:13:09 2025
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
  wire [15:0]axi_core_0_output_port;
  wire [15:0]axi_core_0_p_A;
  wire [15:0]axi_core_0_p_ALUOp;
  wire [15:0]axi_core_0_p_B;
  wire [5:0]axi_core_0_p_addr;
  wire [15:0]axi_core_0_p_address;
  wire axi_core_0_p_branch;
  wire axi_core_0_p_buffer_decrease;
  wire axi_core_0_p_c_d_readM;
  wire [15:0]axi_core_0_p_c_i_address;
  wire [15:0]axi_core_0_p_c_i_data;
  wire axi_core_0_p_cpu_rx_valid;
  wire axi_core_0_p_ctrl_is_halted;
  wire axi_core_0_p_d_readM;
  wire [255:0]axi_core_0_p_data_bank;
  wire axi_core_0_p_hit;
  wire [15:0]axi_core_0_p_i_address;
  wire axi_core_0_p_i_data_valid;
  wire [1:0]axi_core_0_p_ls;
  wire [15:0]axi_core_0_p_next_inc;
  wire axi_core_0_p_output_valid;
  wire [63:0]axi_core_0_p_rf;
  wire [3:0]axi_core_0_p_valid;
  wire [7:0]axi_core_0_p_x_num_q;
  wire [159:0]axi_core_0_queue;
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
        .output_port(axi_core_0_output_port),
        .p_A(axi_core_0_p_A),
        .p_ALUOp(axi_core_0_p_ALUOp),
        .p_B(axi_core_0_p_B),
        .p_addr(axi_core_0_p_addr),
        .p_address(axi_core_0_p_address),
        .p_branch(axi_core_0_p_branch),
        .p_buffer_decrease(axi_core_0_p_buffer_decrease),
        .p_c_d_readM(axi_core_0_p_c_d_readM),
        .p_c_i_address(axi_core_0_p_c_i_address),
        .p_c_i_data(axi_core_0_p_c_i_data),
        .p_cpu_rx_valid(axi_core_0_p_cpu_rx_valid),
        .p_ctrl_is_halted(axi_core_0_p_ctrl_is_halted),
        .p_d_readM(axi_core_0_p_d_readM),
        .p_data_bank(axi_core_0_p_data_bank),
        .p_hit(axi_core_0_p_hit),
        .p_i_address(axi_core_0_p_i_address),
        .p_i_data_valid(axi_core_0_p_i_data_valid),
        .p_ls(axi_core_0_p_ls),
        .p_next_inc(axi_core_0_p_next_inc),
        .p_output_valid(axi_core_0_p_output_valid),
        .p_rf(axi_core_0_p_rf),
        .p_valid(axi_core_0_p_valid),
        .p_x_num_q(axi_core_0_p_x_num_q),
        .queue(axi_core_0_queue),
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
        .probe0(axi_core_0_p_next_inc),
        .probe1(axi_core_0_output_port),
        .probe10(axi_core_0_p_rf),
        .probe11(axi_core_0_p_output_valid),
        .probe12(axi_core_0_p_d_readM),
        .probe13(axi_core_0_p_c_d_readM),
        .probe14(axi_core_0_p_hit),
        .probe15(axi_core_0_p_ls),
        .probe16(axi_core_0_p_data_bank),
        .probe17(axi_core_0_p_valid),
        .probe18(axi_core_0_p_address),
        .probe19(axi_core_0_queue),
        .probe2(axi_core_0_p_i_address),
        .probe20(axi_core_0_p_x_num_q),
        .probe21(axi_core_0_p_cpu_rx_valid),
        .probe22(axi_core_0_p_buffer_decrease),
        .probe23(axi_core_0_p_branch),
        .probe24(axi_core_0_p_ctrl_is_halted),
        .probe3(axi_core_0_p_i_data_valid),
        .probe4(axi_core_0_p_c_i_address),
        .probe5(axi_core_0_p_c_i_data),
        .probe6(axi_core_0_p_A),
        .probe7(axi_core_0_p_B),
        .probe8(axi_core_0_p_ALUOp),
        .probe9(axi_core_0_p_addr));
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
