module barrel_right_shifter
(
	input logic [10:0] a,
	input logic [3:0] shift,
	output logic [10:0] y
);

logic [10:0] mux3_out, mux2_out, mux1_out;

genvar i;
generate 
	for(i = 0; i < 11; i++)begin : shift8
		barrel_shifter_mux mux3
		(
			.a(a[i]) ,	// input  a_sig
			.b((i + 8 < 11) ? a[i + 8] : 1'b0) ,	// input  b_sig
			.sel(shift[3]) ,	// input  sel_sig
			.out(mux3_out[i]) 	// output  out_sig
		);
	end
	
	for(i = 0; i < 11; i++)begin : shift4
		barrel_shifter_mux mux2
		(
			.a(mux3_out[i]) ,	// input  a_sig
			.b((i + 4 < 11) ? mux3_out[i + 4] : 1'b0) ,	// input  b_sig
			.sel(shift[2]) ,	// input  sel_sig
			.out(mux2_out[i]) 	// output  out_sig
		);
	end
	
	for(i = 0; i < 11; i++)begin : shift2
		barrel_shifter_mux mux1
		(
			.a(mux2_out[i]) ,	// input  a_sig
			.b((i + 2 < 11) ? mux2_out[i + 2] : 1'b0) ,	// input  b_sig
			.sel(shift[1]) ,	// input  sel_sig
			.out(mux1_out[i]) 	// output  out_sig
		);
	end
	
	for(i = 0; i < 11; i++)begin : shift1
		barrel_shifter_mux mux0
		(
			.a(mux1_out[i]) ,	// input  a_sig
			.b((i + 1 < 11) ? mux1_out[i + 1] : 1'b0) ,	// input  b_sig
			.sel(shift[0]) ,	// input  sel_sig
			.out(y[i]) 	// output  out_sig
		);
	end
	

endgenerate

endmodule