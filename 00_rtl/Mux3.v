module Mux3 (sel3, A3, B3, C3, Mux3_out);
    input [1:0] sel3;
    input [31:0] A3, B3, C3;
    output reg [31:0] Mux3_out;

always @(*) begin
    case (sel3)
        2'b00: Mux3_out = A3;
        2'b10: Mux3_out = B3;
        2'b11: Mux3_out = C3;
        2'b01: Mux3_out = 32'b0; 
    endcase
end

endmodule
