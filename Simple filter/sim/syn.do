vmap nangate45 /eda/dk/nangate45/verilog/qsim2020.4
vsim -L nangate45 -sdftyp /tb_fir/UUT=../netlist/plac_and_route/myfir_NBIT10.sdf work.tb_fir -t 10ps -voptargs=+acc -suppress vsim-3448 -suppress vsim-2685
vcd file ../vcd/Filter.vcd
vcd add /tb_fir/UUT/*
add wave *
run 1500 ns
