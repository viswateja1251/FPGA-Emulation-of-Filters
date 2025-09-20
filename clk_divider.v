
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.06.2025 11:44:00
// Design Name: 
// Module Name: clk_divider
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
`timescale 1ns / 1ps

module clk_divider(input clk_in, input reset,output reg clk_out=0);
    parameter div_value = 2;
    reg [2:0] count;
    always@(posedge clk_in)
    begin
    if(reset == 1'b1)
        count <= 3'b000;
        else if (count == div_value)
        count <= 3'b000;
        else
        count <= count+1;
    end
    
    always@(posedge clk_in)
    begin
    if(reset == 1'b1)
    clk_out <= 1'b0;
    else if(count == div_value)
    clk_out <=   ~clk_out;
    else
        clk_out <= clk_out;
    end  
     
endmodule
