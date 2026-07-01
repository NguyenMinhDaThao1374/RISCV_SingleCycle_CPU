module Program_Counter(clk, reset, PC_i, PC_o);
input clk, reset; 
input         [31:0] PC_i;
output reg [31:0] PC_o;
always @(posedge clk or posedge reset)
begin 
if(reset) 
	PC_o <= 32'b00;
else
	PC_o <= PC_i;
end
endmodule


