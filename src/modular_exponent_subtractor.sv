module modular_exponent_subtractor
(
	input logic [4:0] a,b,
	output logic cout,
	output logic [4:0] out
);

logic [4:0] sum, twoSign_out;

RCA #(3'd5) RCA_inst
(
	.A(a) ,	// input [(N-1):0] A_sig
	.B(b) ,	// input [(N-1):0] B_sig
	.Cin(1) ,	// input  Cin_sig
	.Cout(cout) ,	// output  Cout_sig
	.Sum(sum) 	// output [(N-1):0] Sum_sig
);

twoSIGN #(5) twoSIGN_inst
(
	.A(sum) ,	// input [(N-1):0] A_sig
	.B(twoSign_out) 	// output [(N-1):0] B_sig
);

two_to_one_mux two_to_one_mux_inst
(
	.a(sum) ,	// input [4:0] a_sig
	.b(twoSign_out) ,	// input [4:0] b_sig
	.carry(cout) ,	// input  carry_sig
	.out(out) 	// output [4:0] out_sig
);

endmodule