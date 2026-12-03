onerror {resume}
quietly virtual signal -install /tb_ahb_fir_filter/DUT { (context /tb_ahb_fir_filter/DUT )&{modwait , err , load_coeff , clear_coeff , new_coefficient_set ,fir_out ,sample_data ,coefficient_num }} extra
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_ahb_fir_filter/DUT/clk
add wave -noupdate /tb_ahb_fir_filter/DUT/n_rst
add wave -noupdate -expand -group outputs -color {Medium Spring Green} /tb_ahb_fir_filter/DUT/hresp
add wave -noupdate -expand -group outputs -color {Medium Spring Green} /tb_ahb_fir_filter/DUT/hrdata
add wave -noupdate -expand -group outputs -color {Medium Spring Green} /tb_ahb_fir_filter/DUT/fir_coefficient
add wave -noupdate -expand -group outputs -color {Medium Spring Green} /tb_ahb_fir_filter/DUT/data_ready
add wave -noupdate -group inputs /tb_ahb_fir_filter/DUT/haddr
add wave -noupdate -group inputs /tb_ahb_fir_filter/DUT/hsel
add wave -noupdate -group inputs /tb_ahb_fir_filter/DUT/htrans
add wave -noupdate -group inputs /tb_ahb_fir_filter/DUT/hwdata
add wave -noupdate -group inputs /tb_ahb_fir_filter/DUT/hsize
add wave -noupdate -group inputs /tb_ahb_fir_filter/DUT/hwrite
add wave -noupdate -group extra /tb_ahb_fir_filter/DUT/modwait
add wave -noupdate -group extra /tb_ahb_fir_filter/DUT/err
add wave -noupdate -group extra /tb_ahb_fir_filter/DUT/load_coeff
add wave -noupdate -group extra /tb_ahb_fir_filter/DUT/clear_coeff
add wave -noupdate -group extra /tb_ahb_fir_filter/DUT/new_coefficient_set
add wave -noupdate -group extra /tb_ahb_fir_filter/DUT/fir_out
add wave -noupdate -group extra /tb_ahb_fir_filter/DUT/sample_data
add wave -noupdate -group extra /tb_ahb_fir_filter/DUT/coefficient_num
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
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

WaveRestoreZoom {0 ps} {920800 ps}
