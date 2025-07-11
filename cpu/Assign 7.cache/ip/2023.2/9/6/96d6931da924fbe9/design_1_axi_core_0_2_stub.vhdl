-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
-- Date        : Fri Jul 11 21:07:37 2025
-- Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axi_core_0_2_stub.vhdl
-- Design      : design_1_axi_core_0_2
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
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
    reset_n : out STD_LOGIC
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "araddr[31:0],arready,arvalid,awaddr[31:0],awready,awvalid,bready,bresp[1:0],bvalid,rdata[31:0],rready,rresp[1:0],rvalid,wdata[31:0],wready,wstrb[3:0],wvalid,clk,reset,reset_n";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "axi_core,Vivado 2023.2";
begin
end;
