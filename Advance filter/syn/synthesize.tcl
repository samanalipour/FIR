#!/usr/bin/env tclsh

# Open the file containing the list of file names
set file [open "VHDL_file_list.f" r]
set filename "Filter"
# Read each line from the file
while {[gets $file filename] != -1} {
    # Trim leading and trailing whitespaces
    set filename [string trim $filename]
    
    # Print the name of the current file
    puts "Analyzing file: $filename"
    
    #Run the analyze command on the current file
    analyze -library WORK -format vhdl "$filename"
}
# Close the file
close $file
set power_preserve_rtl_hier_names true
elaborate myfilter -architecture Behavioral -library WORK -parameter NBIT=10
create_clock -name MY_CLOCK -period 1.43 CLK
set_dont_touch_network MY_CLOCK 
set_clock_uncertainty 0.07 [get_clocks MY_CLOCK]
set_input_delay 0.5 -max -clock MY_CLOCK [remove_from_collection [all_inputs] CLK]
set_output_delay 0.5 -max -clock MY_CLOCK [all_outputs]
set OLOAD [load_of NangateOpenCellLibrary/BUF_X4/A]
set_load $OLOAD [all_outputs]
compile -gate_clock
#compile -map_effort high
#write -hierarchy -format vhdl -output "${filename}_postsyn.vhdl"
report_area > Area.txt
report_timing > Timing.txt
ungroup -all -flatten
change_names -hierarchy -rules verilog
write_sdf Filter.sdf
write_sdc Filter.sdc
write -f verilog -hierarchy -output Filter.v
exec rm -rf work
quit

