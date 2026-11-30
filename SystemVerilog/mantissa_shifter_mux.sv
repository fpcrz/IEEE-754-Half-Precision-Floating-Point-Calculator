module mantissa_shifter_mux
(
	input logic [9:0] ma,mb,
	input logic cin,
	output logic [10:0] out
);

always_comb begin
	out = cin ? {1'b1, mb} : {1'b1, ma};
end

endmodule