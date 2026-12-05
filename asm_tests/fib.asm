# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x330, fin des donnees 0x330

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
fib:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    st.l s3, 16[sp]
    smove s0, a0
    movei t1, 2
    bge a0, t1, .L8
    movei t7, 0
    smove s3, s0
    bra .L7
.L8:
    smove s1, s0
    movei s2, 0
.L6:
    add.l a0, s1, -1
    call lr, fib
    smove t7, a0
    add.l t6, s1, -2
    adds.l t8, a0, s2
    movei t1, 4
    bgeu s1, t1, .L9
    smove t7, t8
    smove s3, t6
    bra .L7
.L9:
    smove s1, t6
    smove s2, t8
    bra .L6
.L7:
    adds.l a0, s3, t7
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    ldu.l s3, 16[sp]
    add.l sp, sp, 40
    jump lr
main:
    movei a0, 10
    jump fib
    jump lr
