module barrel_shifter_mux
(
	input logic a,b,
	input logic sel,
	output logic out
);

always_comb begin
	out  = sel ? b : a;
end

endmodule