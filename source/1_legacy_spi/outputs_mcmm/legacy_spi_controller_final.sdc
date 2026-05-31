################################################################################
#
# Design name:  ahb_spi_legacy
#
# Created by fc write_sdc on Mon Jun  1 01:30:56 2026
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

# /home/user18/Projects/Flash_controller/FYP_latest/source/1_legacy_spi/dc_constraints.sdc, \
#   line 13
create_clock -name HCLK -period 20 -waveform {0 10} [get_ports {HCLK}]
set_propagated_clock [get_clocks {HCLK}]
# /home/user18/Projects/Flash_controller/FYP_latest/source/1_legacy_spi/dc_constraints.sdc, \
#   line 25
set_false_path -from [get_ports {HRESETn}]
# /home/user18/Projects/Flash_controller/FYP_latest/source/1_legacy_spi/dc_constraints.sdc, \
#   line 67
set_false_path -hold -to [get_pins {u_spi_fsm/U176/A1 u_spi_fsm/U176/A2 \
    u_spi_fsm/U176/A3 u_spi_fsm/U176/A4 u_spi_fsm/U176/A5 u_spi_fsm/U176/Y \
    u_spi_fsm/U176/VDD u_spi_fsm/U176/VSS}]
# Warning: Libcell power domain derates are skipped!

# Set latency for io paths.
# -origin user
set_clock_latency -min 0.503616 [get_clocks {HCLK}]
# -origin user
set_clock_latency -max 0.514908 [get_clocks {HCLK}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {HCLK}]
