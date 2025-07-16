-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
-- Date        : Wed Jul 16 14:35:39 2025
-- Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode synth_stub {/home/jstop33/Desktop/AiSys_cpu/cpu/Assign
--               7.gen/sources_1/bd/design_1/ip/design_1_axi_core_0_2/design_1_axi_core_0_2_stub.vhdl}
-- Design      : design_1_axi_core_0_2
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_axi_core_0_2 is
  Port ( 
    araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    arready : in STD_LOGIC;
    arvalid : out STD_LOGIC;
    awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    awready : in STD_LOGIC;
    awvalid : out STD_LOGIC;
    bready : out STD_LOGIC;
    bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    bvalid : in STD_LOGIC;
    rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    rready : out STD_LOGIC;
    rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    rvalid : in STD_LOGIC;
    wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    wready : in STD_LOGIC;
    wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    wvalid : out STD_LOGIC;
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    reset_n : out STD_LOGIC;
    p_next_inc : out STD_LOGIC_VECTOR ( 15 downto 0 );
    output_port : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_i_address : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_i_data_valid : out STD_LOGIC;
    p_c_i_address : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_c_i_data : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_A : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_B : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_ALUOp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_addr : out STD_LOGIC_VECTOR ( 5 downto 0 );
    p_rf : out STD_LOGIC_VECTOR ( 63 downto 0 );
    p_output_valid : out STD_LOGIC;
    p_d_readM : out STD_LOGIC;
    p_c_d_readM : out STD_LOGIC;
    p_hit : out STD_LOGIC;
    p_ls : out STD_LOGIC_VECTOR ( 1 downto 0 );
    p_data_bank : out STD_LOGIC_VECTOR ( 255 downto 0 );
    p_valid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    p_address : out STD_LOGIC_VECTOR ( 15 downto 0 );
    queue : out STD_LOGIC_VECTOR ( 159 downto 0 );
    p_x_num_q : out STD_LOGIC_VECTOR ( 7 downto 0 );
    p_cpu_rx_valid : out STD_LOGIC;
    p_buffer_decrease : out STD_LOGIC;
    p_branch : out STD_LOGIC;
    p_ctrl_is_halted : out STD_LOGIC
  );

end design_1_axi_core_0_2;

architecture stub of design_1_axi_core_0_2 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "araddr[31:0],arready,arvalid,awaddr[31:0],awready,awvalid,bready,bresp[1:0],bvalid,rdata[31:0],rready,rresp[1:0],rvalid,wdata[31:0],wready,wstrb[3:0],wvalid,clk,reset,reset_n,p_next_inc[15:0],output_port[15:0],p_i_address[15:0],p_i_data_valid,p_c_i_address[15:0],p_c_i_data[15:0],p_A[15:0],p_B[15:0],p_ALUOp[15:0],p_addr[5:0],p_rf[63:0],p_output_valid,p_d_readM,p_c_d_readM,p_hit,p_ls[1:0],p_data_bank[255:0],p_valid[3:0],p_address[15:0],queue[159:0],p_x_num_q[7:0],p_cpu_rx_valid,p_buffer_decrease,p_branch,p_ctrl_is_halted";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "axi_core,Vivado 2023.2";
begin
end;
