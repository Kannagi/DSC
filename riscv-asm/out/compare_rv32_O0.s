	.file	"compare.c"
	.option nopic
	.attribute arch, "rv32i2p1"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.globl	rects
	.bss
	.align	2
	.type	rects, @object
	.size	rects, 256
rects:
	.zero	256
	.globl	gidx
	.section	.sdata,"aw"
	.align	2
	.type	gidx, @object
	.size	gidx, 4
gidx:
	.word	-2
	.text
	.align	2
	.globl	sum_rect
	.type	sum_rect, @function
sum_rect:
	addi	sp,sp,-48
	sw	s0,44(sp)
	addi	s0,sp,48
	sw	a0,-36(s0)
	lui	a5,%hi(rects)
	addi	a4,a5,%lo(rects)
	lw	a5,-36(s0)
	slli	a5,a5,4
	add	a5,a4,a5
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a4,8(a5)
	lw	a5,12(a5)
	sw	a2,-32(s0)
	sw	a3,-28(s0)
	sw	a4,-24(s0)
	sw	a5,-20(s0)
	lw	a4,-32(s0)
	lw	a5,-28(s0)
	add	a4,a4,a5
	lw	a5,-24(s0)
	add	a4,a4,a5
	lw	a5,-20(s0)
	add	a5,a4,a5
	mv	a0,a5
	lw	s0,44(sp)
	addi	sp,sp,48
	jr	ra
	.size	sum_rect, .-sum_rect
	.align	2
	.globl	field_y
	.type	field_y, @function
field_y:
	addi	sp,sp,-32
	sw	s0,28(sp)
	addi	s0,sp,32
	sw	a0,-20(s0)
	lui	a5,%hi(rects)
	addi	a4,a5,%lo(rects)
	lw	a5,-20(s0)
	slli	a5,a5,4
	add	a5,a4,a5
	lw	a5,4(a5)
	mv	a0,a5
	lw	s0,28(sp)
	addi	sp,sp,32
	jr	ra
	.size	field_y, .-field_y
	.align	2
	.globl	arr_sum
	.type	arr_sum, @function
arr_sum:
	addi	sp,sp,-32
	sw	s0,28(sp)
	addi	s0,sp,32
	sw	a0,-20(s0)
	sw	a1,-24(s0)
	sw	a2,-28(s0)
	lw	a5,-24(s0)
	slli	a5,a5,2
	lw	a4,-20(s0)
	add	a5,a4,a5
	lw	a4,0(a5)
	lw	a5,-28(s0)
	slli	a5,a5,2
	lw	a3,-20(s0)
	add	a5,a3,a5
	lw	a5,0(a5)
	add	a4,a4,a5
	lw	a5,-24(s0)
	addi	a5,a5,1
	slli	a5,a5,2
	lw	a3,-20(s0)
	add	a5,a3,a5
	lw	a5,0(a5)
	add	a5,a4,a5
	mv	a0,a5
	lw	s0,28(sp)
	addi	sp,sp,32
	jr	ra
	.size	arr_sum, .-arr_sum
	.align	2
	.globl	load_idx
	.type	load_idx, @function
load_idx:
	addi	sp,sp,-32
	sw	s0,28(sp)
	addi	s0,sp,32
	sw	a0,-20(s0)
	lui	a5,%hi(gidx)
	lw	a5,%lo(gidx)(a5)
	slli	a5,a5,2
	lw	a4,-20(s0)
	add	a5,a4,a5
	lw	a5,0(a5)
	mv	a0,a5
	lw	s0,28(sp)
	addi	sp,sp,32
	jr	ra
	.size	load_idx, .-load_idx
	.align	2
	.globl	fib
	.type	fib, @function
fib:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	a0,-20(s0)
	lw	a4,-20(s0)
	li	a5,1
	bgt	a4,a5,.L10
	lw	a5,-20(s0)
	j	.L11
.L10:
	lw	a5,-20(s0)
	addi	a5,a5,-1
	mv	a0,a5
	call	fib
	mv	s1,a0
	lw	a5,-20(s0)
	addi	a5,a5,-2
	mv	a0,a5
	call	fib
	mv	a5,a0
	add	a5,s1,a5
.L11:
	mv	a0,a5
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	fib, .-fib
	.align	2
	.globl	copy_ints
	.type	copy_ints, @function
copy_ints:
	addi	sp,sp,-48
	sw	s0,44(sp)
	addi	s0,sp,48
	sw	a0,-36(s0)
	sw	a1,-40(s0)
	sw	a2,-44(s0)
	sw	zero,-20(s0)
	j	.L13
.L14:
	lw	a5,-20(s0)
	slli	a5,a5,2
	lw	a4,-40(s0)
	add	a4,a4,a5
	lw	a5,-20(s0)
	slli	a5,a5,2
	lw	a3,-36(s0)
	add	a5,a3,a5
	lw	a4,0(a4)
	sw	a4,0(a5)
	lw	a5,-20(s0)
	addi	a5,a5,1
	sw	a5,-20(s0)
.L13:
	lw	a4,-20(s0)
	lw	a5,-44(s0)
	blt	a4,a5,.L14
	nop
	nop
	lw	s0,44(sp)
	addi	sp,sp,48
	jr	ra
	.size	copy_ints, .-copy_ints
	.align	2
	.globl	checksum
	.type	checksum, @function
checksum:
	addi	sp,sp,-48
	sw	s0,44(sp)
	addi	s0,sp,48
	sw	a0,-36(s0)
	sw	a1,-40(s0)
	sw	zero,-20(s0)
	sw	zero,-24(s0)
	j	.L16
.L17:
	lw	a5,-20(s0)
	slli	a4,a5,5
	lw	a5,-20(s0)
	sub	a5,a4,a5
	lw	a4,-24(s0)
	lw	a3,-36(s0)
	add	a4,a3,a4
	lbu	a4,0(a4)
	add	a5,a5,a4
	sw	a5,-20(s0)
	lw	a5,-24(s0)
	addi	a5,a5,1
	sw	a5,-24(s0)
.L16:
	lw	a4,-24(s0)
	lw	a5,-40(s0)
	blt	a4,a5,.L17
	lw	a5,-20(s0)
	mv	a0,a5
	lw	s0,44(sp)
	addi	sp,sp,48
	jr	ra
	.size	checksum, .-checksum
	.section	.rodata
	.align	2
.LC0:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.text
	.align	2
	.globl	main
	.type	main, @function
main:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	addi	s0,sp,80
	lui	a5,%hi(.LC0)
	addi	a5,a5,%lo(.LC0)
	lw	a7,0(a5)
	lw	a6,4(a5)
	lw	a0,8(a5)
	lw	a1,12(a5)
	lw	a2,16(a5)
	lw	a3,20(a5)
	lw	a4,24(a5)
	lw	a5,28(a5)
	sw	a7,-48(s0)
	sw	a6,-44(s0)
	sw	a0,-40(s0)
	sw	a1,-36(s0)
	sw	a2,-32(s0)
	sw	a3,-28(s0)
	sw	a4,-24(s0)
	sw	a5,-20(s0)
	addi	a4,s0,-48
	addi	a5,s0,-80
	li	a2,8
	mv	a1,a4
	mv	a0,a5
	call	copy_ints
	li	a0,2
	call	sum_rect
	mv	s1,a0
	li	a0,3
	call	field_y
	mv	a5,a0
	add	s1,s1,a5
	addi	a5,s0,-48
	li	a2,3
	li	a1,1
	mv	a0,a5
	call	arr_sum
	mv	a5,a0
	add	s1,s1,a5
	addi	a5,s0,-48
	addi	a5,a5,16
	mv	a0,a5
	call	load_idx
	mv	a5,a0
	add	s1,s1,a5
	li	a0,6
	call	fib
	mv	a5,a0
	add	s1,s1,a5
	addi	a5,s0,-48
	li	a1,8
	mv	a0,a5
	call	checksum
	mv	a5,a0
	add	a4,s1,a5
	lw	a5,-80(s0)
	add	a5,a4,a5
	mv	a0,a5
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	addi	sp,sp,80
	jr	ra
	.size	main, .-main
	.ident	"GCC: (12.2.0-14+deb12u1+11+b2) 12.2.0"
