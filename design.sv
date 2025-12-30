/* * Project: AES-128 Cryptographic Core (NIST FIPS 197 Compliant) */

`timescale 1ns/1ps

module sbox(
    input  logic [7:0] data_in,
    output logic [7:0] data_out
);
    always_comb begin
        case (data_in)
            8'h00: data_out = 8'h63; 8'h01: data_out = 8'h7c; 8'h02: data_out = 8'h77; 8'h03: data_out = 8'h7b;
            8'h04: data_out = 8'hf2; 8'h05: data_out = 8'h6b; 8'h06: data_out = 8'h6f; 8'h07: data_out = 8'hc5;
            8'h08: data_out = 8'h30; 8'h09: data_out = 8'h01; 8'h0a: data_out = 8'h67; 8'h0b: data_out = 8'h2b;
            8'h0c: data_out = 8'hfe; 8'h0d: data_out = 8'hd7; 8'h0e: data_out = 8'hab; 8'h0f: data_out = 8'h76;
            8'h10: data_out = 8'hca; 8'h11: data_out = 8'h82; 8'h12: data_out = 8'hc9; 8'h13: data_out = 8'h7d;
            8'h14: data_out = 8'hfa; 8'h15: data_out = 8'h59; 8'h16: data_out = 8'h47; 8'h17: data_out = 8'hf0;
            8'h18: data_out = 8'had; 8'h19: data_out = 8'hd4; 8'h1a: data_out = 8'ha2; 8'h1b: data_out = 8'haf;
            8'h1c: data_out = 8'h9c; 8'h1d: data_out = 8'ha4; 8'h1e: data_out = 8'h72; 8'h1f: data_out = 8'hc0;
            8'h20: data_out = 8'hb7; 8'h21: data_out = 8'hfd; 8'h22: data_out = 8'h93; 8'h23: data_out = 8'h26;
            8'h24: data_out = 8'h36; 8'h25: data_out = 8'h3f; 8'h26: data_out = 8'hf7; 8'h27: data_out = 8'hcc;
            8'h28: data_out = 8'h34; 8'h29: data_out = 8'ha5; 8'h2a: data_out = 8'he5; 8'h2b: data_out = 8'hf1;
            8'h2c: data_out = 8'h71; 8'h2d: data_out = 8'hd8; 8'h2e: data_out = 8'h31; 8'h2f: data_out = 8'h15;
            8'h30: data_out = 8'h04; 8'h31: data_out = 8'hc7; 8'h32: data_out = 8'h23; 8'h33: data_out = 8'hc3;
            8'h34: data_out = 8'h18; 8'h35: data_out = 8'h96; 8'h36: data_out = 8'h05; 8'h37: data_out = 8'h9a;
            8'h38: data_out = 8'h07; 8'h39: data_out = 8'h12; 8'h3a: data_out = 8'h80; 8'h3b: data_out = 8'he2;
            8'h3c: data_out = 8'heb; 8'h3d: data_out = 8'h27; 8'h3e: data_out = 8'hb2; 8'h3f: data_out = 8'h75;
            8'h40: data_out = 8'h09; 8'h41: data_out = 8'h83; 8'h42: data_out = 8'h2c; 8'h43: data_out = 8'h1a;
            8'h44: data_out = 8'h1b; 8'h45: data_out = 8'h6e; 8'h46: data_out = 8'h5a; 8'h47: data_out = 8'ha0;
            8'h48: data_out = 8'h52; 8'h49: data_out = 8'h3b; 8'h4a: data_out = 8'hd6; 8'h4b: data_out = 8'hb3;
            8'h4c: data_out = 8'h29; 8'h4d: data_out = 8'he3; 8'h4e: data_out = 8'h2f; 8'h4f: data_out = 8'h84;
            8'h50: data_out = 8'h53; 8'h51: data_out = 8'hd1; 8'h52: data_out = 8'h00; 8'h53: data_out = 8'hed;
            8'h54: data_out = 8'h20; 8'h55: data_out = 8'hfc; 8'h56: data_out = 8'hb1; 8'h57: data_out = 8'h5b;
            8'h58: data_out = 8'h6a; 8'h59: data_out = 8'hcb; 8'h5a: data_out = 8'hbe; 8'h5b: data_out = 8'h39;
            8'h5c: data_out = 8'h4a; 8'h5d: data_out = 8'h4c; 8'h5e: data_out = 8'h58; 8'h5f: data_out = 8'hcf;
            8'h60: data_out = 8'hd0; 8'h61: data_out = 8'hef; 8'h62: data_out = 8'haa; 8'h63: data_out = 8'hfb;
            8'h64: data_out = 8'h43; 8'h65: data_out = 8'h4d; 8'h66: data_out = 8'h33; 8'h67: data_out = 8'h85;
            8'h68: data_out = 8'h45; 8'h69: data_out = 8'hf9; 8'h6a: data_out = 8'h02; 8'h6b: data_out = 8'h7f;
            8'h6c: data_out = 8'h50; 8'h6d: data_out = 8'h3c; 8'h6e: data_out = 8'h9f; 8'h6f: data_out = 8'ha8;
            8'h70: data_out = 8'h51; 8'h71: data_out = 8'ha3; 8'h72: data_out = 8'h40; 8'h73: data_out = 8'h8f;
            8'h74: data_out = 8'h92; 8'h75: data_out = 8'h9d; 8'h76: data_out = 8'h38; 8'h77: data_out = 8'hf5;
            8'h78: data_out = 8'hbc; 8'h79: data_out = 8'hb6; 8'h7a: data_out = 8'hda; 8'h7b: data_out = 8'h21;
            8'h7c: data_out = 8'h10; 8'h7d: data_out = 8'hff; 8'h7e: data_out = 8'hf3; 8'h7f: data_out = 8'hd2;
            8'h80: data_out = 8'hcd; 8'h81: data_out = 8'h0c; 8'h82: data_out = 8'h13; 8'h83: data_out = 8'hec;
            8'h84: data_out = 8'h5f; 8'h85: data_out = 8'h97; 8'h86: data_out = 8'h44; 8'h87: data_out = 8'h17;
            8'h88: data_out = 8'hc4; 8'h89: data_out = 8'ha7; 8'h8a: data_out = 8'h7e; 8'h8b: data_out = 8'h3d;
            8'h8c: data_out = 8'h64; 8'h8d: data_out = 8'h5d; 8'h8e: data_out = 8'h19; 8'h8f: data_out = 8'h73;
            8'h90: data_out = 8'h60; 8'h91: data_out = 8'h81; 8'h92: data_out = 8'h4f; 8'h93: data_out = 8'hdc;
            8'h94: data_out = 8'h22; 8'h95: data_out = 8'h2a; 8'h96: data_out = 8'h90; 8'h97: data_out = 8'h88;
            8'h98: data_out = 8'h46; 8'h99: data_out = 8'hee; 8'h9a: data_out = 8'hb8; 8'h14: data_out = 8'h14;
            8'h9c: data_out = 8'hde; 8'h9d: data_out = 8'h5e; 8'h9e: data_out = 8'h0b; 8'h9f: data_out = 8'hdb;
            8'ha0: data_out = 8'he0; 8'ha1: data_out = 8'h32; 8'ha2: data_out = 8'h3a; 8'ha3: data_out = 8'h0a;
            8'ha4: data_out = 8'h49; 8'ha5: data_out = 8'h06; 8'ha6: data_out = 8'h24; 8'ha7: data_out = 8'h5c;
            8'ha8: data_out = 8'hc2; 8'ha9: data_out = 8'hd3; 8'haa: data_out = 8'hac; 8'hab: data_out = 8'h62;
            8'hac: data_out = 8'h91; 8'had: data_out = 8'h95; 8'hae: data_out = 8'he4; 8'haf: data_out = 8'h79;
            8'hb0: data_out = 8'he7; 8'hb1: data_out = 8'hc8; 8'hb2: data_out = 8'h37; 8'hb3: data_out = 8'h6d;
            8'hb4: data_out = 8'h8d; 8'hb5: data_out = 8'hd5; 8'hb6: data_out = 8'h4e; 8'hb7: data_out = 8'ha9;
            8'hb8: data_out = 8'h6c; 8'hb9: data_out = 8'h56; 8'hba: data_out = 8'hf4; 8'hbb: data_out = 8'hea;
            8'hbc: data_out = 8'h65; 8'hbd: data_out = 8'h7a; 8'hbe: data_out = 8'hae; 8'hbf: data_out = 8'h08;
            8'hc0: data_out = 8'hba; 8'hc1: data_out = 8'h78; 8'hc2: data_out = 8'h25; 8'hc3: data_out = 8'h2e;
            8'hc4: data_out = 8'h1c; 8'hc5: data_out = 8'ha6; 8'hc6: data_out = 8'hb4; 8'hc7: data_out = 8'hc6;
            8'hc8: data_out = 8'he8; 8'hc9: data_out = 8'hdd; 8'hca: data_out = 8'h74; 8'hcb: data_out = 8'h1f;
            8'hcc: data_out = 8'h4b; 8'hcd: data_out = 8'hbd; 8'hce: data_out = 8'h8b; 8'hcf: data_out = 8'h8a;
            8'hd0: data_out = 8'h70; 8'hd1: data_out = 8'h3e; 8'hd2: data_out = 8'hb5; 8'hd3: data_out = 8'h66;
            8'hd4: data_out = 8'h48; 8'hd5: data_out = 8'h03; 8'hd6: data_out = 8'hf6; 8'hd7: data_out = 8'h0e;
            8'hd8: data_out = 8'h61; 8'hd9: data_out = 8'h35; 8'hda: data_out = 8'h57; 8'hdb: data_out = 8'hb9;
            8'hdc: data_out = 8'h86; 8'hdd: data_out = 8'hc1; 8'hde: data_out = 8'h1d; 8'hdf: data_out = 8'h9e;
            8'he0: data_out = 8'he1; 8'he1: data_out = 8'hf8; 8'he2: data_out = 8'h98; 8'he3: data_out = 8'h11;
            8'he4: data_out = 8'h69; 8'he5: data_out = 8'hd9; 8'he6: data_out = 8'h8e; 8'he7: data_out = 8'h94;
            8'he8: data_out = 8'h9b; 8'he9: data_out = 8'h1e; 8'hea: data_out = 8'h87; 8'heb: data_out = 8'he9;
            8'hec: data_out = 8'hce; 8'hed: data_out = 8'h55; 8'hee: data_out = 8'h28; 8'hef: data_out = 8'hdf;
            8'hf0: data_out = 8'h8c; 8'hf1: data_out = 8'ha1; 8'hf2: data_out = 8'h89; 8'hf3: data_out = 8'h0d;
            8'hf4: data_out = 8'hbf; 8'hf5: data_out = 8'he6; 8'hf6: data_out = 8'h42; 8'hf7: data_out = 8'h68;
            8'hf8: data_out = 8'h41; 8'hf9: data_out = 8'h99; 8'hfa: data_out = 8'h2d; 8'hfb: data_out = 8'h0f;
            8'hfc: data_out = 8'hb0; 8'hfd: data_out = 8'h54; 8'hfe: data_out = 8'hbb; 8'hff: data_out = 8'h16;
            default: data_out = 8'h00;
        endcase
    end
endmodule

module Subbytes (
    input  logic [127:0] state_in,
    output logic [127:0] state_out
);
    genvar i;
    generate 
        for(i = 0; i < 16; i = i + 1) begin : sbox_loop
            sbox instance_1 (
                .data_in (state_in [i*8 +: 8]), 
                .data_out (state_out [i*8 +: 8])
            );
        end 
    endgenerate
endmodule

module shiftrows(
    input  logic [127:0] data_in,
    output logic [127:0] data_out
);
    assign data_out[127:120] = data_in[127:120]; 
    assign data_out[95:88]   = data_in[95:88];   
    assign data_out[63:56]   = data_in[63:56];   
    assign data_out[31:24]   = data_in[31:24];   

    assign data_out[119:112] = data_in[87:80];   
    assign data_out[87:80]   = data_in[55:48];   
    assign data_out[55:48]   = data_in[23:16];   
    assign data_out[23:16]   = data_in[119:112]; 

    assign data_out[111:104] = data_in[47:40];   
    assign data_out[79:72]   = data_in[15:8];    
    assign data_out[47:40]   = data_in[111:104]; 
    assign data_out[15:8]    = data_in[79:72];   

    assign data_out[103:96]  = data_in[7:0];     
    assign data_out[71:64]   = data_in[103:96];  
    assign data_out[39:32]   = data_in[71:64];   
    assign data_out[7:0]     = data_in[39:32];   
endmodule

module mixcolumn(
    input  logic [127:0] data_in,
    output logic [127:0] data_out
);
    function automatic logic [7:0] xtime(input logic [7:0] b);
        return (b[7]) ? ((b << 1) ^ 8'h1b) : (b << 1);  
    endfunction
  
    always_comb begin
        for(int i = 0; i < 4; i = i + 1) begin : col_processing
            logic [7:0] a, b, c, d;
            logic [7:0] a_next, b_next, c_next, d_next;
            
            // Fixed indexing using the +: operator
            // We calculate the base bit for the column (column 0 starts at 96, col 1 at 64, etc.)
            // Column 0: bits 127:96 | Column 1: bits 95:64 | Column 2: bits 63:32 | Column 3: bits 31:0
            
            a = data_in[127 - (i*32) -: 8]; // Byte 0 of current column
            b = data_in[119 - (i*32) -: 8]; // Byte 1 of current column
            c = data_in[111 - (i*32) -: 8]; // Byte 2 of current column
            d = data_in[103 - (i*32) -: 8]; // Byte 3 of current column
            
            // Apply NIST Matrix Multiplication
            a_next = xtime(a) ^ (xtime(b) ^ b) ^ c ^ d;
            b_next = a ^ xtime(b) ^ (xtime(c) ^ c) ^ d;
            c_next = a ^ b ^ xtime(c) ^ (xtime(d) ^ d);
            d_next = (xtime(a) ^ a) ^ b ^ c ^ xtime(d);
            
            // Re-pack into output bus using same indexing
            data_out[127 - (i*32) -: 8] = a_next;
            data_out[119 - (i*32) -: 8] = b_next;
            data_out[111 - (i*32) -: 8] = c_next;
            data_out[103 - (i*32) -: 8] = d_next;
        end
    end
endmodule

module addroundkey (
    input  logic [127:0] data_in,
    input  logic [127:0] round_key,
    output logic [127:0] data_out
);
    assign data_out = data_in ^ round_key;
endmodule

module aes_round (
    input  logic [127:0]  state_in,
    input  logic [127:0]  round_key,
    input  logic          skip_mix, 
    output logic [127:0]  state_out
);
    logic [127:0] sb_out, sr_out, mc_out, mux_out;

    Subbytes sb_inst (.state_in(state_in), .state_out(sb_out));
    shiftrows sr_inst (.data_in(sb_out),   .data_out(sr_out));
    mixcolumn mc_inst (.data_in(sr_out),   .data_out(mc_out));

    assign mux_out = skip_mix ? sr_out : mc_out;

    addroundkey ark_inst (
        .data_in(mux_out),
        .round_key(round_key),
        .data_out(state_out)
    );
endmodule

module key_expansion (
    input  logic [127:0]  key_in,
    output logic [1407:0] key_schedule
);
    logic [31:0] Rcon [0:9] = '{
        32'h01_00_00_00, 32'h02_00_00_00, 32'h04_00_00_00, 32'h08_00_00_00,
        32'h10_00_00_00, 32'h20_00_00_00, 32'h40_00_00_00, 32'h80_00_00_00,
        32'h1b_00_00_00, 32'h36_00_00_00
    };

    logic [31:0] w [0:43];
    assign w[0] = key_in[127:96];
    assign w[1] = key_in[95:64];
    assign w[2] = key_in[63:32];
    assign w[3] = key_in[31:0];

    genvar i;
    generate
        for (i = 1; i < 11; i = i + 1) begin : key_gen_loop
            logic [31:0] temp, rotated, subbed;
            assign temp = w[4*i-1];
            assign rotated = {temp[23:0], temp[31:24]}; 
            sbox sb0 (.data_in(rotated[31:24]), .data_out(subbed[31:24]));
            sbox sb1 (.data_in(rotated[23:16]), .data_out(subbed[23:16]));
            sbox sb2 (.data_in(rotated[15:8]),  .data_out(subbed[15:8]));
            sbox sb3 (.data_in(rotated[7:0]),   .data_out(subbed[7:0]));
            assign w[4*i]   = w[4*i-4] ^ subbed ^ Rcon[i-1];
            assign w[4*i+1] = w[4*i-3] ^ w[4*i];
            assign w[4*i+2] = w[4*i-2] ^ w[4*i+1];
            assign w[4*i+3] = w[4*i-1] ^ w[4*i+2];
        end
    endgenerate

    for (genvar j = 0; j < 44; j = j + 1) begin : output_pack
        assign key_schedule[1407 - (j*32) : 1376 - (j*32)] = w[j];
    end
endmodule

module aes_top (
    input  logic [127:0] plaintext,
    input  logic [127:0] master_key,
    output logic [127:0] ciphertext
);

    // 1. Internal Key Schedule to hold all 11 round keys (1408 bits)
    logic [1407:0] full_key_schedule;
    
    // 2. State registers to store the intermediate results after each round
    logic [127:0] round_state [0:10];

    // 3. Instantiate Key Expansion to generate sub-keys from master key
    key_expansion key_gen (
        .key_in(master_key),
        .key_schedule(full_key_schedule)
    );

    // --- ROUND 0: Initial AddRoundKey ---
    // XOR the plaintext with the first 128 bits of the key schedule
    assign round_state[0] = plaintext ^ full_key_schedule[1407:1280];

    // --- ROUNDS 1-10: Transformation Rounds ---
    genvar i;
    generate
        for (i = 1; i <= 10; i = i + 1) begin : aes_rounds
            aes_round r_inst (
                .state_in(round_state[i-1]),
                // Slice the correct 128-bit key for the current round
                .round_key(full_key_schedule[1407 - (i*128) : 1407 - (i*128) - 127]),
                // Final round (10) skips the MixColumns step
                .skip_mix(i == 10), 
                .state_out(round_state[i])
            );
        end
    endgenerate

    // --- 4. FINAL OUTPUT MAPPING ---
    // Re-order the bytes from the internal row format back into 
    // the NIST column-major 128-bit vector.
    assign ciphertext = {
        round_state[10][127:120], round_state[10][95:88],   round_state[10][63:56],   round_state[10][31:24], // Row 0
        round_state[10][119:112], round_state[10][87:80],   round_state[10][55:48],   round_state[10][23:16], // Row 1
        round_state[10][111:104], round_state[10][79:72],   round_state[10][47:40],   round_state[10][15:8],  // Row 2
        round_state[10][103:96],  round_state[10][71:64],   round_state[10][39:32],   round_state[10][7:0]    // Row 3
    };

endmodule
