`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 10:42:08
// Design Name: 
// Module Name: inv_sub_bytes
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


module inv_sub_bytes(
    input wire [127:0] data_in,
    output wire [127:0] data_out
    );
    genvar k;
    generate 
    for (k=0;k<16;k=k+1) begin: gen_subbyte
    inv_sbox inv_inst (
    .data_in(data_in[(127-8*k)-:8]),
    .data_out(data_out[(127-8*k)-:8])
     );
    end
    endgenerate
endmodule
