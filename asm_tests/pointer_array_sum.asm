# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x598, fin des donnees 0x598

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
sum:
    add.l sp, sp, -80
    st.l s0, 0[sp]
    st.l s1, 4[sp]
    st.l s2, 8[sp]
    st.l s3, 12[sp]
    st.l s4, 16[sp]
    st.l s5, 20[sp]
    st.l s6, 24[sp]
    st.l s7, 28[sp]
    st.l s8, 32[sp]
    st.l s9, 36[sp]
    smove t7, a0
    smove t6, a1
    bge zero, a1, .L12
    bra .L6
.L12:
    movei a0, 0
    bra .L4
.L6:
    add.l t8, t6, -1
    and s0, t6, 7
    movei t1, 7
    bgeu t8, t1, .L7
    movei a0, 0
    movei s1, 0
    movei s2, 0
    bra .L8
.L7:
    and t8, t6, -8
    movei s3, 0
    movei s4, 0
    movei s5, 0
    bra .L11
.L8:
    bne s0, zero, .L14
    bra .L4
.L14:
    smove s3, s1
    smove s4, s2
    movei s5, 0
.L9:
    movei t0, 2
    lsl t1, s3, t0
    adds.l s6, t7, t1
    ldu.l s7, 0[s6]
    adds.l s6, s7, s4
    add.l s7, s3, 1
    add.l s8, s5, 1
    bne s8, s0, .L15
    smove a0, s6
    bra .L4
.L15:
    smove s3, s7
    smove s4, s6
    smove s5, s8
    bra .L9
    bra .L4
.L11:
    movei t0, 2
    lsl t1, s3, t0
    adds.l s6, t7, t1
    ldu.l s7, 0[s6]
    adds.l s6, s7, s4
    or s7, s3, 1
    lsl t1, s7, t0
    adds.l s8, t7, t1
    ldu.l s7, 0[s8]
    adds.l s8, s7, s6
    or s6, s3, 2
    lsl t1, s6, t0
    adds.l s7, t7, t1
    ldu.l s6, 0[s7]
    adds.l s7, s6, s8
    or s6, s3, 3
    lsl t1, s6, t0
    adds.l s8, t7, t1
    ldu.l s6, 0[s8]
    adds.l s8, s6, s7
    or s6, s3, 4
    lsl t1, s6, t0
    adds.l s7, t7, t1
    ldu.l s6, 0[s7]
    adds.l s7, s6, s8
    or s6, s3, 5
    lsl t1, s6, t0
    adds.l s8, t7, t1
    ldu.l s6, 0[s8]
    adds.l s8, s6, s7
    or s6, s3, 6
    lsl t1, s6, t0
    adds.l s7, t7, t1
    ldu.l s6, 0[s7]
    adds.l s7, s6, s8
    or s6, s3, 7
    lsl t1, s6, t0
    adds.l s8, t7, t1
    ldu.l s6, 0[s8]
    adds.l s8, s6, s7
    add.l s6, s3, 8
    add.l s7, s5, 8
    bne s7, t8, .L16
    smove a0, s8
    smove s1, s6
    smove s2, s8
    bra .L8
.L16:
    smove s3, s6
    smove s4, s8
    smove s5, s7
    bra .L11
.L4:
    ldu.l s0, 0[sp]
    ldu.l s1, 4[sp]
    ldu.l s2, 8[sp]
    ldu.l s3, 12[sp]
    ldu.l s4, 16[sp]
    ldu.l s5, 20[sp]
    ldu.l s6, 24[sp]
    ldu.l s7, 28[sp]
    ldu.l s8, 32[sp]
    ldu.l s9, 36[sp]
    add.l sp, sp, 80
    jump lr
main:
    movei a0, 30
    jump lr
