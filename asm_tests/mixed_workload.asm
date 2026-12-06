# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0xc20, fin des donnees 0xc54

_start:
    movei zero, 0
    movei sp, 32776
    movei t4, 16
    lsl sp, sp, t4
    smove fp, sp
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
    movei t0, 2
    lsl t1, a0, t0
    movei t2, 16399
    movei t4, 16
    lsl t2, t2, t4
    add.l t1, t2, t1
    st.l a1, 0[t1]
    jump lr
__dsc_read:
    movei t0, 2
    lsl t1, a0, t0
    ldu.l a0, 0[t1]
    jump lr
fill:
    add.l sp, sp, -64
    st.l s0, 0[sp]
    st.l s1, 4[sp]
    st.l s2, 8[sp]
    st.l s3, 12[sp]
    st.l s4, 16[sp]
    st.l s5, 20[sp]
    st.l s6, 24[sp]
    st.l s7, 28[sp]
    st.l s8, 32[sp]
    st.l s9, 36[sp]
    smove t7, a0
    smove t6, a1
    bge zero, a1, .L12
    bra .L6
.L12:
    movei a0, 0
    bra .L4
.L6:
    and t8, t6, 1
    movei t1, 1
    bne t6, t1, .L7
    movei s2, 0
    movei t6, 0
    bra .L9
.L7:
    and s0, t6, -2
    movei t6, 0
    movei s2, 0
    bra .L11
.L8:
    bne t8, zero, .L14
    smove a0, s1
    bra .L4
.L14:
    smove s2, s1
    smove t6, s0
.L9:
    # seed -> t0
    movei t0, (seed) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (seed) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    adds.l s4, s3, t6
    movei t0, 3
    lsl t1, t6, t0
    adds.l s3, t7, t1
    st.l s4, 0[s3]
    or s3, t6, 1
    add.l s5, t6, 2
    mulu s3, s5
    getmd P, s6
    lsl t1, t6, t0
    adds.l s3, t7, t1
    add.l s3, s3, 4
    st.l s6, 0[s3]
    adds.l a0, s6, s2
    adds.l a0, a0, s4
    bra .L4
.L11:
    # seed -> t0
    movei t0, (seed) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (seed) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    adds.l s4, s3, t6
    movei t0, 3
    lsl t1, t6, t0
    adds.l s3, t7, t1
    st.l s4, 0[s3]
    or s3, t6, 1
    add.l s5, t6, 2
    mulu s3, s5
    getmd P, s6
    lsl t1, t6, t0
    adds.l s7, t7, t1
    add.l s7, s7, 4
    st.l s6, 0[s7]
    adds.l s7, s6, s2
    # seed -> t0
    movei t0, (seed) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (seed) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s6, 0[t0]
    adds.l s8, s6, s3
    movei t0, 3
    lsl t1, s3, t0
    adds.l s6, t7, t1
    st.l s8, 0[s6]
    add.l s6, t6, 3
    mulu s5, s6
    getmd P, s9
    lsl t1, s3, t0
    adds.l s6, t7, t1
    add.l s6, s6, 4
    st.l s9, 0[s6]
    adds.l s3, s7, s9
    adds.l s6, s3, s4
    adds.l s1, s6, s8
    bne s5, s0, .L15
    bra .L8
.L15:
    smove t6, s5
    smove s2, s1
    bra .L11
.L4:
    ldu.l s0, 0[sp]
    ldu.l s1, 4[sp]
    ldu.l s2, 8[sp]
    ldu.l s3, 12[sp]
    ldu.l s4, 16[sp]
    ldu.l s5, 20[sp]
    ldu.l s6, 24[sp]
    ldu.l s7, 28[sp]
    ldu.l s8, 32[sp]
    ldu.l s9, 36[sp]
    add.l sp, sp, 64
    jump lr
fib:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    st.l s3, 16[sp]
    smove s0, a0
    movei t1, 2
    bge a0, t1, .L21
    movei t7, 0
    smove s3, s0
    bra .L20
.L21:
    smove s1, s0
    movei s2, 0
.L19:
    add.l a0, s1, -1
    call lr, fib
    smove t7, a0
    add.l t6, s1, -2
    adds.l t8, a0, s2
    movei t1, 4
    bgeu s1, t1, .L22
    smove t7, t8
    smove s3, t6
    bra .L20
.L22:
    smove s1, t6
    smove s2, t8
    bra .L19
.L20:
    adds.l a0, s3, t7
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    ldu.l s3, 16[sp]
    add.l sp, sp, 40
    jump lr
classify:
    add.l sp, sp, -8
    smove t6, a0
    movei t1, 4
    bgeu a0, t1, .L28
    bra .L26
.L28:
    movei a0, 7
    bra .L24
.L26:
    # switch.table.classify -> a0
    movei a0, (switch.table.classify) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (switch.table.classify) & 0xFFFF
    adds.l a0, a0, t5
    movei t0, 2
    lsl t1, t6, t0
    adds.l a0, a0, t1
    ldu.l a0, 0[a0]
.L24:
    add.l sp, sp, 8
    jump lr
main:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    st.l s3, 16[sp]
    st.l s4, 20[sp]
    st.l s5, 24[sp]
    st.l s6, 28[sp]
    st.l s7, 32[sp]
    st.l s8, 36[sp]
    add.l s0, sp, 40
    smove s1, s0
    smove a0, s0
    movei a1, 4
    call lr, fill
    smove s2, a0
    movei a0, 1
    smove a1, s2
    call lr, __dsc_write
    ldu.l a1, 16[s0]
    movei a0, 2
    call lr, __dsc_write
    ldu.l a1, 20[s0]
    movei a0, 3
    call lr, __dsc_write
    movei a0, 7
    call lr, fib
    smove s0, a0
    movei a0, 4
    smove a1, s0
    call lr, __dsc_write
    movei a0, 0
    call lr, classify
    smove s3, a0
    # table -> t1
    movei t1, (table) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (table) & 0xFFFF
    adds.l t1, t1, t5
    st.l a0, 0[t1]
    movei a0, 1
    call lr, classify
    smove s4, a0
    add.l s5, a0, 1
    # table + 4 -> t1
    movei t1, (table + 4) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (table + 4) & 0xFFFF
    adds.l t1, t1, t5
    st.l s5, 0[t1]
    movei a0, 2
    call lr, classify
    smove s6, a0
    add.l s7, a0, 2
    # table + 8 -> t1
    movei t1, (table + 8) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (table + 8) & 0xFFFF
    adds.l t1, t1, t5
    st.l s7, 0[t1]
    movei a0, 3
    call lr, classify
    add.l t7, a0, 3
    # table + 12 -> t1
    movei t1, (table + 12) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (table + 12) & 0xFFFF
    adds.l t1, t1, t5
    st.l t7, 0[t1]
    add.l t8, s3, 4
    # table + 16 -> t1
    movei t1, (table + 16) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (table + 16) & 0xFFFF
    adds.l t1, t1, t5
    st.l t8, 0[t1]
    add.l s8, s4, 5
    # table + 20 -> t1
    movei t1, (table + 20) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (table + 20) & 0xFFFF
    adds.l t1, t1, t5
    st.l s8, 0[t1]
    add.l s4, s6, 6
    # table + 24 -> t1
    movei t1, (table + 24) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (table + 24) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    add.l s6, a0, 7
    # table + 28 -> t1
    movei t1, (table + 28) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (table + 28) & 0xFFFF
    adds.l t1, t1, t5
    st.l s6, 0[t1]
    adds.l t6, t8, s3
    adds.l t8, t6, s5
    adds.l t6, t8, s8
    adds.l t8, t6, s7
    adds.l t6, t8, s4
    adds.l t8, t6, t7
    adds.l s3, t8, s6
    movei a0, 5
    smove a1, s3
    call lr, __dsc_write
    # seed -> t0
    movei t0, (seed) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (seed) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 24
    lsl t7, t6, t1
    movei t1, 16640
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 0
    adds.l t6, t7, t1
    movei t1, 24
    lsr t7, t6, t1
    slts t3, t6, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t7, t7, t3
    movei t1, 16
    lsl t6, s2, t1
    movei t1, 300
    movei t4, 16
    lsl t1, t1, t4
    adds.l t8, t6, t1
    movei t1, 16
    lsr t6, t8, t1
    slts t3, t8, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    adds.l a1, t7, t6
    movei a0, 6
    call lr, __dsc_write
    adds.l t6, s0, s2
    adds.l s0, t6, s3
    smove a0, s0
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    ldu.l s3, 16[sp]
    ldu.l s4, 20[sp]
    ldu.l s5, 24[sp]
    ldu.l s6, 28[sp]
    ldu.l s7, 32[sp]
    ldu.l s8, 36[sp]
    add.l sp, sp, 72
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
seed:    # 0xc20
    .data.b 0x03, 0x00, 0x00, 0x00
table:    # 0xc24
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
switch.table.classify:    # 0xc44
    .data.b 0x01, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00
