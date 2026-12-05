# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x278, fin des donnees 0x278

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
    add.l sp, sp, -8
    st.l lr, 0[sp]
    movei a0, 1
    movei a1, 123
    call lr, __dsc_write
    movei a0, 1
    call lr, __dsc_read
    smove t6, a0
    add.l a1, a0, 7
    movei a0, 2
    call lr, __dsc_write
    movei a0, 0
    ldu.l lr, 0[sp]
    add.l sp, sp, 8
    jump lr
