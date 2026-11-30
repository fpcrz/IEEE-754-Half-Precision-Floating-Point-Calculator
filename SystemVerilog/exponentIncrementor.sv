module exponentIncrementor
(
	input select,
	input [4:0] E,
	output [4:0] out
);

wire [4:0]w;
wire [4:0]cin;

assign w =(select == 1'b1)?1:0;

halfADDER halfADDER_inst
(
	.s(out[0]) ,	// output  s_sig
	.cout(cin[0]) ,	// output  cout_sig
	.a(E[0]) ,	// input  a_sig
	.b(w[0]) 	// input  b_sig
);

genvar j;
generate
begin
	for(j=1;j<5;j=j+1)
	
	begin: name
	fullAdder fullAdder_inst
	(
		.ai(E[j]) ,	// input  ai_sig
		.bi(w[j]) ,	// input  bi_sig
		.cini(cin[j-1]) ,	// input  cini_sig
		.si(out[j]) ,	// output  si_sig
		.couti(cin[j]) 	// output  couti_sig
	);
	end
end
endgenerate

endmodule