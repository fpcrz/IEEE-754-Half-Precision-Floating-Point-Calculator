module RCA #(parameter N = 4'd8)(
    input logic [N-1:0] A, B,
    input logic Cin,
    output logic Cout,
    output logic [N-1:0] Sum

); 
    logic [N:0] C;
    logic [N-1:0] S;
    assign C[0] = Cin;
    assign Cout = C[N];
    assign Sum = S;
	 
genvar i;
generate
    for(i = 0; i < N; i++) begin : FullAdder    
        fullAdder fullAdder_inst
		(
			.ai(A[i]) ,	// input  ai_sig
			.bi(Cin^B[i]) ,	// input  bi_sig
			.cini(C[i]) ,	// input  cini_sig
			.si(S[i]) ,	// output  si_sig
			.couti(C[i+1]) 	// output  couti_sig
);
        end
endgenerate

endmodule