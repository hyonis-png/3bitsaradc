module sar_controller (
    input logic clk,
    input logic reset,
    input logic comp_out,
    output logic [2:0] dac_out,
    output logic [2:0] result,
    output logic done
);

typedef enum logic [1:0] {
    SAMPLE,
    TEST_B2,
    TEST_B1,
    TEST_B0
} state_t;

state_t state;

always_ff @(posedge clk or posedge reset) begin
    if (reset) begin
        state   <= SAMPLE;
        dac_out <= 3'b100;
        result  <= 3'b000;
        done    <= 1'b0;
    end else begin
        case (state)

            SAMPLE: begin
                dac_out <= 3'b100;
                done    <= 1'b0;
                state   <= TEST_B2;
            end

            TEST_B2: begin
                dac_out[2] <= ~comp_out;
                dac_out[1] <= 1'b1;
                dac_out[0] <= 1'b0;
                state      <= TEST_B1;
            end

            TEST_B1: begin
                dac_out[1] <= ~comp_out;
                dac_out[0] <= 1'b1;
                state      <= TEST_B0;
            end

            TEST_B0: begin
                dac_out[0] <= ~comp_out;
                result <= {dac_out[2:1], ~comp_out};
                done   <= 1'b1;
                state  <= SAMPLE;
            end

        endcase
    end
end

endmodule

