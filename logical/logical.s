/* AArch64 LOGICAL OPERATIONS
 *
 * Logical instructions use 32-bit W registers or 64-bit X registers.
 * The register forms can apply LSL, LSR, ASR, or ROR to the second source.
 * Immediate forms accept only logical immediate values, not arbitrary
 * constants.
 */

/* AND: destination = source1 & source2 */

and w3, w1, w2 // 32-bit register AND
and x3, x1, x2 // 64-bit register AND
and w3, w1, w2, lsl #4 // AND with a shifted 32-bit source
and x3, x1, x2, lsr #4 // AND with a shifted 64-bit source
and w3, w1, #0xf0 // 32-bit AND with a logical immediate
and x3, x1, #0xf0 // 64-bit AND with a logical immediate

/* ANDS: AND and update NZCV; TST is its zero-destination alias */

ands w3, w1, w2 // 32-bit AND and set flags
ands x3, x1, x2 // 64-bit AND and set flags
ands w3, w1, w2, lsl #4 // Shifted 32-bit AND and set flags
ands x3, x1, x2, lsr #4 // Shifted 64-bit AND and set flags
ands w3, w1, #0xf0 // 32-bit immediate AND and set flags
ands x3, x1, #0xf0 // 64-bit immediate AND and set flags
tst w1, w2 // Alias of ands wzr, w1, w2
tst x1, x2 // Alias of ands xzr, x1, x2
tst w1, #0xf0 // Alias of ands wzr, w1, #0xf0
tst x1, #0xf0 // Alias of ands xzr, x1, #0xf0

/* BIC: destination = source1 & ~source2 */

bic w3, w1, w2 // 32-bit AND with inverted source2
bic x3, x1, x2 // 64-bit AND with inverted source2
bic w3, w1, w2, lsl #4 // Shifted 32-bit BIC
bic x3, x1, x2, lsr #4 // Shifted 64-bit BIC

/* BICS: BIC and update NZCV */

bics w3, w1, w2 // 32-bit BIC and set flags
bics x3, x1, x2 // 64-bit BIC and set flags
bics w3, w1, w2, lsl #4 // Shifted 32-bit BICS
bics x3, x1, x2, lsr #4 // Shifted 64-bit BICS

/* ORR: destination = source1 | source2 */

orr w3, w1, w2 // 32-bit register OR
orr x3, x1, x2 // 64-bit register OR
orr w3, w1, w2, lsl #4 // OR with a shifted 32-bit source
orr x3, x1, x2, lsr #4 // OR with a shifted 64-bit source
orr w3, w1, #0xf0 // 32-bit OR with a logical immediate
orr x3, x1, #0xf0 // 64-bit OR with a logical immediate
mov w3, w1 // Alias of orr w3, wzr, w1
mov x3, x1 // Alias of orr x3, xzr, x1

/* ORN: destination = source1 | ~source2 */

orn w3, w1, w2 // 32-bit OR with inverted source2
orn x3, x1, x2 // 64-bit OR with inverted source2
orn w3, w1, w2, lsl #4 // Shifted 32-bit ORN
orn x3, x1, x2, lsr #4 // Shifted 64-bit ORN
mvn w3, w1 // Alias of orn w3, wzr, w1
mvn x3, x1 // Alias of orn x3, xzr, x1

/* EOR: destination = source1 ^ source2 */

eor w3, w1, w2 // 32-bit register XOR
eor x3, x1, x2 // 64-bit register XOR
eor w3, w1, w2, lsl #4 // XOR with a shifted 32-bit source
eor x3, x1, x2, lsr #4 // XOR with a shifted 64-bit source
eor w3, w1, #0xf0 // 32-bit XOR with a logical immediate
eor x3, x1, #0xf0 // 64-bit XOR with a logical immediate

/* EON: destination = source1 ^ ~source2 */

eon w3, w1, w2 // 32-bit XNOR with source2 inverted
eon x3, x1, x2 // 64-bit XNOR with source2 inverted
eon w3, w1, w2, lsl #4 // Shifted 32-bit EON
eon x3, x1, x2, lsr #4 // Shifted 64-bit EON
