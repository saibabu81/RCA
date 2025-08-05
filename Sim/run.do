.main clear
#vlog ../Packages/package.sv
vlog ../Top/top.sv +acc +UVM_NO_RELNOTES
vsim -assertdebug top
#vsim -sv_seed random  -solvefaildebug=2 -assertdebug top 
add wave /top/intf/*
add wave /top/rtl/assertions/assert_1 /top/rtl/assertions/assert_2 /top/rtl/assertions/assert_3 /top/rtl/assertions/assert_4 /top/rtl/assertions/assert_5
run -all
