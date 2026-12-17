`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 18:12:56
// Design Name: 
// Module Name: mix_columns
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
module mix_columns(
input wire [127:0] data_in,
output reg [127:0] data_out
    );
     
function [7:0] mul2;
    input [7:0] i;
    begin
        mul2 = i[7]? ((i<<1)^8'h1B) : (i<<1);
    end
endfunction
function [7:0] mul3;
    input [7:0] i;
        begin
            mul3 = mul2(i)^i;
        end
endfunction
function [31:0] mix_col;
input [31:0] col;
reg [7:0] a0,a1,a2,a3;
    begin 
        a0= col[31:24];
        a1= col[23:16];
        a2= col[15:8];
        a3= col[7:0];
        mix_col[31:24] = mul2(a0) ^ mul3(a1) ^ a2       ^ a3;
        mix_col[23:16] = a0       ^ mul2(a1) ^ mul3(a2) ^ a3;
        mix_col[15:8]  = a0       ^ a1       ^ mul2(a2) ^ mul3(a3);
        mix_col[7:0]   = mul3(a0) ^ a1       ^ a2       ^ mul2(a3);
    end
endfunction
always @(*)begin
data_out[127:96] = mix_col(data_in[127:96]);
data_out[95:64] = mix_col(data_in[95:64]);
data_out[63:32] = mix_col(data_in[63:32]);
data_out[31:0] = mix_col(data_in[31:0]);
end 
endmodule