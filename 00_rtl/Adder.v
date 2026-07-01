module Adder(in1, in2, Sum_out);
input [31:0] in1, in2;
output [31:0] Sum_out;
assign Sum_out = in1 + in2;
endmodule
