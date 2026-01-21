module clock_div(
input clock, 
input reset, 
output clock_en);

reg [24:0] clock_cnt;

always @ (posedge clock)
	begin
			if (reset)
					clock_cnt <= 0;
			else
					clock_cnt <= clock_cnt + 1;

	end
	assign clock_en = & clock_cnt;
endmodule