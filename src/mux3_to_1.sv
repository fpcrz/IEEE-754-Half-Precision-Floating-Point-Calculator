module mux3_to_1
(
	input logic loadA, loadB, loadSum,
	input logic [15:0] num, sum,
	output logic [15:0] displayNum
);

always_comb begin
	if(!loadA) begin
		displayNum = num;
	end
	else if(!loadB) begin
		displayNum = num;
	end
	else if (!loadSum) begin
		displayNum = sum;
	end
	else begin
		displayNum = num;
	end
end

endmodule