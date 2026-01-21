module thunderbirdFSM(
  input clock,
  input reset,
  input left, right,
  output reg LA, LB, LC,
  output reg RA, RB, RC
);

  parameter IDLE = 3'b000,
            LT_1 = 3'b001,
            LT_2 = 3'b010,
            LT_3 = 3'b011,
            RT_1 = 3'b100,
            RT_2 = 3'b101,
            RT_3 = 3'b110,
            OFF = 3'b111;

  reg [2:0] Currentstate, Nstate;

  always @(posedge clock or posedge reset) 
	begin
    if (reset)
      Currentstate <= IDLE;
    else
      Currentstate <= Nstate;
  end

  wire Leftsequence = (Currentstate == LT_1 || Currentstate == LT_2 || Currentstate == LT_3);
  wire Rightsequence = (Currentstate == RT_1 || Currentstate == RT_2 || Currentstate == RT_3);

  always @(*) begin
    case (Currentstate)
      IDLE: begin
        if (left && right && !Leftsequence && !Rightsequence)
          Nstate = IDLE;
        else if (left && !Rightsequence)
          Nstate = LT_1;
        else if (right && !Leftsequence)
          Nstate = RT_1;
        else
          Nstate = IDLE;
      end
		
			LT_1: Nstate = LT_2;
			LT_2: Nstate = LT_3;
			LT_3: Nstate = OFF;
			RT_1: Nstate = RT_2;
			RT_2: Nstate = RT_3;
			RT_3: Nstate = OFF;
			OFF: Nstate = IDLE; 
      default: Nstate = IDLE;
    endcase
  end

  // Output logic
  always @(*) begin
    {LA, LB, LC, RA, RB, RC} = 6'b000000; 
    case (Currentstate)
      LT_1: {LA, LB, LC} = 3'b100; 
      LT_2: {LA, LB, LC} = 3'b110; 
      LT_3: {LA, LB, LC} = 3'b111; 
      
		RT_1: {RA, RB, RC} = 3'b100; 
      RT_2: {RA, RB, RC} = 3'b110; 
      RT_3: {RA, RB, RC} = 3'b111; 
      
		OFF: {LA, LB, LC, RA, RB, RC} = 6'b000000; 
    endcase
  end

endmodule