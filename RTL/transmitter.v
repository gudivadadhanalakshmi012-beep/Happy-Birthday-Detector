module transmitter (
    input  wire       i_clk,
    input  wire       i_rst,
    input  wire       i_tx_ena_n,
    input  wire [9:0] i_data,

    output reg        o_tx_serial,
    output reg        o_tx_done
);

    reg [9:0] shift_reg;
    reg [3:0] bit_count;
    reg       busy;

    always @(posedge i_clk) begin
        if (i_rst) begin
            shift_reg   <= 10'd0;
            bit_count   <= 4'd0;
            busy        <= 1'b0;
            o_tx_serial <= 1'b0;
            o_tx_done   <= 1'b0;
        end
        else begin
            o_tx_done <= 1'b0;

            if (!busy) begin
                if (!i_tx_ena_n) begin
                    shift_reg   <= {1'b0, i_data[9:1]};
                    o_tx_serial <= i_data[0];
                    bit_count   <= 4'd1;
                    busy        <= 1'b1;
                end
            end
            else begin
                o_tx_serial <= shift_reg[0];
                shift_reg   <= {1'b0, shift_reg[9:1]};

                if (bit_count == 4'd9) begin
                    bit_count <= 4'd0;
                    busy      <= 1'b0;
                    o_tx_done <= 1'b1;
                end
                else begin
                    bit_count <= bit_count + 1'b1;
                end
            end
        end
    end

endmodule
