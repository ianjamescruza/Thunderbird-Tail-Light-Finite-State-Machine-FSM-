module thunderbirdFSM_wrapper(
	input clock,      		
	input reset_btn,     	
	input left_btn,    	
	input right_btn,   	
	output [5:0] LED		
);

	wire reset_n = ~reset_btn;
	
wire clock_en;
clock_div u_clock_div(
		.clock(clock),
		.reset(reset_n),
		.clock_en(clock_en)
);

wire LA, LB, LC, RA, RB, RC;
	
thunderbirdFSM u_fsm(
		.clock(clock_en),
		.reset(reset_n),
		.left(left_btn),
		.right(right_btn),
		.LA(LA),
		.LB(LB),
		.LC(LC),
		.RA(RA),
		.RB(RB),
		.RC(RC)
);

	assign LED[5] = LA;
	assign LED[4] = LB;
	assign LED[3] = LC;
	assign LED[2] = RA;
	assign LED[1] = RB;
	assign LED[0] = RC;
	
endmodule 