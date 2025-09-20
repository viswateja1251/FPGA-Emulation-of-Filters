
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.06.2025 12:23:45
// Design Name: 
// Module Name: LPF_sine_wrapper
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

module LPF_sine_wrapper(input clk, input reset, input clk_enable);
wire clk_12M;
wire clk_2M;
wire [31:0] Vsin;
wire ce_out;
wire signed [23:0]Vout;

// Clocking Wizard 125Mhz to 12Mhz
  clk_wiz_0 inst0
 (
  // Clock out ports
  .clk_out1(clk_12M),     // output clk_out1
 // Clock in ports
  .clk_in1(clk)      // input clk_in1
);

// Clock divider 12Mhz to 2Mhz
    clk_divider inst1(.clk_in(clk_12M),.reset(reset),.clk_out(clk_2M));

// Sine values from BRAM
    sine_values inst2(.clk(clk_2M),.reset(reset),.sinout(Vsin));

// Leap Frog filter for sine input main code from simulink model
    LF_modified_fp inst3(.clk(clk_2M),.reset(reset),.clk_enable(clk_enable),.Vin(Vsin),.ce_out(ce_out),.Vout(Vout));
   
// ILA instantiation
    ila_0 your_inst4 (
	.clk(clk_12M), // input wire clk


	.probe0(Vout), // input wire [31:0]  probe0  
	.probe1(reset) // input wire [0:0]  probe1
);
    
        
endmodule
