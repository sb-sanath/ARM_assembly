/* PAIR LOAD AND STORE
 *
 * LDP/STP load or store two registers in one instruction. The offset is
 * applied to the base register before a pre-indexed access, or after a
 * post-indexed access.
 *
 * The stack pointer (SP) should be 16-byte (128-bit) aligned. Pair
 * instructions naturally move SP by 16 bytes, so they preserve that
 * alignment while saving or restoring two registers efficiently.
 */

/* PRE-INDEXED PAIR LOAD AND STORE */

ldp x0, x1, [x2, #16]! // Load x0/x1 at x2 + 16; then x2 = x2 + 16
stp x0, x1, [x2, #16]! // Store x0/x1 at x2 + 16; then x2 = x2 + 16

/* POST-INDEXED PAIR LOAD AND STORE */

ldp x0, x1, [x2], #16 // Load x0/x1 at x2; then x2 = x2 + 16
stp x0, x1, [x2], #16 // Store x0/x1 at x2; then x2 = x2 + 16

/* STACK PUSH AND POP
 *
 * AArch64 has no PUSH/POP mnemonics. A push is a pre-indexed STP that
 * decreases SP, while a pop is a post-indexed LDP that increases SP.
 * The examples below save and restore the frame pointer and link register.
 */

stp x29, x30, [sp, #-16]! // PUSH x29 and x30 onto the stack
ldp x29, x30, [sp], #16 // POP x29 and x30 from the stack
