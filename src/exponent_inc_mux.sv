module exponent_inc_mux
(
	input logic [4:0] ea, eb,
	input logic cin,
	output logic [4:0] out
);

always_comb begin
	out = cin ? ea : eb;
end

endmodule