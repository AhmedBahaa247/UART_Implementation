vlib work
vlog *.*v
vsim -voptargs=+acc work.TX_TB
do wave.do
run -all