`timescale 1ms / 1us
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2026 12:35:22 AM
// Design Name: 
// Module Name: Testbench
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

/*module N_Bit_Serial_Register_Top # (
    parameter N = 8,
    OUTPUT_DELAY_IN_SECONDS = 1,
    OUTPUT_HOLD_IN_SECONDS = 2,
    CLK_FREQ = 25000000
    )(
    input logic rst_i,
    input logic clk_i,
    input logic [N:0] reg_i,
    output logic reg_o
);
*/
module Testbench(
    
    );
    logic clk_i;
    initial clk_i = 0;
         
    logic rst_i;
    logic[7:0] reg_i;
    logic reg_o;
    N_Bit_Serial_Register_Top # (
        .N(8),
        .OUTPUT_DELAY_IN_SECONDS(1),
        .OUTPUT_HOLD_IN_SECONDS(1),
        .CLK_FREQ(100)
    ) u_N_Bit_Serial_Register_Top (
        .rst_i(rst_i),
        .clk_i(clk_i),
        .reg_i(reg_i),
        .reg_o(reg_o)
    );
    initial reg_i = 8'b10100111;
    initial begin
        rst_i = 1;
        #100;
        rst_i = 0;
        #20000;
        $finish;
    end
    always begin
        #50;    
        clk_i = ~clk_i;
    end
endmodule
