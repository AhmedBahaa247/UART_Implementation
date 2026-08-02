module Serializer (
    input [7:0] P_DATA,
    input SER_EN,CLK,RST ,
    output reg SER_DATA , SER_DONE 
);
    reg [7:0] P_DATA_TEMP ; 
    reg [2:0] Counter ;

    always@(posedge CLK)begin
        if(SER_EN)begin
            Counter <= Counter + 1 ;
            SER_DATA <= P_DATA_TEMP[0] ;
            P_DATA_TEMP <= P_DATA_TEMP >> 1 ;
            if(Counter == 7)begin
                SER_DONE <= 1 ;
            end
        end
        else begin
            SER_DONE <=0 ;
            Counter <= 0 ;
            P_DATA_TEMP <= P_DATA ;
            
           
        end
    end
    
endmodule