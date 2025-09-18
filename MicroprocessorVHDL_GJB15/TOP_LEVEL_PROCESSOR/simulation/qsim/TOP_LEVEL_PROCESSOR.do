onerror {exit -code 1}
vlib work
vcom -work work TOP_LEVEL_PROCESSOR.vho
vcom -work work Waveform.vwf.vht
vsim -c -t 1ps -L cyclonev -L altera -L altera_mf -L 220model -L sgate -L altera_lnsim work.TOP_LEVEL_PROCESSOR_vhd_vec_tst
vcd file -direction TOP_LEVEL_PROCESSOR.msim.vcd
vcd add -internal TOP_LEVEL_PROCESSOR_vhd_vec_tst/*
vcd add -internal TOP_LEVEL_PROCESSOR_vhd_vec_tst/i1/*
proc simTimestamp {} {
    echo "Simulation time: $::now ps"
    if { [string equal running [runStatus]] } {
        after 2500 simTimestamp
    }
}
after 2500 simTimestamp
run -all
quit -f





