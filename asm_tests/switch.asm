# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x268, fin des donnees 0x268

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
classify:
    smove t6, a0
    movei t1, 3
    sltu a0, t6, t1
    movei t1, 10
    mulu t6, t1
    getmd P, t8
    add.l t6, t8, 10
    movei t2, 99
    smove a0, t2
    cmove.ne a0, t2, t6
    jump lr
main:
    movei a0, 129
    jump lr
