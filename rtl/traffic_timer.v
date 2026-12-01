
module traffic_timer #(
    parameter integer CLK_FREQ_HZ=50_000_000,
    parameter integer GREEN_TIME_SEC=10,
    parameter integer YELLOW_TIME_SEC=3
)(
    input wire clk,
    input wire rst,
    input wire enable,
    input wire is_green_phase,
    output wire timer_done
);

    localparam integer GREEN_CYCLES=
        CLK_FREQ_HZ * GREEN_TIME_SEC;

    localparam integer YELLOW_CYCLES=
        CLK_FREQ_HZ * YELLOW_TIME_SEC;

    localparam integer MAX_CYCLES =
        (GREEN_CYCLES > YELLOW_CYCLES)?
        GREEN_CYCLES:YELLOW_CYCLES;
    
    localparam integer COUNTER_WIDTH=
        (MAX_CYCLES<=1)?1:$clog2(MAX_CYCLES+1);
    
    reg[COUNTER_WIDTH-1:0]timer_count;

    wire[COUNTER_WIDTH-1:0] phase_count;

    assign phase_count = is_green_phase?
    GREEN_CYCLES:YELLOW_CYCLES;


    assign timer_done = enable && (timer_count == phase_count-1'b1);

    always @(posedge clk)begin 
        if(rst) begin
            timer_count<=0;
        end
        else if (enable)begin
            if(timer_done)
                timer_count<=0;
            else
                timer_count <= timer_count + 1'b1;
        end
    end
endmodule



    