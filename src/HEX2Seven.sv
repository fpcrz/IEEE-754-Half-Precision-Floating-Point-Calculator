module HEX2Seven
(
	input logic [3:0] HEX_IN,
	output logic [6:0] HEX_OUT
);

always_comb begin
		case(HEX_IN)
			4'h0: HEX_OUT = 7'b0111111; //0
			4'h1: HEX_OUT = 7'b0000110; //1
			4'h2: HEX_OUT = 7'b1011011; //2
			4'h3: HEX_OUT = 7'b1001111; //3
			4'h4: HEX_OUT = 7'b1100110; //4
			4'h5: HEX_OUT = 7'b1101101; //5
			4'h6: HEX_OUT = 7'b1111101; //6
			4'h7: HEX_OUT = 7'b0000111; //7
			4'h8: HEX_OUT = 7'b1111111; //8
			4'h9: HEX_OUT = 7'b1100111; //9
			4'hA: HEX_OUT = 7'b1110111; //A
			4'hB: HEX_OUT = 7'b1111100; //b
			4'hC: HEX_OUT = 7'b0111001; //C
			4'hD: HEX_OUT = 7'b1011110; //d
			4'hE: HEX_OUT = 7'b1111001; //E
			4'hF: HEX_OUT = 7'b1110001; //F
		endcase
	end

endmodule