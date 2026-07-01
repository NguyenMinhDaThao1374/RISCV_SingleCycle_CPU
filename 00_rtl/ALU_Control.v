module ALU_Control(Aluop, funct7, funct3,Control, imm);
input [1:0] Aluop;
input [6:0]funct7;
input [2:0] funct3;
input [6:0] imm;
output reg [3:0] Control;
always @(*)
begin
case (Aluop)
2'b00 : Control <= 4'b0010; 
2'b01 : case (funct3) //B
4'b000 : Control <= 4'b0110; 
4'b001 : Control <= 4'b0110; 
4'b100 : Control <= 4'b0100;
4'b101 : Control <= 4'b0100; 
4'b110 : Control <= 4'b0101; 
4'b111 : Control <= 4'b0101;  
endcase
2'b10 : case({funct7,funct3}) //R-type
10'b0000000000 : Control <= 4'b0010; // add
10'b0100000000 : Control <= 4'b0110; // sub
10'b0000000111 : Control <= 4'b0000; // and
10'b0000000110 : Control <= 4'b0001; // or
10'b0000000001 : Control <= 4'b0011; // sll
10'b0000000010 : Control <= 4'b0100; // slt
10'b0000000011 : Control <= 4'b0101; // sltu
10'b0000000100 : Control <= 4'b0111; // xor
10'b0000000101 : Control <= 4'b1000; // srl
10'b0100000101 : Control <= 4'b1010; // sra
default : Control <= 4'bxxxx;
endcase
2'b11 : case(funct3)
4'b000 : Control <= 4'b0010; // addi
4'b010 : Control <= 4'b0100; // slti
4'b011 : Control <= 4'b0101; // sltui
4'b100 : Control <= 4'b0111; // xori
4'b110 : Control <= 4'b0001; // ori
4'b111 : Control <= 4'b0000; // andi
4'b001 : Control <= 4'b0011; // slli
4'b101 : case (imm)
7'b0000000 :  Control <= 4'b1000; // srli
7'b0100000 : Control <= 4'b1010; // srai
endcase
default : Control <= 4'bxxxx;
endcase
endcase
end
endmodule

