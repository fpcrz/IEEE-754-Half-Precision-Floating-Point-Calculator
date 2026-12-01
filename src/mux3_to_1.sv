module mux3_to_1
(
    input logic clk,
    input logic loadA, loadB, loadSum, reset,
    input logic [15:0] num, sum,
    output logic [15:0] displayNum, regA, regB
);

always_ff @(posedge clk) begin
	if(!reset)begin
		displayNum <= 16'd0;
	end
	else if (!loadA) begin
		regA <= num;
		displayNum <= regA;
	end
	else if(!loadB) begin
		regB <= num;
		displayNum <= regB;
	end
	else if (!loadSum) begin
		displayNum <= sum;
	end
end

endmodule