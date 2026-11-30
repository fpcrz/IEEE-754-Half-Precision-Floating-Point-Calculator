module controller_FSM
(
	input logic clock,
	input logic reset,
	output logic [1:0] sel,
	output logic [3:0] cat
);

parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;
logic [1:0] state, next_state;

always_ff @(posedge clock, negedge reset)begin
	if(!reset)begin
		state <= S0;
	end
	else begin
		state <= next_state;
	end
end

always_comb begin
	case(state)
		S0: begin sel = S0; cat = 4'b0001; next_state = S1; end
		S1: begin sel = S1; cat = 4'b0010; next_state = S2; end
		S2: begin sel = S2; cat = 4'b0100; next_state = S3; end
		S3: begin sel = S3; cat = 4'b1000; next_state = S0; end
		default: begin sel = S0; cat = 4'b0000; next_state = S0; end
	endcase
end

endmodule