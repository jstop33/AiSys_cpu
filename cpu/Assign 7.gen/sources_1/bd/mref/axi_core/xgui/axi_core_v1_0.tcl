# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "IDLE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "INPUT_ADDR" -parent ${Page_0}
  ipgui::add_param $IPINST -name "INPUT_DATA" -parent ${Page_0}
  ipgui::add_param $IPINST -name "READ_STAT_ADDR" -parent ${Page_0}
  ipgui::add_param $IPINST -name "READ_STAT_ADDR_Rx" -parent ${Page_0}
  ipgui::add_param $IPINST -name "READ_STAT_DATA" -parent ${Page_0}
  ipgui::add_param $IPINST -name "READ_STAT_DATA_Rx" -parent ${Page_0}
  ipgui::add_param $IPINST -name "TRANSMITTING" -parent ${Page_0}


}

proc update_PARAM_VALUE.IDLE { PARAM_VALUE.IDLE } {
	# Procedure called to update IDLE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.IDLE { PARAM_VALUE.IDLE } {
	# Procedure called to validate IDLE
	return true
}

proc update_PARAM_VALUE.INPUT_ADDR { PARAM_VALUE.INPUT_ADDR } {
	# Procedure called to update INPUT_ADDR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.INPUT_ADDR { PARAM_VALUE.INPUT_ADDR } {
	# Procedure called to validate INPUT_ADDR
	return true
}

proc update_PARAM_VALUE.INPUT_DATA { PARAM_VALUE.INPUT_DATA } {
	# Procedure called to update INPUT_DATA when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.INPUT_DATA { PARAM_VALUE.INPUT_DATA } {
	# Procedure called to validate INPUT_DATA
	return true
}

proc update_PARAM_VALUE.READ_STAT_ADDR { PARAM_VALUE.READ_STAT_ADDR } {
	# Procedure called to update READ_STAT_ADDR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.READ_STAT_ADDR { PARAM_VALUE.READ_STAT_ADDR } {
	# Procedure called to validate READ_STAT_ADDR
	return true
}

proc update_PARAM_VALUE.READ_STAT_ADDR_Rx { PARAM_VALUE.READ_STAT_ADDR_Rx } {
	# Procedure called to update READ_STAT_ADDR_Rx when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.READ_STAT_ADDR_Rx { PARAM_VALUE.READ_STAT_ADDR_Rx } {
	# Procedure called to validate READ_STAT_ADDR_Rx
	return true
}

proc update_PARAM_VALUE.READ_STAT_DATA { PARAM_VALUE.READ_STAT_DATA } {
	# Procedure called to update READ_STAT_DATA when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.READ_STAT_DATA { PARAM_VALUE.READ_STAT_DATA } {
	# Procedure called to validate READ_STAT_DATA
	return true
}

proc update_PARAM_VALUE.READ_STAT_DATA_Rx { PARAM_VALUE.READ_STAT_DATA_Rx } {
	# Procedure called to update READ_STAT_DATA_Rx when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.READ_STAT_DATA_Rx { PARAM_VALUE.READ_STAT_DATA_Rx } {
	# Procedure called to validate READ_STAT_DATA_Rx
	return true
}

proc update_PARAM_VALUE.TRANSMITTING { PARAM_VALUE.TRANSMITTING } {
	# Procedure called to update TRANSMITTING when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.TRANSMITTING { PARAM_VALUE.TRANSMITTING } {
	# Procedure called to validate TRANSMITTING
	return true
}


proc update_MODELPARAM_VALUE.READ_STAT_ADDR_Rx { MODELPARAM_VALUE.READ_STAT_ADDR_Rx PARAM_VALUE.READ_STAT_ADDR_Rx } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.READ_STAT_ADDR_Rx}] ${MODELPARAM_VALUE.READ_STAT_ADDR_Rx}
}

proc update_MODELPARAM_VALUE.READ_STAT_DATA_Rx { MODELPARAM_VALUE.READ_STAT_DATA_Rx PARAM_VALUE.READ_STAT_DATA_Rx } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.READ_STAT_DATA_Rx}] ${MODELPARAM_VALUE.READ_STAT_DATA_Rx}
}

proc update_MODELPARAM_VALUE.INPUT_ADDR { MODELPARAM_VALUE.INPUT_ADDR PARAM_VALUE.INPUT_ADDR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.INPUT_ADDR}] ${MODELPARAM_VALUE.INPUT_ADDR}
}

proc update_MODELPARAM_VALUE.INPUT_DATA { MODELPARAM_VALUE.INPUT_DATA PARAM_VALUE.INPUT_DATA } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.INPUT_DATA}] ${MODELPARAM_VALUE.INPUT_DATA}
}

proc update_MODELPARAM_VALUE.IDLE { MODELPARAM_VALUE.IDLE PARAM_VALUE.IDLE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.IDLE}] ${MODELPARAM_VALUE.IDLE}
}

proc update_MODELPARAM_VALUE.TRANSMITTING { MODELPARAM_VALUE.TRANSMITTING PARAM_VALUE.TRANSMITTING } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.TRANSMITTING}] ${MODELPARAM_VALUE.TRANSMITTING}
}

proc update_MODELPARAM_VALUE.READ_STAT_ADDR { MODELPARAM_VALUE.READ_STAT_ADDR PARAM_VALUE.READ_STAT_ADDR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.READ_STAT_ADDR}] ${MODELPARAM_VALUE.READ_STAT_ADDR}
}

proc update_MODELPARAM_VALUE.READ_STAT_DATA { MODELPARAM_VALUE.READ_STAT_DATA PARAM_VALUE.READ_STAT_DATA } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.READ_STAT_DATA}] ${MODELPARAM_VALUE.READ_STAT_DATA}
}

