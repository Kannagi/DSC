# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x2d0, fin des donnees 0x2d0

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
fact:
    add.l sp, sp, -24
    st.l s0, 0[sp]
    st.l s1, 4[sp]
    smove t6, a0
    movei t1, 2
    bge a0, t1, .L8
    movei a0, 1
    bra .L4
.L8:
    smove t7, t6
    movei t8, 1
.L6:
    add.l t6, t7, -1
    mulu t7, t8
    getmd P, s0
    movei t1, 3
    bgeu t7, t1, .L9
    smove a0, s0
    bra .L4
.L9:
    smove t7, t6
    smove t8, s0
    bra .L6
.L4:
    ldu.l s0, 0[sp]
    ldu.l s1, 4[sp]
    add.l sp, sp, 24
    jump lr
main:
    movei a0, 120
    jump lr
