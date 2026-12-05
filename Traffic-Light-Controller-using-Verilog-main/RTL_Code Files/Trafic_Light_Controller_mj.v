`timescale 1ns / 1ps

module Traffic_Light_Controller_mj (
    input  wire       clk,
    input  wire       rst,
    output reg  [2:0] light_M1,
    output reg  [2:0] light_S,
    output reg  [2:0] light_MT,
    output reg  [2:0] light_M2
);

    // State encoding
    localparam [2:0] S1 = 3'd0,
                     S2 = 3'd1,
                     S3 = 3'd2,
                     S4 = 3'd3,
                     S5 = 3'd4,
                     S6 = 3'd5;

    // Durations measured in clock cycles
    parameter [3:0] SEC7 = 4'd7,
                    SEC5 = 4'd5,
                    SEC3 = 4'd3,
                    SEC2 = 4'd2;

    reg [2:0] ps;
    reg [3:0] count;

    // State and counter registers; active-high asynchronous reset
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ps    <= S1;
            count <= 4'd0;
        end else begin
            case (ps)
                S1: begin
                    if (count < SEC7) begin
                        ps    <= S1;
                        count <= count + 1'b1;
                    end else begin
                        ps    <= S2;
                        count <= 4'd0;
                    end
                end

                S2: begin
                    if (count < SEC2) begin
                        ps    <= S2;
                        count <= count + 1'b1;
                    end else begin
                        ps    <= S3;
                        count <= 4'd0;
                    end
                end

                S3: begin
                    if (count < SEC5) begin
                        ps    <= S3;
                        count <= count + 1'b1;
                    end else begin
                        ps    <= S4;
                        count <= 4'd0;
                    end
                end

                S4: begin
                    if (count < SEC2) begin
                        ps    <= S4;
                        count <= count + 1'b1;
                    end else begin
                        ps    <= S5;
                        count <= 4'd0;
                    end
                end

                S5: begin
                    if (count < SEC3) begin
                        ps    <= S5;
                        count <= count + 1'b1;
                    end else begin
                        ps    <= S6;
                        count <= 4'd0;
                    end
                end

                S6: begin
                    if (count < SEC2) begin
                        ps    <= S6;
                        count <= count + 1'b1;
                    end else begin
                        ps    <= S1;
                        count <= 4'd0;
                    end
                end

                default: begin
                    ps    <= S1;
                    count <= 4'd0;
                end
            endcase
        end
    end

    // Traffic light outputs
    always @(*) begin
        // Safe default outputs
        light_M1 = 3'b000;
        light_M2 = 3'b000;
        light_MT = 3'b000;
        light_S  = 3'b000;

        case (ps)
            S1: begin
                light_M1 = 3'b001;
                light_M2 = 3'b001;
                light_MT = 3'b100;
                light_S  = 3'b100;
            end

            S2: begin
                light_M1 = 3'b001;
                light_M2 = 3'b010;
                light_MT = 3'b100;
                light_S  = 3'b100;
            end

            S3: begin
                light_M1 = 3'b001;
                light_M2 = 3'b100;
                light_MT = 3'b001;
                light_S  = 3'b100;
            end

            S4: begin
                light_M1 = 3'b010;
                light_M2 = 3'b100;
                light_MT = 3'b010;
                light_S  = 3'b100;
            end

            S5: begin
                light_M1 = 3'b100;
                light_M2 = 3'b100;
                light_MT = 3'b100;
                light_S  = 3'b001;
            end

            S6: begin
                light_M1 = 3'b100;
                light_M2 = 3'b100;
                light_MT = 3'b100;
                light_S  = 3'b010;
            end

            default: begin
                // Keep safe default outputs
            end
        endcase
    end

endmodule
