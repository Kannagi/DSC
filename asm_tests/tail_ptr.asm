# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x2c8, fin des donnees 0x2c8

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
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    add.l s0, sp, 16
    smove s1, s0
    movei t0, 7
    st.l t0, 0[s0]
    smove a0, s0
    movei a1, 3
    call lr, sum_ptr
    smove s2, a0
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    add.l sp, sp, 24
    jump lr
sum_ptr:
    add.l sp, sp, -8
    smove t6, a0
    st.l a1, 0[sp]
    ldu.l a0, 0[t6]
    add.l sp, sp, 8
    jump lr
