module data_generator (
    input wire i_clk,
    input wire i_rst,
    input wire i_tx_done,
    output wire [9:0] o_data
);
 
reg [9:0] count;
 
always @(posedge i_clk) begin
    if (i_rst)
        count <= 10'd0;
    else if (i_tx_done)
        count <= count + 1'b1;
end
 
assign o_data = count + (i_tx_done ? 10'd1 : 10'd0);
 
endmodule
