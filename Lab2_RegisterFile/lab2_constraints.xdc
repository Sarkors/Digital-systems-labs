## Switches 0-3 din
set_property PACKAGE_PIN L16 [get_ports {din[1]}] ;# SW1
set_property IOSTANDARD LVCMOS33 [get_ports {din[1]}]

set_property PACKAGE_PIN J15 [get_ports {din[0]}] ;# SW0
set_property IOSTANDARD LVCMOS33 [get_ports {din[0]}]

set_property PACKAGE_PIN R15 [get_ports {din[3]}] ;# SW3
set_property IOSTANDARD LVCMOS33 [get_ports {din[3]}]

set_property PACKAGE_PIN M13 [get_ports {din[2]}] ;# SW2
set_property IOSTANDARD LVCMOS33 [get_ports {din[2]}]

##Switches 15-13 addr
set_property PACKAGE_PIN V10 [get_ports {addr[2]}] ;# SW15
set_property IOSTANDARD LVCMOS33 [get_ports {addr[2]}]

set_property PACKAGE_PIN U11 [get_ports {addr[1]}] ;# SW14
set_property IOSTANDARD LVCMOS33 [get_ports {addr[1]}]

set_property PACKAGE_PIN U12 [get_ports {addr[0]}] ;# SW13
set_property IOSTANDARD LVCMOS33 [get_ports {addr[0]}]

## LEDs 3-0
set_property PACKAGE_PIN H17 [get_ports {dout[0]}] ;# LED0
set_property IOSTANDARD LVCMOS33 [get_ports {dout[0]}]

set_property PACKAGE_PIN K15 [get_ports {dout[1]}] ;# LED1  
set_property IOSTANDARD LVCMOS33 [get_ports {dout[1]}]

set_property PACKAGE_PIN J13 [get_ports {dout[2]}] ;# LED2 
set_property IOSTANDARD LVCMOS33 [get_ports {dout[2]}]

set_property PACKAGE_PIN N14 [get_ports {dout[3]}] ;# LED3 
set_property IOSTANDARD LVCMOS33 [get_ports {dout[3]}]


## Clock
set_property PACKAGE_PIN E3 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]

## Reset
set_property PACKAGE_PIN C12 [get_ports {rst}]
set_property IOSTANDARD LVCMOS33 [get_ports {rst}]

## Write enable
set_property PACKAGE_PIN P17 [get_ports {we}]
set_property IOSTANDARD LVCMOS33 [get_ports {we}]