/* 1. BIT CLEAR - bic */

/* this instruction will use the value provided in the 2nd Source Register or Immediate Value,
 * and whatever bits are high in that Value will clear the corresponding bits in the 1st Source Register.
 * Result placed in Destination Register.
 * BASICALLY - NAND (whatever bit i set in 2nd src reg/imm val, will be made 0 i.e negate, then AND with 1st src reg)
 */

 bic w0, w1, w2

 /* 2. SHIFTING BITS */

 /* 2 types of shifts - Logical and Arithmatic
  * Logical - when shifted, the empty bits are replaced by 0
  * Arithmatic - when shifted, the MSB will be copied into empty bits to preserve sign of the original number in reg
  */

ARM64 comes with the following shifting instructions
lsl xD, xD, xB
lsl wD, wA, wB
lsl xD, xA, uimm
lsl wD, wA, uimm
lsr xD, xD, xB
lsr wD, wA, wB
lsr xD, xA, uimm
lsr wD, wA, uimm
asr xD, xA, xB
asr wD, wA, xB
asr xD, xA, uimm
asr wD, xD, uimm

/* Notice, there is no "asl" (Arithmatic shift left) instruction.
 * This is because, retaining the MSB rule is relevant only for right shifting
 * to mantain sign vavlue.
 * Shifting left inerently modifies MSB by following bits and the LSB bits are cleared,
 * which is same as Logical shift left (lsl) instruction.
 */