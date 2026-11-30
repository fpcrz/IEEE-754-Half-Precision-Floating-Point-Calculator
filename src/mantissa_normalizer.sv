module mantissa_normalizer
(
	input logic [10:0] a,
	input logic cin,
	output logic [9:0] out
);

always_comb begin
	if(cin) begin
		out = a[10:1];
	end
	else begin
		out = a[9:0];
	end
end

endmodule