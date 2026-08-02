module Parity_Calc (
    input [7:0] P_DATA,
    input PAR_TYP,
    output reg PAR_BIT 
);

    always@(*)begin
        if(PAR_TYP)begin
            //ODD
            PAR_BIT = ~(^(P_DATA)) ;
        end
        else begin
            //EVEN
            PAR_BIT = ^(P_DATA) ;
        end
    end
    
endmodule