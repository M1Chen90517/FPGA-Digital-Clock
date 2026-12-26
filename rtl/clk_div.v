module clk_div
(
   input clk,
	input rst_n,
	
	output reg clk_1Hz,
	output reg clk_1kHz
);

reg [25:0] cnt1;
always@(posedge clk or negedge rst_n)
begin
  if(!rst_n)begin
  cnt1<=0;
  clk_1kHz<=0;
  end
  else begin
  if(cnt1<26'd24999)begin
  cnt1<=cnt1+1;
  clk_1kHz <= clk_1kHz;
  end
  else begin
  cnt1<=0;
  clk_1kHz <= ~clk_1kHz;
  end
  end
end

reg [25:0] cnt2;  
always@(posedge clk or negedge rst_n)
begin
  if(!rst_n)begin
  cnt2<=0;
  clk_1Hz<=0;
  end
  else begin
  if(cnt2<26'd24999_999)begin
  cnt2<=cnt2+1;
  clk_1Hz <= clk_1Hz;
  end
  else begin
  cnt2<=0;
  clk_1Hz <= ~clk_1Hz;
  end
  end
end

endmodule 