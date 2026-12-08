	.file	"microui.c"
	.option nopic
	.attribute arch, "rv32i2p1"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	2
	.type	compare_zindex, @function
compare_zindex:
	lw	a4,0(a0)
	lw	a5,0(a1)
	lw	a0,56(a4)
	lw	a5,56(a5)
	sub	a0,a0,a5
	ret
	.size	compare_zindex, .-compare_zindex
	.align	2
	.globl	mu_vec2
	.type	mu_vec2, @function
mu_vec2:
	addi	sp,sp,-16
	addi	sp,sp,16
	jr	ra
	.size	mu_vec2, .-mu_vec2
	.align	2
	.globl	mu_rect
	.type	mu_rect, @function
mu_rect:
	sw	a1,0(a0)
	sw	a2,4(a0)
	sw	a3,8(a0)
	sw	a4,12(a0)
	ret
	.size	mu_rect, .-mu_rect
	.align	2
	.globl	mu_color
	.type	mu_color, @function
mu_color:
	addi	sp,sp,-16
	andi	a0,a0,0xff
	andi	a1,a1,0xff
	slli	a1,a1,8
	andi	a2,a2,0xff
	slli	a2,a2,16
	or	a0,a0,a1
	slli	a3,a3,24
	or	a0,a0,a2
	or	a0,a0,a3
	addi	sp,sp,16
	jr	ra
	.size	mu_color, .-mu_color
	.align	2
	.globl	mu_init
	.type	mu_init, @function
mu_init:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a0
	li	a2,270336
	addi	a2,a2,-820
	li	a1,0
	call	memset
	lui	a5,%hi(draw_frame)
	addi	a5,a5,%lo(draw_frame)
	sw	a5,8(s0)
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	addi	a4,s0,12
	addi	a3,a5,80
.L8:
	lw	a6,0(a5)
	lw	a0,4(a5)
	lw	a1,8(a5)
	lw	a2,12(a5)
	sw	a6,0(a4)
	sw	a0,4(a4)
	sw	a1,8(a4)
	sw	a2,12(a4)
	addi	a5,a5,16
	addi	a4,a4,16
	bne	a5,a3,.L8
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a5,8(a5)
	sw	a2,0(a4)
	sw	a3,4(a4)
	sw	a5,8(a4)
	addi	a5,s0,12
	sw	a5,104(s0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_init, .-mu_init
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"ctx->text_width && ctx->text_height"
	.align	2
.LC1:
	.string	"/home/Kannagi/Documents/NProjet/DSC/riscv-asm/out/src/microui_int/microui.c"
	.align	2
.LC2:
	.string	"Fatal error: %s:%d: assertion '%s' failed\n"
	.text
	.align	2
	.globl	mu_begin
	.type	mu_begin, @function
mu_begin:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a0
	lw	a5,0(a0)
	beq	a5,zero,.L12
	lw	a5,4(a0)
	beq	a5,zero,.L12
.L13:
	sw	zero,292(s0)
	li	a5,262144
	add	a5,s0,a5
	sw	zero,296(a5)
	sw	zero,156(s0)
	lw	a5,152(s0)
	sw	a5,148(s0)
	sw	zero,152(s0)
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-900(a5)
	lw	a3,-892(a5)
	sub	a4,a4,a3
	sw	a4,-884(a5)
	lw	a4,-896(a5)
	lw	a3,-888(a5)
	sub	a4,a4,a3
	sw	a4,-880(a5)
	lw	a5,144(s0)
	addi	a5,a5,1
	sw	a5,144(s0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L12:
	lui	a4,%hi(.LC0)
	addi	a4,a4,%lo(.LC0)
	li	a3,139
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L13
	.size	mu_begin, .-mu_begin
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"ctx->container_stack.idx == 0"
	.align	2
.LC4:
	.string	"ctx->clip_stack.idx == 0"
	.align	2
.LC5:
	.string	"ctx->id_stack.idx == 0"
	.align	2
.LC6:
	.string	"ctx->layout_stack.idx == 0"
	.text
	.align	2
	.globl	mu_end
	.type	mu_end, @function
mu_end:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	mv	s0,a0
	li	a5,262144
	add	a5,a0,a5
	lw	a5,428(a5)
	bne	a5,zero,.L30
.L16:
	li	a5,262144
	add	a5,s0,a5
	lw	a5,560(a5)
	bne	a5,zero,.L31
.L17:
	li	a5,262144
	add	a5,s0,a5
	lw	a5,1076(a5)
	bne	a5,zero,.L32
.L18:
	li	a5,262144
	add	a5,s0,a5
	lw	a5,1208(a5)
	bne	a5,zero,.L33
.L19:
	lw	a4,156(s0)
	beq	a4,zero,.L20
	li	a5,270336
	add	a5,s0,a5
	lw	a3,48(a4)
	lw	a2,-876(a5)
	add	a3,a3,a2
	sw	a3,48(a4)
	lw	a3,156(s0)
	lw	a4,52(a3)
	lw	a5,-872(a5)
	add	a5,a4,a5
	sw	a5,52(a3)
.L20:
	lw	a5,140(s0)
	bne	a5,zero,.L21
	sw	zero,112(s0)
.L21:
	sw	zero,140(s0)
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-864(a5)
	beq	a5,zero,.L22
	lw	a5,152(s0)
	beq	a5,zero,.L22
	lw	a3,56(a5)
	lw	a4,136(s0)
	bge	a3,a4,.L22
	bge	a3,zero,.L34
.L22:
	li	a5,270336
	add	a5,s0,a5
	sw	zero,-856(a5)
	sb	zero,-852(a5)
	sw	zero,-864(a5)
	sw	zero,-876(a5)
	sw	zero,-872(a5)
	lw	a4,-900(a5)
	sw	a4,-892(a5)
	lw	a4,-896(a5)
	sw	a4,-888(a5)
	li	a0,262144
	add	a5,s0,a0
	lw	s1,296(a5)
	addi	a0,a0,300
	lui	a3,%hi(compare_zindex)
	addi	a3,a3,%lo(compare_zindex)
	li	a2,4
	mv	a1,s1
	add	a0,s0,a0
	call	qsort
	ble	s1,zero,.L15
	li	a4,262144
	addi	a4,a4,296
	add	a4,s0,a4
	li	a5,0
	addi	a0,s1,-1
	addi	a6,s0,296
	j	.L27
.L30:
	lui	a4,%hi(.LC3)
	addi	a4,a4,%lo(.LC3)
	li	a3,159
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L16
.L31:
	lui	a4,%hi(.LC4)
	addi	a4,a4,%lo(.LC4)
	li	a3,160
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L17
.L32:
	lui	a4,%hi(.LC5)
	addi	a4,a4,%lo(.LC5)
	li	a3,161
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L18
.L33:
	lui	a4,%hi(.LC6)
	addi	a4,a4,%lo(.LC6)
	li	a3,162
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L19
.L34:
	addi	a4,a4,1
	sw	a4,136(s0)
	sw	a4,56(a5)
	j	.L22
.L36:
	lw	a3,0(a2)
	addi	a3,a3,12
	sw	a3,304(s0)
.L25:
	beq	a0,a5,.L35
.L26:
	addi	a5,a5,1
	addi	a4,a4,4
	beq	s1,a5,.L15
.L27:
	lw	a2,4(a4)
	beq	a5,zero,.L36
	lw	a3,0(a4)
	lw	a1,4(a3)
	lw	a3,0(a2)
	addi	a3,a3,12
	sw	a3,8(a1)
	j	.L25
.L35:
	lw	a2,4(a2)
	lw	a3,292(s0)
	add	a3,a6,a3
	sw	a3,8(a2)
	j	.L26
.L15:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_end, .-mu_end
	.align	2
	.globl	mu_set_focus
	.type	mu_set_focus, @function
mu_set_focus:
	sw	a1,112(a0)
	li	a5,1
	sw	a5,140(a0)
	ret
	.size	mu_set_focus, .-mu_set_focus
	.align	2
	.globl	mu_get_id
	.type	mu_get_id, @function
mu_get_id:
	mv	a4,a0
	li	a5,262144
	add	a5,a0,a5
	lw	a5,1076(a5)
	ble	a5,zero,.L42
	li	a3,65536
	addi	a3,a3,267
	add	a5,a5,a3
	slli	a5,a5,2
	add	a5,a0,a5
	lw	a0,8(a5)
.L39:
	beq	a2,zero,.L40
	add	a2,a1,a2
.L41:
	addi	a1,a1,1
	lbu	a5,-1(a1)
	xor	a0,a5,a0
	slli	a5,a0,15
	add	a5,a5,a0
	slli	a5,a5,2
	sub	a5,a5,a0
	slli	a5,a5,3
	add	a5,a5,a0
	slli	a5,a5,2
	add	a5,a5,a0
	slli	a5,a5,2
	sub	a0,a5,a0
	bne	a1,a2,.L41
.L40:
	sw	a0,116(a4)
	ret
.L42:
	li	a5,-2128830464
	addi	a0,a5,-571
	j	.L39
	.size	mu_get_id, .-mu_get_id
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"(ctx->id_stack).idx < (int) (sizeof((ctx->id_stack).items) / sizeof(*(ctx->id_stack).items))"
	.text
	.align	2
	.globl	mu_push_id
	.type	mu_push_id, @function
mu_push_id:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	mv	s0,a0
	mv	s3,a1
	mv	s4,a2
	li	a5,262144
	add	a5,a0,a5
	lw	a4,1076(a5)
	li	a5,31
	bgt	a4,a5,.L47
.L45:
	li	s1,262144
	add	s1,s0,s1
	lw	s2,1076(s1)
	mv	a2,s4
	mv	a1,s3
	mv	a0,s0
	call	mu_get_id
	li	a5,65536
	addi	a5,a5,268
	add	a5,s2,a5
	slli	a5,a5,2
	add	s0,s0,a5
	sw	a0,8(s0)
	addi	s2,s2,1
	sw	s2,1076(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L47:
	lui	a4,%hi(.LC7)
	addi	a4,a4,%lo(.LC7)
	li	a3,240
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L45
	.size	mu_push_id, .-mu_push_id
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"(ctx->id_stack).idx > 0"
	.text
	.align	2
	.globl	mu_pop_id
	.type	mu_pop_id, @function
mu_pop_id:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a0
	li	a5,262144
	add	a5,a0,a5
	lw	a5,1076(a5)
	ble	a5,zero,.L51
.L49:
	li	a5,262144
	add	s0,s0,a5
	lw	a5,1076(s0)
	addi	a5,a5,-1
	sw	a5,1076(s0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L51:
	lui	a4,%hi(.LC8)
	addi	a4,a4,%lo(.LC8)
	li	a3,245
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L49
	.size	mu_pop_id, .-mu_pop_id
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"(ctx->clip_stack).idx > 0"
	.text
	.align	2
	.globl	mu_pop_clip_rect
	.type	mu_pop_clip_rect, @function
mu_pop_clip_rect:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a0
	li	a5,262144
	add	a5,a0,a5
	lw	a5,560(a5)
	ble	a5,zero,.L55
.L53:
	li	a5,262144
	add	s0,s0,a5
	lw	a5,560(s0)
	addi	a5,a5,-1
	sw	a5,560(s0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L55:
	lui	a4,%hi(.LC9)
	addi	a4,a4,%lo(.LC9)
	li	a3,256
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L53
	.size	mu_pop_clip_rect, .-mu_pop_clip_rect
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"ctx->clip_stack.idx > 0"
	.text
	.align	2
	.globl	mu_get_clip_rect
	.type	mu_get_clip_rect, @function
mu_get_clip_rect:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	mv	s1,a0
	mv	s0,a1
	li	a5,262144
	add	a5,a1,a5
	lw	a5,560(a5)
	ble	a5,zero,.L59
.L57:
	li	a5,262144
	add	a5,s0,a5
	lw	a5,560(a5)
	li	a4,16384
	addi	a4,a4,34
	add	a5,a5,a4
	slli	a5,a5,4
	add	a1,s0,a5
	lw	a2,4(a1)
	lw	a3,8(a1)
	lw	a4,12(a1)
	lw	a5,16(a1)
	sw	a2,0(s1)
	sw	a3,4(s1)
	sw	a4,8(s1)
	sw	a5,12(s1)
	mv	a0,s1
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L59:
	lui	a4,%hi(.LC10)
	addi	a4,a4,%lo(.LC10)
	li	a3,261
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L57
	.size	mu_get_clip_rect, .-mu_get_clip_rect
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"(ctx->clip_stack).idx < (int) (sizeof((ctx->clip_stack).items) / sizeof(*(ctx->clip_stack).items))"
	.text
	.align	2
	.globl	mu_push_clip_rect
	.type	mu_push_clip_rect, @function
mu_push_clip_rect:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	mv	s0,a0
	mv	s1,a1
	mv	a1,a0
	mv	a0,sp
	call	mu_get_clip_rect
	li	a5,262144
	add	a5,s0,a5
	lw	a4,560(a5)
	li	a5,31
	bgt	a4,a5,.L69
.L61:
	li	a5,262144
	add	a5,s0,a5
	lw	a1,560(a5)
	lw	a2,0(s1)
	lw	a3,4(s1)
	lw	a4,0(sp)
	lw	a5,4(sp)
	mv	a6,a2
	bge	a2,a4,.L62
	mv	a6,a4
.L62:
	mv	a0,a3
	bge	a3,a5,.L63
	mv	a0,a5
.L63:
	lw	a7,8(s1)
	add	a2,a2,a7
	lw	a7,8(sp)
	add	a4,a4,a7
	ble	a4,a2,.L64
	mv	a4,a2
.L64:
	bge	a4,a6,.L65
	mv	a4,a6
.L65:
	sub	a4,a4,a6
	lw	a2,12(s1)
	add	a3,a3,a2
	lw	a2,12(sp)
	add	a5,a5,a2
	ble	a5,a3,.L66
	mv	a5,a3
.L66:
	bge	a5,a0,.L67
	mv	a5,a0
.L67:
	sub	a5,a5,a0
	slli	a3,a1,4
	add	a3,s0,a3
	li	a2,262144
	add	a3,a3,a2
	sw	a6,564(a3)
	sw	a0,568(a3)
	sw	a4,572(a3)
	sw	a5,576(a3)
	add	s0,s0,a2
	addi	a1,a1,1
	sw	a1,560(s0)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L69:
	lui	a4,%hi(.LC11)
	addi	a4,a4,%lo(.LC11)
	li	a3,251
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L61
	.size	mu_push_clip_rect, .-mu_push_clip_rect
	.align	2
	.globl	mu_check_clip
	.type	mu_check_clip, @function
mu_check_clip:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	lw	s1,0(a1)
	lw	s3,4(a1)
	lw	s0,8(a1)
	lw	s2,12(a1)
	mv	a1,a0
	mv	a0,sp
	call	mu_get_clip_rect
	lw	a4,0(sp)
	lw	a5,8(sp)
	add	a5,a4,a5
	li	a0,2
	blt	a5,s1,.L70
	add	s0,s1,s0
	li	a0,2
	blt	s0,a4,.L70
	lw	a2,4(sp)
	lw	a3,12(sp)
	add	a3,a2,a3
	blt	a3,s3,.L70
	add	s2,s3,s2
	blt	s2,a2,.L70
	li	a0,1
	blt	s1,a4,.L70
	blt	a5,s0,.L70
	blt	s3,a2,.L70
	slt	a0,a3,s2
.L70:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.size	mu_check_clip, .-mu_check_clip
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"ctx->container_stack.idx > 0"
	.text
	.align	2
	.globl	mu_get_current_container
	.type	mu_get_current_container, @function
mu_get_current_container:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a0
	li	a5,262144
	add	a5,a0,a5
	lw	a5,428(a5)
	ble	a5,zero,.L83
.L81:
	li	a5,262144
	add	a5,s0,a5
	lw	a5,428(a5)
	li	a4,65536
	addi	a4,a4,103
	add	a5,a5,a4
	slli	a5,a5,2
	add	s0,s0,a5
	lw	a0,16(s0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L83:
	lui	a4,%hi(.LC12)
	addi	a4,a4,%lo(.LC12)
	li	a3,305
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L81
	.size	mu_get_current_container, .-mu_get_current_container
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"(ctx->container_stack).idx > 0"
	.align	2
.LC14:
	.string	"(ctx->layout_stack).idx > 0"
	.text
	.align	2
	.type	pop_container, @function
pop_container:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a0
	call	mu_get_current_container
	li	a2,262144
	add	a6,s0,a2
	lw	a3,1208(a6)
	addi	a3,a3,-1
	slli	a4,a3,3
	add	a5,a4,a3
	slli	a5,a5,2
	sub	a5,a5,a3
	slli	a5,a5,2
	add	a5,s0,a5
	add	a5,a2,a5
	lw	a1,1260(a5)
	lw	a7,1212(a5)
	sub	a1,a1,a7
	sw	a1,40(a0)
	mv	a2,a5
	lw	a5,1264(a5)
	lw	a4,1216(a2)
	sub	a5,a5,a4
	sw	a5,44(a0)
	lw	a5,428(a6)
	ble	a5,zero,.L88
.L85:
	li	a5,262144
	add	a5,s0,a5
	lw	a4,428(a5)
	addi	a4,a4,-1
	sw	a4,428(a5)
	lw	a5,1208(a5)
	ble	a5,zero,.L89
.L86:
	li	a5,262144
	add	a5,s0,a5
	lw	a4,1208(a5)
	addi	a4,a4,-1
	sw	a4,1208(a5)
	mv	a0,s0
	call	mu_pop_id
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L88:
	lui	a4,%hi(.LC13)
	addi	a4,a4,%lo(.LC13)
	li	a3,298
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L85
.L89:
	lui	a4,%hi(.LC14)
	addi	a4,a4,%lo(.LC14)
	li	a3,299
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L86
	.size	pop_container, .-pop_container
	.align	2
	.globl	mu_bring_to_front
	.type	mu_bring_to_front, @function
mu_bring_to_front:
	lw	a5,136(a0)
	addi	a5,a5,1
	sw	a5,136(a0)
	sw	a5,56(a1)
	ret
	.size	mu_bring_to_front, .-mu_bring_to_front
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"n > -1"
	.text
	.align	2
	.globl	mu_pool_init
	.type	mu_pool_init, @function
mu_pool_init:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s2,a0
	mv	s1,a1
	mv	s3,a3
	lw	a7,144(a0)
	ble	a2,zero,.L96
	addi	a4,a1,4
	li	s0,-1
	li	a5,0
	j	.L94
.L93:
	addi	a5,a5,1
	addi	a4,a4,8
	beq	a2,a5,.L100
.L94:
	lw	a6,0(a4)
	bge	a6,a7,.L93
	mv	a7,a6
	mv	s0,a5
	j	.L93
.L100:
	blt	s0,zero,.L92
.L95:
	slli	a5,s0,3
	add	a1,s1,a5
	sw	s3,0(a1)
	lw	a5,144(s2)
	sw	a5,4(a1)
	mv	a0,s0
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L96:
	li	s0,-1
.L92:
	lui	a4,%hi(.LC15)
	addi	a4,a4,%lo(.LC15)
	li	a3,354
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L95
	.size	mu_pool_init, .-mu_pool_init
	.align	2
	.globl	mu_pool_get
	.type	mu_pool_get, @function
mu_pool_get:
	ble	a2,zero,.L104
	li	a0,0
.L103:
	lw	a5,0(a1)
	beq	a5,a3,.L101
	addi	a0,a0,1
	addi	a1,a1,8
	bne	a2,a0,.L103
	li	a0,-1
	ret
.L104:
	li	a0,-1
.L101:
	ret
	.size	mu_pool_get, .-mu_pool_get
	.align	2
	.type	get_container, @function
get_container:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s2,a0
	mv	s1,a1
	mv	s0,a2
	li	a1,266240
	addi	a1,a1,-644
	add	s3,a0,a1
	mv	a3,s1
	li	a2,48
	mv	a1,s3
	call	mu_pool_get
	bge	a0,zero,.L113
	srli	a2,s0,11
	andi	a2,a2,1
	li	s0,0
	bne	a2,zero,.L106
	mv	a3,s1
	li	a2,48
	mv	a1,s3
	mv	a0,s2
	call	mu_pool_init
	slli	s1,a0,6
	li	s3,266240
	addi	s0,s3,-260
	add	s0,s1,s0
	add	s0,s2,s0
	li	a2,64
	li	a1,0
	mv	a0,s0
	call	memset
	add	s1,s2,s1
	add	s3,s3,s1
	li	a5,1
	sw	a5,-200(s3)
	lw	a5,136(s2)
	addi	a5,a5,1
	sw	a5,136(s2)
	sw	a5,-204(s3)
	j	.L106
.L113:
	slli	a4,a0,6
	add	a4,s2,a4
	li	a5,266240
	add	a5,a5,a4
	lw	a5,-200(a5)
	bne	a5,zero,.L108
	srli	a2,s0,11
	andi	a2,a2,1
	bne	a2,zero,.L109
.L108:
	lw	a4,144(s2)
	slli	a5,a0,3
	add	a5,s3,a5
	sw	a4,4(a5)
.L109:
	slli	s0,a0,6
	li	a5,266240
	addi	a5,a5,-260
	add	s0,s0,a5
	add	s0,s2,s0
.L106:
	mv	a0,s0
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	get_container, .-get_container
	.align	2
	.globl	mu_get_container
	.type	mu_get_container, @function
mu_get_container:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	mv	s0,a0
	mv	s1,a1
	mv	a0,a1
	call	strlen
	mv	a2,a0
	mv	a1,s1
	mv	a0,s0
	call	mu_get_id
	mv	a1,a0
	li	a2,0
	mv	a0,s0
	call	get_container
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_get_container, .-mu_get_container
	.align	2
	.globl	mu_pool_update
	.type	mu_pool_update, @function
mu_pool_update:
	lw	a5,144(a0)
	slli	a2,a2,3
	add	a1,a1,a2
	sw	a5,4(a1)
	ret
	.size	mu_pool_update, .-mu_pool_update
	.align	2
	.globl	mu_input_mousemove
	.type	mu_input_mousemove, @function
mu_input_mousemove:
	li	a5,270336
	add	a0,a0,a5
	sw	a1,-900(a0)
	sw	a2,-896(a0)
	ret
	.size	mu_input_mousemove, .-mu_input_mousemove
	.align	2
	.globl	mu_input_mousedown
	.type	mu_input_mousedown, @function
mu_input_mousedown:
	li	a5,270336
	add	a0,a0,a5
	sw	a1,-900(a0)
	sw	a2,-896(a0)
	lw	a5,-868(a0)
	or	a5,a5,a3
	sw	a5,-868(a0)
	lw	a5,-864(a0)
	or	a5,a5,a3
	sw	a5,-864(a0)
	ret
	.size	mu_input_mousedown, .-mu_input_mousedown
	.align	2
	.globl	mu_input_mouseup
	.type	mu_input_mouseup, @function
mu_input_mouseup:
	li	a5,270336
	add	a0,a0,a5
	sw	a1,-900(a0)
	sw	a2,-896(a0)
	not	a3,a3
	lw	a5,-868(a0)
	and	a5,a5,a3
	sw	a5,-868(a0)
	ret
	.size	mu_input_mouseup, .-mu_input_mouseup
	.align	2
	.globl	mu_input_scroll
	.type	mu_input_scroll, @function
mu_input_scroll:
	li	a5,270336
	add	a0,a0,a5
	lw	a5,-876(a0)
	add	a5,a5,a1
	sw	a5,-876(a0)
	lw	a5,-872(a0)
	add	a5,a5,a2
	sw	a5,-872(a0)
	ret
	.size	mu_input_scroll, .-mu_input_scroll
	.align	2
	.globl	mu_input_keydown
	.type	mu_input_keydown, @function
mu_input_keydown:
	li	a5,270336
	add	a0,a0,a5
	lw	a5,-856(a0)
	or	a5,a5,a1
	sw	a5,-856(a0)
	lw	a5,-860(a0)
	or	a5,a5,a1
	sw	a5,-860(a0)
	ret
	.size	mu_input_keydown, .-mu_input_keydown
	.align	2
	.globl	mu_input_keyup
	.type	mu_input_keyup, @function
mu_input_keyup:
	li	a5,270336
	add	a0,a0,a5
	not	a1,a1
	lw	a5,-860(a0)
	and	a5,a5,a1
	sw	a5,-860(a0)
	ret
	.size	mu_input_keyup, .-mu_input_keyup
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"len + size <= (int) sizeof(ctx->input_text)"
	.text
	.align	2
	.globl	mu_input_text
	.type	mu_input_text, @function
mu_input_text:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s2,a1
	li	a5,270336
	addi	a5,a5,-852
	add	s1,a0,a5
	mv	a0,s1
	call	strlen
	mv	s0,a0
	mv	a0,s2
	call	strlen
	addi	s3,a0,1
	add	a4,s0,s3
	li	a5,32
	bgt	a4,a5,.L126
.L124:
	mv	a2,s3
	mv	a1,s2
	add	a0,s1,s0
	call	memcpy
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L126:
	lui	a4,%hi(.LC16)
	addi	a4,a4,%lo(.LC16)
	li	a3,418
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L124
	.size	mu_input_text, .-mu_input_text
	.section	.rodata.str1.4
	.align	2
.LC17:
	.string	"ctx->command_list.idx + size < MU_COMMANDLIST_SIZE"
	.text
	.align	2
	.globl	mu_push_command
	.type	mu_push_command, @function
mu_push_command:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s0,a0
	mv	s3,a1
	mv	s2,a2
	lw	a5,292(a0)
	addi	s1,a0,296
	add	s1,s1,a5
	add	a5,a5,a2
	li	a4,262144
	bge	a5,a4,.L130
.L128:
	sw	s3,0(s1)
	sw	s2,4(s1)
	lw	a5,292(s0)
	add	a2,a5,s2
	sw	a2,292(s0)
	mv	a0,s1
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L130:
	lui	a4,%hi(.LC17)
	addi	a4,a4,%lo(.LC17)
	li	a3,429
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L128
	.size	mu_push_command, .-mu_push_command
	.align	2
	.globl	mu_next_command
	.type	mu_next_command, @function
mu_next_command:
	lw	a4,0(a1)
	addi	a5,a0,296
	beq	a4,zero,.L135
	lw	a5,4(a4)
	add	a5,a4,a5
.L135:
	sw	a5,0(a1)
	addi	a3,a0,296
	lw	a4,292(a0)
	add	a4,a3,a4
	li	a2,1
	beq	a5,a4,.L139
.L133:
	lw	a4,0(a5)
	bne	a4,a2,.L136
	lw	a5,8(a5)
	sw	a5,0(a1)
	lw	a4,292(a0)
	add	a4,a3,a4
	bne	a5,a4,.L133
	li	a0,0
	ret
.L139:
	li	a0,0
	ret
.L136:
	li	a0,1
	ret
	.size	mu_next_command, .-mu_next_command
	.align	2
	.globl	mu_set_clip
	.type	mu_set_clip, @function
mu_set_clip:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a1
	li	a2,24
	li	a1,2
	call	mu_push_command
	lw	a2,0(s0)
	lw	a3,4(s0)
	lw	a4,8(s0)
	lw	a5,12(s0)
	sw	a2,8(a0)
	sw	a3,12(a0)
	sw	a4,16(a0)
	sw	a5,20(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_set_clip, .-mu_set_clip
	.align	2
	.globl	mu_draw_rect
	.type	mu_draw_rect, @function
mu_draw_rect:
	addi	sp,sp,-64
	sw	ra,60(sp)
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	mv	s2,a0
	sw	a2,12(sp)
	lw	s0,0(a1)
	lw	s1,4(a1)
	lw	s4,8(a1)
	lw	s5,12(a1)
	mv	a1,a0
	addi	a0,sp,16
	call	mu_get_clip_rect
	lw	a5,16(sp)
	mv	s3,s0
	bge	s0,a5,.L143
	mv	s3,a5
.L143:
	add	s0,s0,s4
	lw	a4,24(sp)
	add	a5,a5,a4
	ble	a5,s0,.L144
	mv	a5,s0
.L144:
	bge	a5,s3,.L145
	mv	a5,s3
.L145:
	sub	s0,a5,s3
	ble	s0,zero,.L142
	lw	a5,20(sp)
	mv	s4,s1
	bge	s1,a5,.L147
	mv	s4,a5
.L147:
	add	s1,s1,s5
	lw	a4,28(sp)
	add	a5,a5,a4
	ble	a5,s1,.L148
	mv	a5,s1
.L148:
	bge	a5,s4,.L149
	mv	a5,s4
.L149:
	sub	s1,a5,s4
	bgt	s1,zero,.L151
.L142:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	addi	sp,sp,64
	jr	ra
.L151:
	li	a2,28
	li	a1,3
	mv	a0,s2
	call	mu_push_command
	sw	s3,8(a0)
	sw	s4,12(a0)
	sw	s0,16(a0)
	sw	s1,20(a0)
	lw	a5,12(sp)
	sw	a5,24(a0)
	j	.L142
	.size	mu_draw_rect, .-mu_draw_rect
	.align	2
	.globl	mu_draw_box
	.type	mu_draw_box, @function
mu_draw_box:
	addi	sp,sp,-144
	sw	ra,140(sp)
	sw	s0,136(sp)
	sw	s1,132(sp)
	sw	s2,128(sp)
	sw	s3,124(sp)
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	s6,112(sp)
	sw	s7,108(sp)
	mv	s1,a0
	sw	a2,28(sp)
	lw	s0,0(a1)
	lw	s3,4(a1)
	lw	s5,8(a1)
	lw	s4,12(a1)
	addi	s7,s0,1
	addi	s6,s5,-2
	li	s2,1
	sw	s7,0(sp)
	sw	s3,4(sp)
	sw	s6,8(sp)
	sw	s2,12(sp)
	mv	a1,sp
	call	mu_draw_rect
	add	a5,s3,s4
	addi	a5,a5,-1
	sw	s7,0(sp)
	sw	a5,4(sp)
	sw	s6,8(sp)
	sw	s2,12(sp)
	lw	a2,28(sp)
	mv	a1,sp
	mv	a0,s1
	call	mu_draw_rect
	sw	s0,0(sp)
	sw	s3,4(sp)
	sw	s2,8(sp)
	sw	s4,12(sp)
	lw	a2,28(sp)
	mv	a1,sp
	mv	a0,s1
	call	mu_draw_rect
	add	s0,s0,s5
	addi	s0,s0,-1
	sw	s0,0(sp)
	sw	s3,4(sp)
	sw	s2,8(sp)
	sw	s4,12(sp)
	lw	a2,28(sp)
	mv	a1,sp
	mv	a0,s1
	call	mu_draw_rect
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s1,132(sp)
	lw	s2,128(sp)
	lw	s3,124(sp)
	lw	s4,120(sp)
	lw	s5,116(sp)
	lw	s6,112(sp)
	lw	s7,108(sp)
	addi	sp,sp,144
	jr	ra
	.size	mu_draw_box, .-mu_draw_box
	.align	2
	.type	draw_frame, @function
draw_frame:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	mv	s2,a0
	mv	s0,a1
	mv	s1,a2
	lw	a2,0(a1)
	lw	a3,4(a1)
	lw	a4,8(a1)
	lw	a5,12(a1)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	lw	a5,104(a0)
	addi	a4,s1,8
	slli	a4,a4,2
	add	a5,a5,a4
	lw	a2,4(a5)
	mv	a1,sp
	call	mu_draw_rect
	addi	a4,s1,-12
	li	a5,1
	bleu	a4,a5,.L154
	li	a5,3
	beq	s1,a5,.L154
	lw	a5,104(s2)
	lbu	a4,43(a5)
	bne	a4,zero,.L157
.L154:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L157:
	lw	a2,4(s0)
	addi	a2,a2,-1
	lw	a3,8(s0)
	addi	a3,a3,2
	lw	a4,12(s0)
	addi	a4,a4,2
	lw	a1,0(s0)
	addi	a1,a1,-1
	sw	a1,16(sp)
	sw	a2,20(sp)
	sw	a3,24(sp)
	sw	a4,28(sp)
	sw	a1,0(sp)
	sw	a2,4(sp)
	sw	a3,8(sp)
	sw	a4,12(sp)
	lw	a2,40(a5)
	mv	a1,sp
	mv	a0,s2
	call	mu_draw_box
	j	.L154
	.size	draw_frame, .-draw_frame
	.align	2
	.globl	mu_draw_text
	.type	mu_draw_text, @function
mu_draw_text:
	addi	sp,sp,-96
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	mv	s2,a0
	mv	s3,a1
	mv	s5,a2
	mv	s0,a3
	sw	a4,24(sp)
	sw	a5,28(sp)
	sw	a6,20(sp)
	mv	s6,a4
	mv	s4,a5
	lw	a5,0(a0)
	mv	a2,a3
	mv	a1,s5
	mv	a0,s3
	jalr	a5
	mv	s1,a0
	lw	a5,4(s2)
	mv	a0,s3
	jalr	a5
	sw	s6,0(sp)
	sw	s4,4(sp)
	sw	s1,8(sp)
	sw	a0,12(sp)
	mv	a1,sp
	mv	a0,s2
	call	mu_check_clip
	li	a5,2
	beq	a0,a5,.L158
	mv	s4,a0
	li	a5,1
	beq	a0,a5,.L168
	blt	s0,zero,.L161
.L163:
	addi	a2,s0,28
	li	a1,4
	mv	a0,s2
	call	mu_push_command
	mv	s1,a0
	mv	a2,s0
	mv	a1,s5
	addi	a0,a0,24
	call	memcpy
	add	s0,s1,s0
	sb	zero,24(s0)
	lw	a5,24(sp)
	sw	a5,12(s1)
	lw	a5,28(sp)
	sw	a5,16(s1)
	lw	a5,20(sp)
	sw	a5,20(s1)
	sw	s3,8(s1)
	bne	s4,zero,.L165
.L158:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	addi	sp,sp,96
	jr	ra
.L168:
	mv	a1,s2
	addi	a0,sp,48
	call	mu_get_clip_rect
	lw	a5,48(sp)
	sw	a5,0(sp)
	lw	a5,52(sp)
	sw	a5,4(sp)
	lw	a5,56(sp)
	sw	a5,8(sp)
	lw	a5,60(sp)
	sw	a5,12(sp)
	mv	a1,sp
	mv	a0,s2
	call	mu_set_clip
	blt	s0,zero,.L161
	addi	a2,s0,28
	li	a1,4
	mv	a0,s2
	call	mu_push_command
	mv	s1,a0
	mv	a2,s0
	mv	a1,s5
	addi	a0,a0,24
	call	memcpy
	add	s0,s1,s0
	sb	zero,24(s0)
	lw	a5,24(sp)
	sw	a5,12(s1)
	lw	a5,28(sp)
	sw	a5,16(s1)
	lw	a5,20(sp)
	sw	a5,20(s1)
	sw	s3,8(s1)
.L165:
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	lw	a2,92(a5)
	lw	a3,96(a5)
	lw	a4,100(a5)
	lw	a5,104(a5)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a1,sp
	mv	a0,s2
	call	mu_set_clip
	j	.L158
.L161:
	mv	a0,s5
	call	strlen
	mv	s0,a0
	j	.L163
	.size	mu_draw_text, .-mu_draw_text
	.align	2
	.globl	mu_draw_icon
	.type	mu_draw_icon, @function
mu_draw_icon:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	mv	s2,a0
	mv	s3,a1
	mv	s0,a2
	sw	a3,28(sp)
	lw	a2,0(a2)
	lw	a3,4(s0)
	lw	a4,8(s0)
	lw	a5,12(s0)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a1,sp
	call	mu_check_clip
	li	a5,2
	beq	a0,a5,.L169
	mv	s1,a0
	li	a5,1
	beq	a0,a5,.L174
	li	a2,32
	li	a1,5
	mv	a0,s2
	call	mu_push_command
	sw	s3,24(a0)
	lw	a1,0(s0)
	lw	a2,4(s0)
	lw	a3,8(s0)
	lw	a4,12(s0)
	sw	a1,8(a0)
	sw	a2,12(a0)
	sw	a3,16(a0)
	sw	a4,20(a0)
	lw	a4,28(sp)
	sw	a4,28(a0)
	bne	s1,zero,.L172
.L169:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	addi	sp,sp,80
	jr	ra
.L174:
	mv	a1,s2
	addi	a0,sp,32
	call	mu_get_clip_rect
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a1,sp
	mv	a0,s2
	call	mu_set_clip
	li	a2,32
	li	a1,5
	mv	a0,s2
	call	mu_push_command
	sw	s3,24(a0)
	lw	a2,0(s0)
	lw	a3,4(s0)
	lw	a4,8(s0)
	lw	a5,12(s0)
	sw	a2,8(a0)
	sw	a3,12(a0)
	sw	a4,16(a0)
	sw	a5,20(a0)
	lw	a5,28(sp)
	sw	a5,28(a0)
.L172:
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	lw	a2,92(a5)
	lw	a3,96(a5)
	lw	a4,100(a5)
	lw	a5,104(a5)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a1,sp
	mv	a0,s2
	call	mu_set_clip
	j	.L169
	.size	mu_draw_icon, .-mu_draw_icon
	.align	2
	.globl	mu_layout_end_column
	.type	mu_layout_end_column, @function
mu_layout_end_column:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	mv	s0,a0
	li	a5,262144
	add	a5,a0,a5
	lw	a5,1208(a5)
	addi	s1,a5,-1
	ble	a5,zero,.L182
.L176:
	li	a2,262144
	add	a4,s0,a2
	lw	a5,1208(a4)
	addi	a3,a5,-1
	sw	a3,1208(a4)
	addi	a5,a5,-2
	slli	a4,a5,3
	add	a4,a4,a5
	slli	a4,a4,2
	sub	a4,a4,a5
	slli	a4,a4,2
	add	a4,s0,a4
	add	a4,a2,a4
	slli	a3,s1,3
	add	a3,a3,s1
	slli	a3,a3,2
	sub	a3,a3,s1
	slli	a3,a3,2
	add	a3,s0,a3
	add	a2,a2,a3
	lw	a3,1244(a2)
	lw	a2,1212(a2)
	add	a3,a3,a2
	lw	a1,1212(a4)
	lw	a2,1244(a4)
	sub	a3,a3,a1
	bge	a3,a2,.L177
	mv	a3,a2
.L177:
	sw	a3,1244(a4)
	slli	a4,a5,3
	add	a4,a4,a5
	slli	a4,a4,2
	sub	a4,a4,a5
	slli	a4,a4,2
	add	a4,s0,a4
	li	a2,262144
	add	a4,a2,a4
	slli	a3,s1,3
	add	a3,a3,s1
	slli	a3,a3,2
	sub	a3,a3,s1
	slli	a3,a3,2
	add	a3,s0,a3
	add	a2,a2,a3
	lw	a3,1340(a2)
	lw	a2,1216(a2)
	add	a3,a3,a2
	lw	a1,1216(a4)
	lw	a2,1340(a4)
	sub	a3,a3,a1
	bge	a3,a2,.L178
	mv	a3,a2
.L178:
	sw	a3,1340(a4)
	slli	a4,a5,3
	add	a4,a4,a5
	slli	a4,a4,2
	sub	a4,a4,a5
	slli	a4,a4,2
	add	a4,s0,a4
	li	a2,262144
	add	a4,a2,a4
	slli	a3,s1,3
	add	a3,a3,s1
	slli	a3,a3,2
	sub	a3,a3,s1
	slli	a3,a3,2
	add	a3,s0,a3
	add	a2,a2,a3
	lw	a1,1260(a4)
	lw	a3,1260(a2)
	bge	a3,a1,.L179
	mv	a3,a1
.L179:
	sw	a3,1260(a4)
	slli	a2,a5,3
	add	a3,a2,a5
	slli	a3,a3,2
	sub	a3,a3,a5
	slli	a3,a3,2
	add	a3,s0,a3
	li	a1,262144
	add	a3,a1,a3
	slli	a4,s1,3
	add	a4,a4,s1
	slli	a4,a4,2
	sub	a4,a4,s1
	slli	a4,a4,2
	add	a4,s0,a4
	add	a4,a1,a4
	lw	a2,1264(a3)
	lw	a5,1264(a4)
	bge	a5,a2,.L180
	mv	a5,a2
.L180:
	sw	a5,1264(a3)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L182:
	lui	a4,%hi(.LC14)
	addi	a4,a4,%lo(.LC14)
	li	a3,538
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L176
	.size	mu_layout_end_column, .-mu_layout_end_column
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"items <= MU_MAX_WIDTHS"
	.text
	.align	2
	.globl	mu_layout_row
	.type	mu_layout_row, @function
mu_layout_row:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	mv	s1,a0
	mv	s3,a1
	mv	s2,a3
	li	a5,262144
	add	a5,a0,a5
	lw	s0,1208(a5)
	addi	s0,s0,-1
	beq	a2,zero,.L184
	mv	s4,a2
	li	a5,16
	bgt	a1,a5,.L187
.L185:
	slli	a0,s0,3
	add	a0,a0,s0
	slli	a0,a0,2
	sub	a0,a0,s0
	slli	a0,a0,2
	li	a5,262144
	addi	a5,a5,1268
	add	a0,a0,a5
	slli	a2,s3,2
	mv	a1,s4
	add	a0,s1,a0
	call	memcpy
.L184:
	slli	a3,s0,3
	add	a5,a3,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a2,262144
	add	a5,a2,a5
	sw	s3,1332(a5)
	lw	a0,1348(a5)
	lw	a1,1340(a5)
	add	a4,a3,s0
	slli	a4,a4,2
	sub	a4,a4,s0
	slli	a4,a4,2
	addi	a6,a2,1244
	add	a4,a4,a6
	add	a4,s1,a4
	sw	a0,0(a4)
	sw	a1,4(a4)
	sw	s2,1256(a5)
	sw	zero,1336(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L187:
	lui	a4,%hi(.LC18)
	addi	a4,a4,%lo(.LC18)
	li	a3,551
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L185
	.size	mu_layout_row, .-mu_layout_row
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"(ctx->layout_stack).idx < (int) (sizeof((ctx->layout_stack).items) / sizeof(*(ctx->layout_stack).items))"
	.text
	.align	2
	.type	push_layout, @function
push_layout:
	addi	sp,sp,-176
	sw	ra,172(sp)
	sw	s0,168(sp)
	sw	s1,164(sp)
	mv	s0,a0
	mv	s1,a1
	sw	a2,8(sp)
	sw	a3,12(sp)
	sw	zero,16(sp)
	li	a2,140
	li	a1,0
	addi	a0,sp,20
	call	memset
	lw	a5,4(s1)
	lw	a4,12(sp)
	sub	a5,a5,a4
	lw	a2,8(s1)
	lw	a3,12(s1)
	lw	a4,0(s1)
	lw	a1,8(sp)
	sub	a4,a4,a1
	sw	a4,20(sp)
	sw	a5,24(sp)
	sw	a2,28(sp)
	sw	a3,32(sp)
	li	a5,-16777216
	sw	a5,68(sp)
	sw	a5,72(sp)
	li	a5,262144
	add	a5,s0,a5
	lw	a4,1208(a5)
	li	a5,15
	bgt	a4,a5,.L193
.L189:
	li	a5,262144
	add	a4,s0,a5
	lw	a3,1208(a4)
	slli	a4,a3,3
	add	a4,a4,a3
	slli	a4,a4,2
	sub	a4,a4,a3
	slli	a4,a4,2
	add	a4,s0,a4
	add	a5,a5,a4
	addi	a4,sp,20
	addi	a5,a5,1212
.L190:
	lw	a7,0(a4)
	lw	a6,4(a4)
	lw	a0,8(a4)
	lw	a1,12(a4)
	lw	a2,16(a4)
	sw	a7,0(a5)
	sw	a6,4(a5)
	sw	a0,8(a5)
	sw	a1,12(a5)
	sw	a2,16(a5)
	addi	a4,a4,20
	addi	a5,a5,20
	addi	a2,sp,160
	bne	a4,a2,.L190
	li	a5,262144
	add	a5,s0,a5
	addi	a3,a3,1
	sw	a3,1208(a5)
	li	a3,0
	addi	a2,sp,16
	li	a1,1
	mv	a0,s0
	call	mu_layout_row
	lw	ra,172(sp)
	lw	s0,168(sp)
	lw	s1,164(sp)
	addi	sp,sp,176
	jr	ra
.L193:
	lui	a4,%hi(.LC19)
	addi	a4,a4,%lo(.LC19)
	li	a3,282
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L189
	.size	push_layout, .-push_layout
	.align	2
	.globl	mu_layout_width
	.type	mu_layout_width, @function
mu_layout_width:
	li	a3,262144
	add	a5,a0,a3
	lw	a4,1208(a5)
	addi	a4,a4,-1
	slli	a5,a4,3
	add	a5,a5,a4
	slli	a5,a5,2
	sub	a5,a5,a4
	slli	a5,a5,2
	add	a0,a0,a5
	add	a3,a3,a0
	sw	a1,1252(a3)
	ret
	.size	mu_layout_width, .-mu_layout_width
	.align	2
	.globl	mu_layout_height
	.type	mu_layout_height, @function
mu_layout_height:
	li	a3,262144
	add	a5,a0,a3
	lw	a4,1208(a5)
	addi	a4,a4,-1
	slli	a5,a4,3
	add	a5,a5,a4
	slli	a5,a5,2
	sub	a5,a5,a4
	slli	a5,a5,2
	add	a0,a0,a5
	add	a3,a3,a0
	sw	a1,1256(a3)
	ret
	.size	mu_layout_height, .-mu_layout_height
	.align	2
	.globl	mu_layout_set_next
	.type	mu_layout_set_next, @function
mu_layout_set_next:
	li	a3,262144
	add	a5,a0,a3
	lw	a4,1208(a5)
	addi	a4,a4,-1
	slli	a5,a4,3
	add	a5,a5,a4
	slli	a5,a5,2
	sub	a5,a5,a4
	slli	a5,a5,2
	add	a5,a0,a5
	add	a5,a3,a5
	lw	t1,0(a1)
	lw	a7,4(a1)
	lw	a6,8(a1)
	lw	a3,12(a1)
	sw	t1,1228(a5)
	sw	a7,1232(a5)
	sw	a6,1236(a5)
	sw	a3,1240(a5)
	seqz	a2,a2
	addi	a2,a2,1
	slli	a5,a4,3
	add	a5,a5,a4
	slli	a5,a5,2
	sub	a5,a5,a4
	slli	a5,a5,2
	add	a0,a0,a5
	li	a5,262144
	add	a5,a5,a0
	sw	a2,1344(a5)
	ret
	.size	mu_layout_set_next, .-mu_layout_set_next
	.align	2
	.globl	mu_layout_next
	.type	mu_layout_next, @function
mu_layout_next:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s2,a0
	mv	s1,a1
	li	a4,262144
	add	a5,a1,a4
	lw	s0,1208(a5)
	addi	s0,s0,-1
	lw	s3,104(a1)
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,a1,a5
	add	a4,a4,a5
	lw	a6,1344(a4)
	beq	a6,zero,.L200
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,a1,a5
	li	a4,262144
	add	a5,a4,a5
	sw	zero,1344(a5)
	lw	a0,1228(a5)
	lw	a1,1232(a5)
	lw	a2,1236(a5)
	lw	a3,1240(a5)
	li	a5,2
	bne	a6,a5,.L202
	j	.L201
.L200:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,a1,a5
	li	a4,262144
	add	a5,a4,a5
	lw	a1,1332(a5)
	lw	a5,1336(a5)
	beq	a5,a1,.L214
.L203:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,262144
	add	a5,a4,a5
	lw	a0,1244(a5)
	lw	a1,1248(a5)
	lw	a5,1332(a5)
	ble	a5,zero,.L204
	slli	a5,s0,3
	add	a4,a5,s0
	slli	a4,a4,2
	sub	a4,a4,s0
	slli	a4,a4,2
	add	a4,s1,a4
	li	a3,262144
	add	a4,a3,a4
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	lw	a4,1336(a4)
	add	a5,a5,a4
	li	a4,65536
	addi	a4,a4,312
	add	a5,a5,a4
	slli	a5,a5,2
	add	a5,s1,a5
	lw	a2,20(a5)
.L205:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,262144
	add	a5,a4,a5
	lw	a3,1256(a5)
	bne	a2,zero,.L206
	lw	a2,12(s3)
	slli	a2,a2,1
	lw	a5,4(s3)
	add	a2,a2,a5
.L206:
	bne	a3,zero,.L207
	lw	a3,12(s3)
	slli	a3,a3,1
	lw	a5,8(s3)
	add	a3,a3,a5
.L207:
	blt	a2,zero,.L215
.L208:
	blt	a3,zero,.L216
.L209:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,262144
	add	a5,a4,a5
	lw	a4,1336(a5)
	addi	a4,a4,1
	sw	a4,1336(a5)
.L202:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,262144
	add	a4,a4,a5
	lw	a5,16(s3)
	add	a5,a2,a5
	lw	a6,1244(a4)
	add	a5,a5,a6
	sw	a5,1244(a4)
	add	a5,a1,a3
	lw	a7,16(s3)
	lw	a6,1340(a4)
	add	a5,a5,a7
	bge	a5,a6,.L210
	mv	a5,a6
.L210:
	sw	a5,1340(a4)
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,262144
	add	a5,a4,a5
	lw	a4,1212(a5)
	add	a0,a0,a4
	lw	a4,1216(a5)
	add	a1,a1,a4
	lw	a6,1260(a5)
	add	a4,a0,a2
	bge	a4,a6,.L211
	mv	a4,a6
.L211:
	sw	a4,1260(a5)
	slli	a5,s0,3
	add	a4,a5,s0
	slli	a4,a4,2
	sub	a4,a4,s0
	slli	a4,a4,2
	add	a4,s1,a4
	li	a6,262144
	add	a4,a6,a4
	lw	a6,1264(a4)
	add	a5,a1,a3
	bge	a5,a6,.L212
	mv	a5,a6
.L212:
	sw	a5,1264(a4)
.L201:
	sw	a0,120(s1)
	sw	a1,124(s1)
	sw	a2,128(s1)
	sw	a3,132(s1)
	sw	a0,0(s2)
	sw	a1,4(s2)
	sw	a2,8(s2)
	sw	a3,12(s2)
	mv	a0,s2
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L214:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	add	a5,a4,a5
	lw	a3,1256(a5)
	li	a2,0
	mv	a0,s1
	call	mu_layout_row
	j	.L203
.L204:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,262144
	add	a5,a4,a5
	lw	a2,1252(a5)
	j	.L205
.L215:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,262144
	add	a5,a4,a5
	lw	a5,1220(a5)
	sub	a5,a5,a0
	addi	a5,a5,1
	add	a2,a2,a5
	j	.L208
.L216:
	slli	a5,s0,3
	add	a5,a5,s0
	slli	a5,a5,2
	sub	a5,a5,s0
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,262144
	add	a5,a4,a5
	lw	a5,1224(a5)
	sub	a5,a5,a1
	addi	a5,a5,1
	add	a3,a3,a5
	j	.L209
	.size	mu_layout_next, .-mu_layout_next
	.align	2
	.globl	mu_layout_begin_column
	.type	mu_layout_begin_column, @function
mu_layout_begin_column:
	addi	sp,sp,-64
	sw	ra,60(sp)
	sw	s0,56(sp)
	mv	s0,a0
	mv	a1,a0
	addi	a0,sp,24
	call	mu_layout_next
	lw	a5,24(sp)
	sw	a5,0(sp)
	lw	a5,28(sp)
	sw	a5,4(sp)
	lw	a5,32(sp)
	sw	a5,8(sp)
	lw	a5,36(sp)
	sw	a5,12(sp)
	li	a2,0
	li	a3,0
	mv	a1,sp
	mv	a0,s0
	call	push_layout
	lw	ra,60(sp)
	lw	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	mu_layout_begin_column, .-mu_layout_begin_column
	.align	2
	.globl	mu_draw_control_frame
	.type	mu_draw_control_frame, @function
mu_draw_control_frame:
	andi	a4,a4,8
	bne	a4,zero,.L224
	addi	sp,sp,-32
	sw	ra,28(sp)
	lw	a4,112(a0)
	li	a5,2
	beq	a4,a1,.L221
	lw	a5,108(a0)
	sub	a5,a5,a1
	seqz	a5,a5
.L221:
	lw	a7,0(a2)
	lw	a6,4(a2)
	lw	a1,8(a2)
	lw	a4,12(a2)
	sw	a7,0(sp)
	sw	a6,4(sp)
	sw	a1,8(sp)
	sw	a4,12(sp)
	lw	a4,8(a0)
	add	a2,a5,a3
	mv	a1,sp
	jalr	a4
	lw	ra,28(sp)
	addi	sp,sp,32
	jr	ra
.L224:
	ret
	.size	mu_draw_control_frame, .-mu_draw_control_frame
	.align	2
	.globl	mu_draw_control_text
	.type	mu_draw_control_text, @function
mu_draw_control_text:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	mv	s1,a0
	mv	s7,a1
	mv	s0,a2
	mv	s2,a3
	mv	s4,a4
	lw	s3,0(a2)
	lw	s8,8(a2)
	lw	a5,104(a0)
	lw	s6,0(a5)
	lw	a5,0(a0)
	li	a2,-1
	mv	a0,s6
	jalr	a5
	mv	s5,a0
	lw	a2,0(s0)
	lw	a3,4(s0)
	lw	a4,8(s0)
	lw	a5,12(s0)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a1,sp
	mv	a0,s1
	call	mu_push_clip_rect
	lw	s9,4(s0)
	lw	s0,12(s0)
	lw	a5,4(s1)
	mv	a0,s6
	jalr	a5
	sub	a0,s0,a0
	srli	a5,a0,31
	add	a5,a5,a0
	srai	a5,a5,1
	add	a5,a5,s9
	sw	a5,28(sp)
	andi	a5,s4,1
	beq	a5,zero,.L228
	sub	s5,s8,s5
	srli	a5,s5,31
	add	a5,a5,s5
	srai	a5,a5,1
	add	a4,a5,s3
.L229:
	sw	a4,24(sp)
	lw	a5,104(s1)
	addi	s2,s2,8
	slli	s2,s2,2
	add	a5,a5,s2
	lw	a6,4(a5)
	lw	a5,28(sp)
	li	a3,-1
	mv	a2,s7
	mv	a1,s6
	mv	a0,s1
	call	mu_draw_text
	mv	a0,s1
	call	mu_pop_clip_rect
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	addi	sp,sp,80
	jr	ra
.L228:
	andi	s4,s4,2
	beq	s4,zero,.L230
	add	s8,s3,s8
	sub	s8,s8,s5
	lw	a5,104(s1)
	lw	a4,12(a5)
	sub	a4,s8,a4
	j	.L229
.L230:
	lw	a5,104(s1)
	lw	a5,12(a5)
	add	a4,s3,a5
	j	.L229
	.size	mu_draw_control_text, .-mu_draw_control_text
	.align	2
	.globl	mu_mouse_over
	.type	mu_mouse_over, @function
mu_mouse_over:
	lw	a4,0(a1)
	li	a5,270336
	add	a5,a0,a5
	lw	a5,-900(a5)
	bgt	a4,a5,.L237
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	mv	s0,a0
	lw	a3,8(a1)
	add	a4,a4,a3
	li	a0,0
	ble	a4,a5,.L232
	lw	a4,4(a1)
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-896(a5)
	bgt	a4,a5,.L232
	lw	a3,12(a1)
	add	a4,a4,a3
	ble	a4,a5,.L240
	mv	a1,s0
	mv	a0,sp
	call	mu_get_clip_rect
	lw	a4,0(sp)
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-900(a5)
	li	a0,0
	bgt	a4,a5,.L232
	lw	a3,8(sp)
	add	a4,a4,a3
	ble	a4,a5,.L232
	lw	a4,4(sp)
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-896(a5)
	bgt	a4,a5,.L232
	lw	a3,12(sp)
	add	a4,a4,a3
	ble	a4,a5,.L244
	li	a5,262144
	add	a5,s0,a5
	lw	a5,428(a5)
	addi	a4,a5,-1
	li	a3,65536
	addi	a3,a3,107
	add	a5,a5,a3
	slli	a5,a5,2
	add	a5,s0,a5
	li	a1,-1
.L234:
	beq	a4,a1,.L251
	lw	a3,0(a5)
	lw	a2,148(s0)
	beq	a3,a2,.L245
	addi	a4,a4,-1
	addi	a5,a5,-4
	lw	a3,0(a3)
	beq	a3,zero,.L234
	li	a0,0
	j	.L235
.L251:
	li	a0,0
.L235:
	snez	a0,a0
.L232:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L245:
	li	a0,1
	j	.L235
.L237:
	li	a0,0
	ret
.L240:
	li	a0,0
	j	.L232
.L244:
	li	a0,0
	j	.L232
	.size	mu_mouse_over, .-mu_mouse_over
	.align	2
	.globl	mu_update_control
	.type	mu_update_control, @function
mu_update_control:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	mv	s0,a0
	mv	s1,a1
	mv	s2,a3
	lw	a1,0(a2)
	lw	a3,4(a2)
	lw	a4,8(a2)
	lw	a5,12(a2)
	sw	a1,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a1,sp
	call	mu_mouse_over
	lw	a5,112(s0)
	beq	a5,s1,.L263
.L253:
	andi	a4,s2,4
	bne	a4,zero,.L252
	beq	a0,zero,.L255
	li	a4,270336
	add	a4,s0,a4
	lw	a4,-868(a4)
	bne	a4,zero,.L255
	sw	s1,108(s0)
	beq	a5,s1,.L256
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-864(a5)
	beq	a5,zero,.L252
.L260:
	sw	s1,112(s0)
	li	a5,1
	sw	a5,140(s0)
	j	.L252
.L263:
	li	a4,1
	sw	a4,140(s0)
	j	.L253
.L255:
	beq	a5,s1,.L264
.L258:
	lw	a5,108(s0)
	beq	a5,s1,.L265
.L252:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L264:
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-864(a5)
	beq	a5,zero,.L256
	beq	a0,zero,.L266
.L256:
	li	a5,270336
	add	a5,s0,a5
	andi	s2,s2,256
	lw	a5,-868(a5)
	or	s2,s2,a5
	bne	s2,zero,.L258
	sw	zero,112(s0)
	li	a5,1
	sw	a5,140(s0)
	j	.L258
.L266:
	sw	zero,112(s0)
	li	a5,1
	sw	a5,140(s0)
	j	.L256
.L265:
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-864(a5)
	bne	a5,zero,.L260
	bne	a0,zero,.L252
	sw	zero,108(s0)
	j	.L252
	.size	mu_update_control, .-mu_update_control
	.align	2
	.type	header, @function
header:
	addi	sp,sp,-112
	sw	ra,108(sp)
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	mv	s0,a0
	mv	s6,a1
	mv	s8,a2
	mv	s2,a3
	mv	a0,a1
	call	strlen
	mv	a2,a0
	mv	a1,s6
	mv	a0,s0
	call	mu_get_id
	mv	s5,a0
	li	s4,270336
	addi	s4,s4,-1284
	add	s4,s0,s4
	mv	a3,a0
	li	a2,48
	mv	a1,s4
	mv	a0,s0
	call	mu_pool_get
	mv	s1,a0
	li	a5,-1
	sw	a5,28(sp)
	li	a3,0
	addi	a2,sp,28
	li	a1,1
	mv	a0,s0
	call	mu_layout_row
	li	a5,4096
	and	s2,s2,a5
	srli	s7,s1,31
	bne	s2,zero,.L269
	not	s7,s1
	srli	s7,s7,31
.L269:
	mv	s10,s7
	mv	a1,s0
	addi	a0,sp,32
	call	mu_layout_next
	lw	s3,32(sp)
	lw	s9,40(sp)
	lw	s2,44(sp)
	sw	s3,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	sw	s9,8(sp)
	sw	s2,12(sp)
	li	a3,0
	mv	a2,sp
	mv	a1,s5
	mv	a0,s0
	call	mu_update_control
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-864(a5)
	li	a5,1
	beq	a4,a5,.L279
	blt	s1,zero,.L273
.L276:
	lw	a5,144(s0)
	slli	s1,s1,3
	add	s1,s4,s1
	sw	a5,4(s1)
.L273:
	beq	s8,zero,.L274
	lw	a5,108(s0)
	beq	a5,s5,.L280
.L275:
	lw	a5,36(sp)
	sw	s3,48(sp)
	sw	a5,52(sp)
	sw	s2,56(sp)
	sw	s2,60(sp)
	sw	s3,0(sp)
	sw	a5,4(sp)
	sw	s2,8(sp)
	sw	s2,12(sp)
	lw	a5,104(s0)
	lw	a3,36(a5)
	mv	a2,sp
	addi	a1,s10,3
	mv	a0,s0
	call	mu_draw_icon
	lw	a5,104(s0)
	lw	a5,12(a5)
	sub	a5,s2,a5
	add	s3,a5,s3
	sub	a5,s9,a5
	sw	s3,0(sp)
	lw	a4,36(sp)
	sw	a4,4(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	li	a4,0
	li	a3,0
	mv	a2,sp
	mv	a1,s6
	mv	a0,s0
	call	mu_draw_control_text
	mv	a0,s7
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	addi	sp,sp,112
	jr	ra
.L279:
	lw	a5,112(s0)
	blt	s1,zero,.L271
	bne	a5,s5,.L276
	li	a0,32768
	addi	a0,a0,862
	add	a0,s1,a0
	slli	a0,a0,3
	addi	a0,a0,12
	li	a2,8
	li	a1,0
	add	a0,s0,a0
	call	memset
	j	.L273
.L271:
	bne	a5,s5,.L273
	mv	a3,s5
	li	a2,48
	mv	a1,s4
	mv	a0,s0
	call	mu_pool_init
	j	.L273
.L280:
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	lw	a5,8(s0)
	li	a2,7
	mv	a1,sp
	mv	a0,s0
	jalr	a5
	j	.L275
.L274:
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	li	a4,0
	li	a3,6
	mv	a2,sp
	mv	a1,s5
	mv	a0,s0
	call	mu_draw_control_frame
	j	.L275
	.size	header, .-header
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"!scrollbary"
	.globl	__mulsi3
	.globl	__divsi3
	.align	2
.LC21:
	.string	"!scrollbarx"
	.text
	.align	2
	.type	push_container_body, @function
push_container_body:
	addi	sp,sp,-160
	sw	ra,156(sp)
	sw	s0,152(sp)
	sw	s1,148(sp)
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	sw	s9,116(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	mv	s2,a0
	mv	s0,a1
	lw	s6,0(a2)
	lw	s5,4(a2)
	lw	s4,8(a2)
	lw	s3,12(a2)
	andi	a3,a3,32
	beq	a3,zero,.L300
.L282:
	lw	a5,104(s2)
	lw	a4,12(a5)
	neg	a5,a4
	slli	a5,a5,1
	add	a2,a4,s6
	add	a4,a4,s5
	add	a3,s4,a5
	add	a5,s3,a5
	sw	a2,16(sp)
	sw	a4,20(sp)
	sw	a3,24(sp)
	sw	a5,28(sp)
	lw	a2,48(s0)
	lw	a3,52(s0)
	addi	a1,sp,16
	mv	a0,s2
	call	push_layout
	sw	s6,24(s0)
	sw	s5,28(s0)
	sw	s4,32(s0)
	sw	s3,36(s0)
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	lw	s9,116(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
	addi	sp,sp,160
	jr	ra
.L300:
	mv	s1,a2
	lw	a5,104(a0)
	lw	s9,28(a5)
	lw	s7,12(a5)
	slli	s7,s7,1
	lw	s8,40(a1)
	add	s8,s7,s8
	lw	a5,44(a1)
	add	s7,s7,a5
	sw	s6,16(sp)
	sw	s5,20(sp)
	sw	s4,24(sp)
	sw	s3,28(sp)
	addi	a1,sp,16
	call	mu_push_clip_rect
	lw	a5,36(s0)
	ble	s7,a5,.L283
	sub	s4,s4,s9
.L283:
	lw	a5,32(s0)
	ble	s8,a5,.L284
	sub	s3,s3,s9
.L284:
	sub	s9,s7,s3
	ble	s9,zero,.L285
	bgt	s3,zero,.L301
.L285:
	sw	zero,52(s0)
.L291:
	sub	s7,s8,s4
	ble	s7,zero,.L292
	bgt	s4,zero,.L302
.L292:
	sw	zero,48(s0)
.L298:
	mv	a0,s2
	call	mu_pop_clip_rect
	j	.L282
.L301:
	li	a2,11
	lui	a1,%hi(.LC20)
	addi	a1,a1,%lo(.LC20)
	mv	a0,s2
	call	mu_get_id
	sw	s5,36(sp)
	sw	s3,44(sp)
	add	s11,s4,s6
	lw	a5,104(s2)
	lw	s10,28(a5)
	sw	s11,32(sp)
	sw	s10,40(sp)
	sw	s11,16(sp)
	sw	s5,20(sp)
	sw	s10,24(sp)
	sw	s3,28(sp)
	li	a3,0
	addi	a2,sp,16
	sw	a0,12(sp)
	mv	a1,a0
	mv	a0,s2
	call	mu_update_control
	lw	a5,112(s2)
	lw	a4,12(sp)
	beq	a4,a5,.L303
.L286:
	lw	a5,52(s0)
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,s9,.L288
	mv	a5,s9
.L288:
	sw	a5,52(s0)
	lw	a5,32(sp)
	sw	a5,16(sp)
	lw	a5,36(sp)
	sw	a5,20(sp)
	lw	a5,40(sp)
	sw	a5,24(sp)
	lw	a5,44(sp)
	sw	a5,28(sp)
	lw	a5,8(s2)
	li	a2,12
	addi	a1,sp,16
	mv	a0,s2
	jalr	a5
	sw	s11,64(sp)
	sw	s10,72(sp)
	mv	a1,s3
	mv	a0,s3
	call	__mulsi3
	mv	a1,s7
	call	__divsi3
	lw	a5,104(s2)
	lw	a5,32(a5)
	mv	s7,a0
	bge	a0,a5,.L289
	mv	s7,a5
.L289:
	lw	s10,8(s2)
	lw	a1,52(s0)
	sub	a0,s3,s7
	call	__mulsi3
	mv	a1,s9
	call	__divsi3
	add	a0,a0,s5
	sw	a0,68(sp)
	sw	s7,76(sp)
	lw	a5,64(sp)
	sw	a5,16(sp)
	sw	a0,20(sp)
	lw	a5,72(sp)
	sw	a5,24(sp)
	sw	s7,28(sp)
	li	a2,13
	addi	a1,sp,16
	mv	a0,s2
	jalr	s10
	sw	s4,8(s1)
	sw	s3,12(s1)
	lw	a4,0(s1)
	lw	a5,4(s1)
	sw	a4,16(sp)
	sw	a5,20(sp)
	sw	s4,24(sp)
	sw	s3,28(sp)
	addi	a1,sp,16
	mv	a0,s2
	call	mu_mouse_over
	beq	a0,zero,.L291
	sw	s0,156(s2)
	j	.L291
.L303:
	li	a5,270336
	add	a5,s2,a5
	lw	a4,-868(a5)
	li	a5,1
	bne	a4,a5,.L286
	li	a5,270336
	add	a5,s2,a5
	lw	a1,-880(a5)
	mv	a0,s7
	call	__mulsi3
	mv	a1,s3
	call	__divsi3
	lw	a5,52(s0)
	add	a5,a5,a0
	sw	a5,52(s0)
	j	.L286
.L302:
	li	a2,11
	lui	a1,%hi(.LC21)
	addi	a1,a1,%lo(.LC21)
	mv	a0,s2
	call	mu_get_id
	mv	s11,a0
	sw	s6,48(sp)
	sw	s4,56(sp)
	add	s10,s3,s5
	lw	a5,104(s2)
	lw	s9,28(a5)
	sw	s10,52(sp)
	sw	s9,60(sp)
	sw	s6,16(sp)
	sw	s10,20(sp)
	sw	s4,24(sp)
	sw	s9,28(sp)
	li	a3,0
	addi	a2,sp,16
	mv	a1,a0
	mv	a0,s2
	call	mu_update_control
	lw	a5,112(s2)
	beq	s11,a5,.L304
.L293:
	lw	a5,48(s0)
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,s7,.L295
	mv	a5,s7
.L295:
	sw	a5,48(s0)
	lw	a5,48(sp)
	sw	a5,16(sp)
	lw	a5,52(sp)
	sw	a5,20(sp)
	lw	a5,56(sp)
	sw	a5,24(sp)
	lw	a5,60(sp)
	sw	a5,28(sp)
	lw	a5,8(s2)
	li	a2,12
	addi	a1,sp,16
	mv	a0,s2
	jalr	a5
	sw	s10,68(sp)
	sw	s9,76(sp)
	mv	a1,s4
	mv	a0,s4
	call	__mulsi3
	mv	a1,s8
	call	__divsi3
	lw	a5,104(s2)
	lw	a5,32(a5)
	mv	s8,a0
	bge	a0,a5,.L296
	mv	s8,a5
.L296:
	lw	s9,8(s2)
	lw	a1,48(s0)
	sub	a0,s4,s8
	call	__mulsi3
	mv	a1,s7
	call	__divsi3
	add	a0,a0,s6
	sw	a0,64(sp)
	sw	s8,72(sp)
	sw	a0,16(sp)
	lw	a5,68(sp)
	sw	a5,20(sp)
	sw	s8,24(sp)
	lw	a5,76(sp)
	sw	a5,28(sp)
	li	a2,13
	addi	a1,sp,16
	mv	a0,s2
	jalr	s9
	sw	s4,8(s1)
	sw	s3,12(s1)
	lw	a4,0(s1)
	lw	a5,4(s1)
	sw	a4,16(sp)
	sw	a5,20(sp)
	sw	s4,24(sp)
	sw	s3,28(sp)
	addi	a1,sp,16
	mv	a0,s2
	call	mu_mouse_over
	beq	a0,zero,.L298
	sw	s0,156(s2)
	j	.L298
.L304:
	li	a5,270336
	add	a5,s2,a5
	lw	a4,-868(a5)
	li	a5,1
	bne	a4,a5,.L293
	li	a5,270336
	add	a5,s2,a5
	lw	a1,-884(a5)
	mv	a0,s8
	call	__mulsi3
	mv	a1,s4
	call	__divsi3
	lw	a5,48(s0)
	add	a5,a5,a0
	sw	a5,48(s0)
	j	.L293
	.size	push_container_body, .-push_container_body
	.align	2
	.globl	mu_text
	.type	mu_text, @function
mu_text:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	mv	s4,a0
	mv	s7,a1
	li	a5,-1
	sw	a5,20(sp)
	lw	a5,104(a0)
	lw	s5,0(a5)
	lw	a5,36(a5)
	sw	a5,16(sp)
	call	mu_layout_begin_column
	lw	a5,4(s4)
	mv	a0,s5
	jalr	a5
	mv	a3,a0
	addi	a2,sp,20
	li	a1,1
	mv	a0,s4
	call	mu_layout_row
	li	s8,0
	li	s2,32
	li	s1,10
	j	.L312
.L307:
	lw	a5,0(s4)
	sub	a2,s0,a1
	mv	a0,s5
	jalr	a5
	add	s3,s3,a0
	lw	a5,8(sp)
	bge	a5,s3,.L309
	bne	s6,s7,.L314
.L309:
	lw	a5,0(s4)
	li	a2,1
	mv	a1,s0
	mv	a0,s5
	jalr	a5
	add	s3,s3,a0
	addi	a1,s0,1
	lbu	a5,0(s0)
	beq	a5,zero,.L310
	beq	a5,s1,.L310
	mv	s6,s0
.L311:
	lbu	a5,0(a1)
	mv	s0,a1
	beq	a5,zero,.L307
.L306:
	beq	a5,s2,.L307
	beq	a5,s1,.L307
	addi	s0,s0,1
	lbu	a5,0(s0)
	bne	a5,zero,.L306
	j	.L307
.L314:
	mv	s0,s6
.L310:
	lw	a5,4(sp)
	lw	a4,0(sp)
	sw	a4,24(sp)
	sw	a5,28(sp)
	lw	a6,16(sp)
	sub	a3,s0,s7
	mv	a2,s7
	mv	a1,s5
	mv	a0,s4
	call	mu_draw_text
	addi	s7,s0,1
	lbu	a5,0(s0)
	beq	a5,zero,.L319
.L312:
	mv	a1,s4
	mv	a0,sp
	call	mu_layout_next
	mv	a1,s7
	mv	s6,s7
	mv	s3,s8
	j	.L311
.L319:
	mv	a0,s4
	call	mu_layout_end_column
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	addi	sp,sp,80
	jr	ra
	.size	mu_text, .-mu_text
	.align	2
	.globl	mu_label
	.type	mu_label, @function
mu_label:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	mv	s0,a0
	mv	s1,a1
	mv	a1,a0
	addi	a0,sp,16
	call	mu_layout_next
	lw	a5,16(sp)
	sw	a5,0(sp)
	lw	a5,20(sp)
	sw	a5,4(sp)
	lw	a5,24(sp)
	sw	a5,8(sp)
	lw	a5,28(sp)
	sw	a5,12(sp)
	li	a4,0
	li	a3,0
	mv	a2,sp
	mv	a1,s1
	mv	a0,s0
	call	mu_draw_control_text
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.size	mu_label, .-mu_label
	.align	2
	.globl	mu_button_ex
	.type	mu_button_ex, @function
mu_button_ex:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	mv	s0,a0
	sw	a2,28(sp)
	mv	s2,a3
	beq	a1,zero,.L323
	mv	s1,a1
	mv	a0,a1
	call	strlen
	mv	a2,a0
	mv	a1,s1
	mv	a0,s0
	call	mu_get_id
	mv	s3,a0
	mv	a1,s0
	addi	a0,sp,32
	call	mu_layout_next
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a3,s2
	mv	a2,sp
	mv	a1,s3
	mv	a0,s0
	call	mu_update_control
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-864(a5)
	li	a5,1
	beq	a4,a5,.L334
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a4,s2
	li	a3,6
	mv	a2,sp
	mv	a1,s3
	mv	a0,s0
	call	mu_draw_control_frame
	li	s4,0
.L329:
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a4,s2
	li	a3,0
	mv	a2,sp
	mv	a1,s1
	mv	a0,s0
	call	mu_draw_control_text
.L330:
	lw	a1,28(sp)
	bne	a1,zero,.L335
.L322:
	mv	a0,s4
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	addi	sp,sp,80
	jr	ra
.L323:
	li	a2,4
	addi	a1,sp,28
	call	mu_get_id
	mv	s1,a0
	mv	a1,s0
	addi	a0,sp,32
	call	mu_layout_next
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a3,s2
	mv	a2,sp
	mv	a1,s1
	mv	a0,s0
	call	mu_update_control
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-864(a5)
	li	a5,1
	beq	a4,a5,.L336
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a4,s2
	li	a3,6
	mv	a2,sp
	mv	a1,s1
	mv	a0,s0
	call	mu_draw_control_frame
	li	s4,0
	j	.L330
.L335:
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	lw	a5,104(s0)
	lw	a3,36(a5)
	mv	a2,sp
	mv	a0,s0
	call	mu_draw_icon
	j	.L322
.L336:
	lw	s4,112(s0)
	sub	s4,s4,s1
	seqz	s4,s4
	slli	s4,s4,1
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a4,s2
	li	a3,6
	mv	a2,sp
	mv	a1,s1
	mv	a0,s0
	call	mu_draw_control_frame
	j	.L330
.L334:
	lw	s4,112(s0)
	sub	s4,s4,s3
	seqz	s4,s4
	slli	s4,s4,1
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a4,s2
	li	a3,6
	mv	a2,sp
	mv	a1,s3
	mv	a0,s0
	call	mu_draw_control_frame
	j	.L329
	.size	mu_button_ex, .-mu_button_ex
	.align	2
	.globl	mu_checkbox
	.type	mu_checkbox, @function
mu_checkbox:
	addi	sp,sp,-96
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	mv	s0,a0
	mv	s5,a1
	sw	a2,28(sp)
	li	a2,4
	addi	a1,sp,28
	call	mu_get_id
	mv	s3,a0
	mv	a1,s0
	addi	a0,sp,48
	call	mu_layout_next
	lw	s1,48(sp)
	lw	s4,56(sp)
	lw	a5,52(sp)
	lw	s2,60(sp)
	sw	s1,32(sp)
	sw	a5,36(sp)
	sw	s2,40(sp)
	sw	s2,44(sp)
	sw	s1,0(sp)
	sw	a5,4(sp)
	sw	s4,8(sp)
	sw	s2,12(sp)
	li	a3,0
	mv	a2,sp
	mv	a1,s3
	mv	a0,s0
	call	mu_update_control
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-864(a5)
	li	a5,1
	li	s6,0
	beq	a4,a5,.L343
.L338:
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	li	a4,0
	li	a3,9
	mv	a2,sp
	mv	a1,s3
	mv	a0,s0
	call	mu_draw_control_frame
	lw	a5,28(sp)
	lw	a5,0(a5)
	bne	a5,zero,.L344
.L339:
	add	s1,s2,s1
	sub	s4,s4,s2
	sw	s1,0(sp)
	lw	a5,52(sp)
	sw	a5,4(sp)
	sw	s4,8(sp)
	lw	a5,60(sp)
	sw	a5,12(sp)
	li	a4,0
	li	a3,0
	mv	a2,sp
	mv	a1,s5
	mv	a0,s0
	call	mu_draw_control_text
	mv	a0,s6
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	addi	sp,sp,96
	jr	ra
.L343:
	lw	a5,112(s0)
	bne	a5,s3,.L338
	lw	a4,28(sp)
	lw	a5,0(a4)
	seqz	a5,a5
	sw	a5,0(a4)
	li	s6,4
	j	.L338
.L344:
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	lw	a5,104(s0)
	lw	a3,36(a5)
	mv	a2,sp
	li	a1,2
	mv	a0,s0
	call	mu_draw_icon
	j	.L339
	.size	mu_checkbox, .-mu_checkbox
	.align	2
	.globl	mu_textbox_raw
	.type	mu_textbox_raw, @function
mu_textbox_raw:
	addi	sp,sp,-96
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	mv	s1,a0
	mv	s4,a1
	mv	s7,a2
	mv	s2,a3
	mv	s0,a4
	mv	s3,a5
	lw	a2,0(a4)
	lw	a3,4(a4)
	lw	a4,8(a4)
	lw	a5,12(s0)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	ori	a3,s3,256
	mv	a2,sp
	mv	a1,s2
	call	mu_update_control
	lw	a5,112(s1)
	li	s5,0
	beq	a5,s2,.L360
.L346:
	lw	a2,0(s0)
	lw	a3,4(s0)
	lw	a4,8(s0)
	lw	a5,12(s0)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a4,s3
	li	a3,9
	mv	a2,sp
	mv	a1,s2
	mv	a0,s1
	call	mu_draw_control_frame
	lw	a5,112(s1)
	bne	a5,s2,.L353
	lw	a5,104(s1)
	lw	a4,36(a5)
	sw	a4,20(sp)
	lw	s7,0(a5)
	lw	a5,0(s1)
	li	a2,-1
	mv	a1,s4
	mv	a0,s7
	jalr	a5
	mv	s3,a0
	lw	a5,4(s1)
	mv	a0,s7
	jalr	a5
	mv	s6,a0
	lw	a5,104(s1)
	lw	a5,12(a5)
	lw	a4,8(s0)
	sub	a4,a4,a5
	sub	a4,a4,s3
	addi	a4,a4,-1
	ble	a4,a5,.L354
	mv	a4,a5
.L354:
	lw	a3,0(s0)
	add	s2,a4,a3
	lw	a5,12(s0)
	sub	a4,a5,s6
	srli	s8,a4,31
	add	s8,s8,a4
	srai	s8,s8,1
	lw	a4,4(s0)
	add	s8,s8,a4
	lw	a2,8(s0)
	sw	a3,0(sp)
	sw	a4,4(sp)
	sw	a2,8(sp)
	sw	a5,12(sp)
	mv	a1,sp
	mv	a0,s1
	call	mu_push_clip_rect
	lw	a6,20(sp)
	mv	a4,s2
	mv	a5,s8
	li	a3,-1
	mv	a2,s4
	mv	a1,s7
	mv	a0,s1
	call	mu_draw_text
	add	s3,s3,s2
	sw	s3,0(sp)
	sw	s8,4(sp)
	li	a5,1
	sw	a5,8(sp)
	sw	s6,12(sp)
	lw	a2,20(sp)
	mv	a1,sp
	mv	a0,s1
	call	mu_draw_rect
	mv	a0,s1
	call	mu_pop_clip_rect
.L345:
	mv	a0,s5
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	addi	sp,sp,96
	jr	ra
.L360:
	mv	a0,s4
	call	strlen
	mv	s8,a0
	mv	s6,a0
	sub	s7,s7,a0
	li	s9,270336
	addi	s9,s9,-852
	add	s9,s1,s9
	mv	a0,s9
	call	strlen
	bgt	s7,a0,.L347
	addi	s7,s7,-1
.L348:
	li	s5,0
	bgt	s7,zero,.L361
.L349:
	li	a5,270336
	add	a5,s1,a5
	lw	a5,-856(a5)
	andi	a5,a5,8
	beq	a5,zero,.L350
	ble	s6,zero,.L350
	addi	a5,s6,-1
	add	a5,s4,a5
	mv	a1,s4
	li	a2,128
	j	.L352
.L347:
	mv	a0,s9
	call	strlen
	mv	s7,a0
	j	.L348
.L361:
	mv	a2,s7
	mv	a1,s9
	add	a0,s4,s8
	call	memcpy
	add	s6,s8,s7
	add	a5,s4,s6
	sb	zero,0(a5)
	li	s5,4
	j	.L349
.L358:
	mv	a5,a4
.L352:
	mv	a3,a5
	lbu	a4,0(a5)
	andi	a4,a4,192
	bne	a4,a2,.L351
	addi	a4,a5,-1
	bne	a5,a1,.L358
.L351:
	sb	zero,0(a3)
	li	s5,4
.L350:
	li	a5,270336
	add	a5,s1,a5
	lw	a5,-856(a5)
	andi	a5,a5,16
	beq	a5,zero,.L346
	sw	zero,112(s1)
	li	a5,1
	sw	a5,140(s1)
	ori	s5,s5,2
	j	.L346
.L353:
	lw	a2,0(s0)
	lw	a3,4(s0)
	lw	a4,8(s0)
	lw	a5,12(s0)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a4,s3
	li	a3,0
	mv	a2,sp
	mv	a1,s4
	mv	a0,s1
	call	mu_draw_control_text
	j	.L345
	.size	mu_textbox_raw, .-mu_textbox_raw
	.section	.rodata.str1.4
	.align	2
.LC22:
	.string	"%d"
	.text
	.align	2
	.type	number_textbox, @function
number_textbox:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	mv	s0,a0
	mv	s3,a1
	mv	s2,a2
	mv	s1,a3
	li	a5,270336
	add	a5,a0,a5
	lw	a4,-864(a5)
	li	a5,1
	beq	a4,a5,.L369
.L363:
	lw	a5,288(s0)
	li	a0,0
	beq	a5,s1,.L370
.L362:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L369:
	li	a5,270336
	add	a5,a0,a5
	lw	a5,-860(a5)
	andi	a5,a5,1
	beq	a5,zero,.L363
	lw	a5,108(a0)
	bne	a5,a3,.L363
	sw	a3,288(s0)
	lw	a2,0(a1)
	lui	a1,%hi(.LC22)
	addi	a1,a1,%lo(.LC22)
	addi	a0,a0,160
	call	sprintf
	j	.L363
.L370:
	addi	s4,s0,160
	lw	a2,0(s2)
	lw	a3,4(s2)
	lw	a4,8(s2)
	lw	a5,12(s2)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	li	a5,0
	mv	a4,sp
	mv	a3,s1
	li	a2,127
	mv	a1,s4
	mv	a0,s0
	call	mu_textbox_raw
	andi	a0,a0,2
	bne	a0,zero,.L365
	lw	a5,112(s0)
	li	a0,1
	beq	a5,s1,.L362
.L365:
	mv	a0,s4
	call	atoi
	sw	a0,0(s3)
	sw	zero,288(s0)
	li	a0,0
	j	.L362
	.size	number_textbox, .-number_textbox
	.align	2
	.globl	mu_textbox_ex
	.type	mu_textbox_ex, @function
mu_textbox_ex:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	mv	s0,a0
	sw	a1,28(sp)
	mv	s1,a2
	mv	s3,a3
	li	a2,4
	addi	a1,sp,28
	call	mu_get_id
	mv	s2,a0
	mv	a1,s0
	addi	a0,sp,32
	call	mu_layout_next
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a5,s3
	mv	a4,sp
	mv	a3,s2
	mv	a2,s1
	lw	a1,28(sp)
	mv	a0,s0
	call	mu_textbox_raw
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	addi	sp,sp,80
	jr	ra
	.size	mu_textbox_ex, .-mu_textbox_ex
	.align	2
	.globl	mu_slider_ex
	.type	mu_slider_ex, @function
mu_slider_ex:
	addi	sp,sp,-256
	sw	ra,252(sp)
	sw	s0,248(sp)
	sw	s1,244(sp)
	sw	s2,240(sp)
	sw	s3,236(sp)
	sw	s4,232(sp)
	sw	s5,228(sp)
	sw	s6,224(sp)
	sw	s7,220(sp)
	sw	s8,216(sp)
	sw	s9,212(sp)
	sw	s10,208(sp)
	mv	s0,a0
	sw	a1,28(sp)
	mv	s5,a2
	mv	s6,a3
	mv	s4,a4
	mv	s7,a5
	mv	s3,a6
	mv	s10,a1
	lw	s1,0(a1)
	sw	s1,60(sp)
	li	a2,4
	addi	a1,sp,28
	call	mu_get_id
	mv	s2,a0
	mv	a1,s0
	addi	a0,sp,44
	call	mu_layout_next
	lw	s8,44(sp)
	lw	s9,52(sp)
	sw	s8,0(sp)
	lw	a5,48(sp)
	sw	a5,4(sp)
	sw	s9,8(sp)
	lw	a5,56(sp)
	sw	a5,12(sp)
	mv	a3,s2
	mv	a2,sp
	addi	a1,sp,60
	mv	a0,s0
	call	number_textbox
	beq	a0,zero,.L381
	li	s1,0
.L373:
	mv	a0,s1
	lw	ra,252(sp)
	lw	s0,248(sp)
	lw	s1,244(sp)
	lw	s2,240(sp)
	lw	s3,236(sp)
	lw	s4,232(sp)
	lw	s5,228(sp)
	lw	s6,224(sp)
	lw	s7,220(sp)
	lw	s8,216(sp)
	lw	s9,212(sp)
	lw	s10,208(sp)
	addi	sp,sp,256
	jr	ra
.L381:
	lw	a5,44(sp)
	sw	a5,0(sp)
	lw	a5,48(sp)
	sw	a5,4(sp)
	lw	a5,52(sp)
	sw	a5,8(sp)
	lw	a5,56(sp)
	sw	a5,12(sp)
	mv	a3,s3
	mv	a2,sp
	mv	a1,s2
	mv	a0,s0
	call	mu_update_control
	lw	a5,112(s0)
	beq	a5,s2,.L382
.L375:
	lw	s4,60(sp)
	bge	s4,s5,.L377
	mv	s4,s5
.L377:
	ble	s4,s6,.L378
	mv	s4,s6
.L378:
	sw	s4,0(s10)
	sub	s1,s4,s1
	snez	s1,s1
	slli	s1,s1,2
	lw	a5,44(sp)
	sw	a5,0(sp)
	lw	a5,48(sp)
	sw	a5,4(sp)
	lw	a5,52(sp)
	sw	a5,8(sp)
	lw	a5,56(sp)
	sw	a5,12(sp)
	mv	a4,s3
	li	a3,9
	mv	a2,sp
	mv	a1,s2
	mv	a0,s0
	call	mu_draw_control_frame
	lw	a5,104(s0)
	lw	s10,32(a5)
	sub	a1,s9,s10
	sub	a0,s4,s5
	call	__mulsi3
	sub	a1,s6,s5
	call	__divsi3
	add	a0,a0,s8
	sw	a0,0(sp)
	lw	a5,48(sp)
	sw	a5,4(sp)
	sw	s10,8(sp)
	lw	a5,56(sp)
	sw	a5,12(sp)
	mv	a4,s3
	li	a3,6
	mv	a2,sp
	mv	a1,s2
	mv	a0,s0
	call	mu_draw_control_frame
	mv	a2,s4
	mv	a1,s7
	addi	a0,sp,80
	call	sprintf
	lw	a5,44(sp)
	sw	a5,0(sp)
	lw	a5,48(sp)
	sw	a5,4(sp)
	lw	a5,52(sp)
	sw	a5,8(sp)
	lw	a5,56(sp)
	sw	a5,12(sp)
	mv	a4,s3
	li	a3,0
	mv	a2,sp
	addi	a1,sp,80
	mv	a0,s0
	call	mu_draw_control_text
	j	.L373
.L382:
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-868(a5)
	lw	a5,-864(a5)
	or	a5,a4,a5
	li	a4,1
	bne	a5,a4,.L375
	li	a5,270336
	add	a5,s0,a5
	lw	a0,-900(a5)
	sub	a1,s6,s5
	sub	a0,a0,s8
	call	__mulsi3
	mv	a1,s9
	call	__divsi3
	add	a0,a0,s5
	bne	s4,zero,.L376
	sw	a0,60(sp)
	j	.L375
.L376:
	srli	a5,s4,31
	add	a5,a5,s4
	srai	a5,a5,1
	mv	a1,s4
	add	a0,a5,a0
	call	__divsi3
	mv	a1,s4
	call	__mulsi3
	sw	a0,60(sp)
	j	.L375
	.size	mu_slider_ex, .-mu_slider_ex
	.align	2
	.globl	mu_number_ex
	.type	mu_number_ex, @function
mu_number_ex:
	addi	sp,sp,-208
	sw	ra,204(sp)
	sw	s0,200(sp)
	sw	s1,196(sp)
	sw	s2,192(sp)
	sw	s3,188(sp)
	sw	s4,184(sp)
	sw	s5,180(sp)
	sw	s6,176(sp)
	mv	s0,a0
	sw	a1,28(sp)
	mv	s2,a2
	mv	s5,a3
	mv	s3,a4
	li	a2,4
	addi	a1,sp,28
	call	mu_get_id
	mv	s1,a0
	mv	a1,s0
	addi	a0,sp,32
	call	mu_layout_next
	lw	s4,28(sp)
	lw	s6,0(s4)
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a3,s1
	mv	a2,sp
	mv	a1,s4
	mv	a0,s0
	call	number_textbox
	beq	a0,zero,.L388
	li	s2,0
.L383:
	mv	a0,s2
	lw	ra,204(sp)
	lw	s0,200(sp)
	lw	s1,196(sp)
	lw	s2,192(sp)
	lw	s3,188(sp)
	lw	s4,184(sp)
	lw	s5,180(sp)
	lw	s6,176(sp)
	addi	sp,sp,208
	jr	ra
.L388:
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a3,s3
	mv	a2,sp
	mv	a1,s1
	mv	a0,s0
	call	mu_update_control
	lw	a5,112(s0)
	beq	a5,s1,.L389
.L385:
	lw	s2,0(s4)
	sub	s2,s2,s6
	snez	s2,s2
	slli	s2,s2,2
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a4,s3
	li	a3,9
	mv	a2,sp
	mv	a1,s1
	mv	a0,s0
	call	mu_draw_control_frame
	lw	a2,0(s4)
	mv	a1,s5
	addi	a0,sp,48
	call	sprintf
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a4,s3
	li	a3,0
	mv	a2,sp
	addi	a1,sp,48
	mv	a0,s0
	call	mu_draw_control_text
	j	.L383
.L389:
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-868(a5)
	li	a5,1
	bne	a4,a5,.L385
	li	a5,270336
	add	a5,s0,a5
	lw	a1,-884(a5)
	mv	a0,s2
	call	__mulsi3
	lw	a5,0(s4)
	add	a5,a5,a0
	sw	a5,0(s4)
	j	.L385
	.size	mu_number_ex, .-mu_number_ex
	.align	2
	.globl	mu_header_ex
	.type	mu_header_ex, @function
mu_header_ex:
	addi	sp,sp,-16
	sw	ra,12(sp)
	mv	a3,a2
	li	a2,0
	call	header
	lw	ra,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_header_ex, .-mu_header_ex
	.align	2
	.globl	mu_begin_treenode_ex
	.type	mu_begin_treenode_ex, @function
mu_begin_treenode_ex:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	mv	s0,a0
	mv	a3,a2
	li	a2,1
	call	header
	mv	s1,a0
	andi	a5,a0,1
	beq	a5,zero,.L392
	li	a2,262144
	add	a1,s0,a2
	lw	a3,1208(a1)
	addi	a3,a3,-1
	slli	a5,a3,3
	add	a4,a5,a3
	slli	a4,a4,2
	sub	a4,a4,a3
	slli	a4,a4,2
	add	a4,s0,a4
	add	a4,a2,a4
	lw	a0,104(s0)
	lw	a5,20(a0)
	lw	a3,1348(a4)
	add	a5,a5,a3
	sw	a5,1348(a4)
	lw	a4,1076(a1)
	li	a5,31
	bgt	a4,a5,.L396
.L394:
	li	a4,262144
	add	a4,s0,a4
	lw	a3,1076(a4)
	li	a5,65536
	addi	a5,a5,268
	add	a5,a3,a5
	slli	a5,a5,2
	add	a5,s0,a5
	lw	a2,116(s0)
	sw	a2,8(a5)
	addi	a3,a3,1
	sw	a3,1076(a4)
.L392:
	mv	a0,s1
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L396:
	lui	a4,%hi(.LC7)
	addi	a4,a4,%lo(.LC7)
	li	a3,976
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L394
	.size	mu_begin_treenode_ex, .-mu_begin_treenode_ex
	.align	2
	.globl	mu_end_treenode
	.type	mu_end_treenode, @function
mu_end_treenode:
	addi	sp,sp,-16
	sw	ra,12(sp)
	li	a1,262144
	add	a5,a0,a1
	lw	a3,1208(a5)
	addi	a3,a3,-1
	slli	a5,a3,3
	add	a4,a5,a3
	slli	a4,a4,2
	sub	a4,a4,a3
	slli	a4,a4,2
	add	a4,a0,a4
	add	a4,a1,a4
	lw	a3,104(a0)
	lw	a5,1348(a4)
	lw	a3,20(a3)
	sub	a5,a5,a3
	sw	a5,1348(a4)
	call	mu_pop_id
	lw	ra,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_end_treenode, .-mu_end_treenode
	.section	.rodata.str1.4
	.align	2
.LC23:
	.string	"(ctx->container_stack).idx < (int) (sizeof((ctx->container_stack).items) / sizeof(*(ctx->container_stack).items))"
	.align	2
.LC24:
	.string	"(ctx->root_list).idx < (int) (sizeof((ctx->root_list).items) / sizeof(*(ctx->root_list).items))"
	.align	2
.LC25:
	.string	"!title"
	.align	2
.LC26:
	.string	"!close"
	.align	2
.LC27:
	.string	"!resize"
	.text
	.align	2
	.globl	mu_begin_window_ex
	.type	mu_begin_window_ex, @function
mu_begin_window_ex:
	addi	sp,sp,-112
	sw	ra,108(sp)
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	mv	s0,a0
	mv	s4,a1
	mv	s3,a2
	mv	s2,a3
	lw	s9,0(a2)
	lw	s8,4(a2)
	lw	s7,8(a2)
	lw	s6,12(a2)
	mv	a0,a1
	call	strlen
	mv	a2,a0
	mv	a1,s4
	mv	a0,s0
	call	mu_get_id
	mv	s5,a0
	mv	a2,s2
	mv	a1,a0
	mv	a0,s0
	call	get_container
	beq	a0,zero,.L418
	mv	s1,a0
	lw	a0,60(a0)
	beq	a0,zero,.L399
	li	a5,262144
	add	a5,s0,a5
	lw	a4,1076(a5)
	li	a5,31
	bgt	a4,a5,.L421
.L401:
	li	a4,262144
	add	a4,s0,a4
	lw	a3,1076(a4)
	li	a5,65536
	addi	a5,a5,268
	add	a5,a3,a5
	slli	a5,a5,2
	add	a5,s0,a5
	sw	s5,8(a5)
	addi	a3,a3,1
	sw	a3,1076(a4)
	lw	a5,16(s1)
	bne	a5,zero,.L402
	sw	s9,8(s1)
	sw	s8,12(s1)
	sw	s7,16(s1)
	sw	s6,20(s1)
.L402:
	li	a5,262144
	add	a5,s0,a5
	lw	a4,428(a5)
	li	a5,31
	bgt	a4,a5,.L422
.L403:
	li	a4,262144
	add	a4,s0,a4
	lw	a3,428(a4)
	li	a5,65536
	addi	a5,a5,104
	add	a5,a3,a5
	slli	a5,a5,2
	add	a5,s0,a5
	sw	s1,16(a5)
	addi	a3,a3,1
	sw	a3,428(a4)
	lw	a4,296(a4)
	li	a5,31
	bgt	a4,a5,.L423
.L404:
	li	a4,262144
	add	a4,s0,a4
	lw	a3,296(a4)
	li	a5,65536
	addi	a5,a5,72
	add	a5,a3,a5
	slli	a5,a5,2
	add	a5,s0,a5
	sw	s1,12(a5)
	addi	a3,a3,1
	sw	a3,296(a4)
	li	a2,12
	li	a1,1
	mv	a0,s0
	call	mu_push_command
	sw	zero,8(a0)
	sw	a0,0(s1)
	lw	a4,8(s1)
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-900(a5)
	bgt	a4,a5,.L405
	lw	a3,16(s1)
	add	a4,a4,a3
	ble	a4,a5,.L405
	lw	a4,12(s1)
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-896(a5)
	bgt	a4,a5,.L405
	lw	a3,20(s1)
	add	a4,a4,a3
	ble	a4,a5,.L405
	lw	a5,152(s0)
	beq	a5,zero,.L406
	lw	a4,56(s1)
	lw	a5,56(a5)
	ble	a4,a5,.L405
.L406:
	sw	s1,152(s0)
.L405:
	li	a5,262144
	add	a5,s0,a5
	lw	a4,560(a5)
	li	a5,31
	bgt	a4,a5,.L424
.L407:
	li	a3,262144
	add	a3,s0,a3
	lw	a2,560(a3)
	li	a5,16384
	addi	a5,a5,35
	add	a5,a2,a5
	slli	a5,a5,4
	add	a5,s0,a5
	lui	a4,%hi(.LANCHOR0)
	addi	a4,a4,%lo(.LANCHOR0)
	lw	a6,92(a4)
	lw	a0,96(a4)
	lw	a1,100(a4)
	lw	a4,104(a4)
	sw	a6,4(a5)
	sw	a0,8(a5)
	sw	a1,12(a5)
	sw	a4,16(a5)
	addi	a2,a2,1
	sw	a2,560(a3)
	lw	s6,8(s1)
	lw	s5,12(s1)
	lw	s8,16(s1)
	lw	s7,20(s1)
	sw	s6,48(sp)
	sw	s5,52(sp)
	sw	s8,56(sp)
	sw	s7,60(sp)
	andi	a5,s2,8
	bne	a5,zero,.L408
	lw	a5,8(s0)
	sw	s6,0(s3)
	sw	s5,4(s3)
	sw	s8,8(s3)
	sw	s7,12(s3)
	sw	s6,0(sp)
	sw	s5,4(sp)
	sw	s8,8(sp)
	sw	s7,12(sp)
	li	a2,2
	mv	a1,sp
	mv	a0,s0
	jalr	a5
.L408:
	andi	a5,s2,128
	bne	a5,zero,.L419
	lw	a5,104(s0)
	lw	s3,24(a5)
	lw	a5,8(s0)
	sw	s6,16(sp)
	sw	s5,20(sp)
	sw	s8,24(sp)
	sw	s3,28(sp)
	sw	s6,0(sp)
	sw	s5,4(sp)
	sw	s8,8(sp)
	sw	s3,12(sp)
	li	a2,3
	mv	a1,sp
	mv	a0,s0
	jalr	a5
	li	a2,6
	lui	a1,%hi(.LC25)
	addi	a1,a1,%lo(.LC25)
	mv	a0,s0
	call	mu_get_id
	mv	s9,a0
	lw	a5,16(sp)
	sw	a5,0(sp)
	lw	a5,20(sp)
	sw	a5,4(sp)
	lw	a5,24(sp)
	sw	a5,8(sp)
	lw	a5,28(sp)
	sw	a5,12(sp)
	mv	a3,s2
	mv	a2,sp
	mv	a1,a0
	mv	a0,s0
	call	mu_update_control
	lw	a5,16(sp)
	sw	a5,0(sp)
	lw	a5,20(sp)
	sw	a5,4(sp)
	lw	a5,24(sp)
	sw	a5,8(sp)
	lw	a5,28(sp)
	sw	a5,12(sp)
	mv	a4,s2
	li	a3,4
	mv	a2,sp
	mv	a1,s4
	mv	a0,s0
	call	mu_draw_control_text
	lw	a5,112(s0)
	beq	a5,s9,.L425
.L410:
	add	s9,s3,s5
	sub	s4,s7,s3
	andi	a5,s2,64
	bne	a5,zero,.L409
	li	a2,6
	lui	a1,%hi(.LC26)
	addi	a1,a1,%lo(.LC26)
	mv	a0,s0
	call	mu_get_id
	mv	s10,a0
	add	a5,s6,s8
	sub	a5,a5,s3
	sw	a5,32(sp)
	sw	s5,36(sp)
	sw	s3,40(sp)
	sw	s3,44(sp)
	sw	a5,0(sp)
	sw	s5,4(sp)
	sw	s3,8(sp)
	sw	s3,12(sp)
	lw	a5,104(s0)
	lw	a3,52(a5)
	mv	a2,sp
	li	a1,1
	mv	a0,s0
	call	mu_draw_icon
	lw	a5,32(sp)
	sw	a5,0(sp)
	lw	a5,36(sp)
	sw	a5,4(sp)
	lw	a5,40(sp)
	sw	a5,8(sp)
	lw	a5,44(sp)
	sw	a5,12(sp)
	mv	a3,s2
	mv	a2,sp
	mv	a1,s10
	mv	a0,s0
	call	mu_update_control
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-864(a5)
	li	a5,1
	bne	a4,a5,.L409
	lw	a5,112(s0)
	bne	a5,s10,.L409
	sw	zero,60(s1)
	j	.L409
.L421:
	lui	a4,%hi(.LC7)
	addi	a4,a4,%lo(.LC7)
	li	a3,1088
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L401
.L422:
	lui	a4,%hi(.LC23)
	addi	a4,a4,%lo(.LC23)
	li	a3,1053
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L403
.L423:
	lui	a4,%hi(.LC24)
	addi	a4,a4,%lo(.LC24)
	li	a3,1055
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L404
.L424:
	lui	a4,%hi(.LC11)
	addi	a4,a4,%lo(.LC11)
	li	a3,1067
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L407
.L425:
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-868(a5)
	li	a5,1
	bne	a4,a5,.L410
	li	a5,270336
	add	a5,s0,a5
	lw	a4,8(s1)
	lw	a3,-884(a5)
	add	a4,a4,a3
	sw	a4,8(s1)
	lw	a4,12(s1)
	lw	a5,-880(a5)
	add	a5,a4,a5
	sw	a5,12(s1)
	j	.L410
.L419:
	mv	s4,s7
	mv	s9,s5
.L409:
	sw	s9,52(sp)
	sw	s4,60(sp)
	lw	a5,48(sp)
	sw	a5,0(sp)
	sw	s9,4(sp)
	lw	a5,56(sp)
	sw	a5,8(sp)
	sw	s4,12(sp)
	mv	a3,s2
	mv	a2,sp
	mv	a1,s1
	mv	a0,s0
	call	push_container_body
	andi	a5,s2,16
	beq	a5,zero,.L426
.L412:
	andi	a5,s2,512
	beq	a5,zero,.L416
	li	a2,262144
	add	a5,s0,a2
	lw	a3,1208(a5)
	addi	a3,a3,-1
	slli	a5,a3,3
	add	a4,a5,a3
	slli	a4,a4,2
	sub	a4,a4,a3
	slli	a4,a4,2
	add	a4,s0,a4
	add	a4,a2,a4
	lw	a4,1224(a4)
	add	a5,a5,a3
	slli	a5,a5,2
	sub	a5,a5,a3
	slli	a5,a5,2
	add	a5,s0,a5
	add	a2,a2,a5
	lw	a5,16(s1)
	lw	a3,1220(a2)
	sub	a5,a5,a3
	lw	a3,40(s1)
	add	a5,a5,a3
	sw	a5,16(s1)
	lw	a5,20(s1)
	sub	a5,a5,a4
	lw	a4,44(s1)
	add	a5,a5,a4
	sw	a5,20(s1)
.L416:
	andi	s2,s2,1024
	beq	s2,zero,.L417
	li	a5,270336
	add	a5,s0,a5
	lw	a5,-864(a5)
	beq	a5,zero,.L417
	lw	a5,148(s0)
	beq	a5,s1,.L417
	sw	zero,60(s1)
.L417:
	lw	a2,24(s1)
	lw	a3,28(s1)
	lw	a4,32(s1)
	lw	a5,36(s1)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a1,sp
	mv	a0,s0
	call	mu_push_clip_rect
	li	a0,1
.L399:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	addi	sp,sp,112
	jr	ra
.L426:
	lw	a5,104(s0)
	lw	s3,24(a5)
	li	a2,7
	lui	a1,%hi(.LC27)
	addi	a1,a1,%lo(.LC27)
	mv	a0,s0
	call	mu_get_id
	mv	s4,a0
	add	s6,s6,s8
	sub	s6,s6,s3
	sw	s6,32(sp)
	add	s5,s5,s7
	sub	s5,s5,s3
	sw	s5,36(sp)
	sw	s3,40(sp)
	sw	s3,44(sp)
	sw	s6,0(sp)
	sw	s5,4(sp)
	sw	s3,8(sp)
	sw	s3,12(sp)
	mv	a3,s2
	mv	a2,sp
	mv	a1,a0
	mv	a0,s0
	call	mu_update_control
	lw	a5,112(s0)
	bne	a5,s4,.L412
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-868(a5)
	li	a5,1
	bne	a4,a5,.L412
	li	a4,270336
	add	a4,s0,a4
	lw	a5,16(s1)
	lw	a4,-884(a4)
	add	a5,a5,a4
	li	a4,96
	bge	a5,a4,.L414
	li	a5,96
.L414:
	sw	a5,16(s1)
	li	a4,270336
	add	a4,s0,a4
	lw	a5,20(s1)
	lw	a4,-880(a4)
	add	a5,a5,a4
	li	a4,64
	bge	a5,a4,.L415
	li	a5,64
.L415:
	sw	a5,20(s1)
	j	.L412
.L418:
	li	a0,0
	j	.L399
	.size	mu_begin_window_ex, .-mu_begin_window_ex
	.align	2
	.globl	mu_end_window
	.type	mu_end_window, @function
mu_end_window:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	mv	s0,a0
	call	mu_pop_clip_rect
	mv	a0,s0
	call	mu_get_current_container
	mv	s1,a0
	li	a2,12
	li	a1,1
	mv	a0,s0
	call	mu_push_command
	sw	zero,8(a0)
	sw	a0,4(s1)
	lw	a4,0(s1)
	addi	a5,s0,296
	lw	a3,292(s0)
	add	a5,a5,a3
	sw	a5,8(a4)
	mv	a0,s0
	call	mu_pop_clip_rect
	mv	a0,s0
	call	pop_container
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_end_window, .-mu_end_window
	.align	2
	.globl	mu_open_popup
	.type	mu_open_popup, @function
mu_open_popup:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a0
	call	mu_get_container
	sw	a0,152(s0)
	sw	a0,148(s0)
	li	a5,270336
	add	a5,s0,a5
	lw	a4,-900(a5)
	lw	a5,-896(a5)
	sw	a4,8(a0)
	sw	a5,12(a0)
	li	a5,1
	sw	a5,16(a0)
	sw	a5,20(a0)
	sw	a5,60(a0)
	lw	a5,136(s0)
	addi	a5,a5,1
	sw	a5,136(s0)
	sw	a5,56(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_open_popup, .-mu_open_popup
	.align	2
	.globl	mu_begin_popup
	.type	mu_begin_popup, @function
mu_begin_popup:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	zero,0(sp)
	sw	zero,4(sp)
	sw	zero,8(sp)
	sw	zero,12(sp)
	li	a3,4096
	addi	a3,a3,-336
	mv	a2,sp
	call	mu_begin_window_ex
	lw	ra,44(sp)
	addi	sp,sp,48
	jr	ra
	.size	mu_begin_popup, .-mu_begin_popup
	.align	2
	.globl	mu_end_popup
	.type	mu_end_popup, @function
mu_end_popup:
	addi	sp,sp,-16
	sw	ra,12(sp)
	call	mu_end_window
	lw	ra,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_end_popup, .-mu_end_popup
	.align	2
	.globl	mu_begin_panel_ex
	.type	mu_begin_panel_ex, @function
mu_begin_panel_ex:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	mv	s1,a0
	mv	s0,a1
	mv	s2,a2
	mv	a0,a1
	call	strlen
	mv	a2,a0
	mv	a1,s0
	mv	a0,s1
	call	mu_push_id
	mv	a2,s2
	lw	a1,116(s1)
	mv	a0,s1
	call	get_container
	mv	s0,a0
	mv	a1,s1
	mv	a0,sp
	call	mu_layout_next
	lw	a3,4(sp)
	lw	a4,8(sp)
	lw	a5,12(sp)
	lw	a2,0(sp)
	sw	a2,8(s0)
	sw	a3,12(s0)
	sw	a4,16(s0)
	sw	a5,20(s0)
	andi	a5,s2,8
	bne	a5,zero,.L436
	lw	a5,20(s0)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	lw	a5,8(s1)
	li	a2,5
	mv	a1,sp
	mv	a0,s1
	jalr	a5
.L436:
	li	a5,262144
	add	a5,s1,a5
	lw	a4,428(a5)
	li	a5,31
	bgt	a4,a5,.L439
.L437:
	li	a4,262144
	add	a4,s1,a4
	lw	a3,428(a4)
	li	a5,65536
	addi	a5,a5,104
	add	a5,a3,a5
	slli	a5,a5,2
	add	a5,s1,a5
	sw	s0,16(a5)
	addi	a3,a3,1
	sw	a3,428(a4)
	lw	a2,8(s0)
	lw	a3,12(s0)
	lw	a4,16(s0)
	lw	a5,20(s0)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a3,s2
	mv	a2,sp
	mv	a1,s0
	mv	a0,s1
	call	push_container_body
	lw	a2,24(s0)
	lw	a3,28(s0)
	lw	a4,32(s0)
	lw	a5,36(s0)
	sw	a2,0(sp)
	sw	a3,4(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	mv	a1,sp
	mv	a0,s1
	call	mu_push_clip_rect
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L439:
	lui	a4,%hi(.LC23)
	addi	a4,a4,%lo(.LC23)
	li	a3,1199
	lui	a2,%hi(.LC1)
	addi	a2,a2,%lo(.LC1)
	lui	a1,%hi(.LC2)
	addi	a1,a1,%lo(.LC2)
	lui	a5,%hi(stderr)
	lw	a0,%lo(stderr)(a5)
	call	fprintf
	call	abort
	j	.L437
	.size	mu_begin_panel_ex, .-mu_begin_panel_ex
	.align	2
	.globl	mu_end_panel
	.type	mu_end_panel, @function
mu_end_panel:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	mv	s0,a0
	call	mu_pop_clip_rect
	mv	a0,s0
	call	pop_container
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	mu_end_panel, .-mu_end_panel
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	default_style, @object
	.size	default_style, 92
default_style:
	.word	0
	.word	68
	.word	10
	.word	5
	.word	4
	.word	24
	.word	24
	.word	12
	.word	8
	.byte	-26
	.byte	-26
	.byte	-26
	.byte	-1
	.byte	25
	.byte	25
	.byte	25
	.byte	-1
	.byte	50
	.byte	50
	.byte	50
	.byte	-1
	.byte	25
	.byte	25
	.byte	25
	.byte	-1
	.byte	-16
	.byte	-16
	.byte	-16
	.byte	-1
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	75
	.byte	75
	.byte	75
	.byte	-1
	.byte	95
	.byte	95
	.byte	95
	.byte	-1
	.byte	115
	.byte	115
	.byte	115
	.byte	-1
	.byte	30
	.byte	30
	.byte	30
	.byte	-1
	.byte	35
	.byte	35
	.byte	35
	.byte	-1
	.byte	40
	.byte	40
	.byte	40
	.byte	-1
	.byte	43
	.byte	43
	.byte	43
	.byte	-1
	.byte	30
	.byte	30
	.byte	30
	.byte	-1
	.type	unclipped_rect, @object
	.size	unclipped_rect, 16
unclipped_rect:
	.word	0
	.word	0
	.word	16777216
	.word	16777216
	.ident	"GCC: (12.2.0-14+deb12u1+11+b2) 12.2.0"
