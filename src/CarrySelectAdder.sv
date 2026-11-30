module CarrySelectAdder
(
	input logic clock,
	input logic [7:0] a, b,
	input logic carry_in,
	output logic [7:0] final_sum,
	output logic carry_out
);

logic carry_select, carry_out1, carry_out2;
logic [3:0] sum1, sum2;

//Selects carry_out and the last 4 bits of the final sum
always_comb begin
	if(carry_select) begin
		carry_out = carry_out2;
		final_sum[7:4] = sum2;
	end
	else begin
		carry_out = carry_out1;
		final_sum [7:4] = sum1;
	end
end

RegisteredRCA #(3'd4) RCA0
(
	.clock(clock) ,	// input  clock_sig
	.a(a[3:0]) ,	// input [(N-1):0] a_sig
	.b(b[3:0]) ,	// input [(N-1):0] b_sig
	.carry_in(carry_in) ,	// input  carry_in_sig
	.carry_out(carry_select) ,	// output  carry_out_sig
	.sum(final_sum[3:0]) 	// output [(N-1):0] sum_sig
);

RegisteredRCA #(3'd4)RCA1
(
	.clock(clock) ,	// input  clock_sig
	.a(a[7:4]) ,	// input [(N-1):0] a_sig
	.b(b[7:4]) ,	// input [(N-1):0] b_sig
	.carry_in(0) ,	// input  carry_in_sig
	.carry_out(carry_out1) ,	// output  carry_out_sig
	.sum(sum1) 	// output [(N-1):0] sum_sig
);

RegisteredRCA #(3'd4) RCA2
(
	.clock(clock) ,	// input  clock_sig
	.a(a[7:4]) ,	// input [(N-1):0] a_sig
	.b(b[7:4]) ,	// input [(N-1):0] b_sig
	.carry_in(1) ,	// input  carry_in_sig
	.carry_out(carry_out2) ,	// output  carry_out_sig
	.sum(sum2) 	// output [(N-1):0] sum_sig
);

endmodule