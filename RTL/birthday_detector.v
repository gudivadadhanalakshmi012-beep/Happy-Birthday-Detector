module birthday_detector (
    input  wire       i_clk,
    input  wire       i_rst,
    input  wire       i_serial_data,
    output reg        o_hit
);

    reg [8:0] shift_reg;
    reg [8:0] next_shift_reg;

    always @(*) begin
        next_shift_reg = {shift_reg[7:0], i_serial_data};
    end

    always @(posedge i_clk) begin
        if (i_rst) begin
            shift_reg <= 9'b000000000;
            o_hit     <= 1'b0;
        end
        else begin
            shift_reg <= next_shift_reg;

            if (next_shift_reg == 9'b010010010)
                o_hit <= 1'b1;
            else
                o_hit <= 1'b0;
        end
    end

endmodule
