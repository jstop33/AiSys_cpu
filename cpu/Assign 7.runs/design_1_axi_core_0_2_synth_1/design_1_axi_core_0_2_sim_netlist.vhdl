-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
-- Date        : Fri Jul 11 17:17:19 2025
-- Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axi_core_0_2_sim_netlist.vhdl
-- Design      : design_1_axi_core_0_2
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core is
  port (
    wdata : out STD_LOGIC_VECTOR ( 0 to 0 );
    arvalid : out STD_LOGIC;
    rready : out STD_LOGIC;
    wvalid : out STD_LOGIC;
    awvalid : out STD_LOGIC;
    araddr : out STD_LOGIC_VECTOR ( 0 to 0 );
    reset : in STD_LOGIC;
    clk : in STD_LOGIC;
    arready : in STD_LOGIC;
    rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    bvalid : in STD_LOGIC;
    bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    awready : in STD_LOGIC;
    wready : in STD_LOGIC;
    rvalid : in STD_LOGIC;
    rdata : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_10_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_8_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_9_n_0\ : STD_LOGIC;
  signal concat : STD_LOGIC;
  signal concat_i_1_n_0 : STD_LOGIC;
  signal next_w_mem_data_valid : STD_LOGIC;
  signal num_of_read : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \num_of_read[0]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[10]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[11]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[12]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[13]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[14]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[15]_i_2_n_0\ : STD_LOGIC;
  signal \num_of_read[15]_i_3_n_0\ : STD_LOGIC;
  signal \num_of_read[15]_i_4_n_0\ : STD_LOGIC;
  signal \num_of_read[15]_i_5_n_0\ : STD_LOGIC;
  signal \num_of_read[15]_i_6_n_0\ : STD_LOGIC;
  signal \num_of_read[15]_i_7_n_0\ : STD_LOGIC;
  signal \num_of_read[1]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[2]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[3]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[4]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[5]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[6]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[7]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[8]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[9]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_4\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_5\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_6\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_7\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_8_n_2\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_8_n_3\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_8_n_5\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_8_n_6\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_8_n_7\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_4\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_5\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_6\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_7\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_4\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_5\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_6\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_7\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal wvalid_INST_0_i_1_n_0 : STD_LOGIC;
  signal wvalid_INST_0_i_2_n_0 : STD_LOGIC;
  signal \x_data_reg[0][15]_i_1_n_0\ : STD_LOGIC;
  signal \x_data_reg[0][15]_i_2_n_0\ : STD_LOGIC;
  signal \x_data_reg_reg[1][15]_srl22_n_0\ : STD_LOGIC;
  signal \x_data_reg_reg[23][15]_srl32_n_1\ : STD_LOGIC;
  signal x_num_q : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \x_num_q[3]_i_2_n_0\ : STD_LOGIC;
  signal \x_num_q[3]_i_3_n_0\ : STD_LOGIC;
  signal \x_num_q[3]_i_4_n_0\ : STD_LOGIC;
  signal \x_num_q[3]_i_5_n_0\ : STD_LOGIC;
  signal \x_num_q[3]_i_6_n_0\ : STD_LOGIC;
  signal \x_num_q[7]_i_2_n_0\ : STD_LOGIC;
  signal \x_num_q[7]_i_3_n_0\ : STD_LOGIC;
  signal \x_num_q[7]_i_4_n_0\ : STD_LOGIC;
  signal \x_num_q[7]_i_5_n_0\ : STD_LOGIC;
  signal \x_num_q_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \x_num_q_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \x_num_q_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \x_num_q_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \x_num_q_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \x_num_q_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \x_num_q_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \x_num_q_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \x_num_q_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \x_num_q_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \x_num_q_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \x_num_q_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \x_num_q_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \x_num_q_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \x_num_q_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal \NLW_num_of_read_reg[15]_i_8_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_num_of_read_reg[15]_i_8_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_x_data_reg_reg[1][15]_srl22_Q31_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_x_data_reg_reg[23][15]_srl32_Q_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_x_num_q_reg[7]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_10\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_5\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_8\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_9\ : label is "soft_lutpair2";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[2]\ : label is "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100";
  attribute SOFT_HLUTNM of \araddr[3]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of arvalid_INST_0 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of bready_INST_0 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \num_of_read[15]_i_6\ : label is "soft_lutpair4";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \num_of_read_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \num_of_read_reg[15]_i_8\ : label is 35;
  attribute ADDER_THRESHOLD of \num_of_read_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \num_of_read_reg[8]_i_2\ : label is 35;
  attribute SOFT_HLUTNM of rready_INST_0 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of wvalid_INST_0_i_1 : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD of \x_num_q_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \x_num_q_reg[7]_i_1\ : label is 35;
begin
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFDF00"
    )
        port map (
      I0 => state(2),
      I1 => arready,
      I2 => state(1),
      I3 => \FSM_sequential_state[2]_i_3_n_0\,
      I4 => state(0),
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFE0"
    )
        port map (
      I0 => \FSM_sequential_state[1]_i_2_n_0\,
      I1 => \FSM_sequential_state[1]_i_3_n_0\,
      I2 => \FSM_sequential_state[2]_i_3_n_0\,
      I3 => state(1),
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3C3C3C0CB0B0B0B0"
    )
        port map (
      I0 => arready,
      I1 => state(2),
      I2 => state(1),
      I3 => rresp(0),
      I4 => rresp(1),
      I5 => state(0),
      O => \FSM_sequential_state[1]_i_2_n_0\
    );
\FSM_sequential_state[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C8CFC8C800000000"
    )
        port map (
      I0 => rdata(1),
      I1 => state(2),
      I2 => \num_of_read[15]_i_3_n_0\,
      I3 => state(1),
      I4 => rdata(0),
      I5 => state(0),
      O => \FSM_sequential_state[1]_i_3_n_0\
    );
\FSM_sequential_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFCFFFFFA0A00000"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_2_n_0\,
      I1 => state(0),
      I2 => state(1),
      I3 => arready,
      I4 => \FSM_sequential_state[2]_i_3_n_0\,
      I5 => state(2),
      O => \FSM_sequential_state[2]_i_1_n_0\
    );
\FSM_sequential_state[2]_i_10\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8A8ACF00"
    )
        port map (
      I0 => rvalid,
      I1 => state(1),
      I2 => state(2),
      I3 => arready,
      I4 => state(0),
      O => \FSM_sequential_state[2]_i_10_n_0\
    );
\FSM_sequential_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000000"
    )
        port map (
      I0 => \num_of_read[15]_i_3_n_0\,
      I1 => state(0),
      I2 => \FSM_sequential_state[2]_i_4_n_0\,
      I3 => \FSM_sequential_state[2]_i_5_n_0\,
      I4 => \FSM_sequential_state[2]_i_6_n_0\,
      I5 => \FSM_sequential_state[2]_i_7_n_0\,
      O => \FSM_sequential_state[2]_i_2_n_0\
    );
\FSM_sequential_state[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFA8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_8_n_0\,
      I1 => wvalid_INST_0_i_2_n_0,
      I2 => \FSM_sequential_state[2]_i_9_n_0\,
      I3 => \x_data_reg[0][15]_i_2_n_0\,
      I4 => \FSM_sequential_state[2]_i_10_n_0\,
      O => \FSM_sequential_state[2]_i_3_n_0\
    );
\FSM_sequential_state[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000100000000"
    )
        port map (
      I0 => num_of_read(11),
      I1 => num_of_read(12),
      I2 => num_of_read(13),
      I3 => num_of_read(14),
      I4 => num_of_read(15),
      I5 => concat,
      O => \FSM_sequential_state[2]_i_4_n_0\
    );
\FSM_sequential_state[2]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => num_of_read(1),
      I1 => num_of_read(2),
      I2 => num_of_read(0),
      O => \FSM_sequential_state[2]_i_5_n_0\
    );
\FSM_sequential_state[2]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => num_of_read(5),
      I1 => num_of_read(6),
      I2 => num_of_read(3),
      I3 => num_of_read(4),
      O => \FSM_sequential_state[2]_i_6_n_0\
    );
\FSM_sequential_state[2]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0100"
    )
        port map (
      I0 => num_of_read(10),
      I1 => num_of_read(9),
      I2 => num_of_read(8),
      I3 => num_of_read(7),
      O => \FSM_sequential_state[2]_i_7_n_0\
    );
\FSM_sequential_state[2]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004000"
    )
        port map (
      I0 => state(0),
      I1 => awready,
      I2 => wready,
      I3 => state(2),
      I4 => state(1),
      O => \FSM_sequential_state[2]_i_8_n_0\
    );
\FSM_sequential_state[2]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => x_num_q(7),
      I1 => x_num_q(6),
      I2 => x_num_q(2),
      I3 => x_num_q(1),
      O => \FSM_sequential_state[2]_i_9_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => state(0),
      R => reset
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => state(1),
      R => reset
    );
\FSM_sequential_state_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[2]_i_1_n_0\,
      Q => state(2),
      R => reset
    );
\araddr[3]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      O => araddr(0)
    );
arvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0D"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      I2 => state(0),
      O => arvalid
    );
bready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      O => awvalid
    );
concat_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00004000"
    )
        port map (
      I0 => \num_of_read[15]_i_3_n_0\,
      I1 => state(0),
      I2 => rvalid,
      I3 => state(1),
      I4 => state(2),
      I5 => concat,
      O => concat_i_1_n_0
    );
concat_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => concat_i_1_n_0,
      Q => concat,
      R => reset
    );
\num_of_read[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFFE"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => num_of_read(0),
      O => \num_of_read[0]_i_1_n_0\
    );
\num_of_read[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[12]_i_2_n_6\,
      O => \num_of_read[10]_i_1_n_0\
    );
\num_of_read[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[12]_i_2_n_5\,
      O => \num_of_read[11]_i_1_n_0\
    );
\num_of_read[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[12]_i_2_n_4\,
      O => \num_of_read[12]_i_1_n_0\
    );
\num_of_read[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[15]_i_8_n_7\,
      O => \num_of_read[13]_i_1_n_0\
    );
\num_of_read[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[15]_i_8_n_6\,
      O => \num_of_read[14]_i_1_n_0\
    );
\num_of_read[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0400000000000000"
    )
        port map (
      I0 => \num_of_read[15]_i_3_n_0\,
      I1 => concat,
      I2 => state(2),
      I3 => state(1),
      I4 => rvalid,
      I5 => state(0),
      O => next_w_mem_data_valid
    );
\num_of_read[15]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[15]_i_8_n_5\,
      O => \num_of_read[15]_i_2_n_0\
    );
\num_of_read[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => rresp(1),
      I1 => rresp(0),
      O => \num_of_read[15]_i_3_n_0\
    );
\num_of_read[15]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => num_of_read(12),
      I1 => num_of_read(5),
      I2 => num_of_read(11),
      I3 => num_of_read(10),
      O => \num_of_read[15]_i_4_n_0\
    );
\num_of_read[15]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => num_of_read(15),
      I1 => num_of_read(1),
      I2 => num_of_read(13),
      I3 => num_of_read(3),
      O => \num_of_read[15]_i_5_n_0\
    );
\num_of_read[15]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => num_of_read(2),
      I1 => num_of_read(4),
      I2 => num_of_read(7),
      I3 => num_of_read(0),
      O => \num_of_read[15]_i_6_n_0\
    );
\num_of_read[15]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => num_of_read(8),
      I1 => num_of_read(9),
      I2 => num_of_read(6),
      I3 => num_of_read(14),
      O => \num_of_read[15]_i_7_n_0\
    );
\num_of_read[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[4]_i_2_n_7\,
      O => \num_of_read[1]_i_1_n_0\
    );
\num_of_read[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[4]_i_2_n_6\,
      O => \num_of_read[2]_i_1_n_0\
    );
\num_of_read[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[4]_i_2_n_5\,
      O => \num_of_read[3]_i_1_n_0\
    );
\num_of_read[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[4]_i_2_n_4\,
      O => \num_of_read[4]_i_1_n_0\
    );
\num_of_read[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[8]_i_2_n_7\,
      O => \num_of_read[5]_i_1_n_0\
    );
\num_of_read[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[8]_i_2_n_6\,
      O => \num_of_read[6]_i_1_n_0\
    );
\num_of_read[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[8]_i_2_n_5\,
      O => \num_of_read[7]_i_1_n_0\
    );
\num_of_read[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[8]_i_2_n_4\,
      O => \num_of_read[8]_i_1_n_0\
    );
\num_of_read[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0000"
    )
        port map (
      I0 => \num_of_read[15]_i_4_n_0\,
      I1 => \num_of_read[15]_i_5_n_0\,
      I2 => \num_of_read[15]_i_6_n_0\,
      I3 => \num_of_read[15]_i_7_n_0\,
      I4 => \num_of_read_reg[12]_i_2_n_7\,
      O => \num_of_read[9]_i_1_n_0\
    );
\num_of_read_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[0]_i_1_n_0\,
      Q => num_of_read(0),
      R => reset
    );
\num_of_read_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[10]_i_1_n_0\,
      Q => num_of_read(10),
      R => reset
    );
\num_of_read_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[11]_i_1_n_0\,
      Q => num_of_read(11),
      R => reset
    );
\num_of_read_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[12]_i_1_n_0\,
      Q => num_of_read(12),
      R => reset
    );
\num_of_read_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \num_of_read_reg[8]_i_2_n_0\,
      CO(3) => \num_of_read_reg[12]_i_2_n_0\,
      CO(2) => \num_of_read_reg[12]_i_2_n_1\,
      CO(1) => \num_of_read_reg[12]_i_2_n_2\,
      CO(0) => \num_of_read_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \num_of_read_reg[12]_i_2_n_4\,
      O(2) => \num_of_read_reg[12]_i_2_n_5\,
      O(1) => \num_of_read_reg[12]_i_2_n_6\,
      O(0) => \num_of_read_reg[12]_i_2_n_7\,
      S(3 downto 0) => num_of_read(12 downto 9)
    );
\num_of_read_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[13]_i_1_n_0\,
      Q => num_of_read(13),
      R => reset
    );
\num_of_read_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[14]_i_1_n_0\,
      Q => num_of_read(14),
      R => reset
    );
\num_of_read_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[15]_i_2_n_0\,
      Q => num_of_read(15),
      R => reset
    );
\num_of_read_reg[15]_i_8\: unisim.vcomponents.CARRY4
     port map (
      CI => \num_of_read_reg[12]_i_2_n_0\,
      CO(3 downto 2) => \NLW_num_of_read_reg[15]_i_8_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \num_of_read_reg[15]_i_8_n_2\,
      CO(0) => \num_of_read_reg[15]_i_8_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_num_of_read_reg[15]_i_8_O_UNCONNECTED\(3),
      O(2) => \num_of_read_reg[15]_i_8_n_5\,
      O(1) => \num_of_read_reg[15]_i_8_n_6\,
      O(0) => \num_of_read_reg[15]_i_8_n_7\,
      S(3) => '0',
      S(2 downto 0) => num_of_read(15 downto 13)
    );
\num_of_read_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[1]_i_1_n_0\,
      Q => num_of_read(1),
      R => reset
    );
\num_of_read_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[2]_i_1_n_0\,
      Q => num_of_read(2),
      R => reset
    );
\num_of_read_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[3]_i_1_n_0\,
      Q => num_of_read(3),
      R => reset
    );
\num_of_read_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[4]_i_1_n_0\,
      Q => num_of_read(4),
      R => reset
    );
\num_of_read_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \num_of_read_reg[4]_i_2_n_0\,
      CO(2) => \num_of_read_reg[4]_i_2_n_1\,
      CO(1) => \num_of_read_reg[4]_i_2_n_2\,
      CO(0) => \num_of_read_reg[4]_i_2_n_3\,
      CYINIT => num_of_read(0),
      DI(3 downto 0) => B"0000",
      O(3) => \num_of_read_reg[4]_i_2_n_4\,
      O(2) => \num_of_read_reg[4]_i_2_n_5\,
      O(1) => \num_of_read_reg[4]_i_2_n_6\,
      O(0) => \num_of_read_reg[4]_i_2_n_7\,
      S(3 downto 0) => num_of_read(4 downto 1)
    );
\num_of_read_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[5]_i_1_n_0\,
      Q => num_of_read(5),
      R => reset
    );
\num_of_read_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[6]_i_1_n_0\,
      Q => num_of_read(6),
      R => reset
    );
\num_of_read_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[7]_i_1_n_0\,
      Q => num_of_read(7),
      R => reset
    );
\num_of_read_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[8]_i_1_n_0\,
      Q => num_of_read(8),
      R => reset
    );
\num_of_read_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \num_of_read_reg[4]_i_2_n_0\,
      CO(3) => \num_of_read_reg[8]_i_2_n_0\,
      CO(2) => \num_of_read_reg[8]_i_2_n_1\,
      CO(1) => \num_of_read_reg[8]_i_2_n_2\,
      CO(0) => \num_of_read_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \num_of_read_reg[8]_i_2_n_4\,
      O(2) => \num_of_read_reg[8]_i_2_n_5\,
      O(1) => \num_of_read_reg[8]_i_2_n_6\,
      O(0) => \num_of_read_reg[8]_i_2_n_7\,
      S(3 downto 0) => num_of_read(8 downto 5)
    );
\num_of_read_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_w_mem_data_valid,
      D => \num_of_read[9]_i_1_n_0\,
      Q => num_of_read(9),
      R => reset
    );
rready_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D0"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      I2 => state(0),
      O => rready
    );
wvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => wvalid_INST_0_i_1_n_0,
      I1 => state(2),
      I2 => state(1),
      O => wvalid
    );
wvalid_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => x_num_q(1),
      I1 => x_num_q(2),
      I2 => x_num_q(6),
      I3 => x_num_q(7),
      I4 => wvalid_INST_0_i_2_n_0,
      O => wvalid_INST_0_i_1_n_0
    );
wvalid_INST_0_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => x_num_q(3),
      I1 => x_num_q(0),
      I2 => x_num_q(4),
      I3 => x_num_q(5),
      O => wvalid_INST_0_i_2_n_0
    );
\x_data_reg[0][15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \x_data_reg[0][15]_i_2_n_0\,
      I1 => reset,
      O => \x_data_reg[0][15]_i_1_n_0\
    );
\x_data_reg[0][15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000010000000"
    )
        port map (
      I0 => bresp(0),
      I1 => bresp(1),
      I2 => state(0),
      I3 => bvalid,
      I4 => state(2),
      I5 => state(1),
      O => \x_data_reg[0][15]_i_2_n_0\
    );
\x_data_reg_reg[0][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \x_data_reg[0][15]_i_1_n_0\,
      D => \x_data_reg_reg[1][15]_srl22_n_0\,
      Q => wdata(0),
      R => '0'
    );
\x_data_reg_reg[1][15]_srl22\: unisim.vcomponents.SRLC32E
     port map (
      A(4 downto 0) => B"10101",
      CE => \x_data_reg[0][15]_i_1_n_0\,
      CLK => clk,
      D => \x_data_reg_reg[23][15]_srl32_n_1\,
      Q => \x_data_reg_reg[1][15]_srl22_n_0\,
      Q31 => \NLW_x_data_reg_reg[1][15]_srl22_Q31_UNCONNECTED\
    );
\x_data_reg_reg[23][15]_srl32\: unisim.vcomponents.SRLC32E
     port map (
      A(4 downto 0) => B"11111",
      CE => \x_data_reg[0][15]_i_1_n_0\,
      CLK => clk,
      D => '0',
      Q => \NLW_x_data_reg_reg[23][15]_srl32_Q_UNCONNECTED\,
      Q31 => \x_data_reg_reg[23][15]_srl32_n_1\
    );
\x_num_q[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFBFFF"
    )
        port map (
      I0 => state(1),
      I1 => state(2),
      I2 => bvalid,
      I3 => state(0),
      I4 => bresp(1),
      I5 => bresp(0),
      O => \x_num_q[3]_i_2_n_0\
    );
\x_num_q[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(2),
      I1 => x_num_q(3),
      O => \x_num_q[3]_i_3_n_0\
    );
\x_num_q[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(1),
      I1 => x_num_q(2),
      O => \x_num_q[3]_i_4_n_0\
    );
\x_num_q[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_data_reg[0][15]_i_2_n_0\,
      I1 => x_num_q(1),
      O => \x_num_q[3]_i_5_n_0\
    );
\x_num_q[3]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_data_reg[0][15]_i_2_n_0\,
      I1 => x_num_q(0),
      O => \x_num_q[3]_i_6_n_0\
    );
\x_num_q[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(7),
      I1 => x_num_q(6),
      O => \x_num_q[7]_i_2_n_0\
    );
\x_num_q[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(5),
      I1 => x_num_q(6),
      O => \x_num_q[7]_i_3_n_0\
    );
\x_num_q[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(4),
      I1 => x_num_q(5),
      O => \x_num_q[7]_i_4_n_0\
    );
\x_num_q[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(3),
      I1 => x_num_q(4),
      O => \x_num_q[7]_i_5_n_0\
    );
\x_num_q_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q_reg[3]_i_1_n_7\,
      Q => x_num_q(0),
      R => reset
    );
\x_num_q_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q_reg[3]_i_1_n_6\,
      Q => x_num_q(1),
      R => reset
    );
\x_num_q_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q_reg[3]_i_1_n_5\,
      Q => x_num_q(2),
      R => reset
    );
\x_num_q_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q_reg[3]_i_1_n_4\,
      Q => x_num_q(3),
      R => reset
    );
\x_num_q_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \x_num_q_reg[3]_i_1_n_0\,
      CO(2) => \x_num_q_reg[3]_i_1_n_1\,
      CO(1) => \x_num_q_reg[3]_i_1_n_2\,
      CO(0) => \x_num_q_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => x_num_q(2 downto 1),
      DI(1) => \x_num_q[3]_i_2_n_0\,
      DI(0) => x_num_q(0),
      O(3) => \x_num_q_reg[3]_i_1_n_4\,
      O(2) => \x_num_q_reg[3]_i_1_n_5\,
      O(1) => \x_num_q_reg[3]_i_1_n_6\,
      O(0) => \x_num_q_reg[3]_i_1_n_7\,
      S(3) => \x_num_q[3]_i_3_n_0\,
      S(2) => \x_num_q[3]_i_4_n_0\,
      S(1) => \x_num_q[3]_i_5_n_0\,
      S(0) => \x_num_q[3]_i_6_n_0\
    );
\x_num_q_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q_reg[7]_i_1_n_7\,
      Q => x_num_q(4),
      R => reset
    );
\x_num_q_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q_reg[7]_i_1_n_6\,
      Q => x_num_q(5),
      R => reset
    );
\x_num_q_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q_reg[7]_i_1_n_5\,
      Q => x_num_q(6),
      R => reset
    );
\x_num_q_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q_reg[7]_i_1_n_4\,
      Q => x_num_q(7),
      R => reset
    );
\x_num_q_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \x_num_q_reg[3]_i_1_n_0\,
      CO(3) => \NLW_x_num_q_reg[7]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \x_num_q_reg[7]_i_1_n_1\,
      CO(1) => \x_num_q_reg[7]_i_1_n_2\,
      CO(0) => \x_num_q_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => x_num_q(5 downto 3),
      O(3) => \x_num_q_reg[7]_i_1_n_4\,
      O(2) => \x_num_q_reg[7]_i_1_n_5\,
      O(1) => \x_num_q_reg[7]_i_1_n_6\,
      O(0) => \x_num_q_reg[7]_i_1_n_7\,
      S(3) => \x_num_q[7]_i_2_n_0\,
      S(2) => \x_num_q[7]_i_3_n_0\,
      S(1) => \x_num_q[7]_i_4_n_0\,
      S(0) => \x_num_q[7]_i_5_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_axi_core_0_2,axi_core,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "axi_core,Vivado 2023.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^araddr\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \^awvalid\ : STD_LOGIC;
  signal \^wdata\ : STD_LOGIC_VECTOR ( 14 to 14 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of arready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm ARREADY";
  attribute X_INTERFACE_INFO of arvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm ARVALID";
  attribute X_INTERFACE_INFO of awready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm AWREADY";
  attribute X_INTERFACE_INFO of awvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm AWVALID";
  attribute X_INTERFACE_INFO of bready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm BREADY";
  attribute X_INTERFACE_INFO of bvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm BVALID";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_aximm, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute X_INTERFACE_PARAMETER of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm RREADY";
  attribute X_INTERFACE_INFO of rvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm RVALID";
  attribute X_INTERFACE_INFO of wready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm WREADY";
  attribute X_INTERFACE_INFO of wvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm WVALID";
  attribute X_INTERFACE_PARAMETER of wvalid : signal is "XIL_INTERFACENAME interface_aximm, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_clk_0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of araddr : signal is "xilinx.com:interface:aximm:1.0 interface_aximm ARADDR";
  attribute X_INTERFACE_INFO of awaddr : signal is "xilinx.com:interface:aximm:1.0 interface_aximm AWADDR";
  attribute X_INTERFACE_INFO of bresp : signal is "xilinx.com:interface:aximm:1.0 interface_aximm BRESP";
  attribute X_INTERFACE_INFO of rdata : signal is "xilinx.com:interface:aximm:1.0 interface_aximm RDATA";
  attribute X_INTERFACE_INFO of rresp : signal is "xilinx.com:interface:aximm:1.0 interface_aximm RRESP";
  attribute X_INTERFACE_INFO of wdata : signal is "xilinx.com:interface:aximm:1.0 interface_aximm WDATA";
  attribute X_INTERFACE_INFO of wstrb : signal is "xilinx.com:interface:aximm:1.0 interface_aximm WSTRB";
begin
  araddr(31) <= \<const0>\;
  araddr(30) <= \<const1>\;
  araddr(29) <= \<const0>\;
  araddr(28) <= \<const0>\;
  araddr(27) <= \<const0>\;
  araddr(26) <= \<const0>\;
  araddr(25) <= \<const0>\;
  araddr(24) <= \<const0>\;
  araddr(23) <= \<const0>\;
  araddr(22) <= \<const1>\;
  araddr(21) <= \<const1>\;
  araddr(20) <= \<const0>\;
  araddr(19) <= \<const0>\;
  araddr(18) <= \<const0>\;
  araddr(17) <= \<const0>\;
  araddr(16) <= \<const0>\;
  araddr(15) <= \<const0>\;
  araddr(14) <= \<const0>\;
  araddr(13) <= \<const0>\;
  araddr(12) <= \<const0>\;
  araddr(11) <= \<const0>\;
  araddr(10) <= \<const0>\;
  araddr(9) <= \<const0>\;
  araddr(8) <= \<const0>\;
  araddr(7) <= \<const0>\;
  araddr(6) <= \<const0>\;
  araddr(5) <= \<const0>\;
  araddr(4) <= \<const0>\;
  araddr(3) <= \^araddr\(3);
  araddr(2) <= \<const0>\;
  araddr(1) <= \<const0>\;
  araddr(0) <= \<const0>\;
  awaddr(31) <= \<const0>\;
  awaddr(30) <= \<const1>\;
  awaddr(29) <= \<const0>\;
  awaddr(28) <= \<const0>\;
  awaddr(27) <= \<const0>\;
  awaddr(26) <= \<const0>\;
  awaddr(25) <= \<const0>\;
  awaddr(24) <= \<const0>\;
  awaddr(23) <= \<const0>\;
  awaddr(22) <= \<const1>\;
  awaddr(21) <= \<const1>\;
  awaddr(20) <= \<const0>\;
  awaddr(19) <= \<const0>\;
  awaddr(18) <= \<const0>\;
  awaddr(17) <= \<const0>\;
  awaddr(16) <= \<const0>\;
  awaddr(15) <= \<const0>\;
  awaddr(14) <= \<const0>\;
  awaddr(13) <= \<const0>\;
  awaddr(12) <= \<const0>\;
  awaddr(11) <= \<const0>\;
  awaddr(10) <= \<const0>\;
  awaddr(9) <= \<const0>\;
  awaddr(8) <= \<const0>\;
  awaddr(7) <= \<const0>\;
  awaddr(6) <= \<const0>\;
  awaddr(5) <= \<const0>\;
  awaddr(4) <= \<const0>\;
  awaddr(3) <= \<const0>\;
  awaddr(2) <= \<const1>\;
  awaddr(1) <= \<const0>\;
  awaddr(0) <= \<const0>\;
  awvalid <= \^awvalid\;
  bready <= \^awvalid\;
  wdata(31) <= \<const0>\;
  wdata(30) <= \<const0>\;
  wdata(29) <= \<const0>\;
  wdata(28) <= \<const0>\;
  wdata(27) <= \<const0>\;
  wdata(26) <= \<const0>\;
  wdata(25) <= \<const0>\;
  wdata(24) <= \<const0>\;
  wdata(23) <= \<const0>\;
  wdata(22) <= \<const0>\;
  wdata(21) <= \<const0>\;
  wdata(20) <= \<const0>\;
  wdata(19) <= \<const0>\;
  wdata(18) <= \<const0>\;
  wdata(17) <= \<const0>\;
  wdata(16) <= \<const0>\;
  wdata(15) <= \^wdata\(14);
  wdata(14) <= \^wdata\(14);
  wdata(13) <= \^wdata\(14);
  wdata(12) <= \^wdata\(14);
  wdata(11) <= \^wdata\(14);
  wdata(10) <= \^wdata\(14);
  wdata(9) <= \^wdata\(14);
  wdata(8) <= \^wdata\(14);
  wdata(7) <= \^wdata\(14);
  wdata(6) <= \^wdata\(14);
  wdata(5) <= \^wdata\(14);
  wdata(4) <= \^wdata\(14);
  wdata(3) <= \^wdata\(14);
  wdata(2) <= \^wdata\(14);
  wdata(1) <= \^wdata\(14);
  wdata(0) <= \^wdata\(14);
  wstrb(3) <= \<const1>\;
  wstrb(2) <= \<const1>\;
  wstrb(1) <= \<const1>\;
  wstrb(0) <= \<const1>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core
     port map (
      araddr(0) => \^araddr\(3),
      arready => arready,
      arvalid => arvalid,
      awready => awready,
      awvalid => \^awvalid\,
      bresp(1 downto 0) => bresp(1 downto 0),
      bvalid => bvalid,
      clk => clk,
      rdata(1) => rdata(3),
      rdata(0) => rdata(0),
      reset => reset,
      rready => rready,
      rresp(1 downto 0) => rresp(1 downto 0),
      rvalid => rvalid,
      wdata(0) => \^wdata\(14),
      wready => wready,
      wvalid => wvalid
    );
reset_n_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset,
      O => reset_n
    );
end STRUCTURE;
