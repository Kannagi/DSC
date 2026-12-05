# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x3c0, fin des donnees 0x3c4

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
g:
    smove t6, a0
    # S -> t1
    movei t1, (S) >> 16
    movei t4, 16
    lsl t1, t1, t4
    adds.l t1, t1, zero
    movei t5, (S) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    movei t1, 100
    mulu t6, t1
    getmd P, a0
    add.l a0, a0, 7
    jump lr
h:
    add.l sp, sp, -8
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    smove s0, a0
    smove a0, s0
    call lr, g
    adds.l a0, a0, s0
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    add.l sp, sp, 8
    jump lr
f:
    add.l sp, sp, -8
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    smove s0, a0
    smove a0, s0
    call lr, h
    adds.l a0, a0, s0
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    add.l sp, sp, 8
    jump lr
main:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    add.l s0, sp, 16
    smove s1, s0
    movei t0, 3
    st.l t0, 0[s0]
    smove s2, t0
    smove a0, t0
    call lr, h
    smove t6, a0
    adds.l s0, a0, s2
    smove a0, s0
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    add.l sp, sp, 24
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
S:    # 0x3c0
    .data.b 0x00, 0x00, 0x00, 0x00
