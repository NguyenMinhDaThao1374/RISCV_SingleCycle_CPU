module system_top(
	input 		 CLOCK2_50,
	input  [7:1] SW  ,
	output [6:0] HEX1
);

 system st(
    .clk(CLOCK2_50),           
    .reset(SW[1]),         
    .seg(HEX1)   
    );

endmodule