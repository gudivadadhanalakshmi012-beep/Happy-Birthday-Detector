module top (
    input wire i_clk,
    input wire i_rst,
    input wire i_tx_ena_n,

    output wire [27:0] o_hit_count,
    output wire o_hit_count_valid
);

// Internal signals
wire [9:0] data_word;
wire tx_serial;
wire tx_done;
wire birthday_hit;

wire [15:0] hit_count;
wire [15:0] display_binary;
wire clear_count;

wire [19:0] display_bcd;

wire [6:0] seg_ones;
wire [6:0] seg_tens;
wire [6:0] seg_hundreds;
wire [6:0] seg_thousands;


// 1. Data Generator
data_generator U1 (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .i_tx_done(tx_done),
    .o_data(data_word)
);


// 2. Transmitter
transmitter U2 (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .i_tx_ena_n(i_tx_ena_n),
    .i_data(data_word),
    .o_tx_serial(tx_serial),
    .o_tx_done(tx_done)
);


// 3. Birthday Detector
birthday_detector U3 (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .i_serial_data(tx_serial),
    .o_hit(birthday_hit)
);


// 4. Hit Counter
hit_counter U4 (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .i_hit(birthday_hit),
    .i_clear(clear_count),
    .o_hit_count(hit_count)
);


// 5. Display Controller
display_controller U5 (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .i_hit_count(hit_count),
    .o_display_count(display_binary),
    .o_clear(clear_count),
    .o_hit_count_valid(o_hit_count_valid)
);


// 6. Binary to BCD Converter
binary_to_bcd U6 (
    .i_binary(display_binary),
    .o_bcd(display_bcd)
);


// 7. Seven Segment Decoder - Ones
bcd_to_7segment U7 (
    .i_bcd(display_bcd[3:0]),
    .o_seg(seg_ones)
);


// 8. Seven Segment Decoder - Tens
bcd_to_7segment U8 (
    .i_bcd(display_bcd[7:4]),
    .o_seg(seg_tens)
);


// 9. Seven Segment Decoder - Hundreds
bcd_to_7segment U9 (
    .i_bcd(display_bcd[11:8]),
    .o_seg(seg_hundreds)
);


// 10. Seven Segment Decoder - Thousands
bcd_to_7segment U10 (
    .i_bcd(display_bcd[15:12]),
    .o_seg(seg_thousands)
);


// Combined Seven Segment Output
assign o_hit_count = {
    seg_thousands,
    seg_hundreds,
    seg_tens,
    seg_ones
};

endmodule
