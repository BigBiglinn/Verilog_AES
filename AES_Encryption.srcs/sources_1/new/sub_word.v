`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 20:56:45
// Design Name: 
// Module Name: sub_word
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


module sub_word(
    input [31:0] data_in,
    output wire [31:0] data_out
    );
    aes_sbox word0( .data_in(data_in[7:0]), 
                    .data_out(data_out[7:0])
                    );
    aes_sbox word1( .data_in(data_in[15:8]), 
                    .data_out(data_out[15:8])
                    );
    aes_sbox word2 (.data_in(data_in[23:16]), 
                    .data_out(data_out[23:16])
                    );
    aes_sbox word3 (.data_in(data_in[31:24]), 
                    .data_out(data_out[31:24])
                    );                   
endmodule
