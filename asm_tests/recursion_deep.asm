# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x288, fin des donnees 0x288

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
sumto:
    add.l sp, sp, -16
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    smove s0, a0
    bne a0, zero, .L6
    movei a0, 0
    bra .L4
.L6:
    add.l a0, s0, -1
    call lr, sumto
    adds.l a0, a0, s0
.L4:
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    add.l sp, sp, 16
    jump lr
main:
    movei a0, 20
    jump sumto
    jump lr
