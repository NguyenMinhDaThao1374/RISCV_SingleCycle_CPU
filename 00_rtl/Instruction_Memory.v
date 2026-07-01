module Instruction_Memory( read_address_i, instruction_o);
input [31:0] read_address_i;
output reg [31:0] instruction_o;
reg [31:0] imem [1023:0];
initial
begin
$readmemh("D:/Verilog/CPU_singlecycle/test.mem.txt", imem); // load file hex
end
always @(*)
begin
instruction_o = imem[read_address_i[31:2]];
end
endmodule



