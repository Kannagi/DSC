# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x2d8, fin des donnees 0x2d8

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
walk:
    smove t6, a0
    movei t0, 1
    st.l t0, 4[t6]
    movei t0, 2
    st.l t0, 8[t6]
    movei t0, 3
    st.l t0, 12[t6]
    movei t0, 4
    st.l t0, 16[t6]
    movei t0, 10
    st.l t0, 0[t6]
    add.l t7, t6, 20
    movei t0, 20
    st.l t0, 20[t6]
    movei a0, 40
    jump lr
main:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    add.l s0, sp, 12
    smove s1, s0
    smove a0, s0
    call lr, walk
    st.l a0, 36[sp]
    movei a0, 40
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    add.l sp, sp, 40
    jump lr
