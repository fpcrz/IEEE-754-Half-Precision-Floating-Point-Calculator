module PIPO
(
	input logic [3:0] HEX_IN,
	input logic load,
	input logic reset,
	output logic [3:0] HEX_OUT

);

always_ff @(posedge load, negedge reset) begin
	if(!reset) begin
		HEX_OUT <= 4'd0;
	end
	else begin
		HEX_OUT <= HEX_IN;
	end
	
end

endmodule