module Data_Memory(
    input         clk,
    input         MemWrite, MemRead,
    input  [31:0] address, WriteData,
    output reg [31:0] ReadData,
    output reg [31:0] LED_out
);
    reg [31:0] mem1 [63:0];
    integer i;
    
    initial begin
        for (i = 0; i < 63; i = i + 1)
            mem1[i] = 32'b0;
    end

    
    always @(posedge clk) begin
        if (MemWrite) begin
            mem1[address[31:2]] <= WriteData;
            if(address[31:2] == 32'b00) 
            LED_out    <= WriteData; 
          end  
        end
   
    
    always @(*) begin
        if (MemRead)
            ReadData = mem1[address[31:2]];
        else
            ReadData = 32'b0;
    end
endmodule

