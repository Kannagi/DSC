	.file	"compare.c"
	.option nopic
	.attribute arch, "rv32i2p1"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	2
	.globl	sum_rect
	.type	sum_rect, @function
sum_rect:
	slli	a0,a0,4
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	add	a5,a5,a0
	lw	a4,0(a5)
	lw	a3,4(a5)
	add	a4,a4,a3
	lw	a3,8(a5)
	add	a4,a4,a3
	lw	a0,12(a5)
	add	a0,a4,a0
	ret
	.size	sum_rect, .-sum_rect
	.align	2
	.globl	field_y
	.type	field_y, @function
field_y:
	slli	a0,a0,4
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	add	a5,a5,a0
	lw	a0,4(a5)
	ret
	.size	field_y, .-field_y
	.align	2
	.globl	arr_sum
	.type	arr_sum, @function
arr_sum:
	slli	a1,a1,2
	slli	a2,a2,2
	add	a2,a0,a2
	add	a0,a0,a1
	lw	a5,0(a2)
	lw	a4,0(a0)
	add	a5,a5,a4
	lw	a0,4(a0)
	add	a0,a5,a0
	ret
	.size	arr_sum, .-arr_sum
	.align	2
	.globl	load_idx
	.type	load_idx, @function
load_idx:
	lui	a5,%hi(gidx)
	lw	a5,%lo(gidx)(a5)
	slli	a5,a5,2
	add	a0,a0,a5
	lw	a0,0(a0)
	ret
	.size	load_idx, .-load_idx
	.align	2
	.globl	fib
	.type	fib, @function
fib:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	mv	s0,a0
	li	a5,1
	ble	a0,a5,.L5
	addi	a0,a0,-1
	call	fib
	mv	s1,a0
	addi	a0,s0,-2
	call	fib
	add	a0,s1,a0
.L5:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	fib, .-fib
	.align	2
	.globl	copy_ints
	.type	copy_ints, @function
copy_ints:
	ble	a2,zero,.L9
	mv	a5,a1
	slli	a2,a2,2
	add	a1,a1,a2
.L11:
	lw	a4,0(a5)
	sw	a4,0(a0)
	addi	a5,a5,4
	addi	a0,a0,4
	bne	a5,a1,.L11
.L9:
	ret
	.size	copy_ints, .-copy_ints
	.align	2
	.globl	checksum
	.type	checksum, @function
checksum:
	ble	a1,zero,.L16
	mv	a5,a0
	add	a3,a0,a1
	li	a0,0
.L15:
	slli	a4,a0,5
	sub	a0,a4,a0
	lbu	a4,0(a5)
	add	a0,a4,a0
	addi	a5,a5,1
	bne	a5,a3,.L15
	ret
.L16:
	li	a0,0
	ret
	.size	checksum, .-checksum
	.align	2
	.globl	main
	.type	main, @function
main:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a7,0(a5)
	lw	a6,4(a5)
	lw	a0,8(a5)
	lw	a1,12(a5)
	lw	a2,16(a5)
	lw	a3,20(a5)
	lw	a4,24(a5)
	lw	a5,28(a5)
	sw	a7,32(sp)
	sw	a6,36(sp)
	sw	a0,40(sp)
	sw	a1,44(sp)
	sw	a2,48(sp)
	sw	a3,52(sp)
	sw	a4,56(sp)
	sw	a5,60(sp)
	li	a2,8
	addi	a1,sp,32
	mv	a0,sp
	call	copy_ints
	li	a0,2
	call	sum_rect
	mv	s0,a0
	li	a0,3
	call	field_y
	add	s0,s0,a0
	li	a2,3
	li	a1,1
	addi	a0,sp,32
	call	arr_sum
	add	s0,s0,a0
	addi	a0,sp,48
	call	load_idx
	add	s0,s0,a0
	li	a0,6
	call	fib
	add	s0,s0,a0
	li	a1,8
	addi	a0,sp,32
	call	checksum
	add	s0,s0,a0
	lw	a0,0(sp)
	add	a0,s0,a0
	lw	ra,76(sp)
	lw	s0,72(sp)
	addi	sp,sp,80
	jr	ra
	.size	main, .-main
	.globl	gidx
	.globl	rects
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
.LC0:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	rects, @object
	.size	rects, 256
rects:
	.zero	256
	.section	.sdata,"aw"
	.align	2
	.type	gidx, @object
	.size	gidx, 4
gidx:
	.word	-2
	.ident	"GCC: (12.2.0-14+deb12u1+11+b2) 12.2.0"
