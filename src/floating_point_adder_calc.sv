module floating_point_adder_calc
(
	input logic clock,
	input logic reset,
	input logic loadA, loadB, loadSum,
	input logic [3:0] row,
	output logic [3:0] col,
	output logic [6:0] seg,
	output logic [3:0] cat
);

logic [15:0] regA, regB;
logic [15:0] result, keypad_output, displayNum;

keypad_input keypad_input_inst
(
	.clk(clock) ,	// input  clk_sig
	.reset(reset) ,	// input  reset_sig
	.row(row) ,	// input [3:0] row_sig
	.col(col) ,	// output [3:0] col_sig
	.out(keypad_output) ,	// output [((DIGITS*4)-1):0] out_sig
	.value(value_sig) ,	// output [3:0] value_sig
	.trig(trig_val) 	// output  trig_sig
);

floating_point_adder floating_point_adder_inst
(
	.a(regA) ,	// input [15:0] a_sig
	.b(regB) ,	// input [15:0] b_sig
	.result(result) 	// output [15:0] result_sig
);

mux3_to_1 mux3_to_1_inst
(
	.clk(clock) ,	// input  clk_sig
	.loadA(loadA) ,	// input  loadA_sig
	.loadB(loadB) ,	// input  loadB_sig
	.loadSum(loadSum) ,	// input  loadSum_sig
	.reset(reset) ,
	.num(keypad_output) ,	// input [15:0] num_sig
	.sum(result) ,	// input [15:0] sum_sig
	.displayNum(displayNum) ,	// output [15:0] displayNum_sig
	.regA(regA) ,	// output [15:0] regA_sig
	.regB(regB) 	// output [15:0] regB_sig
);

muxSevenSeg muxSevenSeg_inst
(
	.clock(clock) ,	// input  clock_sig
	.HEX0(displayNum[3:0]) ,	// input [3:0] HEX0_sig
	.HEX1(displayNum[7:4]) ,	// input [3:0] HEX1_sig
	.HEX2(displayNum[11:8]) ,	// input [3:0] HEX2_sig
	.HEX3(displayNum[15:12]) ,	// input [3:0] HEX3_sig
	.load(clock) ,	// input  load_sig
	.reset(reset) ,	// input  reset_sig
	.seg(seg) ,	// output [6:0] seg_sig
	.cat(cat) 	// output [3:0] cat_sig
);

endmodule