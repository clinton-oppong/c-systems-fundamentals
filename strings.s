	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 26, 0	sdk_version 26, 2
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	str	wzr, [sp, #44]
	adrp	x8, l___const.main.name@PAGE
	add	x8, x8, l___const.main.name@PAGEOFF
	ldr	x9, [x8]
	sub	x8, x29, #16
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	stur	x9, [x29, #-16]
	mov	x9, sp
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_strlen
	mov	x8, sp
	str	x0, [x8]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	sub	x0, x29, #36
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	adrp	x1, l_.str.2@PAGE
	add	x1, x1, l_.str.2@PAGEOFF
	mov	x2, #20                         ; =0x14
	bl	___strcpy_chk
	ldr	x8, [sp, #32]                   ; 8-byte Folded Reload
	mov	x9, sp
	str	x8, [x9]
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	adrp	x8, l___const.main.a@PAGE
	add	x8, x8, l___const.main.a@PAGEOFF
	ldr	x9, [x8]
	sub	x0, x29, #48
	stur	x9, [x29, #-48]
	ldrh	w8, [x8, #8]
	sturh	w8, [x29, #-40]
	adrp	x8, l___const.main.b@PAGE
	add	x8, x8, l___const.main.b@PAGEOFF
	ldr	x9, [x8]
	add	x1, sp, #48
	str	x9, [sp, #48]
	ldrh	w8, [x8, #8]
	strh	w8, [sp, #56]
	bl	_strcmp
	cbnz	w0, LBB0_2
	b	LBB0_1
LBB0_1:
	adrp	x0, l_.str.4@PAGE
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_printf
	b	LBB0_2
LBB0_2:
	str	wzr, [sp, #40]
	b	LBB0_3
LBB0_3:                                 ; =>This Inner Loop Header: Depth=1
	ldrsw	x9, [sp, #40]
	sub	x8, x29, #16
	ldrsb	w8, [x8, x9]
	cbz	w8, LBB0_6
	b	LBB0_4
LBB0_4:                                 ;   in Loop: Header=BB0_3 Depth=1
	ldr	w8, [sp, #40]
                                        ; kill: def $x8 killed $w8
	ldrsw	x10, [sp, #40]
	sub	x9, x29, #16
	ldrsb	w11, [x9, x10]
	ldrsw	x10, [sp, #40]
	ldrsb	w10, [x9, x10]
	mov	x9, sp
	str	x8, [x9]
                                        ; implicit-def: $x8
	mov	x8, x11
	str	x8, [x9, #8]
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9, #16]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	b	LBB0_5
LBB0_5:                                 ;   in Loop: Header=BB0_3 Depth=1
	ldr	w8, [sp, #40]
	add	w8, w8, #1
	str	w8, [sp, #40]
	b	LBB0_3
LBB0_6:
	ldur	x9, [x29, #-8]
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	subs	x8, x8, x9
	b.eq	LBB0_8
	b	LBB0_7
LBB0_7:
	bl	___stack_chk_fail
LBB0_8:
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
l___const.main.name:                    ; @__const.main.name
	.asciz	"Flint\000\000"

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"name: %s\n"

l_.str.1:                               ; @.str.1
	.asciz	"lenght: %zu\n"

l_.str.2:                               ; @.str.2
	.asciz	"Hello, "

l_.str.3:                               ; @.str.3
	.asciz	"greeting: %s\n"

l___const.main.a:                       ; @__const.main.a
	.asciz	"pineapple"

l___const.main.b:                       ; @__const.main.b
	.asciz	"pineapple"

l_.str.4:                               ; @.str.4
	.asciz	"string are equal\n"

l_.str.5:                               ; @.str.5
	.asciz	"name[%d] = '%c' (ASCII %d)\n"

.subsections_via_symbols
