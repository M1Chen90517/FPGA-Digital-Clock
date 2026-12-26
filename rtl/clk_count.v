module clk_count
(
   input clk_1Hz,
	input clk,
	input rst_n,
	
	output reg [4:0] hor,
	output reg [5:0] min,
	output reg [5:0] sec
);

reg scarry,mcarry;
always@(posedge clk_1Hz or negedge rst_n)
begin
   if(!rst_n)
	   begin
		scarry <= 1'b0;
		sec    <= 6'd37;
		end
	else
	   begin
		   if(sec == 6'd59)
		      begin
			   sec    <= 6'd0;
			   scarry <= 1'b1;
			   end
		   else
		      begin
			   sec    <= sec+1'b1;
			   scarry <= 1'b0;
			   end
		end
end

reg scarry_r;
always@(posedge clk or negedge rst_n)
begin
   if(!rst_n)
	   begin
		scarry_r <= 0;
		min      <= 6'd26;
		mcarry   <= 1'b0;
		end
	else
	   begin
		   scarry_r <= scarry;
			if((~scarry_r)&&scarry)
		      begin
			      if(min == 6'd59)
			         begin
						min    <= 6'd0;
						mcarry <= 1'b1;
						end
					else
					   begin
						min    <= min+1'b1;
						mcarry <= 1'b0;
						end
			   end
			else
			   begin
				min    <= min;
				mcarry <= 1'b0;
				end
		end
end

reg mcarry_r;
always@(posedge clk or negedge rst_n)
begin
   if(!rst_n)
	   begin
		mcarry_r <= 0;
		hor      <= 6'd11;
		end
	else
	   begin
		mcarry_r <= mcarry;
		if((~mcarry_r)&&mcarry)
		   begin
			   if(hor == 5'd23)
				   begin
					hor <= 5'd0;
					end
				else
				   hor <= hor+1'b1;
			end
		else
		   begin
			hor <= hor;
			end
		end
end

endmodule 