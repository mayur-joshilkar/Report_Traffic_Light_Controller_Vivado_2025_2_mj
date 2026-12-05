`timescale 1ns / 1ps

module tb_Traffic_Light_Controller_mj;

    reg clk;
    reg rst;

    wire [2:0] light_M1;
    wire [2:0] light_S;
    wire [2:0] light_MT;
    wire [2:0] light_M2;

    // Instantiate DUT
    Traffic_Light_Controller_mj dut (
        .clk     (clk),
        .rst     (rst),
        .light_M1(light_M1),
        .light_S (light_S),
        .light_MT(light_MT),
        .light_M2(light_M2)
    );

    // 10 ns clock period
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Apply reset and run simulation
    initial begin
        rst = 1'b1;
        #20;
        rst = 1'b0;

        // Run for more than one complete traffic-light cycle
        #1500;

        $finish;
    end

    // Display important signals in simulator console
    initial begin
        $monitor("Time=%0t | rst=%b | state=%0d | count=%0d | M1=%b M2=%b MT=%b S=%b",
                 $time, rst, dut.ps, dut.count,
                 light_M1, light_M2, light_MT, light_S);
    end

endmodule
