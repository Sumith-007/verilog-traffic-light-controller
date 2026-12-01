module traffic_light_fsm (
    input wire clk,
    input wire rst,
    input wire enable,
    input wire timer_done,
    
    output reg NS_R,
    output reg NS_Y,
    output reg NS_G,

    output reg EW_R,
    output reg EW_Y,
    output reg EW_G,

    output wire is_green_phase
);

    localparam S0 = 2'b00;
    localparam S1 = 2'b01;
    localparam S2 = 2'b10;
    localparam S3 = 2'b11;

    reg [1:0]state;
    reg [1:0]next_state;
    

    always @(*)begin
        case (state)

            S0:begin
                if(timer_done)
                    next_state=S1;
                else
                next_state=S0;
            end

            S1:begin
                if(timer_done)
                    next_state=S2;
                else
                next_state=S1;
            end

            S2:begin
                if(timer_done)
                    next_state=S3;
                else
                next_state=S2;
            end

            S3:begin
                if(timer_done)
                    next_state=S0;
                else
                next_state=S3;
            end

            default : next_state=S0;
        endcase

    end

    always@(posedge clk)begin
        if(rst)
            state<=S0;
        else if(enable)
            state <= next_state;

    end

    always@(*)begin

        NS_R = 0;
        NS_Y = 0;
        NS_G = 0;

        EW_R = 0;
        EW_Y = 0;
        EW_G = 0;

        case(state)
            S0: begin
                NS_G = 1;
                EW_R = 1;
            end

            S1: begin
                NS_Y = 1;
                EW_R = 1;
            end

            S2: begin
                NS_R = 1;
                EW_G = 1;
            end

            S3: begin
                NS_R = 1;
                EW_Y = 1;
            end

            default: begin
                NS_R = 1;
                EW_R = 1;
            end

        endcase
    end

    assign is_green_phase = (state==S0)||(state==S2);

endmodule
            

