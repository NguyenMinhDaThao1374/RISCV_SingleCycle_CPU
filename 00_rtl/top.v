module top(clk, reset, LED_out);
input clk, reset; 
output [31:0] LED_out;
wire [31:0] PCin_top,  PC_top, instruction_top, Rs1_data_top, Rs2_data_top, ImmExt_top, mux1_top, Sum_out_top, NextoPC_top, alu_data_top, Memdata_top, WriteBack_top;
wire RegWrite_en_top, ALUSrc_top, zero_top, branch_top, pc_select, MemtoReg_top, MemWrite_top, MemRead_top,jump, less_top;
wire [1:0] ALUOp_top;
wire [3:0] control_alu_top;

// PC
	 Program_Counter PC (
	 .clk(clk), 
	 .reset(reset), 
	 .PC_i(PCin_top), 
	 .PC_o(PC_top)
	 );
//PC Adder
PCplus4 PC_Adder(
.fromPC(PC_top), 
. NextoPC(NextoPC_top));

//Instruction Memory
Instruction_Memory IM( 
.read_address_i(PC_top), 
.instruction_o(instruction_top));

//Register
Reg_File Reg(.clk(clk), 
.reset(reset), 
.RegWrite_i(RegWrite_en_top), 
.Rs1_i(instruction_top[19:15]), 
.Rs2_i(instruction_top[24:20]), 
.Rd_i(instruction_top[11:7]), 
.Write_data_i(WriteBack_top), 
.read_data1_o(Rs1_data_top), 
.read_data2_o(Rs2_data_top));

//Imm Gen

ImmGen Imm(
.Imm_i(instruction_top), 
.Imm_o(ImmExt_top));
//Control
Control_Unit CU( 
.Opcode(instruction_top[6:0]),
.ALUSrc(ALUSrc_top),
.MemtoReg(MemtoReg_top),
.RegWrite(RegWrite_en_top), 
.MemRead(MemRead_top),
 .MemWrite(MemWrite_top), 
 .Branch(branch_top),
 .jump(jump),
  .Aluop(ALUOp_top)
  );

//ALU Control

ALU_Control ALU_Control (.Aluop(ALUOp_top), 
.funct7(instruction_top[31:25]), 
.funct3(instruction_top[14:12]), 
.imm(instruction_top[31:25]),
.Control(control_alu_top));
//ALU
ALU_unit ALU(
.A1_i(Rs1_data_top),
.A2_i(mux1_top),
.controlsignal_i(control_alu_top),
.Y_o(alu_data_top), 
.zero_o(zero_top), 
.less_o(less_top));

//ALU Mux1
Mux1 Mux1(
.sel1(ALUSrc_top), 
.A1(Rs2_data_top), 
.B1(ImmExt_top), 
.Mux1_out(mux1_top)
);

	//ADDER
	Adder Adder(
	.in1(PC_top), 
	.in2(ImmExt_top), 
	.Sum_out(Sum_out_top)
	);
	
	//Branch
Branch Br(
.jump(jump),
.branch(branch_top), 
.zero(zero_top), 
.less(less_top),
.and_out(pc_select), 
.branch_type(instruction_top[14:12])
);

//MUX
Mux2 Adder_mux(
.sel2(pc_select), 
.A2(NextoPC_top),
 .B2(Sum_out_top), 
 .Mux2_out(PCin_top)
 );

//Data Memory
Data_Memory Dmem(
.clk(clk), 
.MemWrite(MemWrite_top), 
.MemRead(MemRead_top), 
.address(alu_data_top), 
.WriteData(Rs2_data_top),
 .ReadData(Memdata_top), 
 .LED_out(LED_out)
 );


//Mux

Mux3 WB(
.sel3({MemtoReg_top, jump}), 
.A3(alu_data_top), 
.B3(Memdata_top), 
.C3(NextoPC_top), 
.Mux3_out(WriteBack_top));
endmodule
