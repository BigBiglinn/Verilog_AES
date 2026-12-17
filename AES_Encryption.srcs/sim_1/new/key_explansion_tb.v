`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 22:39:02
// Design Name: 
// Module Name: key_explansion_tb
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


module key_expansion_tb;

    reg  [127:0]  key;
    wire [1407:0] round_keys;

    key_expansion dut (
        .key(key),
        .round_keys(round_keys)
    );

    // expected round keys from FIPS-197 Appendix A.1
    reg [127:0] expected [0:10];
    reg [127:0] got;
    integer k;
    integer errors;

    initial begin
        expected[0]  = 128'h2b7e151628aed2a6abf7158809cf4f3c;
        expected[1]  = 128'ha0fafe1788542cb123a339392a6c7605;
        expected[2]  = 128'hf2c295f27a96b9435935807a7359f67f;
        expected[3]  = 128'h3d80477d4716fe3e1e237e446d7a883b;
        expected[4]  = 128'hef44a541a8525b7fb671253bdb0bad00;
        expected[5]  = 128'hd4d1c6f87c839d87caf2b8bc11f915bc;
        expected[6]  = 128'h6d88a37a110b3efddbf98641ca0093fd;
        expected[7]  = 128'h4e54f70e5f5fc9f384a64fb24ea6dc4f;
        expected[8]  = 128'head27321b58dbad2312bf5607f8d292f;
        expected[9]  = 128'hac7766f319fadc2128d12941575c006e;
        expected[10] = 128'hd014f9a8c9ee2589e13f0cc8b6630ca6;

        errors = 0;
        key = 128'h2b7e151628aed2a6abf7158809cf4f3c;
        #10;

        for (k = 0; k <= 10; k = k + 1) begin
            got = round_keys[1407-128*k -: 128];
            if (got === expected[k])
                $display("Round %0d PASS : %h", k, got);
            else begin
                $display("Round %0d FAIL : got %h, expected %h", k, got, expected[k]);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("ALL ROUND KEYS CORRECT");
        else
            $display("%0d ROUND KEY(S) WRONG", errors);

        $finish;
    end

endmodule