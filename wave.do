onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /TX_TB/CLK
add wave -noupdate /TX_TB/RST
add wave -noupdate -expand -group DATA -radix binary /TX_TB/P_DATA
add wave -noupdate -expand -group DATA /TX_TB/DATA_VALID
add wave -noupdate -expand -group Parity_Configurator /TX_TB/PAR_EN
add wave -noupdate -expand -group Parity_Configurator /TX_TB/PAR_TYP
add wave -noupdate -expand -group Output -color {Medium Blue} /TX_TB/BUSY
add wave -noupdate -expand -group Output -color {Medium Blue} /TX_TB/TX_OUT
add wave -noupdate -expand -group Serializer /TX_TB/DUT/Serializer_Unit/SER_EN
add wave -noupdate -expand -group Serializer /TX_TB/DUT/Serializer_Unit/SER_DONE
add wave -noupdate -expand -group FSM_State /TX_TB/DUT/FSM_Unit/CS
add wave -noupdate -expand -group FSM_State /TX_TB/DUT/FSM_Unit/NS
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {41887 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {128 ns}
