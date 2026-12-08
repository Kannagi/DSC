# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x8d8, fin des donnees 0x9fc

_start:
    movei zero, 0
    movei sp, 32776
    lsl sp, sp, 16
    movei a0, 0
    movei a1, 0
    movei a2, 0
    movei a3, 0
    movei a4, 0
    movei a5, 0
    movei a6, 0
    movei a7, 0
    call lr, main
    st.l a0, 0[zero]
    break 0
__dsc_write:
    lsl t1, a0, 2
    movei t2, 16399
    lsl t2, t2, 16
    add.l t1, t2, t1
    st.l a1, 0[t1]
    jump lr
__dsc_read:
    lsl t1, a0, 2
    ldu.l a0, 0[t1]
    jump lr
sum_rect:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 20
    smove t7, a0
    # rects -> t6
    add.l t6, zero, 0x800008dc
    add.l t6, t6, a0<<4
    st.l a0, 16[sp]
    smove a0, s0
    smove a1, t6
    smove t0, s0
    smove t1, t6
    movei t2, 16
.L6:
    beq t2, zero, .L7
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L6
.L7:
    ldu.l t8, 4[s0]
    ldu.l t7, 0[s0]
    adds.l t6, t7, t8
    ldu.l t8, 8[s0]
    adds.l a0, t6, t8
    ldu.l t8, 12[s0]
    adds.l a0, a0, t8
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 40
    jump lr
field_y:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    ldu.l t7, 0[sp]
    # rects -> t6
    add.l t6, zero, 0x800008dc
    add.l t6, t6, t7<<4
    ldu.l a0, 4[t6]
    add.l sp, sp, 8
    jump lr
arr_sum:
    add.l sp, sp, -24
    st.q s0, 0[sp]
    add.l t0, a0, a1<<2
    st.l a0, 8[sp]
    st.l a1, 12[sp]
    st.l a2, 16[sp]
    ldu.l r0, 0[t0]
    add.l t0, a0, a2<<2
    ldu.l fp, 0[t0]
    adds.l a0, r0, fp
    ldu.l r0, 8[sp]
    add.l t0, r0, a1<<2
    ldu.l t7, 4[t0]
    adds.l a0, a0, t7
    ldu.q s0, 0[sp]
    add.l sp, sp, 24
    jump lr
load_idx:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    ldu.l t7, 0[sp]
    # gidx -> t0
    add.l t0, zero, 0x800008d8
    ldu.l t6, 0[t0]
    add.l t0, t7, t6<<2
    ldu.l a0, 0[t0]
    add.l sp, sp, 8
    jump lr
fib:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 32
    add.l s1, sp, 36
    smove t6, a0
    movei t1, 2
    st.l a0, 36[sp]
    bge a0, t1, .L23
    bra .L20
.L23:
    bra .L21
.L20:
    ldu.l t6, 0[s1]
    st.l t6, 0[s0]
    bra .L22
.L21:
    ldu.l t6, 0[s1]
    add.l a0, t6, -1
    call lr, fib
    ldu.l t6, 0[s1]
    smove s2, a0
    add.l a0, t6, -2
    call lr, fib
    adds.l t6, s2, a0
    st.l t6, 0[s0]
.L22:
    ldu.l a0, 0[s0]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 40
    jump lr
copy_ints:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    add.l t6, sp, 24
    add.l t7, sp, 28
    add.l t8, sp, 32
    add.l r0, sp, 36
    st.l a0, 24[sp]
    st.l a1, 28[sp]
    st.l a2, 32[sp]
    st.l zero, 36[sp]
.L27:
    ldu.l s0, 0[t8]
    ldu.l fp, 0[r0]
    bge fp, s0, .L31
    bra .L28
.L31:
    bra .L25
.L28:
    ldu.l s1, 0[r0]
    ldu.l s0, 0[r0]
    ldu.l fp, 0[t7]
    add.l t0, fp, s0<<2
    ldu.l s0, 0[t6]
    ldu.l fp, 0[t0]
    lsl t1, s1, 2
    add.l s2, s0, s1<<2
    st.l fp, 0[s2]
    ldu.l fp, 0[r0]
    add.l s0, fp, 1
    st.l s0, 0[r0]
    bra .L27
.L25:
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 40
    jump lr
checksum:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    add.l t6, sp, 24
    add.l t7, sp, 28
    add.l t8, sp, 32
    add.l r0, sp, 36
    st.l a0, 24[sp]
    st.l a1, 28[sp]
    st.l zero, 32[sp]
    st.l zero, 36[sp]
.L35:
    ldu.l s0, 0[t7]
    ldu.l fp, 0[r0]
    bge fp, s0, .L39
    bra .L36
.L39:
    bra .L38
.L36:
    ldu.l fp, 0[t8]
    lsl s0, fp, 5
    ldu.l fp, 0[t8]
    subs.l s1, s0, fp
    ldu.l s0, 0[r0]
    ldu.l fp, 0[t6]
    smove t1, s0
    adds.l t0, fp, s0
    ldu.b fp, 0[t0]
    movei t0, 255
    and fp, fp, t0
    and s0, fp, t0
    adds.l fp, s1, s0
    st.l fp, 0[t8]
    ldu.l fp, 0[r0]
    add.l s0, fp, 1
    st.l s0, 0[r0]
    bra .L35
.L38:
    ldu.l a0, 0[t8]
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 40
    jump lr
main:
    add.l sp, sp, -104
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    add.l s0, sp, 40
    add.l s1, sp, 72
    smove a0, s0
    smove t0, s0
    # __const.main.a -> t1
    add.l t1, zero, 0x800009dc
    movei t2, 32
.L43:
    beq t2, zero, .L44
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L43
.L44:
    smove a0, s1
    smove a1, s0
    movei a2, 8
    call lr, copy_ints
    movei a0, 2
    call lr, sum_rect
    smove s2, a0
    movei a0, 3
    call lr, field_y
    adds.l s3, s2, a0
    smove a0, s0
    movei a1, 1
    movei a2, 3
    call lr, arr_sum
    adds.l s2, s3, a0
    add.l a0, s0, 16
    call lr, load_idx
    adds.l s3, s2, a0
    movei a0, 6
    call lr, fib
    adds.l s2, s3, a0
    smove a0, s0
    movei a1, 8
    call lr, checksum
    ldu.l t8, 0[s1]
    adds.l a0, s2, a0
    adds.l a0, a0, t8
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 104
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
gidx:    # 0x8d8
    .data.b 0xfe, 0xff, 0xff, 0xff
rects:    # 0x8dc
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
__const.main.a:    # 0x9dc
    .data.b 0x01, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00
    .data.b 0x05, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x07, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00
