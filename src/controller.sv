module controller
(
	input logic clock,
	input logic reset,
	output logic PIPO_reset,
	output logic [1:0] sel,
	output logic [3:0] cat

);
	
	logic mux_rate;
	
	clockLadder32 #(5'd17) clockLadder32_inst
(
	.clock(clock) ,	// input  clock_sig
	.reset(reset) ,	// input  reset_sig
	.new_clock(mux_rate) 	// output  new_clock_sig
);
	
	
	
	//Finite State Machine
	controller_FSM FSM
(
	.clock(mux_rate) ,	// input  clock_sig
	.reset(reset) ,	// input  reset_sig
	.sel(sel) ,	// output [1:0] sel_sig
	.cat(cat) 	// output [3:0] cat_sig
);

assign PIPO_reset = reset;

endmodule