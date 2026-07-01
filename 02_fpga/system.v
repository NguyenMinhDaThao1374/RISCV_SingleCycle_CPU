module system(
    input clk,           
    input reset,         
    output [6:0] seg   
    );
    
    wire clk_1hz;
    wire [31:0] output_value; 
    wire reset_clean;
    
    debounce u_db (
    .clk(clk),
    .rst(1'b0),
    .noisy_in(reset),
    .clean_out(reset_clean)
    );
    
    clock_divide  clkdiv (
    .clk_in(clk),
    .reset(reset_clean),
    .clk_out(clk_1hz) 
    );

 
    
 
    top cpu (
    .clk(clk_1hz), 
    .reset(reset_clean), 
    .LED_out(output_value) 
    );

    
    

    seven_seg_decoder segdec (
    .bin_in(output_value[3:0]), 
    .seg_out(seg)
    );

    

endmodule
