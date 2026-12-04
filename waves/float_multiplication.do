onerror {resume}
quietly virtual signal -install /tb_float_multiplication/fa1 { /tb_float_multiplication/fa1/in1[15:6]} mantissa1
quietly virtual signal -install /tb_float_multiplication/fa1 { /tb_float_multiplication/fa1/in1[5:1]} exponent
quietly virtual signal -install /tb_float_multiplication/fa1 { /tb_float_multiplication/fa1/out[15:6]} mantissa1001
quietly virtual signal -install /tb_float_multiplication/fa1 { /tb_float_multiplication/fa1/out[5:1]} exponent_out
quietly virtual signal -install /tb_float_multiplication/fa1 { /tb_float_multiplication/fa1/in2[15:6]} mantissa_2
quietly virtual signal -install /tb_float_multiplication/fa1 { /tb_float_multiplication/fa1/in2[5:1]} exponent2
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /tb_float_multiplication/fa1/mantissa1
add wave -noupdate -radix unsigned /tb_float_multiplication/fa1/exponent
add wave -noupdate /tb_float_multiplication/fa1/in1
add wave -noupdate -radix unsigned /tb_float_multiplication/fa1/mantissa_2
add wave -noupdate -radix unsigned /tb_float_multiplication/fa1/exponent2
add wave -noupdate -label sign_bit {/tb_float_multiplication/fa1/in2[0]}
add wave -noupdate /tb_float_multiplication/fa1/in2
add wave -noupdate -label mantissa_out -radix unsigned /tb_float_multiplication/fa1/mantissa1001
add wave -noupdate -radix unsigned /tb_float_multiplication/fa1/exponent_out
add wave -noupdate -label sign_out {/tb_float_multiplication/fa1/out[0]}
add wave -noupdate /tb_float_multiplication/fa1/out
add wave -noupdate /tb_float_multiplication/fa1/N6
add wave -noupdate /tb_float_multiplication/fa1/N7
add wave -noupdate /tb_float_multiplication/fa1/N8
add wave -noupdate /tb_float_multiplication/fa1/N9
add wave -noupdate /tb_float_multiplication/fa1/N10
add wave -noupdate /tb_float_multiplication/fa1/N11
add wave -noupdate /tb_float_multiplication/fa1/N12
add wave -noupdate /tb_float_multiplication/fa1/N13
add wave -noupdate /tb_float_multiplication/fa1/N14
add wave -noupdate /tb_float_multiplication/fa1/N15
add wave -noupdate /tb_float_multiplication/fa1/N16
add wave -noupdate /tb_float_multiplication/fa1/N17
add wave -noupdate /tb_float_multiplication/fa1/N89
add wave -noupdate /tb_float_multiplication/fa1/N93
add wave -noupdate /tb_float_multiplication/fa1/n75
add wave -noupdate /tb_float_multiplication/fa1/n76
add wave -noupdate /tb_float_multiplication/fa1/n77
add wave -noupdate /tb_float_multiplication/fa1/n78
add wave -noupdate /tb_float_multiplication/fa1/n79
add wave -noupdate /tb_float_multiplication/fa1/n80
add wave -noupdate /tb_float_multiplication/fa1/n81
add wave -noupdate /tb_float_multiplication/fa1/n82
add wave -noupdate /tb_float_multiplication/fa1/n83
add wave -noupdate /tb_float_multiplication/fa1/n84
add wave -noupdate /tb_float_multiplication/fa1/n85
add wave -noupdate /tb_float_multiplication/fa1/n86
add wave -noupdate /tb_float_multiplication/fa1/n87
add wave -noupdate /tb_float_multiplication/fa1/n88
add wave -noupdate /tb_float_multiplication/fa1/n89
add wave -noupdate /tb_float_multiplication/fa1/n90
add wave -noupdate /tb_float_multiplication/fa1/n91
add wave -noupdate /tb_float_multiplication/fa1/n92
add wave -noupdate /tb_float_multiplication/fa1/n93
add wave -noupdate /tb_float_multiplication/fa1/n94
add wave -noupdate /tb_float_multiplication/fa1/n95
add wave -noupdate /tb_float_multiplication/fa1/n96
add wave -noupdate /tb_float_multiplication/fa1/n97
add wave -noupdate /tb_float_multiplication/fa1/n98
add wave -noupdate /tb_float_multiplication/fa1/n99
add wave -noupdate /tb_float_multiplication/fa1/n100
add wave -noupdate /tb_float_multiplication/fa1/n101
add wave -noupdate /tb_float_multiplication/fa1/n102
add wave -noupdate /tb_float_multiplication/fa1/n103
add wave -noupdate /tb_float_multiplication/fa1/n104
add wave -noupdate /tb_float_multiplication/fa1/n105
add wave -noupdate /tb_float_multiplication/fa1/n106
add wave -noupdate /tb_float_multiplication/fa1/n107
add wave -noupdate /tb_float_multiplication/fa1/n108
add wave -noupdate /tb_float_multiplication/fa1/n109
add wave -noupdate /tb_float_multiplication/fa1/n110
add wave -noupdate /tb_float_multiplication/fa1/n111
add wave -noupdate /tb_float_multiplication/fa1/n112
add wave -noupdate /tb_float_multiplication/fa1/n113
add wave -noupdate /tb_float_multiplication/fa1/n114
add wave -noupdate /tb_float_multiplication/fa1/n115
add wave -noupdate /tb_float_multiplication/fa1/n116
add wave -noupdate /tb_float_multiplication/fa1/n117
add wave -noupdate /tb_float_multiplication/fa1/n118
add wave -noupdate /tb_float_multiplication/fa1/n119
add wave -noupdate /tb_float_multiplication/fa1/n120
add wave -noupdate /tb_float_multiplication/fa1/n121
add wave -noupdate /tb_float_multiplication/fa1/n122
add wave -noupdate /tb_float_multiplication/fa1/n123
add wave -noupdate /tb_float_multiplication/fa1/n124
add wave -noupdate /tb_float_multiplication/fa1/n125
add wave -noupdate /tb_float_multiplication/fa1/n126
add wave -noupdate /tb_float_multiplication/fa1/n127
add wave -noupdate /tb_float_multiplication/fa1/n128
add wave -noupdate /tb_float_multiplication/fa1/n129
add wave -noupdate /tb_float_multiplication/fa1/n130
add wave -noupdate /tb_float_multiplication/fa1/n131
add wave -noupdate /tb_float_multiplication/fa1/n132
add wave -noupdate /tb_float_multiplication/fa1/n133
add wave -noupdate /tb_float_multiplication/fa1/n134
add wave -noupdate /tb_float_multiplication/fa1/n135
add wave -noupdate /tb_float_multiplication/fa1/n136
add wave -noupdate /tb_float_multiplication/fa1/n137
add wave -noupdate /tb_float_multiplication/fa1/n138
add wave -noupdate /tb_float_multiplication/fa1/n139
add wave -noupdate /tb_float_multiplication/fa1/n140
add wave -noupdate /tb_float_multiplication/fa1/n141
add wave -noupdate /tb_float_multiplication/fa1/n142
add wave -noupdate /tb_float_multiplication/fa1/n143
add wave -noupdate /tb_float_multiplication/fa1/n144
add wave -noupdate /tb_float_multiplication/fa1/n145
add wave -noupdate /tb_float_multiplication/fa1/n146
add wave -noupdate /tb_float_multiplication/fa1/n147
add wave -noupdate /tb_float_multiplication/fa1/n148
add wave -noupdate /tb_float_multiplication/fa1/n149
add wave -noupdate /tb_float_multiplication/fa1/n150
add wave -noupdate /tb_float_multiplication/fa1/n151
add wave -noupdate /tb_float_multiplication/fa1/n152
add wave -noupdate /tb_float_multiplication/fa1/n153
add wave -noupdate /tb_float_multiplication/fa1/n154
add wave -noupdate /tb_float_multiplication/fa1/n155
add wave -noupdate /tb_float_multiplication/fa1/n156
add wave -noupdate /tb_float_multiplication/fa1/n157
add wave -noupdate /tb_float_multiplication/fa1/n158
add wave -noupdate /tb_float_multiplication/fa1/n159
add wave -noupdate /tb_float_multiplication/fa1/n160
add wave -noupdate /tb_float_multiplication/fa1/n161
add wave -noupdate /tb_float_multiplication/fa1/n162
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__0
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__1
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__2
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__3
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__4
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__5
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__6
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__7
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__8
add wave -noupdate /tb_float_multiplication/fa1/SYNOPSYS_UNCONNECTED__9
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {7093 ps} 0}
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
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {16298 ps}
