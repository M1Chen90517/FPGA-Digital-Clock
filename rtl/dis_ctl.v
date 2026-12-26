module dis_ctl
(
   input [4:0] hor,
	input [5:0] min,
	input [5:0] sec,
	
	output reg [1:0] horh,
	output reg [3:0] horl,
	output reg [2:0] minh,
	output reg [3:0] minl,
	output reg [2:0] sech,
	output reg [3:0] secl
);

always@(*)
begin
   if(hor > 5'd23)
	   begin
	   horh = 2'bzz;
		horl = 4'bzzzz;
	   end
	else 
	if(hor >= 5'd20)
	   begin
	   horh = 2'd2;
		horl = hor - 5'd20;
	   end
	else 
	if(hor >= 5'd10)
	   begin
	   horh = 2'd1;
		horl = hor - 5'd10;
	   end
	else 
	if(hor >= 5'd0)
	   begin
	   horh = 2'd0;
		horl = hor;
	   end
	else 
	   begin
	   horh = 2'bzz;
		horl = 4'bzzzz;
	   end
end

always@(*)
begin
   if(min > 6'd59)
	   begin
		minh = 3'bzzz;
		minl = 4'bzzzz;
		end
	else
	if(min >= 6'd50)
	   begin
		minh = 3'd5;
		minl = min - 6'd50;
		end
	else
	if(min >= 6'd40)
	   begin
		minh = 3'd4;
		minl = min - 6'd40;
		end
	else
	if(min >= 6'd30)
	   begin
		minh = 3'd3;
		minl = min - 6'd30;
		end
	else
	if(min >= 6'd20)
	   begin
		minh = 3'd2;
		minl = min - 6'd20;
		end
	else
	if(min >= 6'd10)
	   begin
		minh = 3'd1;
		minl = min - 4'd10;
		end
	else
	if(min >= 6'd0)
	   begin
		minh = 3'd0;
		minl = min;
		end
	else
	   begin
		minh = 3'bzzz;
		minl = 4'bzzzz;
		end	
end

always@(*)
begin
   if(sec > 6'd59)
	   begin
		sech = 3'bzzz;
		secl = 4'bzzzz;
		end
	else
	if(sec >= 6'd50)
	   begin
		sech = 3'd5;
		secl = sec - 6'd50;
		end
	else
	if(sec >= 6'd40)
	   begin
		sech = 3'd4;
		secl = sec - 6'd40;
		end
	else
	if(sec >= 6'd30)
	   begin
		sech = 3'd3;
		secl = sec - 6'd30;
		end
	else
	if(sec >= 6'd20)
	   begin
		sech = 3'd2;
		secl = sec - 6'd20;
		end
	else
	if(sec >= 6'd10)
	   begin
		sech = 3'd1;
		secl = sec - 4'd10;
		end
	else
	if(sec >= 6'd0)
	   begin
		sech = 3'd0;
		secl = sec;
		end
	else
	   begin
		sech = 3'bzzz;
		secl = 4'bzzzz;
		end	
end

endmodule 
