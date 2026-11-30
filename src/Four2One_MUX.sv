module Four2One_MUX
(
	input logic [1:0] sel,
	input logic [3:0] HEX0, HEX1, HEX2, HEX3,
	output logic [3:0] MUX_OUT
);

always_comb begin
	case(sel)
		2'b00: MUX_OUT = HEX0;
		2'b01: MUX_OUT = HEX1;
		2'b10: MUX_OUT = HEX2;
		2'b11: MUX_OUT = HEX3;
		default: MUX_OUT = 4'd0;
	endcase
	
end

endmodule