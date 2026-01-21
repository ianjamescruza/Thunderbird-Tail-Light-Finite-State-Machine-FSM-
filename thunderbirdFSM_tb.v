`timescale 1ns/1ns

module thunderbirdFSM_wrapper_tb();
	reg clock;
	reg reset;
	reg left;
	reg right;
	wire LA, LB, LC, RA, RB, RC;
	
thunderbirdFSM u_fsm(
		.clock(clock),
		.reset(reset),
		.left(left),
		.right(right),
		.LA(LA), .LB(LB), .LC(LC),
		.RA(RA), .RB(RB), .RC(RC)
);
	
always begin
		#10 clock = ~clock;
		end
	
task apply_reset;
		begin
			reset = 1;
			#20;
			reset = 0;
	end
endtask
	
	task Turnleft_w_interrupt;
		begin
			$display("Simulating left turn sequence with reset interrupt...");
			left = 1;
			#100;
			reset = 1;
			#50;
			reset = 0;
			#100;
			reset = 0;
		end
	endtask
	
	//Right Turn with Reset during Sequence
	task Turnright;
		begin
			right = 1;
			#200;
			reset = 1;
			#50;
			reset = 0;
			#200;
			right = 0;
		end
	endtask
	
	task simultaneous_left_Right;
		begin
			$display("Simulating both left and right pressed simultaneously...");
			left = 1;
			right = 1;
			#500;
			left = 0;
			right = 0;
		end
	endtask
	
	task right_during_left;
		begin
			$display("Simulating right=1 during LEFT_2...");
			left = 1;
			#100;
			right = 1;
			#200;
			right = 0;
			#100;
			left = 0;
		end
	endtask

	task left_offMidway_right;
		begin
			$display("Simulating left sequence stopping midway and asserting right...");
			left = 1;
			#100;
			left = 0;
			right = 1;
			#200;
			right = 0;
			#100;
		end
	endtask
	
	//Right Pressed during the Right Sequence
	task right_while_right_in_Sequence;
		begin
			$display("Simulating right=1 during right sequence...");
			right = 1;
			#100;
			right = 0;
			#100;
			right = 1;
			#200;
			right = 0;
		end
	endtask
	
	task rapidToggle;
		begin
			$display("Simulating rapid toggling between left and right...");
			left = 1;
			#50;
			left = 0;
			right = 1;
			#50;
			right = 0;
			#100;
			left = 1;
			#50;
			left = 0;
			right = 1;
		end
	endtask
	

initial begin
	clock = 0;
	left = 0;
	right = 0;
	reset = 0;
		
		$dumpfile("thunderbirdFSM_tb.vcd");
		$dumpvars(0, thunderbirdFSM_wrapper_tb);
		
			apply_reset();
			#50;
		
			//Simulate edge case scenarios
			Turnleft_w_interrupt(); 
			#200;
			Turnright(); 
			#200;
			simultaneous_left_Right(); 
			#200;
			right_during_left(); 
			#200;
			left_offMidway_right(); 
			#200;
			right_while_right_in_Sequence(); 
			#200;
			rapidToggle(); 
			
		#200;
		$finish;
	end
	
	//Monitor Signals
	initial begin
		$monitor("Time = %0t | clock = %b | reset = %b | left = %b | right = %b ", $time, clock, reset, left, right);
	end
endmodule