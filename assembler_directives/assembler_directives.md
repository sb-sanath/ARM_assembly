# AArch64 GNU Assembler Directives

This summary covers directives accepted by the GNU AArch64 assembler
(`aarch64-linux-gnu-as`). Directives beginning with `.` are assembler
instructions; they do not generate an AArch64 instruction by themselves.

## Sections and program layout

| Directive | Purpose | Example |
|---|---|---|
| `.section` | Start or switch to a named section. | `.section .rodata,"a"` |
| `.text` | Switch to the executable text section. | `.text` |
| `.data` | Switch to the initialized data section. | `.data` |
| `.bss` | Switch to the uninitialized data section. | `.bss` |
| `.pushsection` / `.popsection` | Save and restore the current section. | `.pushsection .rodata` |
| `.previous` | Return to the previously selected section. | `.previous` |
| `.subsection` | Select a numbered subsection of the current section. | `.subsection 1` |
| `.org` | Set the location counter in the current section. | `.org 0x100` |
| `.align` / `.balign` | Align to a byte count or an exponent-based boundary. | `.align 4` |
| `.p2align` | Align to a power-of-two boundary. | `.p2align 4` |
| `.even` | Align the location counter to an even address. | `.even` |
| `.skip` / `.space` | Reserve zero-filled bytes. | `.skip 16` |
| `.zero` | Emit zero-filled bytes. | `.zero 16` |
| `.fill` | Repeat a value a number of times. | `.fill 4, 8, 0xff` |

For AArch64, `.align` generally takes an exponent for the required alignment:
`.align 4` aligns to `2^4`, or 16 bytes. `.p2align 4` has the same meaning.
Use `.balign 16` when an exact byte alignment is wanted.

## Data emission

| Directive | Purpose | Example |
|---|---|---|
| `.byte` | Emit one or more 8-bit values. | `.byte 0x10, 0x20` |
| `.hword` / `.2byte` | Emit 16-bit values. | `.hword 0x1234` |
| `.word` / `.4byte` | Emit 32-bit values. | `.word 0x12345678` |
| `.xword` / `.8byte` | Emit 64-bit values. | `.xword 0x123456789abcdef0` |
| `.quad` | Emit 64-bit values. | `.quad 0x1234` |
| `.octa` | Emit 128-bit values. | `.octa 0x1234` |
| `.ascii` | Emit strings without a terminating NUL. | `.ascii "AArch64"` |
| `.asciz` / `.string` | Emit strings with a terminating NUL. | `.asciz "AArch64"` |
| `.float` / `.single` | Emit 32-bit floating-point values. | `.float 1.5` |
| `.double` | Emit 64-bit floating-point values. | `.double 1.5` |
| `.float16` | Emit 16-bit IEEE half-precision values. | `.float16 1.5` |
| `.bfloat16` | Emit 16-bit BFloat16 values. | `.bfloat16 1.5` |
| `.dc` | Emit values using a data-conversion suffix. | `.dc.b 1, 2` |
| `.dcb` | Emit repeated values using a suffix. | `.dcb.b 4, 0xff` |
| `.ds` | Reserve repeated data items. | `.ds.w 4, 0` |
| `.uleb128` / `.sleb128` | Emit unsigned or signed LEB128 values. | `.uleb128 300` |
| `.incbin` | Include a binary file verbatim. | `.incbin "data.bin"` |

The AArch64-specific `.xword`, `.float16`, and `.bfloat16` directives are
available in GNU `as`. `.xword` emits one 64-bit value.

## Symbols and visibility

| Directive | Purpose | Example |
|---|---|---|
| `.global` / `.globl` | Export a symbol globally. | `.global _start` |
| `.local` | Mark a symbol as local. | `.local helper` |
| `.weak` | Define a weak symbol. | `.weak optional_handler` |
| `.weakref` | Create a weak reference to a symbol. | `.weakref foo, foo_impl` |
| `.hidden` | Mark a symbol hidden from other DSOs. | `.hidden internal_api` |
| `.protected` | Mark a symbol protected from preemption. | `.protected shared_api` |
| `.internal` | Mark a symbol internal. | `.internal private_api` |
| `.extern` | Declare an external symbol. | `.extern printf` |
| `.comm` | Define a common symbol with alignment. | `.comm buffer, 4096, 16` |
| `.lcomm` | Define a local common symbol. | `.lcomm scratch, 64, 16` |
| `.set` / `.equ` | Assign a value or expression to a symbol. | `.set limit, 64` |
| `.equiv` | Define a non-redefinable symbol. | `.equiv answer, 42` |
| `.eqv` | Define an expression alias. | `.eqv mask, 0xff` |
| `.symver` | Define a symbol-version alias. | `.symver oldfoo, foo@VERS_1` |
| `.type` | Set a symbol's ELF type. | `.type function, %function` |
| `.size` | Set a symbol's ELF size. | `.size function, .-function` |
| `.desc` | Set a symbol's ELF description. | `.desc symbol, 0` |

The `%function` and `%object` forms are commonly used with `.type`:

```asm
.type function, %function
.type data_object, %object
```

## Constants, expressions, and register aliases

| Directive | Purpose | Example |
|---|---|---|
| `.set` / `.equ` | Define a constant or expression. | `.equ STACK_SIZE, 4096` |
| `.equiv` | Define a symbol that cannot be redefined. | `.equiv VERSION, 1` |
| `.req` | Give a register a symbolic name. | `tmp .req x9` |
| `.unreq` | Remove a register alias. | `.unreq tmp` |

The AArch64 `.req` directive defines a register alias. It is useful in
assembly source but does not change the encoded instruction.

## Conditional assembly

| Directive | Purpose | Example |
|---|---|---|
| `.if` | Assemble a block when an expression is nonzero. | `.if ENABLE_FEATURE` |
| `.ifdef` | Assemble when a symbol is defined. | `.ifdef DEBUG` |
| `.ifndef` | Assemble when a symbol is not defined. | `.ifndef RELEASE` |
| `.ifeq` | Assemble when an expression equals zero. | `.ifeq VERSION` |
| `.ifne` | Assemble when an expression is nonzero. | `.ifne VERSION` |
| `.iflt` / `.ifle` | Assemble for less-than or less-than-or-equal. | `.iflt VALUE, 10` |
| `.ifgt` / `.ifge` | Assemble for greater-than or greater-than-or-equal. | `.ifge VALUE, 10` |
| `.elseif` | Test another condition after `.if`. | `.elseif DEBUG` |
| `.else` | Assemble the alternative block. | `.else` |
| `.endif` | End a conditional block. | `.endif` |

GNU `as` also supports `.ifb`/`.ifnb` and `.ifc`/`.ifnc` for macro argument
testing.

## Macros and repetition

| Directive | Purpose | Example |
|---|---|---|
| `.macro` / `.endm` | Define and end a macro. | `.macro push_two a, b` |
| `.exitm` | Exit the current macro expansion. | `.exitm` |
| `.purgem` | Remove a macro definition. | `.purgem push_two` |
| `.rept` / `.endr` | Repeat a block a fixed number of times. | `.rept 4` |
| `.irp` / `.endr` | Repeat with a list of arguments. | `.irp reg, x0, x1` |
| `.irpc` / `.endr` | Repeat over characters in a string. | `.irpc char, 0123` |
| `.altmacro` | Enable alternate macro syntax. | `.altmacro` |
| `.noaltmacro` | Disable alternate macro syntax. | `.noaltmacro` |

Example:

```asm
.macro save_pair first, second
    stp \first, \second, [sp, #-16]!
.endm

save_pair x29, x30
```

## Functions and unwind information

| Directive | Purpose | Example |
|---|---|---|
| `.func` / `.endfunc` | Mark the beginning and end of a function. | `.func function` |
| `.cfi_startproc` | Begin CFI unwind information. | `.cfi_startproc` |
| `.cfi_endproc` | End CFI unwind information. | `.cfi_endproc` |
| `.cfi_def_cfa` | Define the canonical frame address. | `.cfi_def_cfa x29, 16` |
| `.cfi_offset` | Describe a saved register offset. | `.cfi_offset x30, -8` |
| `.cfi_restore` | Restore a register's unwind rule. | `.cfi_restore x30` |
| `.cfi_rel_offset` | Describe a register relative to CFA. | `.cfi_rel_offset x30, 8` |
| `.cfi_adjust_cfa_offset` | Adjust the CFA offset. | `.cfi_adjust_cfa_offset 16` |
| `.cfi_return_column` | Set the return-address column. | `.cfi_return_column x30` |
| `.cfi_remember_state` / `.cfi_restore_state` | Save and restore CFI state. | `.cfi_remember_state` |

Other CFI directives include `.cfi_personality`, `.cfi_lsda`,
`.cfi_signal_frame`, `.cfi_sections`, `.cfi_escape`, `.cfi_val_encoded`,
`.cfi_val_offset`, `.cfi_register`, `.cfi_same_value`, `.cfi_undefined`,
`.cfi_window_save`, `.cfi_negate_ra_state`, and `.cfi_b_key_frame`.

## Debugging and source information

| Directive | Purpose | Example |
|---|---|---|
| `.file` | Set the source file name. | `.file "source.s"` |
| `.line` | Set the logical source line. | `.line 10` |
| `.loc` | Emit DWARF source location data. | `.loc 1 10 0` |
| `.loc_mark_labels` | Control label marking in `.loc` sequences. | `.loc_mark_labels 1` |
| `.ident` | Emit an identifying string. | `.ident "AArch64 assembly"` |
| `.stabs` | Emit STABS debugging data. | `.stabs "name", 100, 0, 0, 0` |
| `.debug_*` | Emit DWARF debug-section data. | `.debug_info` |

## AArch64-specific directives

| Directive | Purpose | Example |
|---|---|---|
| `.arch` | Select an architecture level or extension set. | `.arch armv8-a` |
| `.cpu` | Select a CPU implementation and its features. | `.cpu cortex-a72` |
| `.arch_extension` | Enable or disable an architecture extension. | `.arch_extension crc` |
| `.inst` | Emit raw instruction words. | `.inst 0xd503201f` |
| `.variant_pcs` | Mark a symbol as using a variant procedure-call standard. | `.variant_pcs function` |
| `.tlsdescadd` | Emit a TLS descriptor add relocation. | `.tlsdescadd` |
| `.tlsdesccall` | Emit an TLS descriptor call relocation. | `.tlsdesccall x0` |
| `.tlsdescldr` | Emit a TLS descriptor load relocation. | `.tlsdescldr x0` |
| `.ltorg` | Dump the literal pool at the current location. | `.ltorg` |
| `.pool` | Alias or equivalent for a literal-pool dump. | `.pool` |

The exact `.tlsdesc*` directives are low-level relocation helpers and are
normally emitted by compiler-generated code rather than handwritten assembly.

## ELF and linker directives

| Directive | Purpose | Example |
|---|---|---|
| `.reloc` | Attach a relocation to the following expression. | `.reloc .L1, R_AARCH64_NONE` |
| `.vtable_entry` / `.vtable_inherit` | Describe C++ vtable relationships. | `.vtable_entry 0, method` |
| `.version` | Set the object-file version string. | `.version "1"` |
| `.linkonce` | Emit a link-once section. | `.linkonce discard` |
| `.note` | Begin a note section. | `.section .note.GNU-stack,"",@progbits` |

## Diagnostics and source control

| Directive | Purpose | Example |
|---|---|---|
| `.error` | Stop assembly with an error. | `.error "unsupported configuration"` |
| `.warning` | Emit a warning. | `.warning "deprecated feature"` |
| `.abort` | Stop assembly immediately. | `.abort` |
| `.print` | Print text while assembling. | `.print "assembling" ` |
| `.include` | Include another assembly file. | `.include "constants.s"` |
| `.end` | End assembly input. | `.end` |
| `.list` / `.nolist` | Enable or disable listing output. | `.nolist` |
| `.eject` | Start a new listing page. | `.eject` |
| `.title` / `.sbttl` | Set listing title or subtitle. | `.title "AArch64 reference"` |
| `.mri` | Enable or disable MRI compatibility mode. | `.mri 0` |
| `.lflags` | Emit assembler flags in an MRI listing. | `.lflags` |

## Notes

- AArch64 instructions and assembler directives are case-insensitive for
  mnemonic names, but symbol names and strings remain case-sensitive.
- Directive availability can vary with the GNU `as` version and target
  configuration. Architecture-specific directives may require a suitable
  `-march` or `.arch` setting.
- `.inst` is useful for emitting a known instruction word, but it bypasses
  normal mnemonic validation and should be used carefully.