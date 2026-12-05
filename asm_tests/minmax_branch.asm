# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x410, fin des donnees 0x410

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
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    st.l s3, 16[sp]
    st.l s4, 20[sp]
    add.l s0, sp, 24
    add.l s1, sp, 28
    smove s2, s0
    movei t0, -5
    st.l t0, 0[s0]
    smove s3, s1
    movei t0, 10
    st.l t0, 0[s1]
    ldu.l s4, 0[s0]
    smove s0, t0
    movei t1, 3
    bge s4, t1, .L8
    bra .L6
.L8:
    movei s1, 0
    smove t6, s4
    bra .L7
.L6:
    smove t0, s4
    movei t1, 1
    slts t2, s4, t1
    smove t3, s4
    cmove.ne t3, t2, t1
    cmove t3, t2, s4
    add.l t7, t3, 1
    subs.l t6, t7, s4
    lsr t7, t6, t1
    and t8, t6, -2
    adds.l t6, s4, t8
    add.l t8, t7, 1
    add.l t7, t6, 2
    smove s1, t8
    smove t6, t7
.L7:
    movei t1, 7
    sltu t7, t1, t6
    movei t2, 7
    smove t8, t2
    cmove.ne t8, t7, t6
    movei t1, 12
    sltu t6, t1, s0
    movei t2, 12
    smove t7, t2
    cmove.ne t7, t6, s0
    movei t1, 4
    sltu t6, s0, t1
    movei t2, 4
    smove s4, t2
    cmove.ne s4, t6, s0
    add.l t6, t7, 2
    adds.l t7, t6, s4
    adds.l t6, t7, s1
    adds.l s0, t6, t8
    smove a0, s0
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    ldu.l s3, 16[sp]
    ldu.l s4, 20[sp]
    add.l sp, sp, 40
    jump lr
