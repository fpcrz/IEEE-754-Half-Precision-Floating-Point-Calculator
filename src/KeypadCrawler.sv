module KeypadCrawler
(
	input logic clock,
	input logic OnOff,
	input logic load,
	input logic reset,
	input logic [3:0] row,
	output logic [3:0] column,
	output logic [3:0] cat,
	output logic [6:0] seg
);

logic [63:0] data_out;

keypad_input #(5'd16)keypad_input_inst
(
	.clk(clock) ,	// input  clk_sig
	.reset(reset) ,	// input  reset_sig
	.row(row) ,	// input [3:0] row_sig
	.col(column) ,	// output [3:0] col_sig
	.out(data_out) ,	// output [((DIGITS*4)-1):0] out_sig
	.value(value_sig) ,	// output [3:0] value_sig ---- NOT IN USE
	.trig(trig_sig) 	// output  trig_sig ---- NOT IN USE
);

Crawler Crawler_inst
(
	.clock(clock) ,	// input  clock_sig
	.OnOff(OnOff) ,	// input  OnOff_sig
	.load(load) ,	// input  load_sig
	.reset(reset) ,	// input  reset_sig
	.data_in(data_out) ,	// input [((BLOCKS*WIDTH)-1):0] data_in_sig
	.cat(cat) ,	// output [3:0] cat_sig
	.seg(seg) 	// output [6:0] seg_sig
);

endmodule