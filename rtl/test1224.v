module test1224
(
   input clk,
	input rst_n,
	
	output [5:0] scan,
	output [1:0] scan_n,
	output [7:0] seg
);

wire clk_1Hz,clk_1kHz;

clk_div u_clk_div
(
   .clk        (clk),
	.rst_n      (rst_n),
	
	.clk_1Hz    (clk_1Hz),
	.clk_1kHz   (clk_1kHz)
);

wire [4:0] hor;
wire [5:0] min;
wire [5:0] sec;
	
wire [1:0] horh;
wire [3:0] horl;
wire [2:0] minh;
wire [3:0] minl;
wire [2:0] sech;
wire [3:0] secl;

dis_ctl u_dis_ctl
(
   .hor        (hor),
	.min        (min),
	.sec        (sec),
	
	.horh       (horh),
	.horl       (horl),
	.minh       (minh),
	.minl       (minl),
	.sech       (sech),
	.secl       (secl)
);

clk_count u_clk_count
(
   .clk_1Hz    (clk_1Hz),
	.clk        (clk),
	.rst_n      (rst_n),
	
	.hor        (hor),
	.min        (min),
	.sec        (sec)
);

dis_scan u_dis_scan
(
   .clk_1kHz   (clk_1kHz),
	.rst_n      (rst_n),
	
	.horh       (horh),
	.horl       (horl),
	.minh       (minh),
 	.minl       (minl),
   .sech       (sech),
   .secl       (secl),

   .scan       (scan),
   .seg        (seg)	
);
assign scan_n = 2'b00;

endmodule 