onerror {resume}
quietly virtual signal -install /tb_perceptron/pe { /tb_perceptron/pe/x[7:5]} x_mantissa
quietly virtual signal -install /tb_perceptron/pe { /tb_perceptron/pe/x[4:1]} x_exp
quietly virtual signal -install /tb_perceptron/pe {/tb_perceptron/pe/x[0]  } x_sign
quietly virtual signal -install /tb_perceptron/pe { /tb_perceptron/pe/previous_sum[7:5]} ps_mantissa
quietly virtual signal -install /tb_perceptron/pe { /tb_perceptron/pe/previous_sum[4:1]} ps_exp
quietly virtual signal -install /tb_perceptron/pe {/tb_perceptron/pe/previous_sum[0]  } ps_sign
quietly virtual signal -install /tb_perceptron/pe { /tb_perceptron/pe/weight[7:5]} weight_mantissa
quietly virtual signal -install /tb_perceptron/pe { /tb_perceptron/pe/weight[4:1]} weight_exp
quietly virtual signal -install /tb_perceptron/pe {/tb_perceptron/pe/weight[0]  } weight_sign
quietly virtual signal -install /tb_perceptron/pe { /tb_perceptron/pe/x_out[7:5]} x_out_mantissa
quietly virtual signal -install /tb_perceptron/pe { /tb_perceptron/pe/x_out[4:1]} x_out_exp
quietly virtual signal -install /tb_perceptron/pe {/tb_perceptron/pe/x_out[0]  } x_out_sign
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_perceptron/pe/x_mantissa
add wave -noupdate /tb_perceptron/pe/x_exp
add wave -noupdate /tb_perceptron/pe/x_sign
add wave -noupdate /tb_perceptron/pe/x
add wave -noupdate /tb_perceptron/pe/ps_mantissa
add wave -noupdate /tb_perceptron/pe/ps_exp
add wave -noupdate /tb_perceptron/pe/ps_sign
add wave -noupdate /tb_perceptron/pe/previous_sum
add wave -noupdate /tb_perceptron/pe/weight_mantissa
add wave -noupdate /tb_perceptron/pe/weight_exp
add wave -noupdate /tb_perceptron/pe/weight_sign
add wave -noupdate /tb_perceptron/pe/weight
add wave -noupdate {/tb_perceptron/pe/x_out[7]}
add wave -noupdate /tb_perceptron/pe/x_out_mantissa
add wave -noupdate /tb_perceptron/pe/x_out_exp
add wave -noupdate /tb_perceptron/pe/x_out_sign
add wave -noupdate -expand /tb_perceptron/pe/x_out
add wave -noupdate /tb_perceptron/pe/out
add wave -noupdate /tb_perceptron/pe/load
add wave -noupdate /tb_perceptron/pe/clk
add wave -noupdate /tb_perceptron/pe/n_rst
add wave -noupdate /tb_perceptron/pe/n34
add wave -noupdate /tb_perceptron/pe/n35
add wave -noupdate /tb_perceptron/pe/n36
add wave -noupdate /tb_perceptron/pe/n37
add wave -noupdate /tb_perceptron/pe/n38
add wave -noupdate /tb_perceptron/pe/n39
add wave -noupdate /tb_perceptron/pe/n40
add wave -noupdate /tb_perceptron/pe/n41
add wave -noupdate /tb_perceptron/pe/n42
add wave -noupdate /tb_perceptron/pe/n43
add wave -noupdate /tb_perceptron/pe/n44
add wave -noupdate /tb_perceptron/pe/n45
add wave -noupdate /tb_perceptron/pe/n46
add wave -noupdate /tb_perceptron/pe/n47
add wave -noupdate /tb_perceptron/pe/n48
add wave -noupdate /tb_perceptron/pe/n49
add wave -noupdate /tb_perceptron/pe/previous_sum_16
add wave -noupdate /tb_perceptron/pe/weight_16
add wave -noupdate /tb_perceptron/pe/x16
add wave -noupdate /tb_perceptron/pe/var2
add wave -noupdate /tb_perceptron/pe/var3
add wave -noupdate /tb_perceptron/pe/var1
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__0
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__1
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__2
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__3
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__4
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__5
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__6
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__7
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__8
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__9
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__10
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__11
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__12
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__13
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__14
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__15
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__16
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__17
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__18
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__19
add wave -noupdate /tb_perceptron/pe/SYNOPSYS_UNCONNECTED__20
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {85000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {84377 ps} {95560 ps}
