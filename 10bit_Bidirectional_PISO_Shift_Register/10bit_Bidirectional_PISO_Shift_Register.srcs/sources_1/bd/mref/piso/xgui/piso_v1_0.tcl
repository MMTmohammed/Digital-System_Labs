# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "SHIFT_SIZE" -parent ${Page_0}


}

proc update_PARAM_VALUE.SHIFT_SIZE { PARAM_VALUE.SHIFT_SIZE } {
	# Procedure called to update SHIFT_SIZE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.SHIFT_SIZE { PARAM_VALUE.SHIFT_SIZE } {
	# Procedure called to validate SHIFT_SIZE
	return true
}


proc update_MODELPARAM_VALUE.SHIFT_SIZE { MODELPARAM_VALUE.SHIFT_SIZE PARAM_VALUE.SHIFT_SIZE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.SHIFT_SIZE}] ${MODELPARAM_VALUE.SHIFT_SIZE}
}

