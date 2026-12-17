`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 17:00:17
// Design Name: 
// Module Name: shift_rows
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


module shift_rows(
input wire [127:0] data_in,
output reg [127:0] data_out
    );
    always @(*) begin
  data_out[127:96]= data_in[127:96];
  data_out[95:64]= {data_in[87:64],data_in[95:88]};
  data_out[63:32]= {data_in[47:32],data_in[63:48]};
  data_out[31:0]= {data_in[7:0],data_in[31:8]};
    end
endmodule
