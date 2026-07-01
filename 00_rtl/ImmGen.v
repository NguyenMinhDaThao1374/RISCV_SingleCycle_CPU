module ImmGen(
    input  [31:0] Imm_i,
    output reg [31:0] Imm_o
);
always @(*) begin
    case (Imm_i[6:0])
        7'b0000011 : Imm_o <= {{20{Imm_i[31]}}, Imm_i[31:20]}; // I-type LOAD
        7'b0100011 : Imm_o <= {{20{Imm_i[31]}}, Imm_i[31:25], Imm_i[11:7]}; // S-type STORE
        7'b1100011 : Imm_o <= {{19{Imm_i[31]}}, Imm_i[31], Imm_i[7], Imm_i[30:25], Imm_i[11:8], 1'b0}; // B-type BRANCH

        7'b0010011 : begin // I-type ALU
            // Shift-immediate: funct3 == 001 (SLLI) ho?c 101 (SRLI/SRAI)
            if (Imm_i[14:12] == 3'b001 || Imm_i[14:12] == 3'b101) begin
                Imm_o <= {27'b0, Imm_i[24:20]}; // zero-extend shamt
            end else begin
                Imm_o <= {{20{Imm_i[31]}}, Imm_i[31:20]}; // normal I-type imm
            end
        end

        7'b1100111 : Imm_o <= {{20{Imm_i[31]}}, Imm_i[31:20]}; // I-type JALR
        7'b1101111 : Imm_o <= {{12{Imm_i[31]}}, Imm_i[31], Imm_i[19:12], Imm_i[20], Imm_i[30:21], 1'b0}; // J-type JAL
        default    : Imm_o <= 32'b0;
    endcase
end
endmodule
