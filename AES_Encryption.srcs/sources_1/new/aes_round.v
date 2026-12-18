`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 23:29:43
// Design Name: 
// Module Name: aes_round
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


module aes_round(
input wire [127:0] state_in,
output wire [127:0]state_out,
input wire [127:0] rkey,
input wire final_round
    );
    wire [127:0] after_sub, after_shift ,after_mix ,before_key;
    sub_bytes u_sub(
       .data_in(state_in),
       .data_out(after_sub)         
    );
    
    shift_rows u_shift(
    .data_in(after_sub),
    .data_out(after_shift)
    );
    mix_columns u_mix(
    .data_in(after_shift),
    .data_out(after_mix)
    );
    assign before_key=final_round ?after_shift:after_mix;
    round_key u_ark (
    .data_in(before_key),
    .data_out(state_out),
    .round_key(rkey)
    );
endmodule
