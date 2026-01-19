## Switches (inputs X[1:0], Y[1:0])
set_property PACKAGE_PIN L16 [get_ports {X[1]}] ;# SW1
set_property IOSTANDARD LVCMOS33 [get_ports {X[1]}]

set_property PACKAGE_PIN J15 [get_ports {X[0]}] ;# SW0
set_property IOSTANDARD LVCMOS33 [get_ports {X[0]}]

set_property PACKAGE_PIN R15 [get_ports {Y[1]}] ;# SW3
set_property IOSTANDARD LVCMOS33 [get_ports {Y[1]}]

set_property PACKAGE_PIN M13 [get_ports {Y[0]}] ;# SW2
set_property IOSTANDARD LVCMOS33 [get_ports {Y[0]}]

## LEDs (outputs Z[3:0])
set_property PACKAGE_PIN H17 [get_ports {Z[0]}] ;# LED0
set_property IOSTANDARD LVCMOS33 [get_ports {Z[0]}]

set_property PACKAGE_PIN K15 [get_ports {Z[1]}] ;# LED1 (example pin, replace with real one)
set_property IOSTANDARD LVCMOS33 [get_ports {Z[1]}]

set_property PACKAGE_PIN J13 [get_ports {Z[2]}] ;# LED2 (example pin)
set_property IOSTANDARD LVCMOS33 [get_ports {Z[2]}]

set_property PACKAGE_PIN N14 [get_ports {Z[3]}] ;# LED3 (example pin)
set_property IOSTANDARD LVCMOS33 [get_ports {Z[3]}]
