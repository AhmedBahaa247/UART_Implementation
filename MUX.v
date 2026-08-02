module MUX (
    input SER_DATA,PAR_BIT,
    input [1:0]MUX_SEL,
    output reg TX_OUT 
);
    parameter START_BIT = 0 ;
    parameter STOP_BIT = 1 ;

    always@(*)begin
        case(MUX_SEL)
            2'b00: TX_OUT = START_BIT ;
            2'b01: TX_OUT = SER_DATA ;
            2'b10: TX_OUT = PAR_BIT ;
            2'b11: TX_OUT = STOP_BIT ;
        endcase
    end
    
endmodule