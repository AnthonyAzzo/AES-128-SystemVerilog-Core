# AES-128 Cryptographic Core (SystemVerilog)

A fully functional, hardware-optimized implementation of the **Advanced Encryption Standard (AES)** with a 128-bit key, designed and verified according to the **NIST FIPS 197** standard.



## 🚀 Project Overview
This repository contains a modular SystemVerilog implementation of the AES-128 encryption algorithm. The core is designed for high-performance hardware execution, utilizing parallel S-Box instances and an efficient Finite Field (Galois Field) MixColumns transformation.

### Key Features
* **NIST Compliant**: Verified against official FIPS 197 Appendix B test vectors.
* **Modular Architecture**: Separate modules for `SubBytes`, `ShiftRows`, `MixColumns`, `AddRoundKey`, and `KeyExpansion`.
* **On-the-fly Key Scheduling**: Includes a complete Key Expansion unit that generates 11 round keys from a single 128-bit master key.
* **Optimized Galois Field Arithmetic**: Implements $GF(2^8)$ multiplication using an efficient hardware `xtime` function.

## 🛠 Hardware Architecture
The design follows the standard AES iterative transformation rounds:
1.  **KeyExpansion**: Generates 44 32-bit words (1408 bits total) for the round keys.
2.  **Initial Round**: AddRoundKey (XOR with master key).
3.  **9 Standard Rounds**: SubBytes, ShiftRows, MixColumns, AddRoundKey.
4.  **Final Round**: SubBytes, ShiftRows, AddRoundKey (MixColumns omitted per standard).



## 🧪 Verification
The core was verified using the **Aldec Riviera-PRO** simulator on EDA Playground.
* **Test Vector**: NIST FIPS 197 Appendix B (Cipher Example).
* **Input Plaintext**: `3243f6a8885a308d313198a2e0370734`
* **Cipher Key**: `2b7e151628aed2a6abf7158809cf4f3c`
* **Expected Ciphertext**: `3902dc1925dc116a8409850b1dfb9732`
* **Result**: Functional match achieved with 100% accuracy.

## 📂 File Description
* `design.sv`: Contains the top-level module and all sub-transformations.
* `testbench.sv`: Functional verification environment using NIST test vectors.
