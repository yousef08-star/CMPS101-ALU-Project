# Run from the project root in Questa.
# If your Questa installation uses a different simulator executable,
# open Questa GUI and enter these commands in the Transcript window.

if {[file exists work]} {
    vdel -lib work -all
}
vlib work

vlog rtl/add_sub.v
vlog rtl/add_sub_unit.v
vlog testbench/tb_add_sub_unit.v

vsim -voptargs=+acc work.tb_add_sub_unit

add wave -divider "Inputs"
add wave sim:/tb_add_sub_unit/A
add wave sim:/tb_add_sub_unit/B
add wave sim:/tb_add_sub_unit/S

add wave -divider "Outputs"
add wave -radix signed sim:/tb_add_sub_unit/R
add wave sim:/tb_add_sub_unit/Rem
add wave sim:/tb_add_sub_unit/SF
add wave sim:/tb_add_sub_unit/ZF
add wave sim:/tb_add_sub_unit/DZF

run -all
