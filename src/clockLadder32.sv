module clockLadder32 #(parameter N = 10)
(
	input logic clock,
	input logic reset,
	output logic new_clock
);
	logic [31:0] counter;
	
    always_ff @ (posedge clock, negedge reset)
        if (!reset) counter <= 32'b0;
        else
            counter <= counter + 1'b1;
	
	assign new_clock = counter[N];
	
endmodule