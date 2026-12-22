.section text
.global _start
_start:
nop
// store double word
str x10, [x4, #1234]

// store word
str w10, [x4, #1234]

// store half word - stores LOWER 16 bits of wD
strh w10, [x4, #1234]       // offset here must be multiple of 2

// store byte - stores LOWER 8 bits of wD
strb w10, [x4, #1234]



// load double word
ldr x10, [x4, #1234]

// load word
ldr w10, [x4, #1234]

// load half word
ldrh w10, [x4, #1234]      // offset here must be multiple of 2

// load byte
ldrb w10, [x4, #1234]