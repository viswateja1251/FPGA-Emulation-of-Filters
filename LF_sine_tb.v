`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.06.2025 12:39:44
// Design Name: 
// Module Name: LF_sine_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module LF_sine_tb();
reg clk;
reg reset;
reg clk_enable;
initial begin
clk = 1'b1; reset = 1'b1; clk_enable = 1'b1; #50 reset = 1'b0;
end
always #4 clk = ~clk;

LPF_sine_wrapper inst0(.clk(clk),.reset(reset),.clk_enable(clk_enable));

endmodule
