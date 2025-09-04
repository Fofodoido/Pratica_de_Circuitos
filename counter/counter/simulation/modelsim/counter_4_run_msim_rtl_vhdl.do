transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {F:/Projetos Quartus/counter/counter_4.vhd}
vcom -93 -work work {F:/Projetos Quartus/counter/counter.vhd}
vcom -93 -work work {F:/Projetos Quartus/counter/bcd_seven_seg.vhd}
vcom -93 -work work {F:/Projetos Quartus/counter/four_digit_mux.vhd}

