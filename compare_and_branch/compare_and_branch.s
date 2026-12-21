/* Branch instruction basically takes an offset as an argument.
 * Each instruction in aarch64 is 32 bits (4 bytes).
 * So, branch instruction just adds the offset bytes to
 * current address (i.e the address of branch instruction itself)
 * and executes the instruction at that address.
 */

b 0x8 // Branch (jump) to the mov instruction
add w13, w14, w15 // This gets jumped over
mov x1, #1

/* For readability, instead of offset, a label can be used */

b jump_here
add w13, w14, w15
jump_here:
mov x1, #1

/* Or the target address can be stored in a register */

br x10


/* COMPARE INSTRUCTIONS */

cmp w1, w2 // Compare 32-bit registers by subtracting w2 from w1
cmp x1, x2 // Compare 64-bit registers by subtracting x2 from x1
cmp w1, #1 // Compare a 32-bit register with an immediate
cmp x1, #1 // Compare a 64-bit register with an immediate
cmn w1, w2 // Compare 32-bit registers by adding w2 to w1
cmn x1, x2 // Compare 64-bit registers by adding x2 to x1
cmn w1, #1 // Compare a 32-bit register with the negative of an immediate
cmn x1, #1 // Compare a 64-bit register with the negative of an immediate

/* CONDITIONAL COMPARE INSTRUCTIONS */

ccmp w1, w2, #0, eq // Compare 32-bit registers if Z == 1; otherwise set NZCV to 0
ccmp x1, x2, #0, eq // Compare 64-bit registers if Z == 1; otherwise set NZCV to 0
ccmp w1, #1, #0, eq // Compare a 32-bit register with an immediate if Z == 1
ccmp x1, #1, #0, eq // Compare a 64-bit register with an immediate if Z == 1

/* UNCONDITIONAL AND INDIRECT BRANCHES */

b branch_target // Branch to a label without changing x30
bl function_target // Branch to a label and save the return address in x30
br x10 // Branch to the address held in x10
blr x10 // Branch to x10 and save the return address in x30
ret // Return to the address held in x30
ret x10 // Return to the address held in x10
eret // Return from an exception to ELR_ELx and SPSR_ELx

/* COMPARE AND BRANCH */

cbz w1, zero_target // Branch if the 32-bit register is zero
cbz x1, zero_target // Branch if the 64-bit register is zero
cbnz w1, nonzero_target // Branch if the 32-bit register is nonzero
cbnz x1, nonzero_target // Branch if the 64-bit register is nonzero

/* TEST AND BRANCH */

tbz w1, #0, bit_clear_target // Branch if bit 0 of a 32-bit register is clear
tbz x1, #63, bit_clear_target // Branch if bit 63 of a 64-bit register is clear
tbnz w1, #0, bit_set_target // Branch if bit 0 of a 32-bit register is set
tbnz x1, #63, bit_set_target // Branch if bit 63 of a 64-bit register is set

/* CONDITIONAL BRANCHES */

/* The condition is based on the flags set by a previous comparison or test. */

b.eq equal_target // Branch if Z == 1 (equal)
b.ne not_equal_target // Branch if Z == 0 (not equal)
b.cs carry_set_target // Branch if C == 1 (carry set)
b.hs unsigned_higher_or_same_target // Alias of b.cs
b.cc carry_clear_target // Branch if C == 0 (carry clear)
b.lo unsigned_lower_target // Alias of b.cc
b.mi minus_target // Branch if N == 1 (negative)
b.pl plus_target // Branch if N == 0 (non-negative)
b.vs overflow_set_target // Branch if V == 1 (overflow set)
b.vc overflow_clear_target // Branch if V == 0 (overflow clear)
b.hi unsigned_higher_target // Branch if C == 1 and Z == 0
b.ls unsigned_lower_or_same_target // Branch if C == 0 or Z == 1
b.ge signed_greater_or_equal_target // Branch if N == V (signed >=)
b.lt signed_less_than_target // Branch if N != V (signed <)
b.gt signed_greater_than_target // Branch if Z == 0 and N == V (signed >)
b.le signed_less_or_equal_target // Branch if Z == 1 or N != V (signed <=)
b.al always_target // Branch unconditionally; the condition is always true
b.nv never_target // Branch using the NV condition; reserved and treated as always


/* Exercise */
/* Load a word value from memory
 * Multiply that word value by 13 if and only if the loaded value was 0 or positive
 * After multiplication (if it was performed), store word value back to where we've loaded it from
 */

.section .text
.global _start
_start:
ldr w2, [x4]
cmp w2, #0
b.lt done
mov w3, #13
mul w2, w2, w3
str w2, [x4]
done: