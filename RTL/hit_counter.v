module hit_counter (
    input wire i_clk,
    input wire i_rst,
    input wire i_hit,
    input wire i_clear,
    output reg [15:0] o_hit_count
);

always @(posedge i_clk) begin
    if (i_rst) begin
        o_hit_count <= 16'd0;
    end
    else if (i_clear) begin
        o_hit_count <= 16'd0;
    end
    else if (i_hit) begin
        o_hit_count <= o_hit_count + 1'b1;
    end
end

endmodule
