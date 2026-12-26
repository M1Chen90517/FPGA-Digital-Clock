module dis_scan
(
   input clk_1kHz,
	input rst_n,
	
	input [1:0] horh,
	input [3:0] horl,
	input [2:0] minh,
 	input [3:0] minl,
   input [2:0] sech,
   input [3:0] secl,

   output reg [5:0] scan,
   output [7:0] seg	
);

always@(posedge clk_1kHz or negedge rst_n)
begin
  if(!rst_n)
  begin
  scan <= 6'b00_0001;
  end
  else begin
       scan [5:1] <= scan [4:0];
		 scan [0]   <= scan [5];
		 end
end

reg [7:0]seg0;
always@(secl)
begin
  case(secl)//dp,g,f,e___d,c,b,a
       4'd0:seg0=8'b1100_0000;
       4'd1:seg0=8'b1111_1001;
       4'd2:seg0=8'b1010_0100;
       4'd3:seg0=8'b1011_0000;
       4'd4:seg0=8'b1001_1001;
       4'd5:seg0=8'b1001_0010;
       4'd6:seg0=8'b1000_0010;
       4'd7:seg0=8'b1111_1000;
       4'd8:seg0=8'b1000_0000;
       4'd9:seg0=8'b1001_0000;
       default:;
  endcase
end

reg [7:0]seg1;
always@(sech)
begin
  case(sech)//dp,g,f,e___d,c,b,a
       4'd0:seg1=8'b1100_0000;
       4'd1:seg1=8'b1111_1001;
       4'd2:seg1=8'b1010_0100;
       4'd3:seg1=8'b1011_0000;
       4'd4:seg1=8'b1001_1001;
       4'd5:seg1=8'b1001_0010;
       4'd6:seg1=8'b1000_0010;
       4'd7:seg1=8'b1111_1000;
       4'd8:seg1=8'b1000_0000;
       4'd9:seg1=8'b1001_0000;
       default:;
  endcase
end

reg [7:0]seg2;
always@(minl)
begin
  case(minl)//dp,g,f,e___d,c,b,a
       4'd0:seg2=8'b1100_0000;
       4'd1:seg2=8'b1111_1001;
       4'd2:seg2=8'b1010_0100;
       4'd3:seg2=8'b1011_0000;
       4'd4:seg2=8'b1001_1001;
       4'd5:seg2=8'b1001_0010;
       4'd6:seg2=8'b1000_0010;
       4'd7:seg2=8'b1111_1000;
       4'd8:seg2=8'b1000_0000;
       4'd9:seg2=8'b1001_0000;
       default:;
  endcase
end

reg [7:0]seg3;
always@(minh)
begin
  case(minh)//dp,g,f,e___d,c,b,a
       4'd0:seg3=8'b1100_0000;
       4'd1:seg3=8'b1111_1001;
       4'd2:seg3=8'b1010_0100;
       4'd3:seg3=8'b1011_0000;
       4'd4:seg3=8'b1001_1001;
       4'd5:seg3=8'b1001_0010;
       4'd6:seg3=8'b1000_0010;
       4'd7:seg3=8'b1111_1000;
       4'd8:seg3=8'b1000_0000;
       4'd9:seg3=8'b1001_0000;
       default:;
  endcase
end

reg [7:0]seg4;
always@(horl)
begin
  case(horl)//dp,g,f,e___d,c,b,a
       4'd0:seg4=8'b1100_0000;
       4'd1:seg4=8'b1111_1001;
       4'd2:seg4=8'b1010_0100;
       4'd3:seg4=8'b1011_0000;
       4'd4:seg4=8'b1001_1001;
       4'd5:seg4=8'b1001_0010;
       4'd6:seg4=8'b1000_0010;
       4'd7:seg4=8'b1111_1000;
       4'd8:seg4=8'b1000_0000;
       4'd9:seg4=8'b1001_0000;
       default:;
  endcase
end

reg [7:0]seg5;
always@(horh)
begin
  case(horh)//dp,g,f,e___d,c,b,a
       4'd0:seg5=8'b1100_0000;
       4'd1:seg5=8'b1111_1001;
       4'd2:seg5=8'b1010_0100;
       4'd3:seg5=8'b1011_0000;
       4'd4:seg5=8'b1001_1001;
       4'd5:seg5=8'b1001_0010;
       4'd6:seg5=8'b1000_0010;
       4'd7:seg5=8'b1111_1000;
       4'd8:seg5=8'b1000_0000;
       4'd9:seg5=8'b1001_0000;
       default:;
  endcase
end
reg[7:0]seg6,seg7;
assign seg=(scan[0]==1'b1)?seg0:
           (scan[1]==1'b1)?seg1:
			  (scan[2]==1'b1)?seg2:
			  (scan[3]==1'b1)?seg3:
			  (scan[4]==1'b1)?seg4:
                           seg5;

endmodule 