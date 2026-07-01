module PCplus4(fromPC, NextoPC);
input [31:0] fromPC;
output [31:0] NextoPC;
integer k;
assign NextoPC = 4 + fromPC;
endmodule

