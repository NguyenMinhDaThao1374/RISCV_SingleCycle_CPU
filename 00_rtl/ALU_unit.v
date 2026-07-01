module ALU_unit(A1_i,A2_i,controlsignal_i,Y_o, zero_o,less_o);
input [31:0] A1_i, A2_i;
input [3: 0] controlsignal_i;
output reg zero_o,less_o;
output reg [31:0] Y_o;

always @(*)
begin
if (controlsignal_i == 4'b0000)
 Y_o = A1_i & A2_i;
else if (controlsignal_i == 4'b0001)
 Y_o = A1_i | A2_i;
else if(controlsignal_i == 4'b0010)
 Y_o = A1_i + A2_i;
else if(controlsignal_i == 4'b0110)
Y_o = A1_i - A2_i;
else if(controlsignal_i == 4'b0011)
Y_o = A1_i << A2_i;
else if(controlsignal_i == 4'b0100)
Y_o = ($signed(A1_i) < $signed(A2_i)) ? 1 : 0;
else if(controlsignal_i == 4'b0101)
begin
if(A1_i < A2_i)
Y_o = 1;
else 
Y_o = 0;
end
else if(controlsignal_i == 4'b0111)
Y_o = A1_i ^ A2_i;
else if(controlsignal_i == 4'b1000)
Y_o = A1_i >> A2_i;
else if(controlsignal_i == 4'b1010)
Y_o = $signed(A1_i) >>> $signed(A2_i);
else
  Y_o = 32'bx;
zero_o = (Y_o == 0) ? 1 : 0;
less_o = (Y_o == 1) ? 1 : 0;
end 

endmodule



