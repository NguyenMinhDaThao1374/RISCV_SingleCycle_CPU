module Reg_File(clk, reset, RegWrite_i, Rs1_i, Rs2_i, Rd_i, Write_data_i, read_data1_o, read_data2_o);
input clk, reset, RegWrite_i;
input [4:0] Rs1_i, Rs2_i, Rd_i;
input [31:0] Write_data_i;
output [31:0] read_data1_o, read_data2_o;

reg [31:0] Register[31:0];
integer i;
initial begin
    for (i = 0; i < 32; i = i + 1)
        Register[i] = 32'b0;  
end

always @(posedge clk) begin
    if (RegWrite_i && Rd_i != 0)
      Register[Rd_i] <= Write_data_i;
  end
  assign read_data1_o = Register[Rs1_i];
  assign read_data2_o = Register[Rs2_i];
endmodule
