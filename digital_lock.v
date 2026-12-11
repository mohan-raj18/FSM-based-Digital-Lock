module digital_lock(
    input clk,
    input rst,
    input in,
    output reg unlock
);

    reg [2:0] state;

    parameter S0 = 3'd0,
              S1 = 3'd1,
              S2 = 3'd2,
              S3 = 3'd3,
              S4 = 3'd4;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S0;
            unlock <= 0;
        end
        else begin
            case (state)
                S0 : state <= (in == 1) ? S1 : S0;
                S1 : state <= (in == 0) ? S2 : S1;
                S2 : state <= (in == 1) ? S3 : S0;
                S3 : state <= (in == 1) ? S4 : S0;
                S4 : begin
                    unlock <= 1;
                    state <= S0;
                end
                default: state <= S0;
            endcase
        end
    end
endmodule