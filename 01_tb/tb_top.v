`timescale 1ns/1ps
module tb_top;
    reg clk, reset;
    reg [31:0] expected_value [0:255]; 
    reg [31:0] expected_pc [0:255];
    integer i, errors;
    // Instance CPU top
    top uut (
        .clk(clk),
        .reset(reset)
    );

    // Clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        errors = 0;
        
        $readmemh("D:/Verilog/CPU_singlecycle/pc_expect.txt", expected_pc);
        $readmemh("D:/Verilog/CPU_singlecycle/val_expect.txt", expected_value);

        reset = 1;
        #10;
        reset = 0;

        i = 0;
        if ((uut.WriteBack_top !== expected_value[i]) || (uut.PC_top !== expected_pc[i])) begin
            $display("[FAIL] At step %0d | PC=0x%08h (exp=0x%08h), WB=0x%08h (exp=0x%08h)",
                     i, uut.PC_top, expected_pc[i], uut.WriteBack_top, expected_value[i]);
            errors = errors + 1;
        end else begin
            $display("[PASS] At step %0d | PC=0x%08h (exp=0x%08h), WB=0x%08h (exp=0x%08h)",
                     i, uut.PC_top, expected_pc[i], uut.WriteBack_top, expected_value[i]);
        end

        for (i = 1; i < 41; i = i + 1) begin
            @(posedge clk); 
            #10; 

            if ((uut.WriteBack_top !== expected_value[i]) || (uut.PC_top !== expected_pc[i])) begin
                $display("[FAIL] At step %0d | PC=0x%08h (exp=0x%08h), WB=0x%08h (exp=0x%08h)",
                         i, uut.PC_top, expected_pc[i], uut.WriteBack_top, expected_value[i]);
                errors = errors + 1;
            end else begin
                $display("[PASS] At step %0d | PC=0x%08h (exp=0x%08h), WB=0x%08h (exp=0x%08h)",
                         i, uut.PC_top, expected_pc[i], uut.WriteBack_top, expected_value[i]);
            end
        end

        if (errors == 0) begin
            $display("\n====================");
            $display("? ALL TESTS PASSED!");
            $display("====================\n");
        end else begin
            $display("\n====================");
            $display("? TEST FAILED: %0d errors found", errors);
            $display("====================\n");
        end
        
        $stop;
    end
endmodule
