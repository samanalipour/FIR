read_verilog -netlist ../netlist/clock_gating/Filter.v
current_design myfilter_NBIT10
read_saif -input ../saif/Filter.saif -instance tb_fir/UUT -unit ns -scale 1
create_clock -name MY_CLK -period 1.43 CLK
report_power > switching.txt
exit