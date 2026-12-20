`timescale 1us/1ns

module tb;

reg i_clk;
reg i_rst;
reg i_tx_ena_n;

wire [27:0] o_hit_count;
wire o_hit_count_valid;

top DUT (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .i_tx_ena_n(i_tx_ena_n),
    .o_hit_count(o_hit_count),
    .o_hit_count_valid(o_hit_count_valid)
);

initial begin
    i_clk = 0;
    forever #50 i_clk = ~i_clk;
end

initial begin
    i_rst = 1;
    i_tx_ena_n = 1;

    #200;
    i_rst = 0;

    i_tx_ena_n = 0;

    #2500000;
    $finish;
end

initial begin
    $monitor("Time=%0t | Valid=%b | Display=%h",
             $time, o_hit_count_valid, o_hit_count);
end

endmodule
