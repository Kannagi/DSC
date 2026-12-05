# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x598, fin des donnees 0x5a4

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
    add.l sp, sp, -136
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
    st.l s10, 40[sp]
    # N -> t0
    movei t0, (N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    bge zero, t6, .L9
    movei s10, 0
    movei t7, 0
    movei s5, 5
    movei s6, 4
    movei s7, 3
    movei s8, 2
    movei s9, 1
    bra .L8
.L9:
    movei a0, 15
    bra .L4
.L6:
    adds.l t7, t8, s1
    adds.l s5, t7, s0
    adds.l t7, s5, s2
    adds.l a0, t7, s3
    adds.l a0, a0, s4
    bra .L4
.L8:
    and t2, t7, 1
    st.l t2, 76[sp]
    # V -> t2
    movei t2, (V) >> 16
    movei t4, 16
    lsl t2, t2, t4
    adds.l t2, t2, zero
    movei t5, (V) & 0xFFFF
    adds.l t2, t2, t5
    ldu.l t1, 76[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t2, t2, t1
    st.l t2, 80[sp]
    ldu.l t1, 0[t2]
    st.l t1, 84[sp]
    mulu t1, t7
    getmd P, t2
    st.l t2, 88[sp]
    adds.l s4, t2, s10
    add.l t2, t7, 1
    st.l t2, 92[sp]
    smove t0, t1
    mulu t0, t2
    getmd P, t2
    st.l t2, 96[sp]
    adds.l s1, t2, s9
    add.l t2, t7, 2
    st.l t2, 100[sp]
    ldu.l t0, 84[sp]
    mulu t0, t2
    getmd P, t2
    st.l t2, 104[sp]
    adds.l t8, t2, s8
    add.l t2, t7, 3
    st.l t2, 108[sp]
    ldu.l t0, 84[sp]
    mulu t0, t2
    getmd P, t2
    st.l t2, 112[sp]
    adds.l s0, t2, s7
    add.l t2, t7, 4
    st.l t2, 116[sp]
    ldu.l t0, 84[sp]
    mulu t0, t2
    getmd P, t2
    st.l t2, 120[sp]
    adds.l s2, t2, s6
    add.l t2, t7, 5
    st.l t2, 124[sp]
    ldu.l t0, 84[sp]
    smove t1, t2
    mulu t0, t2
    getmd P, t2
    st.l t2, 128[sp]
    adds.l s3, t2, s5
    ldu.l t0, 92[sp]
    bne t0, t6, .L10
    bra .L6
.L10:
    smove s10, s4
    ldu.l t7, 92[sp]
    smove s5, s3
    smove s6, s2
    smove s7, s0
    smove s8, t8
    smove s9, s1
    bra .L8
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
    ldu.l s10, 40[sp]
    add.l sp, sp, 136
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
N:    # 0x598
    .data.b 0x0a, 0x00, 0x00, 0x00
V:    # 0x59c
    .data.b 0x01, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
