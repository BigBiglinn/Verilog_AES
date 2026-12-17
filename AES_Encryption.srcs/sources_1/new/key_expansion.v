`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 21:40:55
// Design Name: 
// Module Name: key_expansion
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


module key_expansion(
    input [127:0] key,
    output wire [1407:0] round_keys
    );
 wire [31:0] w[0:43];
    assign w[0]= key[127:96];
    assign w[1]= key[95:64];
    assign w[2]= key[63:32];
    assign w[3]= key[31:0];
    
  genvar r;
  generate
    for (r=1;r<=10;r=r+1)begin : gen_round
    wire [31:0] rotated;
    wire [31:0] substituted;
    wire [31:0] rc;
    
    rot_word u_rot(.data_in(w[4*r-1]), .data_out(rotated));
    sub_word u_sub(.data_in(rotated),.data_out(substituted));
    rcon     u_rc (.round(r),.rcon_out(rc));
    
    assign w[4*r]=w[4*r-4]^substituted^rc;
    assign w[4*r+1]=w[4*r-3]^w[4*r];
    assign w[4*r+2]=w[4*r-2]^w[4*r+1];
    assign w[4*r+3]=w[4*r-1]^w[4*r+2]; 
    end
  endgenerate 
  
  genvar k;
  generate
  for (k=0;k<=10;k=k+1)begin : gen_key
  assign round_keys[1407-128*k-:128]= {w[4*k],w[4*k+1],w[4*k+2],w[4*k+3]};
  end
  endgenerate
    endmodule
