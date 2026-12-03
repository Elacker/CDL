onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_ahb_subordinate/DUT/clk
add wave -noupdate /tb_ahb_subordinate/DUT/n_rst
add wave -noupdate /tb_ahb_subordinate/DUT/data_ready
add wave -noupdate /tb_ahb_subordinate/DUT/new_coefficient_set
add wave -noupdate /tb_ahb_subordinate/DUT/hresp
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/sample_data
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/coefficient_num
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/fir_coefficient
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/fir_out
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/haddr
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/htrans
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/hwdata
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/hrdata
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/clear_coeff
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/modwait
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/err
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/hsel
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/hsize
add wave -noupdate -group signals -color Cyan /tb_ahb_subordinate/DUT/hwrite
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[haddr][3] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[haddr][2] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[haddr][1] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[haddr][0] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwrite] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][15] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][14] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][13] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][12] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][11] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][10] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][9] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][8] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][7] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][6] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][5] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][4] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][3] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][2] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][1] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp1[hwdata][0] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp2[hsel] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp2[haddr][3] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp2[haddr][2] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp2[haddr][1] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp2[haddr][0] }
add wave -noupdate -group pipeline_signal {/tb_ahb_subordinate/DUT/\inp2[hwrite] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f1][0] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f2][0] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f3][0] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[f4][0] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\r[sample_data][0] }
add wave -noupdate -group registers /tb_ahb_subordinate/DUT/last_write
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f1][0] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f2][0] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f3][0] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][15] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][14] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][13] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][12] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][11] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][10] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][9] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][8] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][7] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][6] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][5] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][4] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][3] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][2] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][1] }
add wave -noupdate -group registers {/tb_ahb_subordinate/DUT/\n_reg[f4][0] }
add wave -noupdate /tb_ahb_subordinate/DUT/n_rawdata
add wave -noupdate /tb_ahb_subordinate/DUT/rawdata
add wave -noupdate /tb_ahb_subordinate/DUT/last_addr
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {2228319 ps} 0}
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
WaveRestoreZoom {0 ps} {610530 ps}
