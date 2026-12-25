/* 1. BIT EXTRACTION */

/* Grabbing" a chain (consecutive field) of bits out of a register,
 * and moving that field of bits to a register
 * (or different location within same register).
 * All other bits, ("unrelated" bits) are CLEARED/ZEROED.
 * These "grabbed" bits are placed at the far right of a register,
 * this is known as Right Justification.
 * ALL ARM64 bit-extraction type instructions ONLY do right justification.
 */

/* INSTRUCIONS:
 * ubfx
 * sbfx
 */

/* SYNTAX */
/* UNSIGNED:
 *
 * ubfx xD, xA, #LSB, #Width //LSB & width cannot exceed 63
 * ubfx wD, wA, #LSB, #Width //LSB & width cannot exceed 31
 *
 * Width = the bit field size for the extraction.
 * LSB = This is the ending bit in the Source Register (wA/xA) of the bit field.
 *
 * SIGNED:
 * sbfx xD, xA, #LSB, #Width //LSB & width cannot exceed 63
 * sbfx wD, wA, #LSB, #Width //LSB & width cannot exceed 31
 * 
 * Difference in sbfx is that these "other bits" are set to the bit value
 * of the MSB of the field that is extracted. (see example below)
 */

// unsigned example
// Assume w0 = 0x00AC6874 (in binary - 0000 0000 1010 1100 0110 1000 0111 0100)

ubfx w1, w0, #18, #7

// After instr execution, w1 = 0000 0000 0000 0000 0000 0000 0010 1011

// signed example
// Assume w0 = 0x00AC6874

sbfx w1, w0, #18, #7

// After instr execution, w1 = 0000 0000 0000 0000 0000 0000 0010 1011

// Howerver, the same instruction with w0 = 0x01AC6874 (in binary - 0000 0001 1010 1100 0110 1000 0111 0100)
// Here, the MSB of the field extracted is "1"
// Hence, After instr execution, w1 = 1111 1111 1111 1111 1111 1111 1110 1011

/* 
 * Bit extraction instruction "ubix" takes a bit field from sorce register
 * and puts in a right justified way in destination register.
 * In a way, bit extraction is right justified insertion.
 */


/////////////////////////////////////////////////////////////////////////

/* 2. BIT INSERTION */

/* A consecutive field of bits that is placed into a register
 * that will overwrite an existing field while leaving all other bits alone.
 */

/* INSTRUCTIONS:
 * bfi
 * bfc
 * ubfiz
 * sbfiz
 */


/* SYNTAX */
/* bfi xD, xA, #LSB, #Width //LSB & width cannot exceed 63
 * bfi wD, wA, #LSB, #Width //LSB & width cannot exceed 31
 *
 * Width = the bit field size for the insertion.
 * All bit fields used in Source register are RIGHT JUSTIFIED!
 * LSB = Tells the instruction where to insert the field at into the Destination Register.
 * The field will insert at the Destination Register's LSB
 * where the field's far right bit will be at the LSB.
 */

bfi w5, w4, #9, #6

// Assume w4 in binary - 0000 0000 1010 1100 0100 1110 0111 0100
// Assume w5 in binary - 1111 0000 1111 0000 0101 0101 0101 0101

// After the instruction as executed, w5 - 1111 0000 1111 0000 1101 0001 0101 0101
// 6 LSB bis of w4 (right justified) will replace the 6 bits starting from bit 9 in w5


/*
 * Bit insertion instruction "bfi" (and its flavours) takes right justified
 * bit field from source register and inserts it in destination register
 * at a specified bit location.
 * In a way, this is right justified extraction.
 */


////////////////////////////////////////////////////////////


/* 3. BIT EXTRACTION + INSERTION */

/* Does both an extraction then an insertion.
 * Extract wA/xA bitfield designated by LSB and Width.
 * Insert the extracted bitfield into wD/xD, right justified.
 * The bits not part of the inserted bitfield (bits on the lefthand side) are left **UNCHANGED**
 */

// Without bfxil
ubfx w17, w7, 25, 7 #Extract bits 31 thru 25 of w7 and temporarily place them into w17 (scratch register)
bfi w24, w17, 0, 7 #Insert the extracted bits into w24, right justified. Thus they are inserted at bits 6 thru 0 of w24.

// With bfxil
bfxil w24, w7, 25, 7


///////////////////////////////////////////

/* EXERCISE */

/* Assume w25 contains 3 variables - var1 in bits [12:0], var2 in bits [20:13], var3 in bits [31:21]
 * Increment only var2 by 1
 */

ubfx w0, w25, #13, #8   // Extract bits 20 thru 13. Place the field into w0 right justified.
add w0, w0, #1          // Increment the field by 1
bfi w25, w0, #13, #8    // Re-insert the field