`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 20:10:37
// Design Name: 
// Module Name: round_key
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


module round_key(
    input wire [127:0] data_in,
    output reg [127:0] data_out,
    input wire [127:0] round_key
    );
always @(*)begin
data_out=data_in^round_key;
end       
endmodule
