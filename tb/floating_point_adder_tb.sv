module floating_point_adder_tb;

//Inputs
logic clock;
logic [15:0]a,b;
logic [15:0] result;

//Floating Point Adder Instantiation DUT
floating_point_adder floating_point_adder_DUT
(
	.a(a) ,	// input [15:0] a_sig
	.b(b) ,	// input [15:0] b_sig
	.result(result) 	// output [15:0] result_sig
);

initial begin
	clock = 0;
end

always #5 clock = ~clock;

//Test Cases

initial begin

//Test Case 1: 3.75 + 5.125 = 8.875
a = 16'h4380;
b = 16'h4520;

@(posedge clock);
#1;

if(result == 16'h4870)begin
		$display("PASS!");
	end
	else begin
		$display("FAIL! | TIME = %t", $time);
	end

//Test Case 2: 9.5 + 0.5625 = 10.0625
a = 16'h48C0;
b = 16'h3880;

@(posedge clock);
#1;

if(result == 16'h4908)begin
		$display("PASS!");
	end
	else begin
		$display("FAIL! | TIME = %t", $time);
	end

//Test Case 3: 6.25 + 3.375 = 9.625
a = 16'h4640;
b = 16'h42C0;

@(posedge clock);
#1;

if(result == 16'h48D0)begin
		$display("PASS!");
	end
	else begin
		$display("FAIL! | TIME = %t", $time);
	end

//Test Case 4: 15.5 + 1.125 = 16.625
a = 16'h4BC0;
b = 16'h3C80;

@(posedge clock);
#1;

if(result == 16'h4C28)begin
		$display("PASS!");
	end
	else begin
		$display("FAIL! | TIME = %t", $time);
	end

//Test Case 5: 7.75 + 2.35 = 10.1
a = 16'h47C0;
b = 16'h40B3;

@(posedge clock);
#1;

if(result == 16'h490C)begin
		$display("PASS!");
	end
	else begin
		$display("FAIL! | TIME = %t", $time);
	end

//Test Case 6: 1000 + 1049 = 2049
a = 16'h63D0;
b = 16'h6419;

@(posedge clock);
#1;

if(result == 16'h6800)begin
		$display("PASS!");
	end
	else begin
		$display("FAIL! | TIME = %t", $time);
	end
	
$stop;	

end
endmodule