`timescale 1ns/1ps

module tb_system;

    reg clk_50mhz;
    reg reset;
    wire [6:0] seg;

    // T?o clock 50 MHz (20 ns chu k?)
    initial begin
        clk_50mhz = 0;
        forever #10 clk_50mhz = ~clk_50mhz;
    end

    // Reset ban ??u
    initial begin
        reset = 1;
        #100; // gi? reset 100 ns
        reset = 0;
    end

    system st(
    .clk(clk_50mhz),
    .reset(reset),
    .seg(seg)
    );

    // Giám sát k?t qu?
    initial begin
        #500_000_000 $stop; // ch?y mô ph?ng m?t kho?ng th?i gian
    end

endmodule

