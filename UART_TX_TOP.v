module UART_TX_TOP (
    input [7:0] P_DATA,
    input DATA_VALID,PAR_EN,PAR_TYP,CLK,RST,
    output BUSY,
    output TX_OUT 
);

    wire SER_DONE,SER_EN,SER_DATA,PAR_BIT;
    wire [1:0] MUX_SEL;
    
    //FSM
    FSM  FSM_Unit(
    .PAR_EN(PAR_EN),.DATA_VALID(DATA_VALID),.SER_DONE(SER_DONE),.CLK(CLK),.RST(RST),
    .MUX_SEL(MUX_SEL),
    .BUSY(BUSY),.SER_EN(SER_EN)
    );
    //Serializer
    Serializer Serializer_Unit(
        .P_DATA(P_DATA),
        .SER_EN(SER_EN),.CLK(CLK),.RST(RST) ,
        .SER_DATA(SER_DATA) , .SER_DONE(SER_DONE) 
    );
    //Parity_Calc
    Parity_Calc Parity_Calc_Unit(
    .P_DATA(P_DATA),
    .PAR_TYP(PAR_TYP),
    .PAR_BIT(PAR_BIT) 
    );
    //MUX
    MUX MUX_Unit(
    .SER_DATA(SER_DATA),.PAR_BIT(PAR_BIT),
    .MUX_SEL(MUX_SEL),
    .TX_OUT(TX_OUT) 
    );

endmodule