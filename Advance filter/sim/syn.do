vmap nangate45 /eda/dk/nangate45/verilog/qsim2020.4
vsim -L nangate45 -sdftyp /tb_filter/UUT=../netlist/plac_and_route/myfir_NBIT10.sdf work.tb_filter -t 10ps -voptargs=+acc -suppress vsim-3448 -suppress vsim-2685
vcd file ../vcd/Filter.vcd
vcd add /tb_filter/UUT/*
add wave *
run 1500 ns
