vlog+incdir+home/bhaskar2100/src\+define+UVM_NO_DPI top_module.sv
#vlog list.svh
vsim -novopt -suppress 12110 top -l result.log +UVM_TESTNAME=concurrent_wr_rd_virtual
add wave -position insertpoint sim:top/pintf/*
run -all

