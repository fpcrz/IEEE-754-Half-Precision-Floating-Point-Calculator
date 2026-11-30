module floating_point_adder
(
	input logic [15:0] a,b,
	output logic [15:0] result
	
);

logic cout, RCA_cout;
logic [4:0] ea_eb, exponent_inc_mux_out;
logic [10:0] mantissa_shifter_mux_out, mantissa_right_shifter_out, mantissa_adder_out, RCA_output;

logic [4:0] exponent;
logic [9:0] mantissa;

modular_exponent_subtractor modular_exponent_subtractor_inst
(
	.a(a[14:10]) ,	// input [4:0] a_sig
	.b(b[14:10]) ,	// input [4:0] b_sig
	.cout(cout) ,	// output  cout_sig
	.out(ea_eb) 	// output [4:0] out_sig
);

mantissa_shifter_mux mantissa_shifter_mux_inst
(
	.ma(a[9:0]) ,	// input [9:0] ma_sig
	.mb(b[9:0]) ,	// input [9:0] mb_sig
	.cin(cout) ,	// input  cin_sig
	.out(mantissa_shifter_mux_out) 	// output [10:0] out_sig
);


mantissa_shifter_mux mantissa_adder_mux
(
	.ma(b[9:0]) ,	// input [9:0] ma_sig
	.mb(a[9:0]) ,	// input [9:0] mb_sig
	.cin(cout) ,	// input  cin_sig
	.out(mantissa_adder_out) 	// output [10:0] out_sig
);

barrel_right_shifter mantissa_right_shifter
(
	.a(mantissa_shifter_mux_out) ,	// input [10:0] a_sig
	.shift(ea_eb[3:0]) ,	// input [3:0] shift_sig
	.y(mantissa_right_shifter_out) 	// output [10:0] y_sig
);

exponent_inc_mux exponent_inc_mux_inst
(
	.ea(a[14:10]) ,	// input [4:0] ea_sig
	.eb(b[14:10]) ,	// input [4:0] eb_sig
	.cin(cout) ,	// input  cin_sig
	.out(exponent_inc_mux_out) 	// output [4:0] out_sig
);

RCA #(4'd11) RCA_inst
(
	.A(mantissa_right_shifter_out) ,	// input [(N-1):0] A_sig
	.B(mantissa_adder_out) ,	// input [(N-1):0] B_sig
	.Cin(0) ,	// input  Cin_sig
	.Cout(RCA_cout) ,	// output  Cout_sig
	.Sum(RCA_output) 	// output [(N-1):0] Sum_sig
);

exponentIncrementor exponentIncrementor_inst
(
	.select(RCA_cout) ,	// input  select_sig
	.E(exponent_inc_mux_out) ,	// input [4:0] E_sig
	.out(exponent) 	// output [4:0] out_sig
);

mantissa_normalizer mantissa_normalizer_inst
(
	.a(RCA_output) ,	// input [10:0] a_sig
	.cin(RCA_cout) ,	// input  cin_sig
	.out(mantissa) 	// output [9:0] out_sig
);

assign result = {1'b0, exponent, mantissa};

endmodule