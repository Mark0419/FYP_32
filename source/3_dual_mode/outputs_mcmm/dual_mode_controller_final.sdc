################################################################################
#
# Design name:  ahb_wrapper
#
# Created by fc write_sdc on Mon Jun  1 01:44:34 2026
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


# Mode: func_mode
# Corner: ss_corner
# Scenario: func_ss

# /home/user18/Projects/Flash_controller/FYP_latest/source/3_dual_mode/dc_constraints.sdc, \
#   line 10
create_clock -name HCLK -period 20 -waveform {0 10} [get_ports {HCLK}]
set_propagated_clock [get_clocks {HCLK}]
# /home/user18/Projects/Flash_controller/FYP_latest/source/3_dual_mode/dc_constraints.sdc, \
#   line 17
set_false_path -from [get_ports {HRESETn}]
# /home/user18/Projects/Flash_controller/FYP_latest/source/3_dual_mode/dc_constraints.sdc, \
#   line 47
set_false_path -hold -from [get_cells {u_core/state_reg_0_ u_core/state_reg_1_ \
    u_core/state_reg_3_ u_core/state_reg_2_}]
# Warning: Libcell power domain derates are skipped!

# Set latency for io paths.
# -origin user
set_clock_latency -min 0.512009 [get_clocks {HCLK}]
# -origin user
set_clock_latency -max 0.520554 [get_clocks {HCLK}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {HCLK}]
