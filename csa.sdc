
#========================================
# SDC for 4-bit Carry Select Adder (CSA)
#========================================

# Virtual clock
create_clock -name virtual_clk -period 10

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks virtual_clk]

# Input delay constraints
set_input_delay 2 -clock virtual_clk \
[get_ports {A[0] A[1] A[2] A[3] B[0] B[1] B[2] B[3] Cin}]

# Output delay constraints
set_output_delay 2 -clock virtual_clk \
[get_ports {Sum[0] Sum[1] Sum[2] Sum[3] Cout}]

# Input transition
set_input_transition 0.1 \
[get_ports {A[0] A[1] A[2] A[3] B[0] B[1] B[2] B[3] Cin}]

# Output load
set_load 0.05 \
[get_ports {Sum[0] Sum[1] Sum[2] Sum[3] Cout}]

#========================================
# End of SDC
#========================================
