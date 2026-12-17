`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 20:18:55
// Design Name: 
// Module Name: rot_word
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


module rot_word(
    input [31:0] data_in,
    output reg [31:0] data_out
    );
    always @(*) begin
    data_out[31:0]={data_in[23:0],data_in[31:24]};
    end
endmodule
