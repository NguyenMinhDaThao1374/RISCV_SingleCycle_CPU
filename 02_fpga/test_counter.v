`timescale 1ns/1ps
module test_counter;

  reg clk;
  reg reset;

  // Khai báo instance c?a CPU ho?c top module
  top uut (
    .clk(clk),
    .reset(reset)
  );

  // Clock generation: gi? s? clock 10ns chu k? (100MHz)
  initial clk = 0;
  always #5 clk = ~clk;  // Clock m?i 5ns ??o 1 l?n -> period 10ns

  initial begin
    // Reset lúc ??u
    reset = 1;
    #20;       // gi? reset 20ns
    reset = 0;

    // Ch?y mô ph?ng trong 500ns ho?c lâu h?n tùy ý
    #500;

    $stop;     // D?ng mô ph?ng
  end

endmodule

