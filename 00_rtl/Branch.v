module Branch(
    input  wire        branch,
    input  wire [2:0]  branch_type,
    input  wire        zero,
    input  wire        less,
    input  wire        jump,
    output reg         and_out
);

    always @(*) begin
        case (branch_type)
            3'b000: and_out = branch &  zero;    // beq
            3'b001: and_out = branch & ~zero;    // bne
            3'b100: and_out = branch &  less;    // blt
            3'b101: and_out = branch & ~less;    // bge
            3'b110: and_out = branch &  less;    // bltu
            3'b111: and_out = branch & ~less;    // bgeu
            default: and_out = 1'b0;
        endcase
        if (jump == 1'd1)
          and_out = 1'd1;
    end

endmodule
