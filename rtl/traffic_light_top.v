
module traffic_light_top #(
    parameter integer CLK_FREQ_HZ = 50_000_000,
    parameter integer GREEN_TIME_SEC = 10,
    parameter integer YELLOW_TIME_SEC = 3
)(
    input wire clk,
    input wire rst,
    input wire enable,

    output wire NS_R,
    output wire NS_Y,
    output wire NS_G,

    output wire EW_R,
    output wire EW_Y,
    output wire EW_G
);

   
    wire timer_done;
    wire is_green_phase;

    
    traffic_light_fsm FSM (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .timer_done(timer_done),

        .NS_R(NS_R),
        .NS_Y(NS_Y),
        .NS_G(NS_G),

        .EW_R(EW_R),
        .EW_Y(EW_Y),
        .EW_G(EW_G),

        .is_green_phase(is_green_phase)
    );

    
    traffic_timer #(
        .CLK_FREQ_HZ(CLK_FREQ_HZ),
        .GREEN_TIME_SEC(GREEN_TIME_SEC),
        .YELLOW_TIME_SEC(YELLOW_TIME_SEC)
    ) TIMER (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .is_green_phase(is_green_phase),
        .timer_done(timer_done)
    );

endmodule
