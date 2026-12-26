/* CONDITIONAL FLAGS */

/*
 * The condition flags can only be set by an instruction that is appended with an "s"
 * like the "subs", "adds" instructions
 */


/*
 * N - Negative flag
 * Is set whenever any S-appended instruction has a result that is
 * in the negative signed range.
 * For a zero or positive result, the Negative Flag is cleared.
 */

/*
 * Z - Zero flag
 * is set when a result is 0. Otherwise it is cleared.
 */

/*
 * C - Carry flag
 * For addition operations - set if the result exceeded 0xFFFFFFFF/0xFFFFFFFFFFFFFFFF.
 * If not, the flag gets cleared.
 * For subtraction operations - gets set if the result is 0 or higher.
 * Otherwise, the flag gets cleared.
 * NOTE: For subtraction, we mainly check for BORROW condition.
 * But, there is no BORROW flag.
 * The cleared state of C flag indicates a borrow.
 * So, a subtraction resulting in borrow can be known by the CLEARED state of C flag.
 */

/*
 * V - Overflow flag
 * Is set when a signed arithmetic result is too large or too small to fit
 * in the destination register. The result wraps around and is incorrect
 * when interpreted as a signed value.
 *
 * For addition, overflow occurs when two operands with the same sign produce
 * a result with the opposite sign.
 * For subtraction, overflow occurs when operands have opposite signs and the
 * result has the opposite sign from the first operand.
 *
 * Example: adding 0x7FFFFFFF and 1 in a 32-bit register produces
 * 0x80000000, so V is set. The result is -2147483648 when interpreted as
 * signed, but the mathematical result is +2147483648.
 *
 * Example: subtracting 1 from 0x80000000 produces 0x7FFFFFFF, so V is set.
 * The mathematical result is -2147483649, but the signed result wraps to
 * +2147483647.
 *
 * V is cleared when the signed result fits in the destination register.
 * It is not a general indication of an unsigned carry or borrow; C is used
 * for those conditions.
 * 

/*
 * 128-BIT ADDITION USING ADC
 * The 128-bit value is represented by x2:x1, where x1 is the low 64 bits
 * and x2 is the high 64 bits. Add the 64-bit value in x0 to this value.
 *
 * ADDS performs the low-half addition and sets C if it carries out.
 * ADC adds x0's zero value plus the carry from the previous addition to the
 * high half. The final 128-bit result is x2:x1.
 */

adds x1, x1, x0 // x1 = low64(x1 + x0), C = carry from the low half
adc x2, x2, xzr // x2 = x2 + 0 + C

/*
 * 128-BIT SUBTRACTION USING SBC
 * The 128-bit value x2:x1 is reduced by the 64-bit value in x0.
 *
 * SUBS performs the low-half subtraction and sets C when no borrow occurs.
 * SBC subtracts x0's zero value and the inverse of C from the high half.
 * The final 128-bit result is x2:x1.
 */

subs x1, x1, x0 // x1 = low64(x1 - x0), C = 1 when no borrow
sbc x2, x2, xzr // x2 = x2 - 0 - (1 - C)
