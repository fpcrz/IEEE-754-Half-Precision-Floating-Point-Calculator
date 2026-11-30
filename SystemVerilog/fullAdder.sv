// Dataflow model of a full adder
module fullAdder (
input ai, bi, cini,
output si, couti
);
assign si = ai ^ bi ^ cini; // ^ is the XOR operator in Verilog
assign couti = ai & bi | ai & cini | bi & cini; // & is the AND operator and | is OR
endmodule