
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/01/2026 05:15:45 PM
// Design Name: 
// Module Name: N_Bit_Serial_Register_Top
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
        localparam int cycle_delay = $clog2(CLK_FREQ);
        localparam int seconds_delay = $clog2(OUTPUT_DELAY_IN_SECONDS);
        localparam int ontime_delay = $clog2(OUTPUT_HOLD_IN_SECONDS);
        localparam int bit_index_size = $clog2(N);
        logic [cycle_delay : 0] clock_counter = '0;
        logic [cycle_delay : 0] clock_counter2 = '0;
        logic [seconds_delay : 0] seconds_counter = '0;
        logic [seconds_delay : 0] seconds_counter2 = '0;
        logic [ontime_delay : 0] ontime_counter = '0;
        logic [bit_index_size : 0] bit_index = '0;
    
    typedef enum logic [1:0] {
        COUNTING,
        LED_ON
    }state_t;
    
    state_t curr_state = COUNTING; 
    
    always_ff @(posedge clk_i or posedge rst_i) begin
        if (rst_i) begin
            clock_counter <= '0;
            seconds_counter <= '0;
            ontime_counter <= '0;
            bit_index <= '0;
            curr_state <= COUNTING;
            reg_o <= '0;
        end 
        else begin
            case (curr_state)
                COUNTING: begin
                    clock_counter <= clock_counter + 1;
                    if (clock_counter >= CLK_FREQ - 1) begin
                        seconds_counter <= seconds_counter + 1;
                        clock_counter <= '0;
                    end  
                    if (seconds_counter >= OUTPUT_DELAY_IN_SECONDS - 1) begin
                        seconds_counter <= '0;
                        clock_counter <= '0;
                        curr_state <= LED_ON;
                    end
                end
                LED_ON: begin
                    reg_o <= reg_i[bit_index];
                    clock_counter2 <= clock_counter2 + 1;                    
                    if (clock_counter2 >= CLK_FREQ - 1) begin
                        clock_counter2 <= '0;
                        seconds_counter2 <= seconds_counter2 + 1; 
                    end
                    if (seconds_counter2 >= OUTPUT_HOLD_IN_SECONDS -1) begin
                        clock_counter2 <= '0;
                        seconds_counter2 <= '0;
                        bit_index <= bit_index + 1;
                        curr_state <= COUNTING;
                    end
                    if (bit_index >= N - 1) begin
                        bit_index <= '0;
                    end
                end
            endcase
            end
        end
endmodule
