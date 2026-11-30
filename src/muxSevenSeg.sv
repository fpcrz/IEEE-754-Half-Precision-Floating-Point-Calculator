module muxSevenSeg
(
	input logic clock,
	input logic [3:0] HEX0, HEX1, HEX2, HEX3,
	input logic load,
	input logic reset,
	output logic [6:0] seg,
	output logic [3:0] cat
);

logic PIPO_reset;
logic [1:0] sel;
logic [3:0] HEX0_OUT, HEX1_OUT, HEX2_OUT, HEX3_OUT;
logic [3:0] MUX_OUT;

controller controller_inst
(
	.clock(clock) ,	// input  clock_sig
	.reset(reset) ,	// input  reset_sig
	.PIPO_reset(PIPO_reset) ,	// output  PIPO_reset_sig
	.sel(sel) ,	// output [1:0] sel_sig
	.cat(cat) 	// output [3:0] cat_sig
);

PIPO PIPO_0
(
	.HEX_IN(HEX0) ,	// input [3:0] HEX_IN_sig
	.load(load) ,	// input  load_sig
	.reset(PIPO_reset) ,	// input  reset_sig
	.HEX_OUT(HEX0_OUT) 	// output [3:0] HEX_OUT_sig
);

PIPO PIPO_1
(
	.HEX_IN(HEX1) ,	// input [3:0] HEX_IN_sig
	.load(load) ,	// input  load_sig
	.reset(PIPO_reset) ,	// input  reset_sig
	.HEX_OUT(HEX1_OUT) 	// output [3:0] HEX_OUT_sig
);

PIPO PIPO_2
(
	.HEX_IN(HEX2) ,	// input [3:0] HEX_IN_sig
	.load(load) ,	// input  load_sig
	.reset(PIPO_reset) ,	// input  reset_sig
	.HEX_OUT(HEX2_OUT) 	// output [3:0] HEX_OUT_sig
);

PIPO PIPO_3
(
	.HEX_IN(HEX3) ,	// input [3:0] HEX_IN_sig
	.load(load) ,	// input  load_sig
	.reset(PIPO_reset) ,	// input  reset_sig
	.HEX_OUT(HEX3_OUT) 	// output [3:0] HEX_OUT_sig
);

Four2One_MUX Four2One_MUX_inst
(
	.sel(sel) ,	// input [1:0] sel_sig
	.HEX0(HEX0_OUT) ,	// input [3:0] HEX0_sig
	.HEX1(HEX1_OUT) ,	// input [3:0] HEX1_sig
	.HEX2(HEX2_OUT) ,	// input [3:0] HEX2_sig
	.HEX3(HEX3_OUT) ,	// input [3:0] HEX3_sig
	.MUX_OUT(MUX_OUT) 	// output [3:0] MUX_OUT_sig
);

HEX2Seven HEX2Seven_inst
(
	.HEX_IN(MUX_OUT) ,	// input [3:0] HEX_IN_sig
	.HEX_OUT(seg) 	// output [6:0] HEX_OUT_sig
);

endmodule