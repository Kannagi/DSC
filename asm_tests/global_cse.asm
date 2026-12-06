# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x338, fin des donnees 0x340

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
work:
    add.l sp, sp, -8
    st.l s0, 0[sp]
    movei t0, 10
    # g1 -> t1
    movei t1, (g1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (g1) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    ldu.l t6, 0[t1]
    ldu.l t7, 0[t1]
    add.l t8, t6, 3
    adds.l t6, t8, t7
    # g2 -> t1
    movei t1, (g2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (g2) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    ldu.l t7, 0[t1]
    # g1 -> t0
    movei t0, (g1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (g1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    adds.l s0, t8, t7
    smove t1, t0
    st.l s0, 0[t0]
    ldu.l t7, 0[t0]
    # g2 -> t0
    movei t0, (g2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (g2) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    adds.l a0, t7, t6
    adds.l a0, a0, t8
    ldu.l s0, 0[sp]
    add.l sp, sp, 8
    jump lr
main:
    jump work
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
g1:    # 0x338
    .data.b 0x00, 0x00, 0x00, 0x00
g2:    # 0x33c
    .data.b 0x00, 0x00, 0x00, 0x00
