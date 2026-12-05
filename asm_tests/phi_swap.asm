# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x3f0, fin des donnees 0x3f4

_start:
    movei zero, 0
    movei sp, 32776
    movei t4, 16
    lsl sp, sp, t4
    movei t5, 0
    adds.l sp, sp, t5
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
    movei t5, 0
    adds.l t2, t2, t5
    add.l t1, t2, t1
    st.l a1, 0[t1]
    jump lr
__dsc_read:
    movei t0, 2
    lsl t1, a0, t0
    ldu.l a0, 0[t1]
    jump lr
main:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    st.l s3, 16[sp]
    # N -> t0
    movei t0, (N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    smove t0, a0
    movei t1, 0
    slts t2, a0, t1
    smove t3, a0
    cmove.ne t3, t2, t1
    cmove t3, t2, a0
    smove t7, t3
    add.l t6, t3, 1
    and t8, t6, 7
    movei t1, 7
    bgeu t3, t1, .L6
    bra .L8
.L6:
    and t7, t6, -8
    movei t6, 0
.L7:
    add.l s0, t6, 8
    bne s0, t7, .L12
    bra .L8
.L12:
    smove t6, s0
    bra .L7
.L8:
    bne t8, zero, .L13
    movei s3, 1
    movei s2, 2
    bra .L10
.L13:
    movei t6, 2
    movei s0, 1
    movei t7, 0
.L9:
    add.l s1, t7, 1
    bne s1, t8, .L14
    smove s3, t6
    smove s2, s0
    bra .L10
.L14:
    st.l t6, 28[sp]
    smove t6, s0
    ldu.l t0, 28[sp]
    smove s0, t0
    smove t0, s1
    smove t7, s1
    bra .L9
.L10:
    movei t1, 10
    mulu s2, t1
    getmd P, a0
    adds.l a0, a0, s3
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    ldu.l s3, 16[sp]
    add.l sp, sp, 48
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
N:    # 0x3f0
    .data.b 0x03, 0x00, 0x00, 0x00
