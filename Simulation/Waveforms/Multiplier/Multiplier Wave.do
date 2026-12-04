onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix decimal -childformat {{{/Multiplier_tb/A[3]} -radix decimal} {{/Multiplier_tb/A[2]} -radix decimal} {{/Multiplier_tb/A[1]} -radix decimal} {{/Multiplier_tb/A[0]} -radix decimal}} -subitemconfig {{/Multiplier_tb/A[3]} {-radix decimal} {/Multiplier_tb/A[2]} {-radix decimal} {/Multiplier_tb/A[1]} {-radix decimal} {/Multiplier_tb/A[0]} {-radix decimal}} /Multiplier_tb/A
add wave -noupdate -radix decimal -childformat {{{/Multiplier_tb/B[3]} -radix decimal} {{/Multiplier_tb/B[2]} -radix decimal} {{/Multiplier_tb/B[1]} -radix decimal} {{/Multiplier_tb/B[0]} -radix decimal}} -subitemconfig {{/Multiplier_tb/B[3]} {-radix decimal} {/Multiplier_tb/B[2]} {-radix decimal} {/Multiplier_tb/B[1]} {-radix decimal} {/Multiplier_tb/B[0]} {-radix decimal}} /Multiplier_tb/B
add wave -noupdate -radix decimal -childformat {{{/Multiplier_tb/Y[7]} -radix decimal} {{/Multiplier_tb/Y[6]} -radix decimal} {{/Multiplier_tb/Y[5]} -radix decimal} {{/Multiplier_tb/Y[4]} -radix decimal} {{/Multiplier_tb/Y[3]} -radix decimal} {{/Multiplier_tb/Y[2]} -radix decimal} {{/Multiplier_tb/Y[1]} -radix decimal} {{/Multiplier_tb/Y[0]} -radix decimal}} -subitemconfig {{/Multiplier_tb/Y[7]} {-radix decimal} {/Multiplier_tb/Y[6]} {-radix decimal} {/Multiplier_tb/Y[5]} {-radix decimal} {/Multiplier_tb/Y[4]} {-radix decimal} {/Multiplier_tb/Y[3]} {-radix decimal} {/Multiplier_tb/Y[2]} {-radix decimal} {/Multiplier_tb/Y[1]} {-radix decimal} {/Multiplier_tb/Y[0]} {-radix decimal}} /Multiplier_tb/Y
add wave -noupdate -radix decimal -childformat {{{/Multiplier_tb/expected[7]} -radix decimal} {{/Multiplier_tb/expected[6]} -radix decimal} {{/Multiplier_tb/expected[5]} -radix decimal} {{/Multiplier_tb/expected[4]} -radix decimal} {{/Multiplier_tb/expected[3]} -radix decimal} {{/Multiplier_tb/expected[2]} -radix decimal} {{/Multiplier_tb/expected[1]} -radix decimal} {{/Multiplier_tb/expected[0]} -radix decimal}} -subitemconfig {{/Multiplier_tb/expected[7]} {-radix decimal} {/Multiplier_tb/expected[6]} {-radix decimal} {/Multiplier_tb/expected[5]} {-radix decimal} {/Multiplier_tb/expected[4]} {-radix decimal} {/Multiplier_tb/expected[3]} {-radix decimal} {/Multiplier_tb/expected[2]} {-radix decimal} {/Multiplier_tb/expected[1]} {-radix decimal} {/Multiplier_tb/expected[0]} {-radix decimal}} /Multiplier_tb/expected
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {2557850 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {2048 ps}
