module FSM (
    input PAR_EN,DATA_VALID,SER_DONE,CLK,RST,
    output reg [1:0] MUX_SEL,
    output reg BUSY,SER_EN
);
    //State Names
    typedef enum bit [2:0] {
        IDLE = 3'b000,
        START = 3'b001,
        DATA = 3'b010,
        PARITY = 3'b011,
        STOP = 3'b100
    } state ;
    state CS , NS ;

    //State transition (Current State Logic)
    always @(posedge CLK or negedge RST)begin
        if(!RST)begin
            CS <= IDLE ;
        end
        else begin
            CS <= NS ;
        end
    end

    //Next State Logic
    always @(*) begin
        case(CS)
            IDLE:begin
                if(DATA_VALID)begin
                    NS = START ;
                end
                else
                    NS = IDLE ;
            end
            START:begin
                NS = DATA ; 
            end
            DATA:begin
                if(SER_DONE)begin
                    if (PAR_EN)begin
                        NS = PARITY ;
                    end
                    else begin
                        NS = STOP ;
                    end
                end
                else begin
                    NS = DATA ; 
                end
            end
            PARITY:begin
                NS = STOP ; 
            end
            STOP:begin
                if (DATA_VALID == 1)begin
                    NS = START ;
                end
                else begin
                    NS = IDLE ;
                end
            end
            default:begin
                NS = IDLE ;
            end
        endcase
    end

    //Output Logic
     always @(*) begin
        case(CS)
            IDLE:begin
                SER_EN = 0 ;
                MUX_SEL = 3 ;
                BUSY = 0 ;
            end
            START:begin
                SER_EN = 1 ;
                MUX_SEL = 0 ;
                BUSY = 1 ;
            end
            DATA:begin
                SER_EN = 1 ;
                MUX_SEL = 1 ;
                BUSY = 1 ;
            end
            PARITY:begin
                SER_EN = 0 ;
                MUX_SEL = 2 ;
                BUSY = 1 ;
            end
            STOP:begin
                SER_EN = 0 ;
                MUX_SEL = 3 ;
                BUSY = 1 ;
            end
            default:begin
                SER_EN = 0 ;
                MUX_SEL = 3 ;
                BUSY = 0 ;
            end
        endcase
    end


    
endmodule