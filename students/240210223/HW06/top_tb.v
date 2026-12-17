`timescale 1ns/1ps
// top_tb.v  74LS138 译码器测试：使能有效时遍历 0~7，再验证使能无效
module top_tb;
	reg A, B, C;
	reg G1, G2A_n, G2B_n;
	wire [7:0] Y;
	wire [2:0] cba;

	ls138 u_ls138(A, B, C, G1, G2A_n, G2B_n, Y);

	assign cba = {C, B, A};

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		G1 = 1'b1;
		G2A_n = 1'b0;
		G2B_n = 1'b0;
		{C, B, A} = 3'd0;
		#20 {C, B, A} = 3'd1;
		#20 {C, B, A} = 3'd2;
		#20 {C, B, A} = 3'd3;
		#20 {C, B, A} = 3'd4;
		#20 {C, B, A} = 3'd5;
		#20 {C, B, A} = 3'd6;
		#20 {C, B, A} = 3'd7;
		#20 G1 = 1'b0;			// 使能无效，输出应全部为高电平
		#20 $finish;
	end

	initial
		$monitor("time=%0t cba=%0d G1=%b G2A_n=%b G2B_n=%b Y=%b",
			$time, cba, G1, G2A_n, G2B_n, Y);
endmodule
