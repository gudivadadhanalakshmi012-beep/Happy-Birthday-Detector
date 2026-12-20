module display_controller (
    input wire i_clk,
    input wire i_rst,
    input wire [15:0] i_hit_count,

    output reg [15:0] o_display_count,
    output wire o_clear,
    output reg o_hit_count_valid
);

reg [13:0] clk_count;

wire second_tick;
assign second_tick = (clk_count == 14'd9999);

assign o_clear = second_tick;

always @(posedge i_clk) begin
    if (i_rst)
        clk_count <= 14'd0;
    else if (second_tick)
        clk_count <= 14'd0;
    else
        clk_count <= clk_count + 1'b1;
end

always @(posedge i_clk) begin
    if (i_rst) begin
        o_display_count <= 16'd0;
        o_hit_count_valid <= 1'b0;
    end
    else begin
        o_hit_count_valid <= 1'b0;

        if (second_tick) begin
            o_display_count <= i_hit_count;
            o_hit_count_valid <= 1'b1;
        end
    end
end

endmodule
