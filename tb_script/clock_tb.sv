`timescale 1ns/1ps
module clock_tb;
reg clk=0,rst_n=1,tick=0,shift=0;
wire [5:0] scan;
wire [1:0] unused;
wire [7:0] seg;
test1224 dut(clk,rst_n,scan,unused,seg);
always #10 clk=~clk;
integer fd; initial fd=$fopen("checks.log","w"); integer i,k,t,h,m,s,digit;
reg [7:0] lut[0:9];
initial begin
 {lut[0],lut[1],lut[2],lut[3],lut[4],lut[5],lut[6],lut[7],lut[8],lut[9]}=80'hc0f9a4b0999282f88090;
 #1 rst_n=0; #20;
 if(dut.hor!==11 || dut.min!==26 || dut.sec!==37 || scan!==1 || unused!==0) begin
  $fdisplay(fd,"[TB_ERROR] reset"); $fclose(fd); $finish;
 end
 rst_n=1;
 repeat(24999) @(negedge clk);
 if(dut.clk_1kHz!==0) begin $fdisplay(fd,"[TB_ERROR] early scan"); $fclose(fd); $finish; end
 @(negedge clk);
 if(dut.clk_1kHz!==1) begin $fdisplay(fd,"[TB_ERROR] scan divider"); $fclose(fd); $finish; end
 dut.u_clk_div.cnt2=24999998;
 @(negedge clk);
 if(dut.clk_1Hz!==0) begin $fdisplay(fd,"[TB_ERROR] early second"); $fclose(fd); $finish; end
 @(negedge clk);
 if(dut.clk_1Hz!==1) begin $fdisplay(fd,"[TB_ERROR] seconds divider"); $fclose(fd); $finish; end
 rst_n=0; #2;
 force dut.clk_1Hz=tick;
 force dut.clk_1kHz=shift;
 @(negedge clk); rst_n=1;
 $fdisplay(fd,"[TB_MONITOR] accelerated full-day scan");
 for(i=0;i<=86400;i=i+1) begin
  t=(41197+i)%86400; h=t/3600; m=t/60%60; s=t%60;
  if(dut.hor!==h || dut.min!==m || dut.sec!==s) begin $fdisplay(fd,"[TB_ERROR] time %d",t); $fclose(fd); $finish; end
  if(t==0 || i==0 || i==86400) $fdisplay(fd,"[TB_DATA] tick=%0d time=%0d:%0d:%0d",i,h,m,s);
  for(k=0;k<6;k=k+1) begin
   case(k)
   0:digit=s%10; 1:digit=s/10; 2:digit=m%10;
   3:digit=m/10; 4:digit=h%10; default:digit=h/10;
   endcase
   #1;
   if(scan!==(1<<k) || seg!==lut[digit]) begin
    $fdisplay(fd,"[TB_ERROR] t=%0d slot=%0d expected=%h actual=%h",t,k,lut[digit],seg); $fclose(fd); $finish;
   end
   shift=1; #1; shift=0;
  end
  @(negedge clk); tick=1; @(negedge clk); tick=0; repeat(3) @(negedge clk);
 end
 $fdisplay(fd,"[TB_INFO] Simulation Finished!");
 $fclose(fd); $finish;
end
endmodule

