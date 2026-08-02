`timescale 1ns/1ps
module TX_TB ();
    reg [7:0] P_DATA ;
    reg DATA_VALID,PAR_EN,PAR_TYP,CLK,RST ;
    wire BUSY , TX_OUT ;

    UART_TX_TOP DUT (
    .P_DATA(P_DATA),
    .DATA_VALID(DATA_VALID),.PAR_EN(PAR_EN),.PAR_TYP(PAR_TYP),.CLK(CLK),.RST(RST),
    .BUSY(BUSY),
    .TX_OUT(TX_OUT) 
    );

    initial begin
        CLK=0;
        forever begin
            #2.5 CLK=~CLK ;
        end
    end

    initial begin
        //reset and values initialization
        RST = 0 ;
        P_DATA = 0 ;
        DATA_VALID = 0 ;
        PAR_EN = 0 ; 
        PAR_TYP = 0 ;
        repeat(2)
        @(negedge CLK);
        //now put valid data with no parity 
        RST = 1 ;
        P_DATA = 8'b10101010 ;
        DATA_VALID = 1 ;
        repeat(10)  //1 for start bit + 8 for data + 1 for stop bit
        @(negedge CLK);
        DATA_VALID = 0 ;
        @(negedge CLK);
        //now with even parity 
        DATA_VALID = 1 ;
        PAR_EN = 1 ;
        repeat(11)
        @(negedge CLK);
        //odd parity back to back
        PAR_TYP = 1 ;
        repeat(12)
        @(negedge CLK);   
    $stop;

    end

endmodule