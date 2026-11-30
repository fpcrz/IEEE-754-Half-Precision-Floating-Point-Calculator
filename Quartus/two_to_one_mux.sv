module two_to_one_mux
(
	input logic [4:0] a,b,
	input logic carry,
	output logic [4:0] out
);

always_comb begin
	out = (carry) ? a : b;
end

endmodule