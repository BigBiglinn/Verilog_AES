`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.12.2026 12:51:53
// Design Name: 
// Module Name: aes_top_tb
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


module aes_top_tb();

reg [127:0] plaintext;
reg [127:0] key;
wire [127:0] ciphertext;
aes_top uut (
    .plaintext(plaintext),
    .key(key),
    .ciphertext(ciphertext)
);
reg [127:0] expected_ciphertext;

initial begin
plaintext = 128'h00112233445566778899aabbccddeeff;
key = 128'h000102030405060708090a0b0c0d0e0f;
expected_ciphertext = 128'h69c4e0d86a7b0430d8cdb78070b4c55a;
#10;
  $display("Plaintext  : %h", plaintext);
    $display("Key        : %h", key);
    $display("Ciphertext : %h", ciphertext);
    $display("Expected   : %h", expected_ciphertext);
    if (ciphertext === expected_ciphertext) begin
        $display("----------------------------------");
        $display("          TEST PASSED!");
        $display("----------------------------------");
    end
    else begin
        $display("----------------------------------");
        $display("          TEST FAILED!");
        $display("----------------------------------");
    end

    #10;
    $finish;
end
endmodule
