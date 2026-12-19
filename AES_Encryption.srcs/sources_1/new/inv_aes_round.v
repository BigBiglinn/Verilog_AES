`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 11:56:26
// Design Name: 
// Module Name: inv_aes_round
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


module inv_aes_round(
    input wire [127:0] state_in,
    input wire [127:0] rkey,
    input wire final_round,
    output wire [127:0] state_out
    );
    wire [127:0] after_shift , after_sub , after_key, after_mix;
    
    inv_shift_rows u_ishift(
    .data_in(state_in),
    .data_out(after_shift)
    );
    
    inv_sub_bytes u_isub (
    .data_in(after_shift),
    .data_out(after_sub)
    );
    
    round_key u_ark(
    .data_in(after_sub),
    .round_key(rkey),
    .data_out(after_key)
    );
    
    inv_mix_coloumns u_imix(
    .data_in(after_key),
    .data_out(after_mix)
    );
    
    assign state_out = final_round ? after_key:after_mix ;
endmodule 

