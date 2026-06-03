`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2026 02:13:56 PM
// Design Name: 
// Module Name: Top_Test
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
/*
module N_Bit_Serial_Register_Top # (
    parameter N = 8,
    OUTPUT_DELAY_IN_SECONDS = 1,
    OUTPUT_HOLD_IN_SECONDS = 2,
    CLK_FREQ = 25000000
    )(
    input logic rst_i,
    input logic clk_i,
    input logic [N-1:0] reg_i,
    output logic reg_o
); 
*/
module Top_Test(
    input logic clk_i,
    output logic reg_o
    );

    logic[7:0] reg_i = 8'b10110110;
    N_Bit_Serial_Register_Top # (
        .N(8),
        .OUTPUT_DELAY_IN_SECONDS(1),
        .OUTPUT_HOLD_IN_SECONDS(2),
        .CLK_FREQ(100000000)
    ) u_N_Bit_Serial_Register_Top(
        .rst_i(1'b0),
        .clk_i(clk_i),
        .reg_i(reg_i),
        .reg_o(reg_o)
    );
endmodule
