`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 10:57:28
// Design Name: 
// Module Name: inv_mix_coloumns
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


module inv_mix_coloumns(
    input wire [127:0] data_in,
    output reg [127:0] data_out
    );
    function[7:0] mul2;
    input [7:0] i;
    begin
        mul2=i[7]?((i<<1)^8'h1B):(i<<1);
    end
    endfunction
    function[7:0] mul9;
    input [7:0] i;
    reg [7:0] x2,x4,x8;
    begin
    x2= mul2(i);
    x4=mul2(x2);
    x8=mul2(x4);
    mul9=x8^i;
    end
    endfunction
    
    function[7:0] mul11;
    input [7:0] i;
    reg [7:0] x2,x4,x8;
    begin
    x2= mul2(i);
    x4=mul2(x2);
    x8=mul2(x4);
    mul11=x8^x2^i;
    end
    endfunction
    
    function[7:0] mul13;
    input [7:0] i;
    reg [7:0] x2,x4,x8;
    begin
    x2= mul2(i);
    x4=mul2(x2);
    x8=mul2(x4);
    mul13=x8^x4^i;
    end
    endfunction
    
    function[7:0] mul14;
    input [7:0] i;
    reg [7:0] x2,x4,x8;
    begin
    x2= mul2(i);
    x4=mul2(x2);
    x8=mul2(x4);
    mul14=x8^x4^x2;
    end
    endfunction
    
    function [31:0] inv_mix_col;
    input [31:0] col;
    reg [7:0] a0,a1,a2,a3;
    begin
     a0 = col[31:24];
        a1 = col[23:16];
        a2 = col[15:8];
        a3 = col[7:0];
        inv_mix_col[31:24] = mul14(a0) ^ mul11(a1) ^ mul13(a2) ^ mul9(a3);
        inv_mix_col[23:16] = mul9(a0)  ^ mul14(a1) ^ mul11(a2) ^ mul13(a3);
        inv_mix_col[15:8]  = mul13(a0) ^ mul9(a1)  ^ mul14(a2) ^ mul11(a3);
        inv_mix_col[7:0]   = mul11(a0) ^ mul13(a1) ^ mul9(a2)  ^ mul14(a3);
    end
    endfunction
    always @(*)begin
    data_out[127:96]=inv_mix_col(data_in[127:96]);
    data_out[95:64]=inv_mix_col(data_in[95:64]);
    data_out[63:32]=inv_mix_col(data_in[63:32]);
    data_out[31:0]=inv_mix_col(data_in[31:0]);
    end
endmodule
