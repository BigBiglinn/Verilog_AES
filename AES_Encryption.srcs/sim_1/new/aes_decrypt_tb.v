`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 12:50:44
// Design Name: 
// Module Name: aes_decrypt_tb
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


module aes_decrypt_tb;

    localparam N_RAND = 50;

    // ---------- unit test: shift rows / mix columns ----------
    reg  [127:0] x;
    wire [127:0] sr_out, isr_out, mc_out, imc_out;

    shift_rows       u_sr  (.data_in(x),      .data_out(sr_out));
    inv_shift_rows   u_isr (.data_in(sr_out), .data_out(isr_out));
    mix_columns      u_mc  (.data_in(x),      .data_out(mc_out));
    inv_mix_coloumns u_imc (.data_in(mc_out), .data_out(imc_out));

    // separate inv_mix instance fed directly, for the FIPS column check
    reg  [127:0] imc_direct_in;
    wire [127:0] imc_direct_out;
    inv_mix_coloumns u_imc2 (.data_in(imc_direct_in), .data_out(imc_direct_out));

    // ---------- full cipher ----------
    reg  [127:0] key, plaintext, ciphertext_in;
    wire [127:0] ciphertext_out, plaintext_out, loop_out;

    aes_top         u_enc  (.plaintext(plaintext),      .key(key), .ciphertext(ciphertext_out));
    aes_decrypt_top u_dec  (.ciphertext(ciphertext_in), .key(key), .plaintext(plaintext_out));
    aes_decrypt_top u_loop (.ciphertext(ciphertext_out),.key(key), .plaintext(loop_out));

    integer i, errors, total_errors;

    task check;
        input [255:0]  name;   // label (up to 32 chars)
        input [127:0] got;
        input [127:0] exp;
        begin
            if (got === exp)
                $display("PASS  %0s : %h", name, got);
            else begin
                $display("FAIL  %0s : got %h, expected %h", name, got, exp);
                total_errors = total_errors + 1;
            end
        end
    endtask

    initial begin
        total_errors = 0;

        // ---- 1 & 2: random round-trip of the inverse blocks ----
        errors = 0;
        for (i = 0; i < N_RAND; i = i + 1) begin
            x = {$random, $random, $random, $random};
            #1;
            if (isr_out !== x) errors = errors + 1;
        end
        $display("%s  inv_shift_rows round-trip : %0d / %0d errors",
                 (errors == 0) ? "PASS" : "FAIL", errors, N_RAND);
        total_errors = total_errors + errors;

        errors = 0;
        for (i = 0; i < N_RAND; i = i + 1) begin
            x = {$random, $random, $random, $random};
            #1;
            if (imc_out !== x) errors = errors + 1;
        end
        $display("%s  inv_mix_coloumns round-trip : %0d / %0d errors",
                 (errors == 0) ? "PASS" : "FAIL", errors, N_RAND);
        total_errors = total_errors + errors;

        // FIPS-197 MixColumns column: 8e4da1bc -> db135345 (all 4 columns)
        imc_direct_in = 128'h8e4da1bc_8e4da1bc_8e4da1bc_8e4da1bc;
        #1;
        check("inv_mix FIPS column", imc_direct_out,
              128'hdb135345_db135345_db135345_db135345);

        // ---- 3 & 4: FIPS-197 Appendix C.1 ----
        key           = 128'h000102030405060708090a0b0c0d0e0f;
        plaintext     = 128'h00112233445566778899aabbccddeeff;
        ciphertext_in = 128'h69c4e0d86a7b0430d8cdb78070b4c55a;
        #1;
        check("encrypt C.1", ciphertext_out, 128'h69c4e0d86a7b0430d8cdb78070b4c55a);
        check("decrypt C.1", plaintext_out,  128'h00112233445566778899aabbccddeeff);

        // ---- FIPS-197 Appendix B ----
        key           = 128'h2b7e151628aed2a6abf7158809cf4f3c;
        plaintext     = 128'h3243f6a8885a308d313198a2e0370734;
        ciphertext_in = 128'h3925841d02dc09fbdc118597196a0b32;
        #1;
        check("encrypt B", ciphertext_out, 128'h3925841d02dc09fbdc118597196a0b32);
        check("decrypt B", plaintext_out,  128'h3243f6a8885a308d313198a2e0370734);

        // ---- 5: random loopback ----
        errors = 0;
        for (i = 0; i < N_RAND; i = i + 1) begin
            plaintext = {$random, $random, $random, $random};
            key       = {$random, $random, $random, $random};
            #1;
            if (loop_out !== plaintext) begin
                errors = errors + 1;
                $display("  loopback fail: pt %h key %h got %h", plaintext, key, loop_out);
            end
        end
        $display("%s  encrypt->decrypt loopback : %0d / %0d errors",
                 (errors == 0) ? "PASS" : "FAIL", errors, N_RAND);
        total_errors = total_errors + errors;

        $display("----------------------------------");
        if (total_errors == 0)
            $display("        ALL TESTS PASSED");
        else
            $display("        %0d CHECK(S) FAILED", total_errors);
        $display("----------------------------------");
        $finish;
    end

endmodule
