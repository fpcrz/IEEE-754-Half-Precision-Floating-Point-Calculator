module KeyPadInterface

(
	input logic clock,
	input logic reset,
	input logic [3:0] row,
	output logic [6:0] seg_sig,
	output logic [3:0] cat_sig,
	output logic [3:0] column_sig,
	output logic [3:0] value_sig,
	output logic trig_sig
);

logic [15:0] keypad_out;

keypad_input keypad_input_inst
(
	.clk(clock) ,	// input  clk_sig
	.reset(reset) ,	// input  reset_sig
	.row(row) ,	// input [3:0] row_sig
	.col(column_sig) ,	// output [3:0] col_sig
	.out(keypad_out) ,	// output [((DIGITS*4)-1):0] out_sig
	.value(value_sig) ,	// output [3:0] value_sig
	.trig(trig_sig) 	// output  trig_sig
);

muxSevenSeg muxSevenSeg_inst
(
	.clock(clock) ,	// input  clock_sig
	.HEX0(keypad_out [3:0]) ,	// input [3:0] HEX0_sig
	.HEX1(keypad_out [7:4]) ,	// input [3:0] HEX1_sig
	.HEX2(keypad_out [11:8]) ,	// input [3:0] HEX2_sig
	.HEX3(keypad_out [15:12]) ,	// input [3:0] HEX3_sig
	.load(~trig_sig) ,	// input  load_sig
	.reset(reset) ,	// input  reset_sig
	.seg(seg_sig) ,	// output [6:0] seg_sig
	.cat(cat_sig) 	// output [3:0] cat_sig
);


endmodule