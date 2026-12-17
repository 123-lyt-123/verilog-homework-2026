`timescale 1ns/1ps
// 74ls138.v  3 线 - 8 线译码器（带使能端，输出低电平有效）
module ls138(A, B, C, G1, G2A_n, G2B_n, Y);
	input A, B, C;			// C 为最高位，A 为最低位，组成 3 位译码输入
	input G1, G2A_n, G2B_n;	// 使能端：G1 高有效，G2A_n、G2B_n 低有效
	output reg [7:0] Y;		// 8 路译码输出，选中的一路输出低电平

	always @(A or B or C or G1 or G2A_n or G2B_n)
	begin
		if (G1 == 1'b1 && G2A_n == 1'b0 && G2B_n == 1'b0)
			case ({C, B, A})
				3'd0: Y = 8'b11111110;
				3'd1: Y = 8'b11111101;
				3'd2: Y = 8'b11111011;
				3'd3: Y = 8'b11110111;
				3'd4: Y = 8'b11101111;
				3'd5: Y = 8'b11011111;
				3'd6: Y = 8'b10111111;
				3'd7: Y = 8'b01111111;
				default: Y = 8'b11111111;
			endcase
		else
			Y = 8'b11111111;	// 使能无效时所有输出为高电平
	end
endmodule
