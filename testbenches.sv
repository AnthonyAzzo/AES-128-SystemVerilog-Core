`timescale 1ns/1ps

module tb_aes();
    logic [127:0] plaintext;
    logic [127:0] master_key;
    logic [127:0] ciphertext;

    aes_top dut (
        .plaintext(plaintext),
        .master_key(master_key),
        .ciphertext(ciphertext)
    );

    initial begin
        $display("---------------------------------------------------------");
        $display("AES-128 NIST FIPS 197 Appendix B Test");
        $display("---------------------------------------------------------");

        plaintext  = 128'h3243f6a8_885a308d_313198a2_e0370734;
        master_key = 128'h2b7e1516_28aed2a6_abf71588_09cf4f3c;

        #10;

        $display("Input Plaintext : %h", plaintext);
        $display("Cipher Key      : %h", master_key);
        $display("Resulting Cipher: %h", ciphertext);
        $display("Expected Cipher : 3902dc1925dc116a8409850b1dfb9732");

        if (ciphertext == 128'h3902dc1925dc116a8409850b1dfb9732) begin
            $display("---------------------------------------------------------");
            $display("VERIFICATION SUCCESS: Output matches NIST Standard!");
            $display("---------------------------------------------------------");
        end else begin
            $display("---------------------------------------------------------");
            $display("VERIFICATION FAILED: Output does not match NIST.");
            $display("---------------------------------------------------------");
        end
        $finish;
    end
endmodule
