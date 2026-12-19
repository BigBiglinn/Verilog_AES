`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.12.2026 12:28:19
// Design Name: 
// Module Name: aes_top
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


module aes_top(
    input wire [127:0] plaintext,
    input wire [127:0] key,
    output wire [127:0] ciphertext
    );
    wire [1407:0] round_keys;
    wire [127:0] state [0:10];
    
    key_expansion u_kexp(
    .key(key),
    .round_keys(round_keys)
    );
    
    assign state[0]= plaintext^round_keys[1407-:128];
    genvar r;
    generate
    for (r=1;r<11;r=r+1) begin :gen_rounds
    aes_round u_round(
    .state_in (state[r-1]),
    .rkey(round_keys[1407-128*r-:128]),
    .final_round(r==10),
    .state_out(state[r])
    );
    end
    endgenerate
    assign ciphertext = state[10];
endmodule
