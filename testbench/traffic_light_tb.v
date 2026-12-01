
`timescale 1ns/1ps

module traffic_light_tb;

  
    reg clk;
    reg rst;
    reg enable;

    wire NS_R, NS_Y, NS_G;
    wire EW_R, EW_Y, EW_G;

    
    traffic_light_top #(
        .CLK_FREQ_HZ(1),
        .GREEN_TIME_SEC(5),
        .YELLOW_TIME_SEC(2)
    ) DUT (
        .clk(clk),
        .rst(rst),
        .enable(enable),

        .NS_R(NS_R),
        .NS_Y(NS_Y),
        .NS_G(NS_G),

        .EW_R(EW_R),
        .EW_Y(EW_Y),
        .EW_G(EW_G)
    );

  
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

  
    
initial begin
    // Initial reset
    rst = 1;
    enable = 0;

    #20;
    rst = 0;
    enable = 1;

    // TEST 1: Let the controller run
    repeat (2) @(posedge clk);

    // TEST 2: Pause the controller
    #1 enable = 0;
    #30;

    // Resume
    enable = 1;

    // Allow the FSM to progress
    #200;

    // TEST 3: Apply reset while running
    rst = 1;

    // Hold reset for 20 ns
    #20;
    rst = 0;

    // Continue operation after reset
    // Wait for the final output check
    #1;

    // Print verification result
    if (errors == 0)
        $display("ALL OUTPUT CHECKS PASSED!");
    else
        $display("VERIFICATION FAILED: %0d errors", errors);

    $finish;
end


    
    initial begin
        $monitor(
            "Time=%0t | NS(RYG)=%b%b%b | EW(RYG)=%b%b%b",
            $time,
            NS_R, NS_Y, NS_G,
            EW_R, EW_Y, EW_G
        );
    end

    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, traffic_light_tb);
    end


    integer errors;

    initial begin
        errors = 0;
    end

    // Check traffic-light outputs after every rising clock edge
    always @(posedge clk) begin
        #1;

        if (!rst) begin
            case (DUT.FSM.state)

                2'b00: begin
                    if ({NS_R, NS_Y, NS_G, EW_R, EW_Y, EW_G}
                        !== 6'b001100) begin
                        $display("FAIL: Incorrect outputs in S0");
                        errors = errors + 1;
                    end
                end

                2'b01: begin
                    if ({NS_R, NS_Y, NS_G, EW_R, EW_Y, EW_G}
                        !== 6'b010100) begin
                        $display("FAIL: Incorrect outputs in S1");
                        errors = errors + 1;
                    end
                end

                2'b10: begin
                    if ({NS_R, NS_Y, NS_G, EW_R, EW_Y, EW_G}
                        !== 6'b100001) begin
                        $display("FAIL: Incorrect outputs in S2");
                        errors = errors + 1;
                    end
                end

                2'b11: begin
                    if ({NS_R, NS_Y, NS_G, EW_R, EW_Y, EW_G}
                        !== 6'b100010) begin
                        $display("FAIL: Incorrect outputs in S3");
                        errors = errors + 1;
                    end
                end

            endcase
        end
    end


endmodule
