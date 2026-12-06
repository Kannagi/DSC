# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x12110, fin des donnees 0x13b26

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
draw_frame:
    add.l sp, sp, -200
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    st.q s7, 56[sp]
    st.q s8, 64[sp]
    st.q s9, 72[sp]
    st.q s10, 80[sp]
    smove s2, a0
    smove t8, a1
    smove s0, a2
    smove t6, a3
    smove s1, a4
    smove t7, a5
    add.l s3, s2, 104
    movei t0, 4464
    adds.l s4, s2, t0
    ldu.l s5, 0[s4]
    add.l s6, s5, -1
    adds.l s5, s2, t0
    add.l s5, s5, 4
    movei t0, 4
    lsl t1, s6, t0
    adds.l s5, s5, t1
    ldu.l s7, 0[s5]
    movei t0, 4464
    adds.l s5, s2, t0
    add.l s5, s5, 4
    movei t0, 4
    lsl t1, s6, t0
    adds.l s5, s5, t1
    add.l s5, s5, 4
    ldu.l s8, 0[s5]
    movei t0, 4464
    adds.l s5, s2, t0
    add.l s5, s5, 4
    movei t0, 4
    lsl t1, s6, t0
    adds.l s5, s5, t1
    add.l s5, s5, 8
    ldu.l s9, 0[s5]
    movei t0, 4464
    adds.l s5, s2, t0
    add.l s5, s5, 4
    movei t0, 4
    lsl t1, s6, t0
    adds.l s5, s5, t1
    add.l s5, s5, 12
    ldu.l s6, 0[s5]
    slts s5, s7, t8
    smove s10, s7
    cmove.ne s10, s5, t8
    slts s5, s8, s0
    smove t3, s8
    cmove.ne t3, s5, s0
    st.l t3, 96[sp]
    adds.l s5, t6, t8
    adds.l t6, s9, s7
    slts s7, s5, t6
    smove s9, t6
    cmove.ne s9, s7, s5
    adds.l t6, s1, s0
    adds.l s7, s6, s8
    slts s6, t6, s7
    smove s8, s7
    cmove.ne s8, s6, t6
    slts s6, s9, s10
    slts s7, s8, t3
    subs.l t2, s9, s10
    st.l t2, 100[sp]
    smove s9, t2
    cmove.ne s9, s6, zero
    smove t1, t3
    subs.l s6, s8, t3
    smove s8, s6
    cmove.ne s8, s7, zero
    slts s6, zero, s9
    slts s7, zero, s8
    smove t3, zero
    cmove.ne t3, s6, s7
    st.l t3, 104[sp]
    smove t0, t3
    beq t3, zero, .L18
    bra .L6
.L18:
    bra .L7
.L6:
    ldu.l s6, 0[s3]
    add.l s7, s6, 36
    movei t0, 2
    lsl t1, t7, t0
    adds.l s7, s7, t1
    ldu.l s7, 0[s7]
    ldu.l t1, 292[s2]
    st.l t1, 108[sp]
    add.l t2, s2, 292
    add.l t2, t2, 4
    adds.l t2, t2, t1
    st.l t2, 112[sp]
    st.l t2, 116[sp]
    movei t0, 3
    st.l t0, 0[t2]
    ldu.l t2, 112[sp]
    add.l t2, t2, 4
    st.l t2, 120[sp]
    st.l t2, 124[sp]
    movei t0, 28
    st.l t0, 0[t2]
    ldu.l t1, 292[s2]
    st.l t1, 128[sp]
    add.l t2, t1, 28
    st.l t2, 132[sp]
    st.l t2, 292[s2]
    ldu.l s6, 112[sp]
    add.l s6, s6, 8
    smove t2, s6
    st.l s6, 136[sp]
    smove t1, s6
    st.l s10, 0[s6]
    ldu.l s6, 112[sp]
    add.l s6, s6, 12
    ldu.l t0, 96[sp]
    st.l t0, 0[s6]
    ldu.l s6, 112[sp]
    add.l s6, s6, 16
    smove s10, s6
    st.l s9, 0[s6]
    ldu.l s6, 112[sp]
    add.l s6, s6, 20
    smove s9, s6
    st.l s8, 0[s6]
    ldu.l s6, 112[sp]
    add.l s6, s6, 24
    smove s8, s6
    st.l s7, 0[s6]
.L7:
    movei t1, 13
    beq t7, t1, .L20
    bra .L19
.L20:
    bra .L4
.L19:
    movei t1, 12
    beq t7, t1, .L22
    bra .L21
.L22:
    bra .L4
.L21:
    movei t1, 3
    beq t7, t1, .L24
    bra .L8
.L24:
    bra .L4
.L8:
    ldu.l t7, 0[s3]
    add.l s3, t7, 36
    add.l s3, s3, 4
    add.l s3, s3, 3
    ldu.b s6, 43[t7]
    movei t0, 255
    and s6, s6, t0
    bne s6, zero, .L9
    bra .L4
.L9:
    add.l s3, t8, -1
    add.l s6, s0, -1
    ldu.l s7, 40[t7]
    ldu.l t7, 0[s4]
    add.l s8, t7, -1
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t7, t7, t1
    ldu.l s9, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l s10, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    ldu.l t1, 0[t7]
    st.l t1, 140[sp]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    ldu.l s8, 0[t7]
    slts t7, s9, t8
    smove t3, s9
    cmove.ne t3, t7, t8
    st.l t3, 144[sp]
    slts t7, s10, s6
    smove t3, s10
    cmove.ne t3, t7, s6
    st.l t3, 148[sp]
    ldu.l t0, 140[sp]
    adds.l t7, t0, s9
    slts s9, s5, t7
    smove t3, t7
    cmove.ne t3, s9, s5
    st.l t3, 152[sp]
    adds.l t7, s8, s10
    slts s8, s0, t7
    smove s9, t7
    cmove.ne s9, s8, s0
    ldu.l t1, 144[sp]
    slts t7, t3, t1
    ldu.l t1, 148[sp]
    slts s8, s9, t1
    ldu.l t1, 144[sp]
    subs.l s10, t3, t1
    smove t3, s10
    cmove.ne t3, t7, zero
    st.l t3, 156[sp]
    ldu.l t1, 148[sp]
    subs.l t7, s9, t1
    smove s9, t7
    cmove.ne s9, s8, zero
    smove t0, t3
    slts t7, zero, t3
    slts s8, zero, s9
    smove s10, zero
    cmove.ne s10, t7, s8
    beq s10, zero, .L26
    bra .L10
.L26:
    bra .L11
.L10:
    ldu.l s8, 292[s2]
    add.l s10, s2, 292
    add.l s10, s10, 4
    adds.l s10, s10, s8
    movei t0, 3
    st.l t0, 0[s10]
    add.l s8, s10, 4
    st.l s8, 160[sp]
    movei t0, 28
    smove t1, s8
    st.l t0, 4[s10]
    ldu.l s8, 292[s2]
    add.l t2, s8, 28
    st.l t2, 164[sp]
    st.l t2, 292[s2]
    ldu.l t0, 144[sp]
    st.l t0, 8[s10]
    ldu.l t0, 148[sp]
    st.l t0, 12[s10]
    ldu.l t0, 156[sp]
    st.l t0, 16[s10]
    st.l s9, 20[s10]
    add.l t7, s10, 24
    smove s8, t7
    st.l s7, 24[s10]
.L11:
    ldu.l t7, 0[s4]
    add.l s8, t7, -1
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t7, t7, t1
    ldu.l s9, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l s10, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    ldu.l t1, 0[t7]
    st.l t1, 168[sp]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    ldu.l s8, 0[t7]
    slts t7, s9, t8
    smove t3, s9
    cmove.ne t3, t7, t8
    st.l t3, 172[sp]
    slts t7, s10, t6
    smove t3, s10
    cmove.ne t3, t7, t6
    st.l t3, 176[sp]
    ldu.l t0, 168[sp]
    adds.l t7, t0, s9
    slts s9, s5, t7
    smove t3, t7
    cmove.ne t3, s9, s5
    st.l t3, 180[sp]
    add.l t7, t6, 1
    adds.l t6, s8, s10
    slts s8, t7, t6
    smove s9, t6
    cmove.ne s9, s8, t7
    ldu.l t1, 172[sp]
    slts t6, t3, t1
    ldu.l t1, 176[sp]
    slts t7, s9, t1
    smove t0, t3
    ldu.l t1, 172[sp]
    subs.l s8, t3, t1
    smove s10, s8
    cmove.ne s10, t6, zero
    ldu.l t1, 176[sp]
    subs.l t6, s9, t1
    smove s8, t6
    cmove.ne s8, t7, zero
    slts t6, zero, s10
    slts t7, zero, s8
    smove s9, zero
    cmove.ne s9, t6, t7
    beq s9, zero, .L27
    bra .L12
.L27:
    bra .L13
.L12:
    ldu.l t7, 292[s2]
    add.l s9, s2, 292
    add.l s9, s9, 4
    adds.l s9, s9, t7
    movei t0, 3
    st.l t0, 0[s9]
    add.l t7, s9, 4
    st.l t7, 184[sp]
    movei t0, 28
    smove t1, t7
    st.l t0, 4[s9]
    ldu.l t7, 292[s2]
    add.l t2, t7, 28
    st.l t2, 188[sp]
    st.l t2, 292[s2]
    ldu.l t0, 172[sp]
    st.l t0, 8[s9]
    ldu.l t0, 176[sp]
    st.l t0, 12[s9]
    st.l s10, 16[s9]
    st.l s8, 20[s9]
    add.l t6, s9, 24
    smove t7, t6
    st.l s7, 24[s9]
.L13:
    ldu.l t6, 0[s4]
    add.l t7, t6, -1
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l s8, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t6, t6, t1
    add.l t6, t6, 4
    ldu.l s9, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t6, t6, t1
    add.l t6, t6, 8
    ldu.l s10, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t6, t6, t1
    add.l t6, t6, 12
    ldu.l t7, 0[t6]
    slts t6, s8, s3
    smove t3, s8
    cmove.ne t3, t6, s3
    st.l t3, 192[sp]
    slts t6, s9, s6
    smove s3, s9
    cmove.ne s3, t6, s6
    adds.l t6, s10, s8
    slts s8, t8, t6
    smove s10, t6
    cmove.ne s10, s8, t8
    add.l t6, s0, 1
    adds.l t8, t6, s1
    adds.l t6, t7, s9
    slts t7, t8, t6
    smove s0, t6
    cmove.ne s0, t7, t8
    slts t6, s10, t3
    slts t7, s0, s3
    smove t1, t3
    subs.l s1, s10, t3
    smove s8, s1
    cmove.ne s8, t6, zero
    subs.l t6, s0, s3
    smove s0, t6
    cmove.ne s0, t7, zero
    slts t6, zero, s8
    slts t7, zero, s0
    smove s1, zero
    cmove.ne s1, t6, t7
    beq s1, zero, .L28
    bra .L14
.L28:
    bra .L15
.L14:
    ldu.l t7, 292[s2]
    add.l s1, s2, 292
    add.l s1, s1, 4
    smove t1, t7
    adds.l s1, s1, t7
    movei t0, 3
    st.l t0, 0[s1]
    movei t0, 28
    st.l t0, 4[s1]
    ldu.l t7, 292[s2]
    add.l s9, t7, 28
    st.l s9, 292[s2]
    ldu.l t0, 192[sp]
    st.l t0, 8[s1]
    st.l s3, 12[s1]
    st.l s8, 16[s1]
    st.l s0, 20[s1]
    add.l t6, s1, 24
    smove t7, t6
    st.l s7, 24[s1]
.L15:
    ldu.l t6, 0[s4]
    add.l t7, t6, -1
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l s0, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t6, t6, t1
    add.l t6, t6, 4
    ldu.l s1, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t6, t6, t1
    add.l t6, t6, 8
    ldu.l s3, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t6, t6, t1
    add.l t6, t6, 12
    ldu.l t7, 0[t6]
    slts t6, s0, s5
    smove s4, s0
    cmove.ne s4, t6, s5
    slts t6, s1, s6
    smove s8, s1
    cmove.ne s8, t6, s6
    add.l t6, s5, 1
    adds.l s5, s3, s0
    slts s0, t6, s5
    smove s3, s5
    cmove.ne s3, s0, t6
    adds.l t6, t7, s1
    slts t7, t8, t6
    smove s0, t6
    cmove.ne s0, t7, t8
    slts t6, s3, s4
    slts t7, s0, s8
    subs.l t8, s3, s4
    smove s1, t8
    cmove.ne s1, t6, zero
    subs.l t6, s0, s8
    smove t8, t6
    cmove.ne t8, t7, zero
    slts t6, zero, s1
    slts t7, zero, t8
    smove s0, zero
    cmove.ne s0, t6, t7
    beq s0, zero, .L29
    bra .L16
.L29:
    bra .L4
.L16:
    add.l t6, s2, 292
    ldu.l t7, 292[s2]
    add.l s0, s2, 292
    add.l s0, s0, 4
    smove t1, t7
    adds.l s0, s0, t7
    movei t0, 3
    st.l t0, 0[s0]
    movei t0, 28
    st.l t0, 4[s0]
    ldu.l t7, 292[s2]
    add.l s2, t7, 28
    st.l s2, 0[t6]
    st.l s4, 8[s0]
    st.l s8, 12[s0]
    st.l s1, 16[s0]
    st.l t8, 20[s0]
    add.l t6, s0, 24
    smove t7, t6
    st.l s7, 24[s0]
.L4:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    ldu.q s7, 56[sp]
    ldu.q s8, 64[sp]
    ldu.q s9, 72[sp]
    ldu.q s10, 80[sp]
    add.l sp, sp, 200
    jump lr
mu_end:
    add.l sp, sp, -96
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    st.q s7, 56[sp]
    st.q s8, 64[sp]
    smove t6, a0
    add.l t7, t6, 156
    ldu.l t8, 156[t6]
    bne t8, zero, .L33
    bra .L34
.L33:
    movei t0, 6420
    adds.l t7, t6, t0
    ldu.l s0, 0[t7]
    ldu.l s1, 48[t8]
    adds.l s2, s1, s0
    st.l s2, 48[t8]
    adds.l t7, t6, t0
    add.l t7, t7, 4
    ldu.l s0, 0[t7]
    add.l t7, t8, 48
    add.l t7, t7, 4
    ldu.l t8, 52[t8]
    adds.l s1, t8, s0
    st.l s1, 0[t7]
.L34:
    add.l t7, t6, 140
    ldu.l t8, 140[t6]
    bne t8, zero, .L57
    bra .L35
.L57:
    bra .L36
.L35:
    add.l t8, t6, 112
    st.l zero, 112[t6]
.L36:
    st.l zero, 0[t7]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t8, 0[t7]
    bne t8, zero, .L37
    bra .L40
.L37:
    add.l t8, t6, 152
    ldu.l s0, 152[t6]
    bne s0, zero, .L38
    bra .L40
.L38:
    add.l t8, s0, 56
    ldu.l s0, 56[s0]
    add.l s1, t6, 136
    ldu.l s2, 136[t6]
    slts s3, s0, s2
    movei t1, -1
    slts s4, t1, s0
    and s0, s4, s3
    movei t0, 1
    and s0, s0, t0
    beq s0, zero, .L60
    bra .L39
.L60:
    bra .L40
.L39:
    add.l s0, s2, 1
    st.l s0, 0[s1]
    st.l s0, 0[t8]
.L40:
    movei t0, 6440
    adds.l t8, t6, t0
    st.l zero, 0[t8]
    movei t0, 6444
    adds.l t8, t6, t0
    st.b zero, 0[t8]
    st.l zero, 0[t7]
    movei t0, 6420
    adds.l t7, t6, t0
    movei t0, 0
    st.q t0, 0[t7]
    movei t0, 6404
    adds.l t7, t6, t0
    movei t0, 6396
    adds.l t8, t6, t0
    smove s0, t8
    smove t8, t7
    ldu.q t7, 0[s0]
    st.q t7, 0[t8]
    movei t0, 4392
    adds.l t7, t6, t0
    ldu.l t8, 0[t7]
    bne t8, zero, .L61
    bra .L47
.L61:
    movei t7, 0
    bra .L42
.L41:
    bne s0, t8, .L62
    bra .L47
.L62:
    smove t7, s0
.L42:
    add.l s0, t7, 1
    bgeu s0, t8, .L63
    bra .L43
.L63:
    bra .L41
.L43:
    movei t0, 4392
    adds.l s1, t6, t0
    add.l s1, s1, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l s1, s1, t1
    smove t7, s1
    smove s2, s0
.L44:
    movei t0, 4392
    adds.l s3, t6, t0
    add.l s3, s3, 4
    movei t0, 2
    lsl t1, s2, t0
    adds.l s3, s3, t1
    smove s4, s3
    ldu.l s5, 0[s1]
    ldu.l s5, 56[s5]
    ldu.l s6, 0[s3]
    add.l s3, s6, 56
    ldu.l s6, 56[s6]
    bge s6, s5, .L64
    movei s3, 0
    bra .L45
.L64:
    bra .L46
.L45:
    adds.l s5, t7, s3
    ldu.b s6, 0[s5]
    movei t0, 255
    and s6, s6, t0
    adds.l s7, s4, s3
    ldu.b s8, 0[s7]
    and s8, s8, t0
    st.b s8, 0[s5]
    st.b s6, 0[s7]
    add.l s5, s3, 1
    movei t1, 4
    bne s5, t1, .L65
    bra .L46
.L65:
    smove s3, s5
    bra .L45
.L46:
    add.l s6, s2, 1
    bne s6, t8, .L66
    bra .L41
.L66:
    smove s2, s6
    bra .L44
.L47:
    bge zero, t8, .L67
    bra .L48
.L67:
    bra .L31
.L48:
    add.l t7, t6, 292
    add.l t7, t7, 4
    add.l t7, t7, 8
    smove s0, t7
    add.l t7, t8, -1
    add.l s1, t6, 292
    movei s2, 0
.L49:
    movei t0, 4392
    adds.l s3, t6, t0
    add.l s3, s3, 4
    movei t0, 2
    lsl t1, s2, t0
    adds.l s3, s3, t1
    ldu.l s4, 0[s3]
    bne s2, zero, .L68
    bra .L50
.L68:
    bra .L51
.L50:
    ldu.l s5, 0[s4]
    add.l s3, s5, 12
    st.l s3, 0[s0]
    bra .L52
.L51:
    add.l s3, s2, -1
    movei t0, 4392
    adds.l s5, t6, t0
    add.l s5, s5, 4
    movei t0, 2
    lsl t1, s3, t0
    adds.l s5, s5, t1
    ldu.l s3, 0[s5]
    ldu.l s6, 0[s4]
    add.l s5, s6, 12
    ldu.l s6, 4[s3]
    add.l s3, s6, 8
    st.l s5, 8[s6]
.L52:
    bne s2, t7, .L69
    bra .L53
.L69:
    bra .L54
.L53:
    ldu.l s3, 0[s1]
    add.l s5, t6, 292
    add.l s5, s5, 4
    smove t1, s3
    adds.l s5, s5, s3
    ldu.l s3, 4[s4]
    add.l s4, s3, 8
    st.l s5, 8[s3]
.L54:
    add.l s3, s2, 1
    bne s3, t8, .L70
    bra .L31
.L70:
    smove s2, s3
    bra .L49
.L31:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    ldu.q s7, 56[sp]
    ldu.q s8, 64[sp]
    add.l sp, sp, 96
    jump lr
mu_draw_text:
    add.l sp, sp, -160
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s6, a0
    smove s5, a1
    smove s1, a2
    smove s0, a3
    smove s2, a4
    smove s3, a5
    smove s4, a6
    ldu.l t7, 0[s6]
    smove a0, s5
    smove a1, s1
    smove a2, s0
    callr lr, t7
    smove s7, a0
    ldu.l t7, 4[s6]
    smove a0, s5
    callr lr, t7
    smove t6, a0
    movei t0, 4464
    adds.l t7, s6, t0
    ldu.l t8, 0[t7]
    add.l t7, t8, -1
    adds.l t8, s6, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l s8, 0[t8]
    movei t0, 4464
    adds.l t8, s6, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l s9, 0[t8]
    movei t0, 4464
    adds.l t8, s6, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l s10, 0[t8]
    movei t0, 4464
    adds.l t8, s6, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t7, 0[t8]
    adds.l t8, s10, s8
    bge t8, s2, .L74
    movei t8, 2
    bra .L78
.L74:
    adds.l t2, s7, s2
    st.l t2, 108[sp]
    smove t0, t2
    bge t2, s8, .L75
    movei t8, 2
    bra .L78
.L75:
    adds.l s7, t7, s9
    bge s7, s3, .L76
    movei t8, 2
    bra .L78
.L76:
    adds.l t2, t6, s3
    st.l t2, 116[sp]
    smove t0, t2
    bge t2, s9, .L77
    movei t8, 2
    bra .L78
.L77:
    slts t6, s2, s8
    ldu.l t0, 108[sp]
    slts t2, t8, t0
    st.l t2, 120[sp]
    movei t1, 1
    smove t8, t2
    cmove.ne t8, t6, t1
    slts t6, s3, s9
    smove t3, t6
    cmove.ne t3, t8, t1
    st.l t3, 124[sp]
    ldu.l t0, 116[sp]
    slts t6, s7, t0
    smove t8, t6
    cmove.ne t8, t3, t1
    movei t0, 1
    and t6, t8, t0
    smove t8, t6
.L78:
    movei t1, 2
    beq t8, t1, .L92
    bra .L91
.L92:
    bra .L72
.L91:
    movei t1, 1
    beq t8, t1, .L94
    bra .L80
.L94:
    bra .L79
    bra .L80
.L79:
    ldu.l s7, 292[s6]
    add.l t2, s6, 292
    add.l t2, t2, 4
    adds.l t2, t2, s7
    st.l t2, 132[sp]
    movei t0, 2
    st.l t0, 0[t2]
    ldu.l s7, 132[sp]
    add.l s7, s7, 4
    st.l s7, 136[sp]
    movei t0, 24
    smove t1, s7
    st.l t0, 0[s7]
    ldu.l s7, 292[s6]
    add.l t2, s7, 24
    st.l t2, 140[sp]
    smove t0, t2
    st.l t2, 292[s6]
    ldu.l t6, 132[sp]
    add.l t6, t6, 8
    st.l s8, 0[t6]
    ldu.l t6, 132[sp]
    add.l t6, t6, 12
    st.l s9, 0[t6]
    ldu.l t6, 132[sp]
    add.l t6, t6, 16
    st.l s10, 0[t6]
    ldu.l t6, 132[sp]
    add.l t6, t6, 20
    smove s7, t6
    st.l t7, 0[t6]
.L80:
    bge s0, zero, .L95
    movei t6, 0
    bra .L81
.L95:
    smove t7, s0
    bra .L82
.L81:
    smove t1, t6
    adds.l t7, s1, t6
    ldu.b s7, 0[t7]
    movei t0, 255
    and s7, s7, t0
    add.l s8, t6, 1
    bne s7, zero, .L96
    smove t7, t6
    bra .L82
.L96:
    smove t6, s8
    bra .L81
.L82:
    add.l t6, t7, 28
    add.l s0, s6, 292
    ldu.l s7, 292[s6]
    add.l s8, s6, 292
    add.l s8, s8, 4
    smove t1, s7
    adds.l s8, s8, s7
    movei t0, 4
    st.l t0, 0[s8]
    st.l t6, 4[s8]
    ldu.l s7, 292[s6]
    adds.l s9, s7, t6
    st.l s9, 292[s6]
    add.l t6, s8, 24
    bne t7, zero, .L97
    bra .L84
.L97:
    movei s7, 0
.L83:
    adds.l s9, s1, s7
    ldu.b s10, 0[s9]
    movei t0, 255
    and s10, s10, t0
    smove t1, s7
    adds.l s9, t6, s7
    st.b s10, 0[s9]
    add.l s9, s7, 1
    bne s9, t7, .L98
    bra .L84
.L98:
    smove s7, s9
    bra .L83
.L84:
    smove t1, t7
    adds.l s10, t6, t7
    st.b zero, 0[s10]
    st.l s2, 12[s8]
    st.l s3, 16[s8]
    add.l t6, s8, 20
    smove t7, t6
    ldu.l s1, 0[s4]
    st.l s1, 0[t7]
    add.l t6, s8, 8
    smove t7, t6
    st.l s5, 8[s8]
    bne t8, zero, .L85
    bra .L72
.L85:
    ldu.l t6, 0[s0]
    add.l t7, s6, 292
    add.l t7, t7, 4
    smove t1, t6
    adds.l t7, t7, t6
    movei t0, 2
    st.l t0, 0[t7]
    movei t0, 24
    st.l t0, 4[t7]
    ldu.l t6, 0[s0]
    add.l t8, t6, 24
    st.l t8, 0[s0]
    st.l zero, 8[t7]
    st.l zero, 12[t7]
    add.l t6, t7, 16
    smove t8, t6
    movei t0, 256
    movei t4, 16
    lsl t0, t0, t4
    movei t5, 0
    st.l t0, 16[t7]
    add.l t6, t7, 20
    smove t7, t6
    movei t0, 256
    lsl t0, t0, t4
    st.l t0, 0[t6]
.L72:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 160
    jump lr
mu_draw_icon:
    add.l sp, sp, -136
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    st.q s7, 56[sp]
    st.q s8, 64[sp]
    st.q s9, 72[sp]
    st.q s10, 80[sp]
    smove s3, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    smove s1, a5
    smove s2, a6
    movei t0, 4464
    adds.l s4, s3, t0
    ldu.l s5, 0[s4]
    add.l s4, s5, -1
    adds.l s5, s3, t0
    add.l s5, s5, 4
    movei t0, 4
    lsl t1, s4, t0
    adds.l s5, s5, t1
    ldu.l s6, 0[s5]
    movei t0, 4464
    adds.l s5, s3, t0
    add.l s5, s5, 4
    movei t0, 4
    lsl t1, s4, t0
    adds.l s5, s5, t1
    add.l s5, s5, 4
    ldu.l s7, 0[s5]
    movei t0, 4464
    adds.l s5, s3, t0
    add.l s5, s5, 4
    movei t0, 4
    lsl t1, s4, t0
    adds.l s5, s5, t1
    add.l s5, s5, 8
    ldu.l s8, 0[s5]
    movei t0, 4464
    adds.l s5, s3, t0
    add.l s5, s5, 4
    movei t0, 4
    lsl t1, s4, t0
    adds.l s5, s5, t1
    add.l s5, s5, 12
    ldu.l s4, 0[s5]
    adds.l s5, s8, s6
    bge s5, t7, .L103
    movei s9, 2
    bra .L107
.L103:
    adds.l s9, s0, t7
    bge s9, s6, .L104
    movei s9, 2
    bra .L107
.L104:
    adds.l s10, s4, s7
    bge s10, t8, .L105
    movei s9, 2
    bra .L107
.L105:
    adds.l t2, s1, t8
    st.l t2, 100[sp]
    smove t0, t2
    bge t2, s7, .L106
    movei s9, 2
    bra .L107
.L106:
    slts t2, t7, s6
    st.l t2, 108[sp]
    slts t2, s5, s9
    st.l t2, 112[sp]
    ldu.l t0, 108[sp]
    movei t1, 1
    smove s5, t2
    cmove.ne s5, t0, t1
    slts s9, t8, s7
    smove t3, s9
    cmove.ne t3, s5, t1
    st.l t3, 116[sp]
    ldu.l t0, 100[sp]
    slts s5, s10, t0
    smove s9, s5
    cmove.ne s9, t3, t1
    movei t0, 1
    and s5, s9, t0
    smove s9, s5
.L107:
    movei t1, 2
    beq s9, t1, .L117
    bra .L116
.L117:
    bra .L101
.L116:
    movei t1, 1
    beq s9, t1, .L119
    bra .L109
.L119:
    bra .L108
    bra .L109
.L108:
    ldu.l s10, 292[s3]
    add.l t2, s3, 292
    add.l t2, t2, 4
    adds.l t2, t2, s10
    st.l t2, 124[sp]
    movei t0, 2
    st.l t0, 0[t2]
    ldu.l s10, 124[sp]
    add.l s10, s10, 4
    st.l s10, 128[sp]
    movei t0, 24
    smove t1, s10
    st.l t0, 0[s10]
    ldu.l s10, 292[s3]
    add.l t2, s10, 24
    st.l t2, 132[sp]
    smove t0, t2
    st.l t2, 292[s3]
    ldu.l s5, 124[sp]
    add.l s5, s5, 8
    smove s10, s5
    st.l s6, 0[s5]
    ldu.l s5, 124[sp]
    add.l s5, s5, 12
    st.l s7, 0[s5]
    ldu.l s5, 124[sp]
    add.l s5, s5, 16
    st.l s8, 0[s5]
    ldu.l s5, 124[sp]
    add.l s5, s5, 20
    smove s6, s5
    st.l s4, 0[s5]
.L109:
    add.l s4, s3, 292
    ldu.l s5, 292[s3]
    add.l s6, s3, 292
    add.l s6, s6, 4
    smove t1, s5
    adds.l s6, s6, s5
    movei t0, 5
    st.l t0, 0[s6]
    movei t0, 32
    st.l t0, 4[s6]
    ldu.l s5, 292[s3]
    add.l s7, s5, 32
    st.l s7, 292[s3]
    add.l s5, s6, 24
    smove s7, s5
    st.l t6, 24[s6]
    add.l t6, s6, 8
    smove s5, t6
    st.l t7, 8[s6]
    st.l t8, 12[s6]
    st.l s0, 16[s6]
    st.l s1, 20[s6]
    add.l t6, s6, 28
    smove t7, s2
    smove t8, t6
    ldu.l t6, 0[s2]
    st.l t6, 0[t8]
    bne s9, zero, .L110
    bra .L101
.L110:
    ldu.l t6, 0[s4]
    add.l t7, s3, 292
    add.l t7, t7, 4
    smove t1, t6
    adds.l t7, t7, t6
    movei t0, 2
    st.l t0, 0[t7]
    movei t0, 24
    st.l t0, 4[t7]
    ldu.l t6, 0[s4]
    add.l t8, t6, 24
    st.l t8, 0[s4]
    st.l zero, 8[t7]
    st.l zero, 12[t7]
    add.l t6, t7, 16
    smove t8, t6
    movei t0, 256
    movei t4, 16
    lsl t0, t0, t4
    movei t5, 0
    st.l t0, 16[t7]
    add.l t6, t7, 20
    smove t7, t6
    movei t0, 256
    lsl t0, t0, t4
    st.l t0, 0[t6]
.L101:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    ldu.q s7, 56[sp]
    ldu.q s8, 64[sp]
    ldu.q s9, 72[sp]
    ldu.q s10, 80[sp]
    add.l sp, sp, 136
    jump lr
mu_layout_next:
    add.l sp, sp, -208
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    st.q s7, 56[sp]
    st.q s8, 64[sp]
    st.q s9, 72[sp]
    st.q s10, 80[sp]
    smove t7, a0
    smove t6, a1
    movei t0, 4632
    adds.l t8, t6, t0
    ldu.l s0, 0[t8]
    add.l t8, s0, -1
    ldu.l s1, 104[t6]
    adds.l s0, t6, t0
    add.l s0, s0, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s0, s0, t1
    add.l s0, s0, 132
    ldu.l s2, 0[s0]
    bne s2, zero, .L124
    bra .L125
.L124:
    st.l zero, 0[s0]
    movei t0, 4632
    adds.l s0, t6, t0
    add.l s0, s0, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s0, s0, t1
    add.l s0, s0, 16
    ldu.l s3, 0[s0]
    movei t0, 4632
    adds.l s0, t6, t0
    add.l s0, s0, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s0, s0, t1
    add.l s0, s0, 16
    add.l s0, s0, 4
    ldu.l s4, 0[s0]
    movei t0, 4632
    adds.l s0, t6, t0
    add.l s0, s0, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s0, s0, t1
    add.l s0, s0, 16
    add.l s0, s0, 8
    ldu.l s5, 0[s0]
    movei t0, 4632
    adds.l s0, t6, t0
    add.l s0, s0, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s0, s0, t1
    add.l s0, s0, 16
    add.l s0, s0, 12
    ldu.l s6, 0[s0]
    movei t1, 2
    bne s2, t1, .L142
    smove t8, s3
    smove s2, s4
    smove s8, s5
    smove s9, s6
    bra .L140
.L142:
    smove s7, s5
    smove s2, s4
    smove s0, s3
    smove t0, s6
    st.l s6, 172[sp]
    bra .L139
.L125:
    movei t0, 4632
    adds.l s0, t6, t0
    add.l s0, s0, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s0, s0, t1
    add.l s0, s0, 124
    ldu.l s2, 0[s0]
    movei t0, 4632
    adds.l s7, t6, t0
    add.l s7, s7, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s7, s7, t1
    add.l s7, s7, 120
    ldu.l s8, 0[s7]
    bne s2, s8, .L143
    bra .L126
.L143:
    bra .L127
.L126:
    movei t0, 4632
    adds.l s2, t6, t0
    add.l s2, s2, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s2, s2, t1
    add.l s2, s2, 32
    movei t0, 4632
    adds.l s8, t6, t0
    add.l s8, s8, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s8, s8, t1
    add.l s8, s8, 136
    ldu.l s9, 0[s8]
    movei t0, 4632
    adds.l s8, t6, t0
    add.l s8, s8, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s8, s8, t1
    add.l s8, s8, 128
    ldu.l s10, 0[s8]
    smove s8, s2
    move s2, s10
    movei t1, 32
    lsl s10, s2, t1
    move s2, s9
    or s9, s10, s2
    st.q s9, 0[s8]
    st.l zero, 0[s0]
.L127:
    movei t0, 4632
    adds.l s2, t6, t0
    add.l s2, s2, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s2, s2, t1
    add.l s2, s2, 32
    ldu.l s8, 0[s2]
    movei t0, 4632
    adds.l s2, t6, t0
    add.l s2, s2, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s2, s2, t1
    add.l s2, s2, 32
    add.l s2, s2, 4
    ldu.l s9, 0[s2]
    ldu.l s2, 0[s7]
    bge zero, s2, .L144
    bra .L128
.L144:
    bra .L129
.L128:
    ldu.l s2, 0[s0]
    movei t0, 4632
    adds.l s7, t6, t0
    add.l s7, s7, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s7, s7, t1
    add.l s7, s7, 56
    movei t0, 2
    lsl t1, s2, t0
    adds.l s7, s7, t1
    smove s10, s7
    bra .L130
.L129:
    movei t0, 4632
    adds.l s2, t6, t0
    add.l s2, s2, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s2, s2, t1
    add.l s2, s2, 40
    smove s10, s2
.L130:
    ldu.l s2, 0[s10]
    movei t0, 4632
    adds.l s7, t6, t0
    add.l s7, s7, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s7, s7, t1
    add.l s7, s7, 40
    add.l s7, s7, 4
    ldu.l s10, 0[s7]
    bne s2, zero, .L145
    bra .L131
.L145:
    smove s7, s2
    bra .L132
.L131:
    ldu.l t1, 4[s1]
    st.l t1, 100[sp]
    ldu.l t1, 12[s1]
    st.l t1, 104[sp]
    smove t0, t1
    movei t1, 1
    lsl s7, t0, t1
    ldu.l t1, 100[sp]
    adds.l t2, s7, t1
    st.l t2, 108[sp]
    smove s7, t2
.L132:
    bne s10, zero, .L146
    bra .L133
.L146:
    smove s2, s10
    bra .L134
.L133:
    ldu.l t1, 8[s1]
    st.l t1, 116[sp]
    ldu.l t1, 12[s1]
    st.l t1, 120[sp]
    smove t0, t1
    movei t1, 1
    lsl s2, t0, t1
    ldu.l t1, 116[sp]
    adds.l t2, s2, t1
    st.l t2, 124[sp]
    smove s2, t2
.L134:
    bge s7, zero, .L147
    bra .L135
.L147:
    smove t0, s7
    st.l s7, 144[sp]
    bra .L136
.L135:
    movei t0, 4632
    adds.l s10, t6, t0
    add.l s10, s10, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s10, s10, t1
    add.l s10, s10, 8
    ldu.l t1, 0[s10]
    st.l t1, 132[sp]
    movei t0, 1
    subs.l s10, t0, s8
    adds.l t2, s10, s7
    st.l t2, 136[sp]
    adds.l s10, t2, t1
    smove t0, s10
    st.l s10, 144[sp]
.L136:
    bge s2, zero, .L148
    bra .L137
.L148:
    smove s10, s2
    bra .L138
.L137:
    movei t0, 4632
    adds.l s7, t6, t0
    add.l s7, s7, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s7, s7, t1
    add.l s7, s7, 12
    ldu.l s10, 0[s7]
    movei t0, 1
    subs.l s7, t0, s9
    adds.l t2, s7, s2
    st.l t2, 148[sp]
    smove t0, t2
    adds.l s7, t2, s10
    smove s10, s7
.L138:
    ldu.l s2, 0[s0]
    add.l s7, s2, 1
    st.l s7, 0[s0]
    ldu.l s7, 144[sp]
    smove s2, s9
    smove s0, s8
    smove t0, s10
    st.l s10, 172[sp]
.L139:
    ldu.l s1, 16[s1]
    adds.l s8, s1, s7
    movei t0, 4632
    adds.l s9, t6, t0
    add.l s9, s9, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s9, s9, t1
    add.l s9, s9, 32
    ldu.l s10, 0[s9]
    adds.l t2, s8, s10
    st.l t2, 176[sp]
    st.l t2, 0[s9]
    movei t0, 4632
    adds.l s8, t6, t0
    add.l s8, s8, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s8, s8, t1
    add.l s8, s8, 128
    ldu.l s9, 0[s8]
    ldu.l t0, 172[sp]
    adds.l s10, t0, s2
    adds.l t2, s10, s1
    st.l t2, 180[sp]
    slts s1, t2, s9
    smove s10, t2
    cmove.ne s10, s1, s9
    st.l s10, 0[s8]
    movei t0, 4632
    adds.l s1, t6, t0
    add.l s1, s1, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s1, s1, t1
    ldu.l s8, 0[s1]
    adds.l s1, s8, s0
    movei t0, 4632
    adds.l s0, t6, t0
    add.l s0, s0, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s0, s0, t1
    add.l s0, s0, 4
    ldu.l s8, 0[s0]
    adds.l s0, s8, s2
    movei t0, 4632
    adds.l s2, t6, t0
    add.l s2, s2, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s2, s2, t1
    add.l s2, s2, 48
    ldu.l s8, 0[s2]
    adds.l s9, s1, s7
    slts s10, s9, s8
    smove t3, s9
    cmove.ne t3, s10, s8
    st.l t3, 184[sp]
    st.l t3, 0[s2]
    movei t0, 4632
    adds.l s2, t6, t0
    add.l s2, s2, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s2, s2, t1
    add.l s2, s2, 48
    add.l s2, s2, 4
    ldu.l t8, 0[s2]
    ldu.l t1, 172[sp]
    adds.l s8, s0, t1
    slts s9, s8, t8
    smove s10, s8
    cmove.ne s10, s9, t8
    st.l s10, 0[s2]
    smove t8, s1
    smove s2, s0
    smove s8, s7
    ldu.l s9, 172[sp]
.L140:
    add.l s0, t6, 120
    add.l s1, t6, 120
    st.l t8, 120[t6]
    st.l s2, 124[t6]
    st.l s8, 128[t6]
    add.l t8, t6, 120
    add.l t8, t8, 12
    st.l s9, 132[t6]
    smove t6, t7
    smove t7, s0
    smove t0, t6
    smove t1, s0
    movei t2, 16
.L149:
    beq t2, zero, .L122
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L149
.L122:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    ldu.q s7, 56[sp]
    ldu.q s8, 64[sp]
    ldu.q s9, 72[sp]
    ldu.q s10, 80[sp]
    add.l sp, sp, 208
    jump lr
mu_draw_control_text:
    add.l sp, sp, -168
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s7, a0
    smove s6, a1
    smove s2, a2
    smove s4, a3
    smove s0, a4
    smove s3, a5
    smove s5, a6
    smove s1, a7
    add.l s8, s7, 104
    ldu.l t6, 104[s7]
    ldu.l s9, 0[t6]
    ldu.l t7, 0[s7]
    smove a0, s9
    smove a1, s6
    movei a2, -1
    callr lr, t7
    smove s10, a0
    movei t0, 4464
    adds.l t2, s7, t0
    st.l t2, 104[sp]
    ldu.l t6, 0[t2]
    add.l t7, t6, -1
    movei t0, 4464
    adds.l t8, s7, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t1, 0[t8]
    st.l t1, 108[sp]
    movei t0, 4464
    adds.l t8, s7, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 112[sp]
    movei t0, 4464
    adds.l t8, s7, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 116[sp]
    movei t0, 4464
    adds.l t8, s7, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t7, 0[t8]
    ldu.l t0, 108[sp]
    slts t8, t0, s2
    ldu.l t2, 108[sp]
    smove t3, t2
    cmove.ne t3, t8, s2
    st.l t3, 120[sp]
    ldu.l t0, 112[sp]
    slts t8, t0, s4
    ldu.l t2, 112[sp]
    smove t3, t2
    cmove.ne t3, t8, s4
    st.l t3, 124[sp]
    adds.l t2, s0, s2
    st.l t2, 128[sp]
    ldu.l t0, 116[sp]
    ldu.l t1, 108[sp]
    adds.l t8, t0, t1
    slts t2, t2, t8
    st.l t2, 132[sp]
    ldu.l t1, 128[sp]
    smove t3, t8
    cmove.ne t3, t2, t1
    st.l t3, 136[sp]
    adds.l t8, s3, s4
    ldu.l t1, 112[sp]
    adds.l t2, t7, t1
    st.l t2, 140[sp]
    slts t7, t8, t2
    smove t3, t2
    cmove.ne t3, t7, t8
    st.l t3, 144[sp]
    ldu.l t1, 124[sp]
    slts t7, t3, t1
    ldu.l t1, 124[sp]
    subs.l t8, t3, t1
    smove t3, t8
    cmove.ne t3, t7, zero
    st.l t3, 148[sp]
    ldu.l t0, 136[sp]
    ldu.l t1, 120[sp]
    slts t7, t0, t1
    ldu.l t0, 136[sp]
    ldu.l t1, 120[sp]
    subs.l t8, t0, t1
    smove t3, t8
    cmove.ne t3, t7, zero
    st.l t3, 152[sp]
    movei t0, 4464
    adds.l t7, s7, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t0, 120[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s7, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l t0, 124[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s7, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    ldu.l t0, 152[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s7, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    ldu.l t0, 148[sp]
    st.l t0, 0[t7]
    ldu.l t0, 104[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    ldu.l t1, 104[sp]
    st.l t7, 0[t1]
    ldu.l t7, 4[s7]
    smove a0, s9
    smove t0, t7
    callr lr, t7
    smove t6, a0
    and t7, s1, 1
    bne t7, zero, .L154
    bra .L155
.L154:
    subs.l t7, s0, s10
    movei t1, 2
    div t7, t1
    getmd Q, t8
    adds.l t7, t8, s2
    smove s1, t7
    bra .L158
.L155:
    and t8, s1, 2
    ldu.l s1, 0[s8]
    add.l t2, s1, 12
    st.l t2, 156[sp]
    smove t0, t2
    ldu.l s1, 12[s1]
    bne t8, zero, .L156
    bra .L157
.L156:
    adds.l t8, s10, s1
    ldu.l t0, 128[sp]
    subs.l s0, t0, t8
    smove s1, s0
    bra .L158
.L157:
    adds.l t8, s1, s2
    smove s1, t8
.L158:
    subs.l t7, s3, t6
    movei t1, 2
    div t7, t1
    getmd Q, t6
    adds.l a5, t6, s4
    ldu.l t6, 0[s8]
    add.l a6, t6, 36
    movei t0, 2
    lsl t1, s5, t0
    adds.l a6, a6, t1
    smove a0, s7
    smove a1, s9
    smove a2, s6
    movei a3, -1
    smove a4, s1
    call lr, mu_draw_text
    ldu.l t0, 104[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    ldu.l t1, 104[sp]
    st.l t7, 0[t1]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 168
    jump lr
mu_label:
    add.l sp, sp, -144
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s1, a0
    smove s0, a1
    add.l s2, sp, 104
    smove a0, s2
    smove a1, s1
    call lr, mu_layout_next
    ldu.l s3, 0[s2]
    ldu.l s4, 4[s2]
    ldu.l s5, 8[s2]
    ldu.l s2, 12[s2]
    add.l s6, s1, 104
    ldu.l t6, 104[s1]
    ldu.l s7, 0[t6]
    ldu.l t7, 0[s1]
    smove a0, s7
    smove a1, s0
    movei a2, -1
    callr lr, t7
    st.l a0, 120[sp]
    movei t0, 4464
    adds.l s8, s1, t0
    ldu.l t6, 0[s8]
    add.l t7, t6, -1
    adds.l t8, s1, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l s9, 0[t8]
    movei t0, 4464
    adds.l t8, s1, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l s10, 0[t8]
    movei t0, 4464
    adds.l t8, s1, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 124[sp]
    movei t0, 4464
    adds.l t8, s1, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t7, 0[t8]
    slts t8, s9, s3
    smove t3, s9
    cmove.ne t3, t8, s3
    st.l t3, 128[sp]
    slts t8, s10, s4
    smove t3, s10
    cmove.ne t3, t8, s4
    st.l t3, 132[sp]
    adds.l t8, s5, s3
    ldu.l t0, 124[sp]
    adds.l s5, t0, s9
    slts s9, t8, s5
    smove t3, s5
    cmove.ne t3, s9, t8
    st.l t3, 136[sp]
    adds.l t8, s2, s4
    adds.l s5, t7, s10
    slts t7, t8, s5
    smove s9, s5
    cmove.ne s9, t7, t8
    ldu.l t1, 132[sp]
    slts t7, s9, t1
    ldu.l t1, 132[sp]
    subs.l t8, s9, t1
    smove s5, t8
    cmove.ne s5, t7, zero
    ldu.l t1, 128[sp]
    slts t7, t3, t1
    ldu.l t1, 128[sp]
    subs.l t8, t3, t1
    smove s9, t8
    cmove.ne s9, t7, zero
    movei t0, 4464
    adds.l t7, s1, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t0, 128[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s1, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l t0, 132[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s1, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    st.l s9, 0[t7]
    movei t0, 4464
    adds.l t7, s1, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    st.l s5, 0[t7]
    ldu.l t6, 0[s8]
    add.l t7, t6, 1
    st.l t7, 0[s8]
    ldu.l t7, 4[s1]
    smove a0, s7
    smove t0, t7
    callr lr, t7
    ldu.l t7, 0[s6]
    add.l t8, t7, 12
    ldu.l s5, 12[t7]
    adds.l a4, s5, s3
    subs.l s3, s2, a0
    movei t1, 2
    div s3, t1
    getmd Q, t6
    adds.l a5, t6, s4
    add.l a6, t7, 36
    smove a0, s1
    smove a1, s7
    smove a2, s0
    movei a3, -1
    call lr, mu_draw_text
    ldu.l t6, 0[s8]
    add.l t7, t6, -1
    st.l t7, 0[s8]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 144
    jump lr
mu_button_ex:
    add.l sp, sp, -320
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s2, a0
    smove s0, a1
    smove s3, a2
    smove s1, a3
    add.l t6, sp, 104
    add.l s4, sp, 108
    st.l s3, 104[sp]
    bne s0, zero, .L209
    bra .L172
.L209:
    movei t7, 0
.L167:
    smove t1, t7
    adds.l t8, s0, t7
    ldu.b s6, 0[t8]
    movei t0, 255
    and s6, s6, t0
    add.l s7, t7, 1
    bne s6, zero, .L210
    bra .L168
.L210:
    smove t7, s7
    bra .L167
.L168:
    movei t0, 4596
    adds.l t8, s2, t0
    ldu.l s6, 0[t8]
    bge zero, s6, .L211
    bra .L169
.L211:
    movei s6, 33052
    movei t4, 16
    lsl s6, s6, t4
    movei t5, 40389
    adds.l s6, s6, t5
    bra .L170
.L169:
    add.l t8, s6, -1
    movei t0, 4596
    adds.l s6, s2, t0
    add.l s6, s6, 4
    movei t0, 2
    lsl t1, t8, t0
    adds.l s6, s6, t1
    ldu.l t8, 0[s6]
    smove s6, t8
.L170:
    bne t7, zero, .L212
    smove s9, s6
    bra .L176
.L212:
    smove t8, s6
    smove s7, s0
    smove s8, t7
.L171:
    add.l t7, s8, -1
    add.l s9, s7, 1
    ldu.b s10, 0[s7]
    movei t0, 255
    and s10, s10, t0
    and t2, s10, t0
    st.l t2, 144[sp]
    xor s10, t8, t2
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu s10, t1
    getmd P, t2
    st.l t2, 148[sp]
    bne t7, zero, .L213
    ldu.l s9, 148[sp]
    bra .L176
.L213:
    ldu.l t8, 148[sp]
    smove s7, s9
    smove s8, t7
    bra .L171
.L172:
    smove s10, t6
    movei t0, 4596
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    bge zero, t7, .L214
    bra .L173
.L214:
    movei t7, 33052
    movei t4, 16
    lsl t7, t7, t4
    movei t5, 40389
    adds.l t7, t7, t5
    bra .L174
.L173:
    add.l t6, t7, -1
    movei t0, 4596
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t6, 0[t7]
    smove t7, t6
.L174:
    smove t6, t7
    smove t8, s10
    movei s7, 4
.L175:
    add.l t7, s7, -1
    add.l s8, t8, 1
    ldu.b s9, 0[t8]
    movei t0, 255
    and s9, s9, t0
    and s10, s9, t0
    xor s9, t6, s10
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu s9, t1
    getmd P, s10
    bne t7, zero, .L215
    smove s9, s10
    bra .L176
.L215:
    smove t6, s10
    smove t8, s8
    smove s7, t7
    bra .L175
.L176:
    st.l s9, 116[s2]
    smove s6, s4
    smove a0, s4
    smove a1, s2
    call lr, mu_layout_next
    ldu.l s7, 0[s4]
    ldu.l s8, 4[s4]
    ldu.l s10, 8[s4]
    ldu.l s4, 12[s4]
    movei t0, 6396
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    adds.l t6, s2, t0
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    slts t6, t7, s7
    adds.l t2, s10, s7
    st.l t2, 172[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 176[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t6, t1
    st.l t3, 180[sp]
    slts t6, t8, s8
    smove t0, t3
    smove t3, t6
    cmove.ne t3, t0, t1
    st.l t3, 184[sp]
    adds.l t6, s4, s8
    slts t2, t8, t6
    se t2, t2, zero
    st.l t2, 188[sp]
    smove t0, t3
    smove t6, t2
    cmove.ne t6, t3, t1
    beq t6, zero, .L177
    movei t0, 0
    st.l t0, 284[sp]
    bra .L182
.L177:
    movei t0, 4464
    adds.l t6, s2, t0
    ldu.l t1, 0[t6]
    st.l t1, 192[sp]
    add.l t6, t1, -1
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    st.l t2, 196[sp]
    ldu.l t1, 0[t2]
    st.l t1, 200[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 4
    st.l t2, 204[sp]
    ldu.l t1, 0[t2]
    st.l t1, 208[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 8
    st.l t2, 212[sp]
    ldu.l t1, 0[t2]
    st.l t1, 216[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 12
    st.l t2, 220[sp]
    ldu.l t6, 0[t2]
    ldu.l t1, 200[sp]
    slts t2, t7, t1
    st.l t2, 224[sp]
    ldu.l t0, 216[sp]
    ldu.l t1, 200[sp]
    adds.l t2, t0, t1
    st.l t2, 228[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 232[sp]
    ldu.l t0, 224[sp]
    movei t1, 1
    smove t7, t2
    cmove.ne t7, t0, t1
    ldu.l t1, 208[sp]
    slts t2, t8, t1
    st.l t2, 236[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t7, t1
    st.l t3, 240[sp]
    ldu.l t1, 208[sp]
    adds.l t7, t6, t1
    slts t6, t8, t7
    se t6, t6, zero
    smove t0, t3
    movei t1, 1
    smove t7, t6
    cmove.ne t7, t3, t1
    beq t7, zero, .L178
    movei t0, 0
    st.l t0, 284[sp]
    bra .L182
.L178:
    movei t0, 4428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    add.l t6, s2, 148
    smove t8, t7
.L179:
    add.l t7, t8, -1
    bne t8, zero, .L180
    movei t0, 0
    st.l t0, 284[sp]
    bra .L182
.L180:
    movei t0, 4428
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t2, t2, t1
    st.l t2, 252[sp]
    ldu.l t1, 0[t2]
    st.l t1, 256[sp]
    ldu.l t1, 0[t6]
    st.l t1, 260[sp]
    ldu.l t0, 256[sp]
    bne t0, t1, .L181
    movei t0, 1
    st.l t0, 284[sp]
    bra .L182
.L181:
    ldu.l t2, 256[sp]
    st.l t2, 268[sp]
    ldu.l t1, 0[t2]
    st.l t1, 272[sp]
    smove t0, t1
    bne t1, zero, .L220
    smove t8, t7
    bra .L179
.L220:
    movei t0, 0
    st.l t0, 284[sp]
.L182:
    add.l t6, s2, 112
    ldu.l t7, 112[s2]
    bne t7, s9, .L221
    bra .L183
.L221:
    bra .L184
.L183:
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L184:
    and t7, s1, 4
    bne t7, zero, .L222
    bra .L185
.L222:
    bra .L198
.L185:
    ldu.l t0, 284[sp]
    beq t0, zero, .L223
    bra .L186
.L223:
    bra .L188
.L186:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t1, 0[t7]
    st.l t1, 292[sp]
    smove t0, t1
    bne t1, zero, .L224
    bra .L187
.L224:
    bra .L188
.L187:
    add.l t7, s2, 108
    st.l s9, 108[s2]
.L188:
    bne t7, s9, .L225
    bra .L189
.L225:
    bra .L193
.L189:
    movei t0, 6432
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    se t7, t8, zero
    ldu.l t0, 284[sp]
    or t8, t0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L190
    bra .L191
.L190:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L191:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    and t7, s1, 256
    or t2, t8, t7
    st.l t2, 296[sp]
    smove t0, t2
    bne t2, zero, .L227
    bra .L192
.L227:
    bra .L193
.L192:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L193:
    add.l t7, s2, 108
    ldu.l t8, 108[s2]
    bne t8, s9, .L228
    bra .L194
.L228:
    bra .L198
.L194:
    movei t0, 6432
    adds.l t8, s2, t0
    ldu.l t1, 0[t8]
    st.l t1, 304[sp]
    smove t0, t1
    bne t1, zero, .L195
    bra .L196
.L195:
    st.l s9, 0[t6]
    add.l t8, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L198
.L196:
    ldu.l t0, 284[sp]
    beq t0, zero, .L197
    bra .L198
.L197:
    st.l zero, 0[t7]
.L198:
    movei t0, 6432
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    movei t1, 1
    bne t8, t1, .L231
    bra .L199
.L231:
    movei t0, 0
    st.l t0, 312[sp]
    bra .L200
.L199:
    ldu.l t7, 0[t6]
    se t8, t7, s9
    movei t1, 2
    smove t7, zero
    cmove.ne t7, t8, t1
    smove t0, t7
    st.l t7, 312[sp]
.L200:
    and t7, s1, 8
    bne t7, zero, .L232
    bra .L201
.L232:
    bra .L204
.L201:
    ldu.l t7, 0[t6]
    bne t7, s9, .L202
    movei t6, 8
    bra .L203
.L202:
    ldu.l t7, 108[s2]
    se t6, t7, s9
    movei t1, 7
    movei t2, 6
    smove t7, t2
    cmove.ne t7, t6, t1
    smove t6, t7
.L203:
    add.l t7, s2, 8
    ldu.l t8, 8[s2]
    smove a0, s2
    smove a1, s7
    smove a2, s8
    smove a3, s10
    smove a4, s4
    smove a5, t6
    smove t0, t8
    callr lr, t8
.L204:
    bne s0, zero, .L205
    bra .L206
.L205:
    smove a0, s2
    smove a1, s0
    smove a2, s7
    smove a3, s8
    smove a4, s10
    smove a5, s4
    movei a6, 0
    smove a7, s1
    call lr, mu_draw_control_text
.L206:
    bne s3, zero, .L207
    bra .L208
.L207:
    add.l t6, s2, 104
    ldu.l t7, 104[s2]
    add.l a6, t7, 36
    smove a0, s2
    smove a1, s3
    smove a2, s7
    smove a3, s8
    smove a4, s10
    smove a5, s4
    call lr, mu_draw_icon
.L208:
    ldu.l a0, 312[sp]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 320
    jump lr
mu_checkbox:
    add.l sp, sp, -328
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s2, a0
    smove s1, a1
    smove s0, a2
    add.l t6, sp, 104
    add.l s3, sp, 108
    st.l s0, 104[sp]
    smove t7, t6
    movei t0, 4596
    adds.l t6, s2, t0
    ldu.l t8, 0[t6]
    bge zero, t8, .L271
    bra .L239
.L271:
    movei t8, 33052
    movei t4, 16
    lsl t8, t8, t4
    movei t5, 40389
    adds.l t8, t8, t5
    bra .L240
.L239:
    add.l t6, t8, -1
    movei t0, 4596
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 2
    lsl t1, t6, t0
    adds.l t8, t8, t1
    ldu.l t6, 0[t8]
    smove t8, t6
.L240:
    smove t6, t8
    smove s4, t7
    movei s5, 4
.L241:
    add.l t7, s5, -1
    add.l t8, s4, 1
    ldu.b s6, 0[s4]
    movei t0, 255
    and s6, s6, t0
    and s7, s6, t0
    xor s6, t6, s7
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu s6, t1
    getmd P, s7
    bne t7, zero, .L272
    bra .L242
.L272:
    smove t6, s7
    smove s4, t8
    smove s5, t7
    bra .L241
.L242:
    st.l s7, 116[s2]
    smove s4, s3
    smove a0, s3
    smove a1, s2
    call lr, mu_layout_next
    smove s5, s3
    ldu.l s6, 0[s3]
    ldu.l s8, 4[s3]
    ldu.l s9, 12[s3]
    add.l s10, s3, 8
    ldu.l s3, 8[s3]
    movei t0, 6396
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    adds.l t6, s2, t0
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    slts t6, t7, s6
    adds.l t2, s3, s6
    st.l t2, 140[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 144[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t6, t1
    st.l t3, 148[sp]
    slts t6, t8, s8
    smove t0, t3
    smove t3, t6
    cmove.ne t3, t0, t1
    st.l t3, 152[sp]
    adds.l t2, s9, s8
    st.l t2, 156[sp]
    slts t6, t8, t2
    se t6, t6, zero
    smove t0, t3
    smove t3, t6
    cmove.ne t3, t0, t1
    st.l t3, 160[sp]
    smove t0, t3
    beq t3, zero, .L243
    movei t0, 0
    st.l t0, 256[sp]
    bra .L248
.L243:
    movei t0, 4464
    adds.l t6, s2, t0
    ldu.l t1, 0[t6]
    st.l t1, 164[sp]
    add.l t6, t1, -1
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    st.l t2, 168[sp]
    ldu.l t1, 0[t2]
    st.l t1, 172[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 4
    st.l t2, 176[sp]
    ldu.l t1, 0[t2]
    st.l t1, 180[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 8
    st.l t2, 184[sp]
    ldu.l t1, 0[t2]
    st.l t1, 188[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 12
    st.l t2, 192[sp]
    ldu.l t6, 0[t2]
    ldu.l t1, 172[sp]
    slts t2, t7, t1
    st.l t2, 196[sp]
    ldu.l t0, 188[sp]
    ldu.l t1, 172[sp]
    adds.l t2, t0, t1
    st.l t2, 200[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 204[sp]
    ldu.l t0, 196[sp]
    movei t1, 1
    smove t7, t2
    cmove.ne t7, t0, t1
    ldu.l t1, 180[sp]
    slts t2, t8, t1
    st.l t2, 208[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t7, t1
    st.l t3, 212[sp]
    ldu.l t1, 180[sp]
    adds.l t7, t6, t1
    slts t6, t8, t7
    se t6, t6, zero
    smove t0, t3
    movei t1, 1
    smove t7, t6
    cmove.ne t7, t3, t1
    beq t7, zero, .L244
    movei t0, 0
    st.l t0, 256[sp]
    bra .L248
.L244:
    movei t0, 4428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    add.l t6, s2, 148
    smove t8, t7
.L245:
    add.l t7, t8, -1
    bne t8, zero, .L246
    movei t0, 0
    st.l t0, 256[sp]
    bra .L248
.L246:
    movei t0, 4428
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t2, t2, t1
    st.l t2, 224[sp]
    ldu.l t1, 0[t2]
    st.l t1, 228[sp]
    ldu.l t1, 0[t6]
    st.l t1, 232[sp]
    ldu.l t0, 228[sp]
    bne t0, t1, .L247
    movei t0, 1
    st.l t0, 256[sp]
    bra .L248
.L247:
    ldu.l t2, 228[sp]
    st.l t2, 240[sp]
    ldu.l t1, 0[t2]
    st.l t1, 244[sp]
    smove t0, t1
    bne t1, zero, .L277
    smove t8, t7
    bra .L245
.L277:
    movei t0, 0
    st.l t0, 256[sp]
.L248:
    add.l t6, s2, 112
    ldu.l t7, 112[s2]
    bne t7, s7, .L278
    bra .L249
.L278:
    bra .L250
.L249:
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L250:
    ldu.l t0, 256[sp]
    beq t0, zero, .L279
    bra .L251
.L279:
    bra .L253
.L251:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t1, 0[t7]
    st.l t1, 260[sp]
    smove t0, t1
    bne t1, zero, .L280
    bra .L252
.L280:
    bra .L253
.L252:
    add.l t7, s2, 108
    st.l s7, 108[s2]
.L253:
    bne t7, s7, .L281
    bra .L254
.L281:
    bra .L258
.L254:
    movei t0, 6432
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    se t7, t8, zero
    ldu.l t0, 256[sp]
    or t8, t0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L255
    bra .L256
.L255:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L256:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    bne t8, zero, .L283
    bra .L257
.L283:
    bra .L258
.L257:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L258:
    add.l t7, s2, 108
    ldu.l t8, 108[s2]
    bne t8, s7, .L284
    bra .L259
.L284:
    bra .L263
.L259:
    movei t0, 6432
    adds.l t8, s2, t0
    ldu.l t1, 0[t8]
    st.l t1, 268[sp]
    smove t0, t1
    bne t1, zero, .L260
    bra .L261
.L260:
    st.l s7, 0[t6]
    add.l t8, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L263
.L261:
    ldu.l t0, 256[sp]
    beq t0, zero, .L262
    bra .L263
.L262:
    st.l zero, 0[t7]
.L263:
    movei t0, 6432
    adds.l t8, s2, t0
    ldu.l t1, 0[t8]
    st.l t1, 272[sp]
    smove t0, t1
    movei t1, 1
    bne t0, t1, .L287
    bra .L264
.L287:
    movei t0, 0
    st.l t0, 288[sp]
    bra .L266
.L264:
    ldu.l t8, 0[t6]
    bne t8, s7, .L288
    bra .L265
.L288:
    movei t0, 0
    st.l t0, 288[sp]
    bra .L266
.L265:
    ldu.l t8, 0[s0]
    se t2, t8, zero
    st.l t2, 280[sp]
    movei t0, 1
    and t8, t2, t0
    st.l t8, 0[s0]
    movei t0, 4
    st.l t0, 288[sp]
.L266:
    ldu.l t8, 0[t6]
    bne t8, s7, .L267
    movei t7, 11
    bra .L268
.L267:
    ldu.l t6, 0[t7]
    se t7, t6, s7
    movei t1, 10
    movei t2, 9
    smove t6, t2
    cmove.ne t6, t7, t1
    smove t7, t6
.L268:
    ldu.l t8, 8[s2]
    smove a0, s2
    smove a1, s6
    smove a2, s8
    smove a3, s9
    smove a4, s9
    smove a5, t7
    smove t0, t8
    callr lr, t8
    ldu.l t6, 0[s0]
    bne t6, zero, .L269
    bra .L270
.L269:
    add.l t6, s2, 104
    ldu.l t7, 104[s2]
    add.l a6, t7, 36
    smove a0, s2
    movei a1, 2
    smove a2, s6
    smove a3, s8
    smove a4, s9
    smove a5, s9
    call lr, mu_draw_icon
.L270:
    adds.l s0, s9, s6
    subs.l t6, s3, s9
    st.l s0, 0[s5]
    st.l t6, 0[s10]
    add.l s5, s2, 104
    ldu.l t6, 104[s2]
    ldu.l s7, 0[t6]
    ldu.l t7, 0[s2]
    smove a0, s7
    smove a1, s1
    movei a2, -1
    callr lr, t7
    st.l a0, 296[sp]
    movei t0, 4464
    adds.l s10, s2, t0
    ldu.l t6, 0[s10]
    add.l t7, t6, -1
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t1, 0[t8]
    st.l t1, 300[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 304[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 308[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t7, 0[t8]
    ldu.l t0, 300[sp]
    slts t8, t0, s0
    ldu.l t2, 300[sp]
    smove t3, t2
    cmove.ne t3, t8, s0
    st.l t3, 312[sp]
    ldu.l t0, 304[sp]
    slts t8, t0, s8
    ldu.l t2, 304[sp]
    smove t3, t2
    cmove.ne t3, t8, s8
    st.l t3, 316[sp]
    adds.l t8, s3, s6
    ldu.l t0, 308[sp]
    ldu.l t1, 300[sp]
    adds.l s3, t0, t1
    slts s6, t8, s3
    smove t3, s3
    cmove.ne t3, s6, t8
    st.l t3, 320[sp]
    ldu.l t1, 304[sp]
    adds.l t8, t7, t1
    ldu.l t0, 156[sp]
    slts t7, t0, t8
    ldu.l t1, 156[sp]
    smove s3, t8
    cmove.ne s3, t7, t1
    ldu.l t1, 316[sp]
    slts t7, s3, t1
    ldu.l t1, 316[sp]
    subs.l t8, s3, t1
    smove s3, t8
    cmove.ne s3, t7, zero
    ldu.l t1, 312[sp]
    slts t7, t3, t1
    ldu.l t1, 312[sp]
    subs.l t8, t3, t1
    smove s6, t8
    cmove.ne s6, t7, zero
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t0, 312[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l t0, 316[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    st.l s6, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    st.l s3, 0[t7]
    ldu.l t6, 0[s10]
    add.l t7, t6, 1
    st.l t7, 0[s10]
    ldu.l t7, 4[s2]
    smove a0, s7
    smove t0, t7
    callr lr, t7
    ldu.l t7, 0[s5]
    add.l t8, t7, 12
    ldu.l s3, 12[t7]
    adds.l a4, s3, s0
    subs.l s0, s9, a0
    movei t1, 2
    div s0, t1
    getmd Q, t6
    adds.l a5, t6, s8
    add.l a6, t7, 36
    smove a0, s2
    smove a1, s7
    smove a2, s1
    movei a3, -1
    call lr, mu_draw_text
    ldu.l t6, 0[s10]
    add.l t7, t6, -1
    st.l t7, 0[s10]
    ldu.l a0, 288[sp]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 328
    jump lr
mu_textbox_raw:
    add.l sp, sp, -472
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s2, a0
    smove s1, a1
    smove t7, a2
    smove s0, a3
    smove t6, a4
    smove s3, a5
    add.l s4, sp, 104
    smove s5, s4
    ldu.l s6, 0[t6]
    ldu.l s7, 4[t6]
    ldu.l s8, 8[t6]
    ldu.l s9, 12[t6]
    movei t0, 6396
    adds.l t6, s2, t0
    ldu.l t8, 0[t6]
    adds.l t6, s2, t0
    add.l t6, t6, 4
    ldu.l s10, 0[t6]
    slts t6, t8, s6
    adds.l t2, s8, s6
    st.l t2, 108[sp]
    slts t2, t8, t2
    se t2, t2, zero
    st.l t2, 112[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t6, t1
    st.l t3, 116[sp]
    slts t6, s10, s7
    smove t0, t3
    smove t3, t6
    cmove.ne t3, t0, t1
    st.l t3, 120[sp]
    adds.l t2, s9, s7
    st.l t2, 124[sp]
    slts t6, s10, t2
    se t6, t6, zero
    smove t0, t3
    smove t3, t6
    cmove.ne t3, t0, t1
    st.l t3, 128[sp]
    smove t0, t3
    beq t3, zero, .L294
    movei t0, 0
    st.l t0, 224[sp]
    bra .L299
.L294:
    movei t0, 4464
    adds.l t6, s2, t0
    ldu.l t1, 0[t6]
    st.l t1, 132[sp]
    add.l t6, t1, -1
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    st.l t2, 136[sp]
    ldu.l t1, 0[t2]
    st.l t1, 140[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 4
    st.l t2, 144[sp]
    ldu.l t1, 0[t2]
    st.l t1, 148[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 8
    st.l t2, 152[sp]
    ldu.l t1, 0[t2]
    st.l t1, 156[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 12
    st.l t2, 160[sp]
    ldu.l t6, 0[t2]
    ldu.l t1, 140[sp]
    slts t2, t8, t1
    st.l t2, 164[sp]
    ldu.l t0, 156[sp]
    ldu.l t1, 140[sp]
    adds.l t2, t0, t1
    st.l t2, 168[sp]
    slts t2, t8, t2
    se t2, t2, zero
    st.l t2, 172[sp]
    ldu.l t0, 164[sp]
    movei t1, 1
    smove t8, t2
    cmove.ne t8, t0, t1
    ldu.l t1, 148[sp]
    slts t2, s10, t1
    st.l t2, 176[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t8, t1
    st.l t3, 180[sp]
    ldu.l t1, 148[sp]
    adds.l t8, t6, t1
    slts t6, s10, t8
    se t6, t6, zero
    smove t0, t3
    movei t1, 1
    smove t8, t6
    cmove.ne t8, t3, t1
    beq t8, zero, .L295
    movei t0, 0
    st.l t0, 224[sp]
    bra .L299
.L295:
    movei t0, 4428
    adds.l t6, s2, t0
    ldu.l t8, 0[t6]
    add.l t6, s2, 148
    smove s10, t8
.L296:
    add.l t8, s10, -1
    bne s10, zero, .L297
    movei t0, 0
    st.l t0, 224[sp]
    bra .L299
.L297:
    movei t0, 4428
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 2
    lsl t1, t8, t0
    adds.l t2, t2, t1
    st.l t2, 192[sp]
    ldu.l t1, 0[t2]
    st.l t1, 196[sp]
    ldu.l t1, 0[t6]
    st.l t1, 200[sp]
    ldu.l t0, 196[sp]
    bne t0, t1, .L298
    movei t0, 1
    st.l t0, 224[sp]
    bra .L299
.L298:
    ldu.l t2, 196[sp]
    st.l t2, 208[sp]
    ldu.l t1, 0[t2]
    st.l t1, 212[sp]
    smove t0, t1
    bne t1, zero, .L339
    smove s10, t8
    bra .L296
.L339:
    movei t0, 0
    st.l t0, 224[sp]
.L299:
    add.l s10, s2, 112
    ldu.l t6, 112[s2]
    bne t6, s0, .L340
    bra .L300
.L340:
    bra .L301
.L300:
    add.l t6, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L301:
    and t6, s3, 4
    bne t6, zero, .L341
    bra .L302
.L341:
    bra .L313
.L302:
    ldu.l t0, 224[sp]
    beq t0, zero, .L342
    bra .L303
.L342:
    bra .L305
.L303:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t1, 0[t6]
    st.l t1, 232[sp]
    smove t0, t1
    bne t1, zero, .L343
    bra .L304
.L343:
    bra .L305
.L304:
    add.l t6, s2, 108
    st.l s0, 108[s2]
.L305:
    bne t6, s0, .L344
    bra .L306
.L344:
    bra .L308
.L306:
    movei t0, 6432
    adds.l t6, s2, t0
    ldu.l t8, 0[t6]
    se t6, t8, zero
    ldu.l t0, 224[sp]
    or t8, t0, t6
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L307
    bra .L308
.L307:
    st.l zero, 0[s10]
    add.l t6, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L308:
    add.l t6, s2, 108
    ldu.l t8, 108[s2]
    bne t8, s0, .L346
    bra .L309
.L346:
    bra .L313
.L309:
    movei t0, 6432
    adds.l t8, s2, t0
    ldu.l t1, 0[t8]
    st.l t1, 240[sp]
    smove t0, t1
    bne t1, zero, .L310
    bra .L311
.L310:
    st.l s0, 0[s10]
    add.l t8, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L313
.L311:
    ldu.l t0, 224[sp]
    beq t0, zero, .L312
    bra .L313
.L312:
    st.l zero, 0[t6]
.L313:
    ldu.l t6, 0[s10]
    bne t6, s0, .L349
    movei t6, 0
    bra .L314
.L349:
    movei t0, 0
    st.l t0, 388[sp]
    bra .L325
.L314:
    adds.l t8, s1, t6
    ldu.b t1, 0[t8]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 248[sp]
    add.l t2, t6, 1
    st.l t2, 252[sp]
    smove t0, t1
    bne t1, zero, .L350
    bra .L315
.L350:
    ldu.l t6, 252[sp]
    bra .L314
.L315:
    movei t1, -1
    xor t8, t6, t1
    movei t0, 0
    st.l t0, 260[sp]
.L316:
    movei t0, 6444
    adds.l t2, s2, t0
    ldu.l t1, 260[sp]
    adds.l t2, t2, t1
    st.l t2, 264[sp]
    ldu.b t1, 0[t2]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 268[sp]
    ldu.l t0, 260[sp]
    add.l t2, t0, 1
    st.l t2, 276[sp]
    smove t0, t1
    bne t1, zero, .L351
    bra .L317
.L351:
    ldu.l t0, 276[sp]
    st.l t0, 260[sp]
    bra .L316
.L317:
    adds.l t2, s1, t6
    st.l t2, 280[sp]
    adds.l t2, t8, t7
    st.l t2, 284[sp]
    smove t0, t2
    ldu.l t1, 260[sp]
    slts t7, t2, t1
    smove t1, t2
    ldu.l t2, 260[sp]
    smove t8, t2
    cmove.ne t8, t7, t1
    bge zero, t8, .L352
    movei t7, 0
    bra .L318
.L352:
    smove t7, t6
    movei t8, 0
    bra .L320
.L318:
    movei t0, 6444
    adds.l t2, s2, t0
    adds.l t2, t2, t7
    st.l t2, 292[sp]
    ldu.b t1, 0[t2]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 296[sp]
    ldu.l t2, 280[sp]
    adds.l t2, t2, t7
    st.l t2, 300[sp]
    ldu.l t0, 296[sp]
    smove t1, t2
    st.b t0, 0[t2]
    add.l t2, t7, 1
    st.l t2, 304[sp]
    smove t0, t2
    bne t2, t8, .L353
    bra .L319
.L353:
    ldu.l t7, 304[sp]
    bra .L318
.L319:
    adds.l t2, t8, t6
    st.l t2, 312[sp]
    smove t1, t2
    adds.l t7, s1, t2
    st.b zero, 0[t7]
    ldu.l t7, 312[sp]
    movei t8, 4
.L320:
    movei t0, 6440
    adds.l t6, s2, t0
    ldu.l t1, 0[t6]
    st.l t1, 324[sp]
    and t2, t1, 8
    st.l t2, 328[sp]
    sen t2, t2, zero
    st.l t2, 332[sp]
    slts t2, zero, t7
    st.l t2, 336[sp]
    ldu.l t0, 332[sp]
    smove t1, t2
    smove t3, zero
    cmove.ne t3, t0, t2
    st.l t3, 340[sp]
    smove t0, t3
    beq t3, zero, .L354
    smove t0, t7
    st.l t7, 348[sp]
    bra .L321
.L354:
    smove t7, t8
    bra .L323
.L321:
    ldu.l t0, 348[sp]
    add.l t7, t0, -1
    adds.l t2, s1, t7
    st.l t2, 352[sp]
    ldu.b t1, 0[t2]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 356[sp]
    smove t0, t1
    movei t1, 192
    and t2, t0, t1
    movei t0, 255
    and t2, t2, t0
    st.l t2, 360[sp]
    movei t1, 128
    se t2, t2, t1
    st.l t2, 364[sp]
    ldu.l t0, 348[sp]
    movei t1, 1
    slts t2, t1, t0
    st.l t2, 368[sp]
    ldu.l t0, 364[sp]
    smove t1, t2
    smove t3, zero
    cmove.ne t3, t0, t2
    st.l t3, 372[sp]
    smove t0, t3
    beq t3, zero, .L322
    smove t0, t7
    st.l t7, 348[sp]
    bra .L321
.L322:
    adds.l t2, s1, t7
    st.l t2, 376[sp]
    smove t1, t2
    st.b zero, 0[t2]
    movei t7, 4
.L323:
    ldu.l t8, 0[t6]
    and t6, t8, 16
    bne t6, zero, .L324
    smove t0, t7
    st.l t7, 388[sp]
    bra .L325
.L324:
    st.l zero, 0[s10]
    movei t0, 1
    st.l t0, 140[s2]
    or t6, t7, 2
    smove t0, t6
    st.l t6, 388[sp]
.L325:
    and t6, s3, 8
    bne t6, zero, .L357
    bra .L326
.L357:
    bra .L329
.L326:
    ldu.l t6, 0[s10]
    bne t6, s0, .L327
    movei t6, 11
    bra .L328
.L327:
    ldu.l t7, 108[s2]
    se t6, t7, s0
    movei t1, 10
    movei t2, 9
    smove t7, t2
    cmove.ne t7, t6, t1
    smove t6, t7
.L328:
    add.l t7, s2, 8
    ldu.l t8, 8[s2]
    smove a0, s2
    smove a1, s6
    smove a2, s7
    smove a3, s8
    smove a4, s9
    smove a5, t6
    smove t0, t8
    callr lr, t8
.L329:
    ldu.l t6, 0[s10]
    bne t6, s0, .L359
    bra .L330
.L359:
    bra .L333
.L330:
    smove s0, s4
    add.l s10, s2, 104
    ldu.l t6, 104[s2]
    ldu.l t1, 36[t6]
    st.l t1, 396[sp]
    st.l t1, 0[s4]
    ldu.l s4, 0[t6]
    ldu.l t7, 0[s2]
    smove a0, s4
    smove a1, s1
    movei a2, -1
    callr lr, t7
    st.l a0, 400[sp]
    ldu.l t7, 4[s2]
    smove a0, s4
    callr lr, t7
    st.l a0, 404[sp]
    ldu.l t6, 0[s10]
    ldu.l t6, 12[t6]
    ldu.l t1, 400[sp]
    adds.l t7, t6, t1
    movei t1, -1
    xor t8, t7, t1
    adds.l t7, s8, t8
    slts t8, t7, t6
    smove s10, t6
    cmove.ne s10, t8, t7
    adds.l t2, s10, s6
    st.l t2, 408[sp]
    subs.l t6, s9, a0
    movei t1, 2
    div t6, t1
    getmd Q, t7
    adds.l s10, t7, s7
    movei t0, 4464
    adds.l t2, s2, t0
    st.l t2, 412[sp]
    ldu.l t6, 0[t2]
    add.l t7, t6, -1
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t1, 0[t8]
    st.l t1, 416[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 420[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 424[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t7, 0[t8]
    ldu.l t0, 416[sp]
    slts t8, t0, s6
    ldu.l t2, 416[sp]
    smove t3, t2
    cmove.ne t3, t8, s6
    st.l t3, 428[sp]
    ldu.l t0, 420[sp]
    slts t8, t0, s7
    ldu.l t2, 420[sp]
    smove t3, t2
    cmove.ne t3, t8, s7
    st.l t3, 432[sp]
    ldu.l t0, 424[sp]
    ldu.l t1, 416[sp]
    adds.l t8, t0, t1
    ldu.l t0, 108[sp]
    slts t2, t0, t8
    st.l t2, 436[sp]
    ldu.l t1, 108[sp]
    smove t3, t8
    cmove.ne t3, t2, t1
    st.l t3, 440[sp]
    ldu.l t1, 420[sp]
    adds.l t8, t7, t1
    ldu.l t0, 124[sp]
    slts t7, t0, t8
    ldu.l t1, 124[sp]
    smove t3, t8
    cmove.ne t3, t7, t1
    st.l t3, 444[sp]
    ldu.l t1, 432[sp]
    slts t7, t3, t1
    ldu.l t1, 432[sp]
    subs.l t8, t3, t1
    smove t3, t8
    cmove.ne t3, t7, zero
    st.l t3, 448[sp]
    ldu.l t0, 440[sp]
    ldu.l t1, 428[sp]
    slts t7, t0, t1
    ldu.l t0, 440[sp]
    ldu.l t1, 428[sp]
    subs.l t8, t0, t1
    smove t3, t8
    cmove.ne t3, t7, zero
    st.l t3, 452[sp]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t0, 428[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l t0, 432[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    ldu.l t0, 452[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    ldu.l t0, 448[sp]
    st.l t0, 0[t7]
    ldu.l t0, 412[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    ldu.l t1, 412[sp]
    st.l t7, 0[t1]
    smove a0, s2
    smove a1, s4
    smove a2, s1
    movei a3, -1
    ldu.l a4, 408[sp]
    smove a5, s10
    smove a6, s5
    call lr, mu_draw_text
    ldu.l t0, 408[sp]
    ldu.l t1, 400[sp]
    adds.l t6, t0, t1
    ldu.l t0, 412[sp]
    ldu.l t7, 0[t0]
    add.l t8, t7, -1
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t8, t0
    adds.l t7, t7, t1
    ldu.l s4, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l s5, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    ldu.l t1, 0[t7]
    st.l t1, 456[sp]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t8, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    ldu.l t8, 0[t7]
    slts t7, s4, t6
    smove t3, s4
    cmove.ne t3, t7, t6
    st.l t3, 460[sp]
    slts t7, s5, s10
    smove t3, s5
    cmove.ne t3, t7, s10
    st.l t3, 464[sp]
    add.l t7, t6, 1
    ldu.l t0, 456[sp]
    adds.l t6, t0, s4
    slts s4, t7, t6
    smove t3, t6
    cmove.ne t3, s4, t7
    st.l t3, 468[sp]
    ldu.l t1, 404[sp]
    adds.l t6, s10, t1
    adds.l t7, t8, s5
    slts t8, t6, t7
    smove s4, t7
    cmove.ne s4, t8, t6
    ldu.l t1, 460[sp]
    slts t6, t3, t1
    ldu.l t1, 464[sp]
    slts t7, s4, t1
    smove t0, t3
    ldu.l t1, 460[sp]
    subs.l t8, t3, t1
    smove s5, t8
    cmove.ne s5, t6, zero
    ldu.l t1, 464[sp]
    subs.l t6, s4, t1
    smove t8, t6
    cmove.ne t8, t7, zero
    slts t6, zero, s5
    slts t7, zero, t8
    smove s4, zero
    cmove.ne s4, t6, t7
    beq s4, zero, .L360
    bra .L331
.L360:
    bra .L332
.L331:
    ldu.l t7, 292[s2]
    add.l s4, s2, 292
    add.l s4, s4, 4
    smove t1, t7
    adds.l s4, s4, t7
    movei t0, 3
    st.l t0, 0[s4]
    movei t0, 28
    st.l t0, 4[s4]
    ldu.l t7, 292[s2]
    add.l s10, t7, 28
    st.l s10, 292[s2]
    ldu.l t0, 460[sp]
    st.l t0, 8[s4]
    ldu.l t0, 464[sp]
    st.l t0, 12[s4]
    st.l s5, 16[s4]
    st.l t8, 20[s4]
    add.l t6, s4, 24
    smove t7, t6
    ldu.l t0, 396[sp]
    st.l t0, 24[s4]
.L332:
    ldu.l t0, 412[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    ldu.l t1, 412[sp]
    st.l t7, 0[t1]
    bra .L334
.L333:
    smove a0, s2
    smove a1, s1
    smove a2, s6
    smove a3, s7
    smove a4, s8
    smove a5, s9
    movei a6, 0
    smove a7, s3
    call lr, mu_draw_control_text
.L334:
    ldu.l a0, 388[sp]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 472
    jump lr
mu_slider_ex:
    movei t0, 536
    subs.l sp, sp, t0
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s4, a0
    smove s1, a1
    smove s2, a2
    smove s3, a3
    smove s0, a4
    st.l a5, 104[sp]
    smove s5, a6
    add.l s6, sp, 108
    add.l s7, sp, 124
    add.l t6, sp, 128
    add.l s8, sp, 256
    st.l s1, 124[sp]
    smove s9, t6
    ldu.l s10, 0[s1]
    smove t6, s7
    movei t0, 4596
    adds.l t7, s4, t0
    ldu.l t8, 0[t7]
    bge zero, t8, .L419
    bra .L364
.L419:
    movei t8, 33052
    movei t4, 16
    lsl t8, t8, t4
    movei t5, 40389
    adds.l t8, t8, t5
    bra .L365
.L364:
    add.l t7, t8, -1
    movei t0, 4596
    adds.l t8, s4, t0
    add.l t8, t8, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    smove t8, t7
.L365:
    smove t0, t8
    st.l t8, 280[sp]
    smove t7, t6
    movei s7, 4
.L366:
    add.l t6, s7, -1
    add.l t8, t7, 1
    ldu.b t1, 0[t7]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 292[sp]
    movei t0, 255
    and t2, t1, t0
    st.l t2, 296[sp]
    ldu.l t0, 280[sp]
    xor t2, t0, t2
    st.l t2, 300[sp]
    smove t0, t2
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu t2, t1
    getmd P, t2
    st.l t2, 304[sp]
    bne t6, zero, .L420
    bra .L367
.L420:
    ldu.l t0, 304[sp]
    st.l t0, 280[sp]
    smove t7, t8
    smove s7, t6
    bra .L366
.L367:
    add.l t2, s4, 116
    st.l t2, 312[sp]
    ldu.l t0, 304[sp]
    st.l t0, 116[s4]
    smove s7, s8
    smove a0, s8
    smove a1, s4
    call lr, mu_layout_next
    ldu.l t1, 0[s8]
    st.l t1, 316[sp]
    ldu.l t1, 4[s8]
    st.l t1, 320[sp]
    ldu.l t1, 8[s8]
    st.l t1, 324[sp]
    ldu.l s8, 12[s8]
    st.l s6, 328[sp]
    ldu.l t0, 316[sp]
    st.l t0, 0[s6]
    ldu.l t0, 320[sp]
    st.l t0, 4[s6]
    ldu.l t0, 324[sp]
    st.l t0, 8[s6]
    st.l s8, 12[s6]
    movei t0, 6432
    adds.l t2, s4, t0
    st.l t2, 332[sp]
    smove t0, t2
    ldu.l t6, 0[t2]
    movei t1, 1
    bne t6, t1, .L421
    bra .L368
.L421:
    bra .L371
.L368:
    movei t0, 6436
    adds.l t6, s4, t0
    ldu.l t7, 0[t6]
    and t6, t7, 1
    bne t6, zero, .L369
    bra .L371
.L369:
    add.l t6, s4, 108
    ldu.l t7, 108[s4]
    ldu.l t1, 304[sp]
    bne t7, t1, .L423
    bra .L370
.L423:
    bra .L371
.L370:
    ldu.l t0, 304[sp]
    st.l t0, 288[s4]
    add.l t6, s4, 160
    st.b zero, 160[s4]
.L371:
    add.l t2, s4, 288
    st.l t2, 336[sp]
    smove t0, t2
    ldu.l t6, 288[s4]
    ldu.l t1, 304[sp]
    bne t6, t1, .L424
    bra .L372
.L424:
    smove t0, s10
    st.l s10, 404[sp]
    movei s6, 1
    bra .L382
.L372:
    add.l t2, s4, 160
    st.l t2, 340[sp]
    smove a0, s4
    smove a1, t2
    movei a2, 127
    ldu.l a3, 304[sp]
    smove a4, s6
    movei a5, 0
    call lr, mu_textbox_raw
    smove t6, a0
    and t7, a0, 2
    bne t7, zero, .L425
    bra .L373
.L425:
    bra .L374
.L373:
    add.l t6, s4, 112
    ldu.l t7, 112[s4]
    ldu.l t1, 304[sp]
    bne t7, t1, .L374
    smove t0, s10
    st.l s10, 404[sp]
    movei s6, 0
    bra .L382
.L374:
    ldu.l t6, 340[sp]
.L375:
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    movei t1, 32
    beq t7, t1, .L428
    bra .L427
.L428:
    bra .L376
.L427:
    movei t1, 45
    beq t7, t1, .L430
    bra .L429
.L430:
    bra .L377
.L429:
    movei t1, 43
    beq t7, t1, .L432
    bra .L431
.L432:
    bra .L378
.L431:
    smove s6, t6
    movei t0, 1
    st.l t0, 356[sp]
    bra .L379
.L376:
    add.l t7, t6, 1
    smove t6, t7
    bra .L375
.L377:
    add.l t8, t6, 1
    smove s6, t8
    movei t0, 0
    st.l t0, 356[sp]
    bra .L379
.L378:
    add.l t7, t6, 1
    smove s6, t7
    movei t0, 1
    st.l t0, 356[sp]
.L379:
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    movei t1, 208
    adds.l t7, t6, t1
    and t7, t7, t0
    movei t1, 10
    bgeu t7, t1, .L433
    smove t7, t6
    movei t8, 0
    smove t0, s6
    st.l s6, 372[sp]
    bra .L380
.L433:
    movei t0, 0
    st.l t0, 396[sp]
    bra .L381
.L380:
    movei t1, 10
    mulu t8, t1
    getmd P, s6
    add.l t2, t7, -48
    st.l t2, 376[sp]
    adds.l t6, t2, s6
    ldu.l s6, 372[sp]
    add.l s6, s6, 1
    ldu.b t1, 0[s6]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 380[sp]
    smove t0, t1
    movei t1, 208
    adds.l t2, t0, t1
    movei t0, 255
    and t2, t2, t0
    st.l t2, 384[sp]
    smove t0, t2
    movei t1, 10
    bgeu t2, t1, .L434
    ldu.l t7, 380[sp]
    smove t8, t6
    smove t0, s6
    st.l s6, 372[sp]
    bra .L380
.L434:
    smove t0, t6
    st.l t6, 396[sp]
.L381:
    ldu.l t1, 396[sp]
    subs.l t6, zero, t1
    ldu.l t0, 356[sp]
    ldu.l t1, 396[sp]
    smove t7, t6
    cmove.ne t7, t0, t1
    ldu.l t1, 336[sp]
    st.l zero, 0[t1]
    smove t0, t7
    st.l t7, 404[sp]
    movei s6, 1
.L382:
    beq s6, zero, .L435
    bra .L383
.L435:
    movei s0, 0
    bra .L418
.L383:
    movei t0, 6396
    adds.l t6, s4, t0
    ldu.l t7, 0[t6]
    adds.l t6, s4, t0
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    ldu.l t1, 316[sp]
    slts t6, t7, t1
    ldu.l t0, 324[sp]
    ldu.l t1, 316[sp]
    adds.l s6, t0, t1
    slts t2, t7, s6
    se t2, t2, zero
    st.l t2, 412[sp]
    movei t1, 1
    smove s6, t2
    cmove.ne s6, t6, t1
    ldu.l t1, 320[sp]
    slts t6, t8, t1
    movei t1, 1
    smove t3, t6
    cmove.ne t3, s6, t1
    st.l t3, 416[sp]
    ldu.l t1, 320[sp]
    adds.l t6, s8, t1
    slts s6, t8, t6
    se s6, s6, zero
    smove t0, t3
    movei t1, 1
    smove t6, s6
    cmove.ne t6, t3, t1
    beq t6, zero, .L384
    movei t0, 0
    st.l t0, 488[sp]
    bra .L389
.L384:
    movei t0, 4464
    adds.l t6, s4, t0
    ldu.l s6, 0[t6]
    add.l t6, s6, -1
    adds.l s6, s4, t0
    add.l s6, s6, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l s6, s6, t1
    ldu.l t1, 0[s6]
    st.l t1, 420[sp]
    movei t0, 4464
    adds.l s6, s4, t0
    add.l s6, s6, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l s6, s6, t1
    add.l s6, s6, 4
    ldu.l t1, 0[s6]
    st.l t1, 424[sp]
    movei t0, 4464
    adds.l s6, s4, t0
    add.l s6, s6, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l s6, s6, t1
    add.l s6, s6, 8
    ldu.l t1, 0[s6]
    st.l t1, 428[sp]
    movei t0, 4464
    adds.l s6, s4, t0
    add.l s6, s6, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l s6, s6, t1
    add.l s6, s6, 12
    ldu.l t6, 0[s6]
    ldu.l t1, 420[sp]
    slts s6, t7, t1
    ldu.l t0, 428[sp]
    ldu.l t1, 420[sp]
    adds.l t2, t0, t1
    st.l t2, 432[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 436[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, s6, t1
    st.l t3, 440[sp]
    ldu.l t1, 424[sp]
    slts s6, t8, t1
    smove t0, t3
    movei t1, 1
    smove t3, s6
    cmove.ne t3, t0, t1
    st.l t3, 444[sp]
    ldu.l t1, 424[sp]
    adds.l s6, t6, t1
    slts t6, t8, s6
    se t6, t6, zero
    smove t0, t3
    movei t1, 1
    smove t8, t6
    cmove.ne t8, t3, t1
    beq t8, zero, .L385
    movei t0, 0
    st.l t0, 488[sp]
    bra .L389
.L385:
    movei t0, 4428
    adds.l t6, s4, t0
    ldu.l t8, 0[t6]
    add.l t6, s4, 148
    smove s6, t8
.L386:
    add.l t8, s6, -1
    bne s6, zero, .L387
    movei t0, 0
    st.l t0, 488[sp]
    bra .L389
.L387:
    movei t0, 4428
    adds.l t2, s4, t0
    add.l t2, t2, 4
    movei t0, 2
    lsl t1, t8, t0
    adds.l t2, t2, t1
    st.l t2, 456[sp]
    ldu.l t1, 0[t2]
    st.l t1, 460[sp]
    ldu.l t1, 0[t6]
    st.l t1, 464[sp]
    ldu.l t0, 460[sp]
    bne t0, t1, .L388
    movei t0, 1
    st.l t0, 488[sp]
    bra .L389
.L388:
    ldu.l t2, 460[sp]
    st.l t2, 472[sp]
    ldu.l t1, 0[t2]
    st.l t1, 476[sp]
    smove t0, t1
    bne t1, zero, .L440
    smove s6, t8
    bra .L386
.L440:
    movei t0, 0
    st.l t0, 488[sp]
.L389:
    add.l s6, s4, 112
    ldu.l t6, 112[s4]
    ldu.l t1, 304[sp]
    bne t6, t1, .L441
    bra .L390
.L441:
    bra .L391
.L390:
    add.l t6, s4, 140
    movei t0, 1
    st.l t0, 140[s4]
.L391:
    and t6, s5, 4
    bne t6, zero, .L442
    bra .L392
.L442:
    bra .L405
.L392:
    ldu.l t0, 488[sp]
    beq t0, zero, .L443
    bra .L393
.L443:
    bra .L395
.L393:
    movei t0, 6428
    adds.l t6, s4, t0
    ldu.l t1, 0[t6]
    st.l t1, 496[sp]
    smove t0, t1
    bne t1, zero, .L444
    bra .L394
.L444:
    bra .L395
.L394:
    add.l t6, s4, 108
    ldu.l t0, 304[sp]
    st.l t0, 108[s4]
.L395:
    ldu.l t1, 304[sp]
    bne t6, t1, .L445
    bra .L396
.L445:
    bra .L400
.L396:
    ldu.l t0, 332[sp]
    ldu.l t6, 0[t0]
    se t8, t6, zero
    ldu.l t0, 488[sp]
    or t6, t0, t8
    movei t0, 1
    and t6, t6, t0
    beq t6, zero, .L397
    bra .L398
.L397:
    st.l zero, 0[s6]
    add.l t6, s4, 140
    movei t0, 1
    st.l t0, 140[s4]
.L398:
    movei t0, 6428
    adds.l t6, s4, t0
    ldu.l t8, 0[t6]
    and t6, s5, 256
    or t2, t8, t6
    st.l t2, 500[sp]
    smove t0, t2
    bne t2, zero, .L447
    bra .L399
.L447:
    bra .L400
.L399:
    st.l zero, 0[s6]
    add.l t6, s4, 140
    movei t0, 1
    st.l t0, 140[s4]
.L400:
    add.l t6, s4, 108
    ldu.l t8, 108[s4]
    ldu.l t1, 304[sp]
    bne t8, t1, .L448
    bra .L401
.L448:
    bra .L405
.L401:
    ldu.l t0, 332[sp]
    ldu.l t8, 0[t0]
    bne t8, zero, .L402
    bra .L403
.L402:
    ldu.l t0, 304[sp]
    st.l t0, 0[s6]
    add.l t8, s4, 140
    movei t0, 1
    st.l t0, 140[s4]
    bra .L405
.L403:
    ldu.l t0, 488[sp]
    beq t0, zero, .L404
    bra .L405
.L404:
    st.l zero, 0[t6]
.L405:
    ldu.l t6, 0[s6]
    ldu.l t1, 304[sp]
    bne t6, t1, .L451
    bra .L406
.L451:
    ldu.l t6, 404[sp]
    bra .L409
.L406:
    movei t0, 6428
    adds.l t6, s4, t0
    ldu.l t8, 0[t6]
    ldu.l t0, 332[sp]
    ldu.l t6, 0[t0]
    or t2, t6, t8
    st.l t2, 512[sp]
    smove t0, t2
    movei t1, 1
    bne t2, t1, .L452
    bra .L407
.L452:
    ldu.l t6, 404[sp]
    bra .L409
.L407:
    ldu.l t1, 316[sp]
    subs.l t6, t7, t1
    subs.l t7, s3, s2
    mulu t6, t7
    getmd P, t8
    ldu.l t1, 324[sp]
    div t8, t1
    getmd Q, t6
    adds.l t7, t6, s2
    bne s0, zero, .L408
    smove t6, t7
    bra .L409
.L408:
    movei t1, 2
    div s0, t1
    getmd Q, t6
    adds.l t8, t7, t6
    div t8, s0
    getmd Q, t3
    mulu t3, s0
    getmd P, t3
    subs.l t6, t8, t3
    subs.l s0, t8, t6
    smove t6, s0
.L409:
    slts t7, t6, s2
    smove t8, t6
    cmove.ne t8, t7, s2
    slts t6, s3, t8
    smove s0, t8
    cmove.ne s0, t6, s3
    st.l s0, 0[s1]
    se t6, s10, s0
    movei t2, 4
    smove s1, t2
    cmove.ne s1, t6, zero
    and t6, s5, 8
    bne t6, zero, .L454
    bra .L410
.L454:
    bra .L413
.L410:
    ldu.l t6, 0[s6]
    ldu.l t1, 304[sp]
    bne t6, t1, .L411
    movei t6, 11
    bra .L412
.L411:
    ldu.l t7, 108[s4]
    ldu.l t1, 304[sp]
    se t6, t7, t1
    movei t1, 10
    movei t2, 9
    smove t7, t2
    cmove.ne t7, t6, t1
    smove t6, t7
.L412:
    add.l t7, s4, 8
    ldu.l t8, 8[s4]
    smove a0, s4
    ldu.l a1, 316[sp]
    ldu.l a2, 320[sp]
    ldu.l a3, 324[sp]
    smove a4, s8
    smove a5, t6
    smove t0, t8
    callr lr, t8
.L413:
    ldu.l t7, 104[s4]
    ldu.l t7, 32[t7]
    subs.l t6, s0, s2
    ldu.l t0, 324[sp]
    subs.l t8, t0, t7
    mulu t8, t6
    getmd P, s0
    subs.l t6, s3, s2
    div s0, t6
    getmd Q, t8
    ldu.l t1, 316[sp]
    adds.l a1, t8, t1
    bne t6, zero, .L456
    bra .L414
.L456:
    bra .L417
.L414:
    ldu.l t8, 0[s6]
    ldu.l t1, 304[sp]
    bne t8, t1, .L415
    movei t8, 8
    bra .L416
.L415:
    ldu.l s0, 108[s4]
    ldu.l t1, 304[sp]
    se t8, s0, t1
    movei t1, 7
    movei t2, 6
    smove s0, t2
    cmove.ne s0, t8, t1
    smove t8, s0
.L416:
    add.l s0, s4, 8
    ldu.l s2, 8[s4]
    smove a0, s4
    ldu.l a2, 320[sp]
    smove a3, t7
    smove a4, s8
    smove a5, t8
    smove t0, s2
    callr lr, s2
.L417:
    st.b zero, 0[s9]
    smove a0, s4
    smove a1, s9
    ldu.l a2, 316[sp]
    ldu.l a3, 320[sp]
    ldu.l a4, 324[sp]
    smove a5, s8
    movei a6, 0
    smove a7, s5
    call lr, mu_draw_control_text
    smove s0, s1
.L418:
    smove a0, s0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    movei t0, 536
    adds.l sp, sp, t0
    jump lr
mu_number_ex:
    add.l sp, sp, -448
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s2, a0
    smove s1, a1
    smove s0, a2
    st.l a3, 104[sp]
    smove s3, a4
    add.l s4, sp, 108
    add.l s5, sp, 124
    add.l t6, sp, 128
    add.l s6, sp, 256
    st.l s1, 124[sp]
    smove s7, t6
    smove t6, s5
    movei t0, 4596
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    bge zero, t8, .L512
    bra .L461
.L512:
    movei t8, 33052
    movei t4, 16
    lsl t8, t8, t4
    movei t5, 40389
    adds.l t8, t8, t5
    bra .L462
.L461:
    add.l t7, t8, -1
    movei t0, 4596
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    smove t8, t7
.L462:
    smove t7, t8
    smove s8, t6
    movei s5, 4
.L463:
    add.l t6, s5, -1
    add.l t8, s8, 1
    ldu.b s9, 0[s8]
    movei t0, 255
    and s9, s9, t0
    and s10, s9, t0
    xor s9, t7, s10
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu s9, t1
    getmd P, s10
    bne t6, zero, .L513
    bra .L464
.L513:
    smove t7, s10
    smove s8, t8
    smove s5, t6
    bra .L463
.L464:
    st.l s10, 116[s2]
    smove s5, s6
    smove a0, s6
    smove a1, s2
    call lr, mu_layout_next
    ldu.l s8, 0[s1]
    ldu.l s9, 0[s6]
    ldu.l t1, 4[s6]
    st.l t1, 288[sp]
    ldu.l t1, 8[s6]
    st.l t1, 292[sp]
    ldu.l s6, 12[s6]
    st.l s4, 296[sp]
    st.l s9, 0[s4]
    ldu.l t0, 288[sp]
    st.l t0, 4[s4]
    ldu.l t0, 292[sp]
    st.l t0, 8[s4]
    st.l s6, 12[s4]
    movei t0, 6432
    adds.l t2, s2, t0
    st.l t2, 300[sp]
    smove t0, t2
    ldu.l t6, 0[t2]
    movei t1, 1
    bne t6, t1, .L514
    bra .L465
.L514:
    bra .L468
.L465:
    movei t0, 6436
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    and t6, t7, 1
    bne t6, zero, .L466
    bra .L468
.L466:
    add.l t6, s2, 108
    ldu.l t7, 108[s2]
    bne t7, s10, .L516
    bra .L467
.L516:
    bra .L468
.L467:
    st.l s10, 288[s2]
    add.l t6, s2, 160
    st.b zero, 160[s2]
.L468:
    add.l t2, s2, 288
    st.l t2, 304[sp]
    smove t0, t2
    ldu.l t6, 288[s2]
    bne t6, s10, .L517
    bra .L469
.L517:
    bra .L480
.L469:
    add.l t2, s2, 160
    st.l t2, 308[sp]
    smove a0, s2
    smove a1, t2
    movei a2, 127
    smove a3, s10
    smove a4, s4
    movei a5, 0
    call lr, mu_textbox_raw
    smove t6, a0
    and t7, a0, 2
    bne t7, zero, .L518
    bra .L470
.L518:
    bra .L471
.L470:
    add.l t6, s2, 112
    ldu.l t7, 112[s2]
    bne t7, s10, .L471
    bra .L510
.L471:
    ldu.l t6, 308[sp]
.L472:
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    movei t1, 32
    beq t7, t1, .L521
    bra .L520
.L521:
    bra .L473
.L520:
    movei t1, 45
    beq t7, t1, .L523
    bra .L522
.L523:
    bra .L474
.L522:
    movei t1, 43
    beq t7, t1, .L525
    bra .L524
.L525:
    bra .L475
.L524:
    smove s4, t6
    movei t0, 1
    st.l t0, 324[sp]
    bra .L476
.L473:
    add.l t7, t6, 1
    smove t6, t7
    bra .L472
.L474:
    add.l t8, t6, 1
    smove s4, t8
    movei t0, 0
    st.l t0, 324[sp]
    bra .L476
.L475:
    add.l t7, t6, 1
    smove s4, t7
    movei t0, 1
    st.l t0, 324[sp]
.L476:
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    movei t1, 208
    adds.l t7, t6, t1
    and t7, t7, t0
    movei t1, 10
    bgeu t7, t1, .L526
    smove t7, t6
    movei t8, 0
    smove t0, s4
    st.l s4, 340[sp]
    bra .L477
.L526:
    movei t0, 0
    st.l t0, 364[sp]
    bra .L478
.L477:
    movei t1, 10
    mulu t8, t1
    getmd P, s4
    add.l t2, t7, -48
    st.l t2, 344[sp]
    adds.l t6, t2, s4
    ldu.l s4, 340[sp]
    add.l s4, s4, 1
    ldu.b t1, 0[s4]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 348[sp]
    smove t0, t1
    movei t1, 208
    adds.l t2, t0, t1
    movei t0, 255
    and t2, t2, t0
    st.l t2, 352[sp]
    smove t0, t2
    movei t1, 10
    bgeu t2, t1, .L527
    ldu.l t7, 348[sp]
    smove t8, t6
    smove t0, s4
    st.l s4, 340[sp]
    bra .L477
.L527:
    smove t0, t6
    st.l t6, 364[sp]
.L478:
    ldu.l t1, 364[sp]
    subs.l t6, zero, t1
    ldu.l t0, 324[sp]
    ldu.l t1, 364[sp]
    smove t7, t6
    cmove.ne t7, t0, t1
    st.l t7, 0[s1]
    ldu.l t1, 304[sp]
    st.l zero, 0[t1]
.L480:
    movei t0, 6396
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    adds.l t6, s2, t0
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    slts t6, t7, s9
    ldu.l t0, 292[sp]
    adds.l s4, t0, s9
    slts t2, t7, s4
    se t2, t2, zero
    st.l t2, 368[sp]
    movei t1, 1
    smove s4, t2
    cmove.ne s4, t6, t1
    ldu.l t1, 288[sp]
    slts t6, t8, t1
    movei t1, 1
    smove t3, t6
    cmove.ne t3, s4, t1
    st.l t3, 372[sp]
    ldu.l t1, 288[sp]
    adds.l t6, s6, t1
    slts s4, t8, t6
    se s4, s4, zero
    smove t0, t3
    movei t1, 1
    smove t6, s4
    cmove.ne t6, t3, t1
    beq t6, zero, .L481
    movei s4, 0
    bra .L486
.L481:
    movei t0, 4464
    adds.l t6, s2, t0
    ldu.l s4, 0[t6]
    add.l t6, s4, -1
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l s4, s4, t1
    ldu.l t1, 0[s4]
    st.l t1, 376[sp]
    movei t0, 4464
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l s4, s4, t1
    add.l s4, s4, 4
    ldu.l t1, 0[s4]
    st.l t1, 380[sp]
    movei t0, 4464
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l s4, s4, t1
    add.l s4, s4, 8
    ldu.l t1, 0[s4]
    st.l t1, 384[sp]
    movei t0, 4464
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l s4, s4, t1
    add.l s4, s4, 12
    ldu.l t6, 0[s4]
    ldu.l t1, 376[sp]
    slts s4, t7, t1
    ldu.l t0, 384[sp]
    ldu.l t1, 376[sp]
    adds.l t2, t0, t1
    st.l t2, 388[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 392[sp]
    movei t1, 1
    smove t7, t2
    cmove.ne t7, s4, t1
    ldu.l t1, 380[sp]
    slts s4, t8, t1
    movei t1, 1
    smove t3, s4
    cmove.ne t3, t7, t1
    st.l t3, 396[sp]
    ldu.l t1, 380[sp]
    adds.l t7, t6, t1
    slts t6, t8, t7
    se t6, t6, zero
    smove t0, t3
    movei t1, 1
    smove t7, t6
    cmove.ne t7, t3, t1
    beq t7, zero, .L482
    movei s4, 0
    bra .L486
.L482:
    movei t0, 4428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    add.l t6, s2, 148
    smove t8, t7
.L483:
    add.l t7, t8, -1
    bne t8, zero, .L484
    movei s4, 0
    bra .L486
.L484:
    movei t0, 4428
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l s4, s4, t1
    ldu.l t1, 0[s4]
    st.l t1, 404[sp]
    ldu.l s4, 0[t6]
    smove t0, t1
    bne t1, s4, .L485
    movei s4, 1
    bra .L486
.L485:
    ldu.l s4, 404[sp]
    ldu.l t1, 0[s4]
    st.l t1, 412[sp]
    smove t0, t1
    bne t1, zero, .L532
    smove t8, t7
    bra .L483
.L532:
    movei s4, 0
.L486:
    add.l t6, s2, 112
    ldu.l t7, 112[s2]
    bne t7, s10, .L533
    bra .L487
.L533:
    bra .L488
.L487:
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L488:
    and t7, s3, 4
    bne t7, zero, .L534
    bra .L489
.L534:
    bra .L502
.L489:
    beq s4, zero, .L535
    bra .L490
.L535:
    bra .L492
.L490:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t1, 0[t7]
    st.l t1, 424[sp]
    smove t0, t1
    bne t1, zero, .L536
    bra .L491
.L536:
    bra .L492
.L491:
    add.l t7, s2, 108
    st.l s10, 108[s2]
.L492:
    bne t7, s10, .L537
    bra .L493
.L537:
    bra .L497
.L493:
    ldu.l t0, 300[sp]
    ldu.l t7, 0[t0]
    se t8, t7, zero
    or t7, s4, t8
    movei t0, 1
    and t7, t7, t0
    beq t7, zero, .L494
    bra .L495
.L494:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L495:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    and t7, s3, 256
    or t2, t8, t7
    st.l t2, 428[sp]
    smove t0, t2
    bne t2, zero, .L539
    bra .L496
.L539:
    bra .L497
.L496:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L497:
    add.l t7, s2, 108
    ldu.l t8, 108[s2]
    bne t8, s10, .L540
    bra .L498
.L540:
    bra .L502
.L498:
    ldu.l t0, 300[sp]
    ldu.l t8, 0[t0]
    bne t8, zero, .L499
    bra .L500
.L499:
    st.l s10, 0[t6]
    add.l t8, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L502
.L500:
    beq s4, zero, .L501
    bra .L502
.L501:
    st.l zero, 0[t7]
.L502:
    ldu.l t7, 0[t6]
    bne t7, s10, .L543
    bra .L503
.L543:
    bra .L505
.L503:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    movei t1, 1
    bne t8, t1, .L544
    bra .L504
.L544:
    bra .L505
.L504:
    movei t0, 6412
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    mulu t8, s0
    getmd P, t7
    ldu.l t8, 0[s1]
    adds.l s0, t8, t7
    st.l s0, 0[s1]
.L505:
    ldu.l t7, 0[s1]
    se t8, t7, s8
    movei t2, 4
    smove s0, t2
    cmove.ne s0, t8, zero
    and t7, s3, 8
    bne t7, zero, .L545
    bra .L506
.L545:
    bra .L509
.L506:
    ldu.l t7, 0[t6]
    bne t7, s10, .L507
    movei t6, 11
    bra .L508
.L507:
    ldu.l t7, 108[s2]
    se t6, t7, s10
    movei t1, 10
    movei t2, 9
    smove t7, t2
    cmove.ne t7, t6, t1
    smove t6, t7
.L508:
    add.l t7, s2, 8
    ldu.l t8, 8[s2]
    smove a0, s2
    smove a1, s9
    ldu.l a2, 288[sp]
    ldu.l a3, 292[sp]
    smove a4, s6
    smove a5, t6
    smove t0, t8
    callr lr, t8
.L509:
    st.b zero, 0[s7]
    smove a0, s2
    smove a1, s7
    smove a2, s9
    ldu.l a3, 288[sp]
    ldu.l a4, 292[sp]
    smove a5, s6
    movei a6, 0
    smove a7, s3
    call lr, mu_draw_control_text
    smove s1, s0
    bra .L511
.L510:
    movei s1, 0
.L511:
    smove a0, s1
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 448
    jump lr
header:
    add.l sp, sp, -432
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s3, a0
    smove s2, a1
    smove s0, a2
    smove s1, a3
    add.l s4, sp, 104
    add.l s5, sp, 108
    movei t6, 0
.L550:
    smove t1, t6
    adds.l t7, s2, t6
    ldu.b t8, 0[t7]
    movei t0, 255
    and t8, t8, t0
    add.l s6, t6, 1
    bne t8, zero, .L599
    bra .L551
.L599:
    smove t6, s6
    bra .L550
.L551:
    movei t0, 4596
    adds.l t7, s3, t0
    ldu.l t8, 0[t7]
    bge zero, t8, .L600
    bra .L552
.L600:
    movei t8, 33052
    movei t4, 16
    lsl t8, t8, t4
    movei t5, 40389
    adds.l t8, t8, t5
    bra .L553
.L552:
    add.l t7, t8, -1
    movei t0, 4596
    adds.l t8, s3, t0
    add.l t8, t8, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    smove t8, t7
.L553:
    bne t6, zero, .L601
    smove s9, t8
    bra .L555
.L601:
    smove t7, t8
    smove s6, s2
    smove s7, t6
.L554:
    add.l t6, s7, -1
    add.l s8, s6, 1
    ldu.b s9, 0[s6]
    movei t0, 255
    and s9, s9, t0
    and s10, s9, t0
    xor s9, t7, s10
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu s9, t1
    getmd P, s10
    bne t6, zero, .L602
    smove s9, s10
    bra .L555
.L602:
    smove t7, s10
    smove s6, s8
    smove s7, t6
    bra .L554
.L555:
    st.l s9, 116[s3]
    movei t6, 0
.L556:
    movei t0, 6332
    adds.l t7, s3, t0
    movei t0, 3
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t8, 0[t7]
    bne t8, s9, .L557
    smove s6, t6
    bra .L558
.L557:
    add.l t7, t6, 1
    movei t1, 8
    bne t7, t1, .L604
    movei s6, -1
    bra .L558
.L604:
    smove t6, t7
    bra .L556
.L558:
    smove s7, s4
    movei t0, -1
    st.l t0, 0[s4]
    movei t0, 4632
    adds.l t6, s3, t0
    ldu.l t7, 0[t6]
    add.l t6, t7, -1
    adds.l t7, s3, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 56
    smove t8, t7
    movei t7, 0
.L559:
    adds.l s4, s7, t7
    ldu.b s8, 0[s4]
    movei t0, 255
    and s8, s8, t0
    adds.l s4, t8, t7
    st.b s8, 0[s4]
    add.l s4, t7, 1
    movei t1, 4
    bne s4, t1, .L605
    bra .L560
.L605:
    smove t7, s4
    bra .L559
.L560:
    movei t0, 4632
    adds.l s8, s3, t0
    add.l s8, s8, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l s8, s8, t1
    add.l s8, s8, 120
    movei t0, 1
    st.l t0, 0[s8]
    movei t0, 4632
    adds.l t7, s3, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 32
    movei t0, 4632
    adds.l t8, s3, t0
    add.l t8, t8, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 136
    ldu.l s4, 0[t8]
    movei t0, 4632
    adds.l t8, s3, t0
    add.l t8, t8, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 128
    ldu.l s8, 0[t8]
    smove t8, t7
    move t7, s8
    movei t1, 32
    lsl s8, t7, t1
    move t7, s4
    or s4, s8, t7
    st.q s4, 0[t8]
    movei t0, 4632
    adds.l t7, s3, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 40
    add.l t7, t7, 4
    st.l zero, 0[t7]
    movei t0, 4632
    adds.l t7, s3, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 124
    st.l zero, 0[t7]
    movei t1, -1
    slts s4, t1, s6
    xor t6, s6, t1
    movei t1, 31
    lsr s8, t6, t1
    smove a0, s5
    smove a1, s3
    call lr, mu_layout_next
    ldu.l t1, 0[s5]
    st.l t1, 160[sp]
    ldu.l t1, 4[s5]
    st.l t1, 164[sp]
    ldu.l t1, 8[s5]
    st.l t1, 168[sp]
    ldu.l s5, 12[s5]
    movei t0, 6396
    adds.l t6, s3, t0
    ldu.l t7, 0[t6]
    adds.l t6, s3, t0
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    ldu.l t1, 160[sp]
    slts t6, t7, t1
    ldu.l t0, 168[sp]
    ldu.l t1, 160[sp]
    adds.l s10, t0, t1
    slts t2, t7, s10
    se t2, t2, zero
    st.l t2, 172[sp]
    movei t1, 1
    smove s10, t2
    cmove.ne s10, t6, t1
    ldu.l t1, 164[sp]
    slts t6, t8, t1
    movei t1, 1
    smove t3, t6
    cmove.ne t3, s10, t1
    st.l t3, 176[sp]
    ldu.l t1, 164[sp]
    adds.l s10, s5, t1
    slts t6, t8, s10
    se t6, t6, zero
    smove t0, t3
    movei t1, 1
    smove t3, t6
    cmove.ne t3, t0, t1
    st.l t3, 180[sp]
    smove t0, t3
    beq t3, zero, .L561
    movei t0, 0
    st.l t0, 276[sp]
    bra .L566
.L561:
    movei t0, 4464
    adds.l t6, s3, t0
    ldu.l t1, 0[t6]
    st.l t1, 184[sp]
    add.l t6, t1, -1
    movei t0, 4464
    adds.l t2, s3, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    st.l t2, 188[sp]
    ldu.l t1, 0[t2]
    st.l t1, 192[sp]
    movei t0, 4464
    adds.l t2, s3, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 4
    st.l t2, 196[sp]
    ldu.l t1, 0[t2]
    st.l t1, 200[sp]
    movei t0, 4464
    adds.l t2, s3, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 8
    st.l t2, 204[sp]
    ldu.l t1, 0[t2]
    st.l t1, 208[sp]
    movei t0, 4464
    adds.l t2, s3, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 12
    st.l t2, 212[sp]
    ldu.l t6, 0[t2]
    ldu.l t1, 192[sp]
    slts t2, t7, t1
    st.l t2, 216[sp]
    ldu.l t0, 208[sp]
    ldu.l t1, 192[sp]
    adds.l t2, t0, t1
    st.l t2, 220[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 224[sp]
    ldu.l t0, 216[sp]
    movei t1, 1
    smove t7, t2
    cmove.ne t7, t0, t1
    ldu.l t1, 200[sp]
    slts t2, t8, t1
    st.l t2, 228[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t7, t1
    st.l t3, 232[sp]
    ldu.l t1, 200[sp]
    adds.l t7, t6, t1
    slts t6, t8, t7
    se t6, t6, zero
    smove t0, t3
    movei t1, 1
    smove t7, t6
    cmove.ne t7, t3, t1
    beq t7, zero, .L562
    movei t0, 0
    st.l t0, 276[sp]
    bra .L566
.L562:
    movei t0, 4428
    adds.l t6, s3, t0
    ldu.l t7, 0[t6]
    add.l t6, s3, 148
    smove t8, t7
.L563:
    add.l t7, t8, -1
    bne t8, zero, .L564
    movei t0, 0
    st.l t0, 276[sp]
    bra .L566
.L564:
    movei t0, 4428
    adds.l t2, s3, t0
    add.l t2, t2, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t2, t2, t1
    st.l t2, 244[sp]
    ldu.l t1, 0[t2]
    st.l t1, 248[sp]
    ldu.l t1, 0[t6]
    st.l t1, 252[sp]
    ldu.l t0, 248[sp]
    bne t0, t1, .L565
    movei t0, 1
    st.l t0, 276[sp]
    bra .L566
.L565:
    ldu.l t2, 248[sp]
    st.l t2, 260[sp]
    ldu.l t1, 0[t2]
    st.l t1, 264[sp]
    smove t0, t1
    bne t1, zero, .L610
    smove t8, t7
    bra .L563
.L610:
    movei t0, 0
    st.l t0, 276[sp]
.L566:
    add.l t6, s3, 112
    ldu.l t7, 112[s3]
    bne t7, s9, .L611
    bra .L567
.L611:
    bra .L568
.L567:
    add.l t7, s3, 140
    movei t0, 1
    st.l t0, 140[s3]
.L568:
    ldu.l t0, 276[sp]
    beq t0, zero, .L612
    bra .L569
.L612:
    bra .L571
.L569:
    movei t0, 6428
    adds.l t7, s3, t0
    ldu.l t1, 0[t7]
    st.l t1, 280[sp]
    smove t0, t1
    bne t1, zero, .L613
    bra .L570
.L613:
    bra .L571
.L570:
    add.l t7, s3, 108
    st.l s9, 108[s3]
.L571:
    bne t7, s9, .L614
    bra .L572
.L614:
    bra .L576
.L572:
    movei t0, 6432
    adds.l t7, s3, t0
    ldu.l t8, 0[t7]
    se t7, t8, zero
    ldu.l t0, 276[sp]
    or t8, t0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L573
    bra .L574
.L573:
    st.l zero, 0[t6]
    add.l t7, s3, 140
    movei t0, 1
    st.l t0, 140[s3]
.L574:
    movei t0, 6428
    adds.l t7, s3, t0
    ldu.l t8, 0[t7]
    bne t8, zero, .L616
    bra .L575
.L616:
    bra .L576
.L575:
    st.l zero, 0[t6]
    add.l t7, s3, 140
    movei t0, 1
    st.l t0, 140[s3]
.L576:
    add.l t7, s3, 108
    ldu.l t8, 108[s3]
    bne t8, s9, .L617
    bra .L577
.L617:
    bra .L581
.L577:
    movei t0, 6432
    adds.l t8, s3, t0
    ldu.l t1, 0[t8]
    st.l t1, 288[sp]
    smove t0, t1
    bne t1, zero, .L578
    bra .L579
.L578:
    st.l s9, 0[t6]
    add.l t8, s3, 140
    movei t0, 1
    st.l t0, 140[s3]
    bra .L581
.L579:
    ldu.l t0, 276[sp]
    beq t0, zero, .L580
    bra .L581
.L580:
    st.l zero, 0[t7]
.L581:
    movei t0, 6432
    adds.l t8, s3, t0
    ldu.l t1, 0[t8]
    st.l t1, 292[sp]
    smove t0, t1
    movei t1, 1
    bne t0, t1, .L620
    bra .L582
.L620:
    movei t0, 0
    st.l t0, 304[sp]
    bra .L583
.L582:
    ldu.l t8, 0[t6]
    se t2, t8, s9
    st.l t2, 296[sp]
    movei t0, 1
    and t8, t2, t0
    smove t0, t8
    st.l t8, 304[sp]
.L583:
    movei t0, -1
    bge t0, s6, .L621
    bra .L584
.L621:
    bra .L588
.L584:
    ldu.l t0, 304[sp]
    bne t0, s8, .L585
    bra .L586
.L585:
    add.l s8, s3, 144
    ldu.l t1, 144[s3]
    st.l t1, 308[sp]
    smove t8, s6
    smove t0, t1
    st.l t1, 392[sp]
    bra .L592
.L586:
    movei t0, 6332
    adds.l s8, s3, t0
    movei t0, 3
    lsl t1, s6, t0
    adds.l s8, s8, t1
    smove t2, s8
    st.l s8, 312[sp]
    movei s8, 0
.L587:
    ldu.l t2, 312[sp]
    adds.l t2, t2, s8
    st.l t2, 320[sp]
    st.b zero, 0[t2]
    add.l t2, s8, 1
    st.l t2, 324[sp]
    smove t0, t2
    movei t1, 8
    bne t2, t1, .L623
    bra .L593
.L623:
    ldu.l s8, 324[sp]
    bra .L587
.L588:
    ldu.l t0, 304[sp]
    bne t0, s8, .L589
    bra .L593
.L589:
    ldu.l s8, 144[s3]
    smove t8, s8
    movei t0, -1
    st.l t0, 340[sp]
    movei t0, 0
    st.l t0, 348[sp]
.L590:
    movei t0, 6332
    adds.l t2, s3, t0
    ldu.l t1, 348[sp]
    movei t0, 3
    lsl t1, t1, t0
    adds.l t2, t2, t1
    add.l t2, t2, 4
    st.l t2, 352[sp]
    ldu.l t1, 0[t2]
    st.l t1, 356[sp]
    slts t2, t1, t8
    st.l t2, 360[sp]
    smove t0, t2
    ldu.l t1, 348[sp]
    ldu.l t2, 340[sp]
    smove t3, t2
    cmove.ne t3, t0, t1
    st.l t3, 364[sp]
    ldu.l t0, 360[sp]
    ldu.l t1, 356[sp]
    smove t3, t8
    cmove.ne t3, t0, t1
    st.l t3, 368[sp]
    ldu.l t0, 348[sp]
    add.l t2, t0, 1
    st.l t2, 372[sp]
    smove t0, t2
    movei t1, 8
    bne t2, t1, .L625
    bra .L591
.L625:
    ldu.l t8, 368[sp]
    ldu.l t0, 364[sp]
    st.l t0, 340[sp]
    ldu.l t0, 372[sp]
    st.l t0, 348[sp]
    bra .L590
.L591:
    movei t0, 6332
    adds.l t2, s3, t0
    ldu.l t1, 364[sp]
    movei t0, 3
    lsl t1, t1, t0
    adds.l t2, t2, t1
    st.l t2, 380[sp]
    smove t1, t2
    st.l s9, 0[t2]
    ldu.l t8, 364[sp]
    smove t0, s8
    st.l s8, 392[sp]
.L592:
    movei t0, 6332
    adds.l s8, s3, t0
    movei t0, 3
    lsl t1, t8, t0
    adds.l s8, s8, t1
    add.l s8, s8, 4
    ldu.l t0, 392[sp]
    st.l t0, 0[s8]
.L593:
    bne s0, zero, .L594
    bra .L595
.L594:
    ldu.l t8, 0[t7]
    bne t8, s9, .L627
    movei t7, 7
    bra .L597
.L627:
    bra .L598
.L595:
    ldu.l t8, 0[t6]
    bne t8, s9, .L596
    movei t7, 8
    bra .L597
.L596:
    ldu.l t6, 0[t7]
    se t7, t6, s9
    movei t1, 7
    movei t2, 6
    smove t6, t2
    cmove.ne t6, t7, t1
    smove t7, t6
.L597:
    add.l t6, s3, 8
    ldu.l t8, 8[s3]
    smove a0, s3
    ldu.l a1, 160[sp]
    ldu.l a2, 164[sp]
    ldu.l a3, 168[sp]
    smove a4, s5
    smove a5, t7
    smove t0, t8
    callr lr, t8
.L598:
    movei t1, 4096
    and t6, s1, t1
    se t7, t6, zero
    slts t6, s6, zero
    smove s0, s4
    cmove.ne s0, t7, t6
    movei t1, 3
    movei t2, 4
    smove a1, t2
    cmove.ne a1, s0, t1
    add.l s1, s3, 104
    ldu.l t7, 104[s3]
    add.l a6, t7, 36
    smove a0, s3
    ldu.l a2, 160[sp]
    ldu.l a3, 164[sp]
    smove a4, s5
    smove a5, s5
    call lr, mu_draw_icon
    ldu.l t6, 0[s1]
    ldu.l t8, 12[t6]
    subs.l t7, s5, t8
    ldu.l t1, 160[sp]
    adds.l s4, t7, t1
    ldu.l s6, 0[t6]
    ldu.l t7, 0[s3]
    smove a0, s6
    smove a1, s2
    movei a2, -1
    callr lr, t7
    st.l a0, 400[sp]
    movei t0, 4464
    adds.l s8, s3, t0
    ldu.l t6, 0[s8]
    add.l t7, t6, -1
    adds.l t8, s3, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l s9, 0[t8]
    movei t0, 4464
    adds.l t8, s3, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 404[sp]
    movei t0, 4464
    adds.l t8, s3, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 408[sp]
    movei t0, 4464
    adds.l t8, s3, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t7, 0[t8]
    slts t8, s9, s4
    smove t3, s9
    cmove.ne t3, t8, s4
    st.l t3, 412[sp]
    ldu.l t0, 404[sp]
    ldu.l t1, 164[sp]
    slts t8, t0, t1
    ldu.l t1, 164[sp]
    ldu.l t2, 404[sp]
    smove t3, t2
    cmove.ne t3, t8, t1
    st.l t3, 416[sp]
    ldu.l t0, 168[sp]
    ldu.l t1, 160[sp]
    adds.l t8, t0, t1
    ldu.l t0, 408[sp]
    adds.l t2, t0, s9
    st.l t2, 420[sp]
    slts s9, t8, t2
    smove t3, t2
    cmove.ne t3, s9, t8
    st.l t3, 424[sp]
    ldu.l t1, 404[sp]
    adds.l t8, t7, t1
    slts t7, s10, t8
    smove s9, t8
    cmove.ne s9, t7, s10
    ldu.l t1, 416[sp]
    slts t7, s9, t1
    ldu.l t1, 416[sp]
    subs.l t8, s9, t1
    smove s9, t8
    cmove.ne s9, t7, zero
    ldu.l t1, 412[sp]
    slts t7, t3, t1
    ldu.l t1, 412[sp]
    subs.l t8, t3, t1
    smove s10, t8
    cmove.ne s10, t7, zero
    movei t0, 4464
    adds.l t7, s3, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t0, 412[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s3, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l t0, 416[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s3, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    st.l s10, 0[t7]
    movei t0, 4464
    adds.l t7, s3, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    st.l s9, 0[t7]
    ldu.l t6, 0[s8]
    add.l t7, t6, 1
    st.l t7, 0[s8]
    ldu.l t7, 4[s3]
    smove a0, s6
    callr lr, t7
    ldu.l t7, 0[s1]
    add.l t8, t7, 12
    ldu.l s1, 12[t7]
    adds.l a4, s1, s4
    subs.l s1, s5, a0
    movei t1, 2
    div s1, t1
    getmd Q, t6
    ldu.l t1, 164[sp]
    adds.l a5, t6, t1
    add.l a6, t7, 36
    smove a0, s3
    smove a1, s6
    smove a2, s2
    movei a3, -1
    call lr, mu_draw_text
    ldu.l t6, 0[s8]
    add.l t7, t6, -1
    st.l t7, 0[s8]
    movei t1, 1
    xor t6, s0, t1
    movei t0, 1
    and t6, t6, t0
    and s0, t6, t0
    smove a0, s0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 432
    jump lr
mu_begin_window_ex:
    movei t0, 552
    subs.l sp, sp, t0
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s2, a0
    smove s0, a1
    smove t6, a2
    smove t7, a3
    smove t8, a4
    smove s3, a5
    smove s1, a6
    movei s4, 0
.L632:
    smove t1, s4
    adds.l s5, s0, s4
    ldu.b s6, 0[s5]
    movei t0, 255
    and s6, s6, t0
    add.l s7, s4, 1
    bne s6, zero, .L757
    bra .L633
.L757:
    smove s4, s7
    bra .L632
.L633:
    movei t0, 4596
    adds.l s5, s2, t0
    ldu.l s6, 0[s5]
    bge zero, s6, .L758
    bra .L634
.L758:
    movei s6, 33052
    movei t4, 16
    lsl s6, s6, t4
    movei t5, 40389
    adds.l s6, s6, t5
    bra .L635
.L634:
    add.l s7, s6, -1
    movei t0, 4596
    adds.l s6, s2, t0
    add.l s6, s6, 4
    movei t0, 2
    lsl t1, s7, t0
    adds.l s6, s6, t1
    ldu.l s7, 0[s6]
    smove s6, s7
.L635:
    bne s4, zero, .L759
    smove t0, s6
    st.l s6, 148[sp]
    bra .L637
.L759:
    smove s7, s6
    smove s8, s0
    smove s9, s4
.L636:
    add.l s4, s9, -1
    add.l s10, s8, 1
    ldu.b t1, 0[s8]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 124[sp]
    movei t0, 255
    and t2, t1, t0
    st.l t2, 128[sp]
    xor t2, s7, t2
    st.l t2, 132[sp]
    smove t0, t2
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu t2, t1
    getmd P, t2
    st.l t2, 136[sp]
    bne s4, zero, .L760
    ldu.l t0, 136[sp]
    st.l t0, 148[sp]
    bra .L637
.L760:
    ldu.l s7, 136[sp]
    smove s8, s10
    smove s9, s4
    bra .L636
.L637:
    add.l s4, s2, 116
    ldu.l t0, 148[sp]
    st.l t0, 116[s2]
    movei s6, 0
.L638:
    movei t0, 5756
    adds.l s7, s2, t0
    movei t0, 3
    lsl t1, s6, t0
    adds.l s7, s7, t1
    ldu.l s8, 0[s7]
    ldu.l t1, 148[sp]
    bne s8, t1, .L639
    smove s8, s6
    bra .L640
.L639:
    add.l s7, s6, 1
    movei t1, 8
    bne s7, t1, .L762
    movei s8, -1
    bra .L640
.L762:
    smove s6, s7
    bra .L638
.L640:
    movei t0, -1
    bge t0, s8, .L763
    bra .L641
.L763:
    bra .L643
.L641:
    movei t0, 5820
    adds.l s6, s2, t0
    movei t0, 6
    lsl t1, s8, t0
    adds.l s6, s6, t1
    movei t0, 5820
    adds.l s7, s2, t0
    movei t0, 6
    lsl t1, s8, t0
    adds.l s7, s7, t1
    add.l s7, s7, 60
    ldu.l s9, 0[s7]
    sen s7, s9, zero
    movei t1, 2048
    and s9, s1, t1
    se s10, s9, zero
    or s9, s10, s7
    movei t0, 1
    and s9, s9, t0
    beq s9, zero, .L764
    bra .L642
.L764:
    smove s8, s6
    bra .L649
.L642:
    ldu.l s9, 144[s2]
    movei t0, 5756
    adds.l s7, s2, t0
    movei t0, 3
    lsl t1, s8, t0
    adds.l s7, s7, t1
    add.l s7, s7, 4
    st.l s9, 0[s7]
    smove s8, s6
    bra .L649
.L643:
    movei t1, 2048
    and s7, s1, t1
    bne s7, zero, .L765
    bra .L644
.L765:
    movei s8, 0
    bra .L649
.L644:
    ldu.l s8, 144[s2]
    smove s9, s8
    movei s10, -1
    movei s7, 0
.L645:
    movei t0, 5756
    adds.l t2, s2, t0
    movei t0, 3
    lsl t1, s7, t0
    adds.l t2, t2, t1
    add.l t2, t2, 4
    st.l t2, 172[sp]
    ldu.l t1, 0[t2]
    st.l t1, 176[sp]
    slts t2, t1, s9
    st.l t2, 180[sp]
    smove t3, s10
    cmove.ne t3, t2, s7
    st.l t3, 184[sp]
    smove t3, s9
    cmove.ne t3, t2, t1
    st.l t3, 188[sp]
    add.l t2, s7, 1
    st.l t2, 192[sp]
    smove t0, t2
    movei t1, 8
    bne t2, t1, .L766
    bra .L646
.L766:
    ldu.l s9, 188[sp]
    ldu.l s10, 184[sp]
    ldu.l s7, 192[sp]
    bra .L645
.L646:
    movei t0, 5756
    adds.l t2, s2, t0
    ldu.l t1, 184[sp]
    movei t0, 3
    lsl t1, t1, t0
    adds.l t2, t2, t1
    st.l t2, 200[sp]
    ldu.l t0, 148[sp]
    st.l t0, 0[t2]
    movei t0, 5756
    adds.l s7, s2, t0
    ldu.l t1, 184[sp]
    movei t0, 3
    lsl t1, t1, t0
    adds.l s7, s7, t1
    add.l s7, s7, 4
    st.l s8, 0[s7]
    movei t0, 5820
    adds.l s7, s2, t0
    ldu.l t1, 184[sp]
    movei t0, 6
    lsl t1, t1, t0
    adds.l s7, s7, t1
    smove s8, s7
    movei s9, 0
.L647:
    adds.l s10, s8, s9
    st.b zero, 0[s10]
    add.l s10, s9, 1
    movei t1, 64
    bne s10, t1, .L767
    bra .L648
.L767:
    smove s9, s10
    bra .L647
.L648:
    movei t0, 5820
    adds.l t2, s2, t0
    ldu.l t1, 184[sp]
    movei t0, 6
    lsl t1, t1, t0
    adds.l t2, t2, t1
    add.l t2, t2, 60
    st.l t2, 212[sp]
    movei t0, 1
    st.l t0, 0[t2]
    ldu.l s9, 136[s2]
    add.l s10, s9, 1
    st.l s10, 136[s2]
    movei t0, 5820
    adds.l s8, s2, t0
    ldu.l t1, 184[sp]
    movei t0, 6
    lsl t1, t1, t0
    adds.l s8, s8, t1
    add.l s8, s8, 56
    st.l s10, 0[s8]
    smove s8, s7
.L649:
    bne s8, zero, .L650
    movei a0, 0
    bra .L630
.L650:
    add.l s6, s8, 60
    ldu.l s7, 60[s8]
    bne s7, zero, .L651
    movei a0, 0
    bra .L630
.L651:
    ldu.l s7, 0[s5]
    movei t0, 4596
    adds.l s9, s2, t0
    add.l s9, s9, 4
    movei t0, 2
    lsl t1, s7, t0
    adds.l s9, s9, t1
    ldu.l t0, 148[sp]
    st.l t0, 0[s9]
    ldu.l s7, 0[s5]
    add.l s9, s7, 1
    st.l s9, 0[s5]
    add.l s7, s8, 8
    add.l s7, s7, 8
    ldu.l s9, 16[s8]
    bne s9, zero, .L770
    bra .L652
.L770:
    bra .L653
.L652:
    add.l s9, s8, 8
    st.l t6, 8[s8]
    st.l t7, 12[s8]
    st.l t8, 0[s7]
    add.l t6, s8, 8
    add.l t6, t6, 12
    st.l s3, 20[s8]
.L653:
    movei t0, 4428
    adds.l s3, s2, t0
    ldu.l t6, 0[s3]
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, t7, t1
    st.l s8, 0[t7]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    movei t0, 4392
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t8, t8, t1
    st.l s8, 0[t8]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l t7, 292[s2]
    add.l t8, s2, 292
    add.l t8, t8, 4
    adds.l t8, t8, t7
    movei t0, 1
    st.l t0, 0[t8]
    movei t0, 12
    st.l t0, 4[t8]
    ldu.l t7, 292[s2]
    add.l s9, t7, 12
    st.l s9, 292[s2]
    st.l zero, 8[t8]
    st.l t8, 0[s8]
    add.l s9, s8, 8
    ldu.l t6, 8[s8]
    add.l s10, s8, 8
    add.l s10, s10, 4
    ldu.l t7, 12[s8]
    ldu.l t8, 0[s7]
    add.l t2, s8, 8
    add.l t2, t2, 12
    st.l t2, 220[sp]
    ldu.l t1, 20[s8]
    st.l t1, 224[sp]
    movei t0, 6396
    adds.l t2, s2, t0
    st.l t2, 228[sp]
    ldu.l t1, 0[t2]
    st.l t1, 232[sp]
    movei t0, 6396
    adds.l t2, s2, t0
    add.l t2, t2, 4
    st.l t2, 236[sp]
    ldu.l t1, 0[t2]
    st.l t1, 240[sp]
    ldu.l t0, 232[sp]
    slts t2, t0, t6
    st.l t2, 244[sp]
    adds.l t2, t8, t6
    st.l t2, 248[sp]
    ldu.l t1, 232[sp]
    slts t6, t1, t2
    se t6, t6, zero
    ldu.l t0, 244[sp]
    movei t1, 1
    smove t8, t6
    cmove.ne t8, t0, t1
    ldu.l t0, 240[sp]
    slts t6, t0, t7
    smove t3, t6
    cmove.ne t3, t8, t1
    st.l t3, 252[sp]
    ldu.l t0, 224[sp]
    adds.l t6, t0, t7
    ldu.l t1, 240[sp]
    slts t7, t1, t6
    se t7, t7, zero
    smove t0, t3
    movei t1, 1
    smove t6, t7
    cmove.ne t6, t3, t1
    beq t6, zero, .L654
    bra .L657
.L654:
    add.l t6, s2, 152
    ldu.l t7, 152[s2]
    bne t7, zero, .L655
    bra .L656
.L655:
    ldu.l t1, 56[s8]
    st.l t1, 256[sp]
    add.l t8, t7, 56
    ldu.l t7, 56[t7]
    bge t7, t1, .L773
    bra .L656
.L773:
    bra .L657
.L656:
    st.l s8, 0[t6]
.L657:
    movei t0, 4464
    adds.l t2, s2, t0
    st.l t2, 260[sp]
    ldu.l t6, 0[t2]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    smove a0, t7
    smove t0, t7
    # unclipped_rect -> t1
    movei t1, (unclipped_rect) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (unclipped_rect) & 0xFFFF
    adds.l t1, t1, t5
    movei t2, 16
.L774:
    beq t2, zero, .L775
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L774
.L775:
    ldu.l t0, 260[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    ldu.l t1, 260[sp]
    st.l t7, 0[t1]
    ldu.l t1, 0[s9]
    st.l t1, 264[sp]
    ldu.l t1, 0[s10]
    st.l t1, 268[sp]
    ldu.l t1, 0[s7]
    st.l t1, 272[sp]
    ldu.l t0, 220[sp]
    ldu.l t1, 0[t0]
    st.l t1, 276[sp]
    movei t1, -1
    xor t2, s1, t1
    st.l t2, 280[sp]
    smove t0, t2
    and t6, t2, 8
    bne t6, zero, .L658
    bra .L659
.L658:
    add.l t6, s2, 8
    ldu.l t7, 8[s2]
    smove a0, s2
    ldu.l a1, 264[sp]
    ldu.l a2, 268[sp]
    ldu.l a3, 272[sp]
    ldu.l a4, 276[sp]
    movei a5, 2
    smove t0, t7
    callr lr, t7
.L659:
    ldu.l t0, 280[sp]
    and t6, t0, 128
    bne t6, zero, .L660
    ldu.l t6, 268[sp]
    ldu.l t7, 276[sp]
    bra .L719
.L660:
    add.l t2, s2, 104
    st.l t2, 284[sp]
    ldu.l t6, 104[s2]
    ldu.l t1, 24[t6]
    st.l t1, 288[sp]
    ldu.l t7, 8[s2]
    smove a0, s2
    ldu.l a1, 264[sp]
    ldu.l a2, 268[sp]
    ldu.l a3, 272[sp]
    smove a4, t1
    movei a5, 3
    smove t0, t7
    callr lr, t7
    ldu.l t6, 0[s5]
    bge zero, t6, .L778
    bra .L661
.L778:
    movei t6, 33052
    movei t4, 16
    lsl t6, t6, t4
    movei t5, 40389
    adds.l t6, t6, t5
    bra .L662
.L661:
    add.l t7, t6, -1
    movei t0, 4596
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l t7, 0[t6]
    smove t6, t7
.L662:
    smove t7, t6
    # .str.18 -> t8
    movei t8, (.str.18) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (.str.18) & 0xFFFF
    adds.l t8, t8, t5
    movei t0, 6
    st.l t0, 308[sp]
.L663:
    ldu.l t0, 308[sp]
    add.l t6, t0, -1
    add.l t2, t8, 1
    st.l t2, 312[sp]
    ldu.b t1, 0[t8]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 316[sp]
    movei t0, 255
    and t2, t1, t0
    st.l t2, 320[sp]
    xor t2, t7, t2
    st.l t2, 324[sp]
    smove t0, t2
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu t2, t1
    getmd P, t2
    st.l t2, 328[sp]
    bne t6, zero, .L779
    bra .L664
.L779:
    ldu.l t7, 328[sp]
    ldu.l t8, 312[sp]
    smove t0, t6
    st.l t6, 308[sp]
    bra .L663
.L664:
    ldu.l t0, 328[sp]
    st.l t0, 0[s4]
    ldu.l t0, 228[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 236[sp]
    ldu.l t7, 0[t0]
    ldu.l t1, 264[sp]
    slts t8, t6, t1
    ldu.l t0, 272[sp]
    ldu.l t1, 264[sp]
    adds.l t2, t0, t1
    st.l t2, 336[sp]
    slts t2, t6, t2
    se t2, t2, zero
    st.l t2, 340[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t8, t1
    st.l t3, 344[sp]
    ldu.l t1, 268[sp]
    slts t8, t7, t1
    smove t0, t3
    movei t1, 1
    smove t3, t8
    cmove.ne t3, t0, t1
    st.l t3, 348[sp]
    ldu.l t0, 288[sp]
    ldu.l t1, 268[sp]
    adds.l t2, t0, t1
    st.l t2, 352[sp]
    slts t8, t7, t2
    se t8, t8, zero
    smove t0, t3
    movei t1, 1
    smove t3, t8
    cmove.ne t3, t0, t1
    st.l t3, 356[sp]
    smove t0, t3
    beq t3, zero, .L665
    movei t0, 0
    st.l t0, 432[sp]
    bra .L670
.L665:
    ldu.l t0, 260[sp]
    ldu.l t8, 0[t0]
    add.l t2, t8, -1
    st.l t2, 360[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t2, t0
    adds.l t8, t8, t1
    ldu.l t1, 0[t8]
    st.l t1, 364[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t2, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 368[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t2, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 372[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t2, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t1, 0[t8]
    st.l t1, 376[sp]
    ldu.l t1, 364[sp]
    slts t8, t6, t1
    ldu.l t0, 372[sp]
    ldu.l t1, 364[sp]
    adds.l t2, t0, t1
    st.l t2, 380[sp]
    slts t2, t6, t2
    se t2, t2, zero
    st.l t2, 384[sp]
    movei t1, 1
    smove t6, t2
    cmove.ne t6, t8, t1
    ldu.l t1, 368[sp]
    slts t8, t7, t1
    movei t1, 1
    smove t3, t8
    cmove.ne t3, t6, t1
    st.l t3, 388[sp]
    ldu.l t0, 376[sp]
    ldu.l t1, 368[sp]
    adds.l t6, t0, t1
    slts t8, t7, t6
    se t8, t8, zero
    smove t0, t3
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t3, t1
    beq t6, zero, .L666
    movei t0, 0
    st.l t0, 432[sp]
    bra .L670
.L666:
    ldu.l t6, 0[s3]
    add.l t7, s2, 148
    smove t8, t6
.L667:
    add.l t6, t8, -1
    bne t8, zero, .L668
    movei t0, 0
    st.l t0, 432[sp]
    bra .L670
.L668:
    movei t0, 4428
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 2
    lsl t1, t6, t0
    adds.l t2, t2, t1
    st.l t2, 400[sp]
    ldu.l t1, 0[t2]
    st.l t1, 404[sp]
    ldu.l t1, 0[t7]
    st.l t1, 408[sp]
    ldu.l t0, 404[sp]
    bne t0, t1, .L669
    movei t0, 1
    st.l t0, 432[sp]
    bra .L670
.L669:
    ldu.l t2, 404[sp]
    st.l t2, 416[sp]
    ldu.l t1, 0[t2]
    st.l t1, 420[sp]
    smove t0, t1
    bne t1, zero, .L784
    smove t8, t6
    bra .L667
.L784:
    movei t0, 0
    st.l t0, 432[sp]
.L670:
    add.l t2, s2, 112
    st.l t2, 436[sp]
    smove t0, t2
    ldu.l t6, 112[s2]
    ldu.l t1, 328[sp]
    bne t6, t1, .L785
    bra .L671
.L785:
    bra .L672
.L671:
    add.l t6, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L672:
    and t6, s1, 4
    bne t6, zero, .L786
    bra .L673
.L786:
    bra .L686
.L673:
    ldu.l t0, 432[sp]
    beq t0, zero, .L787
    bra .L674
.L787:
    bra .L676
.L674:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t8, 0[t6]
    bne t8, zero, .L788
    bra .L675
.L788:
    bra .L676
.L675:
    add.l t6, s2, 108
    ldu.l t0, 328[sp]
    st.l t0, 108[s2]
.L676:
    ldu.l t1, 328[sp]
    bne t6, t1, .L789
    bra .L677
.L789:
    bra .L681
.L677:
    movei t0, 6432
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    se t6, t7, zero
    ldu.l t0, 432[sp]
    or t7, t0, t6
    movei t0, 1
    and t7, t7, t0
    beq t7, zero, .L678
    bra .L679
.L678:
    ldu.l t1, 436[sp]
    st.l zero, 0[t1]
    add.l t6, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L679:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    and t6, s1, 256
    or t8, t7, t6
    bne t8, zero, .L791
    bra .L680
.L791:
    bra .L681
.L680:
    ldu.l t1, 436[sp]
    st.l zero, 0[t1]
    add.l t6, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L681:
    add.l t6, s2, 108
    ldu.l t7, 108[s2]
    ldu.l t1, 328[sp]
    bne t7, t1, .L792
    bra .L682
.L792:
    bra .L686
.L682:
    movei t0, 6432
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    bne t8, zero, .L683
    bra .L684
.L683:
    ldu.l t0, 328[sp]
    ldu.l t1, 436[sp]
    st.l t0, 0[t1]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L686
.L684:
    ldu.l t0, 432[sp]
    beq t0, zero, .L685
    bra .L686
.L685:
    st.l zero, 0[t6]
.L686:
    smove a0, s2
    smove a1, s0
    ldu.l a2, 264[sp]
    ldu.l a3, 268[sp]
    ldu.l a4, 272[sp]
    ldu.l a5, 288[sp]
    movei a6, 4
    smove a7, s1
    call lr, mu_draw_control_text
    ldu.l t0, 436[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 328[sp]
    bne t0, t6, .L795
    bra .L687
.L795:
    bra .L689
.L687:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    movei t1, 1
    bne t7, t1, .L796
    bra .L688
.L796:
    bra .L689
.L688:
    movei t0, 6412
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s9]
    adds.l t8, t6, t7
    st.l t8, 0[s9]
    adds.l t6, s2, t0
    add.l t6, t6, 4
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s10]
    adds.l t8, t6, t7
    st.l t8, 0[s10]
.L689:
    ldu.l t0, 276[sp]
    ldu.l t1, 288[sp]
    subs.l s0, t0, t1
    ldu.l t0, 280[sp]
    and t6, t0, 64
    bne t6, zero, .L690
    ldu.l t6, 352[sp]
    smove t7, s0
    bra .L719
.L690:
    ldu.l t6, 0[s5]
    bge zero, t6, .L798
    bra .L691
.L798:
    movei t6, 33052
    movei t4, 16
    lsl t6, t6, t4
    movei t5, 40389
    adds.l t6, t6, t5
    bra .L692
.L691:
    add.l t7, t6, -1
    movei t0, 4596
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l t7, 0[t6]
    smove t6, t7
.L692:
    smove t7, t6
    # .str.19 -> s9
    movei s9, (.str.19) >> 16
    movei t4, 16
    lsl s9, s9, t4
    movei t5, (.str.19) & 0xFFFF
    adds.l s9, s9, t5
    movei t8, 6
.L693:
    add.l t6, t8, -1
    add.l s10, s9, 1
    ldu.b t1, 0[s9]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 460[sp]
    movei t0, 255
    and t2, t1, t0
    st.l t2, 464[sp]
    xor t2, t7, t2
    st.l t2, 468[sp]
    smove t0, t2
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu t2, t1
    getmd P, t2
    st.l t2, 472[sp]
    bne t6, zero, .L799
    bra .L694
.L799:
    ldu.l t7, 472[sp]
    smove s9, s10
    smove t8, t6
    bra .L693
.L694:
    ldu.l t0, 472[sp]
    st.l t0, 0[s4]
    ldu.l t0, 336[sp]
    ldu.l t1, 288[sp]
    subs.l s9, t0, t1
    ldu.l t0, 284[sp]
    ldu.l t6, 0[t0]
    add.l a6, t6, 36
    add.l a6, a6, 16
    smove a0, s2
    movei a1, 1
    smove a2, s9
    ldu.l a3, 268[sp]
    ldu.l a4, 288[sp]
    ldu.l a5, 288[sp]
    call lr, mu_draw_icon
    ldu.l t0, 228[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 236[sp]
    ldu.l t7, 0[t0]
    slts t8, t6, s9
    ldu.l t0, 336[sp]
    slts s9, t6, t0
    se s9, s9, zero
    or s10, t8, s9
    movei t0, 1
    and s10, s10, t0
    ldu.l t1, 268[sp]
    slts t8, t7, t1
    movei t1, 1
    smove s9, t8
    cmove.ne s9, s10, t1
    ldu.l t0, 352[sp]
    slts t8, t7, t0
    se t8, t8, zero
    smove s10, t8
    cmove.ne s10, s9, t1
    beq s10, zero, .L695
    movei s9, 0
    bra .L700
.L695:
    ldu.l t0, 260[sp]
    ldu.l t8, 0[t0]
    add.l s9, t8, -1
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s9, t0
    adds.l t8, t8, t1
    ldu.l s10, 0[t8]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s9, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 480[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s9, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 484[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s9, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l s9, 0[t8]
    slts t8, t6, s10
    ldu.l t0, 484[sp]
    adds.l t2, t0, s10
    st.l t2, 488[sp]
    smove t0, t2
    slts s10, t6, t2
    se s10, s10, zero
    movei t1, 1
    smove t6, s10
    cmove.ne t6, t8, t1
    ldu.l t1, 480[sp]
    slts t8, t7, t1
    movei t1, 1
    smove s10, t8
    cmove.ne s10, t6, t1
    ldu.l t1, 480[sp]
    adds.l t6, s9, t1
    slts t8, t7, t6
    se t8, t8, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, s10, t1
    beq t6, zero, .L696
    movei s9, 0
    bra .L700
.L696:
    ldu.l t6, 0[s3]
    add.l t7, s2, 148
    smove t8, t6
.L697:
    add.l t6, t8, -1
    bne t8, zero, .L698
    movei s9, 0
    bra .L700
.L698:
    movei t0, 4428
    adds.l s9, s2, t0
    add.l s9, s9, 4
    movei t0, 2
    lsl t1, t6, t0
    adds.l s9, s9, t1
    ldu.l s10, 0[s9]
    ldu.l s9, 0[t7]
    bne s10, s9, .L699
    movei s9, 1
    bra .L700
.L699:
    smove s9, s10
    ldu.l s10, 0[s10]
    bne s10, zero, .L804
    smove t8, t6
    bra .L697
.L804:
    movei s9, 0
.L700:
    ldu.l t0, 436[sp]
    ldu.l t6, 0[t0]
    ldu.l t1, 472[sp]
    bne t6, t1, .L805
    bra .L701
.L805:
    bra .L702
.L701:
    add.l t6, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L702:
    bne t6, zero, .L806
    bra .L703
.L806:
    bra .L716
.L703:
    beq s9, zero, .L807
    bra .L704
.L807:
    bra .L706
.L704:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t8, 0[t6]
    bne t8, zero, .L808
    bra .L705
.L808:
    bra .L706
.L705:
    add.l t6, s2, 108
    ldu.l t0, 472[sp]
    st.l t0, 108[s2]
.L706:
    ldu.l t1, 472[sp]
    bne t6, t1, .L809
    bra .L707
.L809:
    bra .L711
.L707:
    movei t0, 6432
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    se t6, t7, zero
    or t7, s9, t6
    movei t0, 1
    and t7, t7, t0
    beq t7, zero, .L708
    bra .L709
.L708:
    ldu.l t1, 436[sp]
    st.l zero, 0[t1]
    add.l t6, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L709:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    and t6, s1, 256
    or t8, t7, t6
    bne t8, zero, .L811
    bra .L710
.L811:
    bra .L711
.L710:
    ldu.l t1, 436[sp]
    st.l zero, 0[t1]
    add.l t6, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L711:
    add.l t6, s2, 108
    ldu.l t7, 108[s2]
    ldu.l t1, 472[sp]
    bne t7, t1, .L812
    bra .L712
.L812:
    bra .L716
.L712:
    movei t0, 6432
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    bne t8, zero, .L713
    bra .L714
.L713:
    ldu.l t0, 472[sp]
    ldu.l t1, 436[sp]
    st.l t0, 0[t1]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L716
.L714:
    beq s9, zero, .L715
    bra .L716
.L715:
    st.l zero, 0[t6]
.L716:
    movei t0, 6432
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    movei t1, 1
    bne t7, t1, .L815
    bra .L717
.L815:
    ldu.l t6, 352[sp]
    smove t7, s0
    bra .L719
.L717:
    ldu.l t0, 436[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 472[sp]
    bne t0, t6, .L816
    bra .L718
.L816:
    ldu.l t6, 352[sp]
    smove t7, s0
    bra .L719
.L718:
    st.l zero, 0[s6]
    ldu.l t6, 352[sp]
    smove t7, s0
.L719:
    smove a0, s2
    smove a1, s8
    ldu.l a2, 264[sp]
    smove a3, t6
    ldu.l a4, 272[sp]
    smove a5, t7
    smove a6, s1
    call lr, push_container_body
    ldu.l t0, 280[sp]
    and t6, t0, 16
    bne t6, zero, .L720
    bra .L749
.L720:
    ldu.l t7, 104[s2]
    ldu.l t7, 24[t7]
    ldu.l t6, 0[s5]
    bge zero, t6, .L818
    bra .L721
.L818:
    movei t6, 33052
    movei t4, 16
    lsl t6, t6, t4
    movei t5, 40389
    adds.l t6, t6, t5
    bra .L722
.L721:
    add.l t8, t6, -1
    movei t0, 4596
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 2
    lsl t1, t8, t0
    adds.l t6, t6, t1
    ldu.l t8, 0[t6]
    smove t6, t8
.L722:
    smove t8, t6
    # .str.20 -> s0
    movei s0, (.str.20) >> 16
    movei t4, 16
    lsl s0, s0, t4
    movei t5, (.str.20) & 0xFFFF
    adds.l s0, s0, t5
    movei s5, 7
.L723:
    add.l t6, s5, -1
    add.l s9, s0, 1
    ldu.b s10, 0[s0]
    movei t0, 255
    and s10, s10, t0
    and t2, s10, t0
    st.l t2, 528[sp]
    xor s10, t8, t2
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu s10, t1
    getmd P, t2
    st.l t2, 532[sp]
    bne t6, zero, .L819
    bra .L724
.L819:
    ldu.l t8, 532[sp]
    smove s0, s9
    smove s5, t6
    bra .L723
.L724:
    ldu.l t0, 532[sp]
    st.l t0, 0[s4]
    ldu.l t0, 272[sp]
    ldu.l t1, 264[sp]
    adds.l t6, t0, t1
    subs.l t8, t6, t7
    ldu.l t0, 276[sp]
    ldu.l t1, 268[sp]
    adds.l s0, t0, t1
    subs.l s4, s0, t7
    ldu.l t0, 228[sp]
    ldu.l t7, 0[t0]
    ldu.l t0, 236[sp]
    ldu.l s5, 0[t0]
    slts s9, t7, t8
    slts t8, t7, t6
    se t8, t8, zero
    or t6, s9, t8
    movei t0, 1
    and t6, t6, t0
    slts t8, s5, s4
    movei t1, 1
    smove s4, t8
    cmove.ne s4, t6, t1
    slts t6, s5, s0
    se t6, t6, zero
    smove t8, t6
    cmove.ne t8, s4, t1
    beq t8, zero, .L725
    movei s0, 0
    bra .L730
.L725:
    ldu.l t0, 260[sp]
    ldu.l t6, 0[t0]
    add.l t8, t6, -1
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t8, t0
    adds.l t6, t6, t1
    ldu.l s0, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t8, t0
    adds.l t6, t6, t1
    add.l t6, t6, 4
    ldu.l s4, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t8, t0
    adds.l t6, t6, t1
    add.l t6, t6, 8
    ldu.l s9, 0[t6]
    movei t0, 4464
    adds.l t6, s2, t0
    add.l t6, t6, 4
    movei t0, 4
    lsl t1, t8, t0
    adds.l t6, t6, t1
    add.l t6, t6, 12
    ldu.l t8, 0[t6]
    slts t6, t7, s0
    adds.l s10, s9, s0
    slts s0, t7, s10
    se s0, s0, zero
    movei t1, 1
    smove t7, s0
    cmove.ne t7, t6, t1
    slts t6, s5, s4
    smove s0, t6
    cmove.ne s0, t7, t1
    adds.l t6, t8, s4
    slts t7, s5, t6
    se t7, t7, zero
    smove t6, t7
    cmove.ne t6, s0, t1
    beq t6, zero, .L726
    movei s0, 0
    bra .L730
.L726:
    ldu.l t6, 0[s3]
    add.l t7, s2, 148
    smove t8, t6
.L727:
    add.l t6, t8, -1
    bne t8, zero, .L728
    movei s0, 0
    bra .L730
.L728:
    movei t0, 4428
    adds.l s0, s2, t0
    add.l s0, s0, 4
    movei t0, 2
    lsl t1, t6, t0
    adds.l s0, s0, t1
    ldu.l s3, 0[s0]
    ldu.l s0, 0[t7]
    bne s3, s0, .L729
    movei s0, 1
    bra .L730
.L729:
    smove s0, s3
    ldu.l s3, 0[s3]
    bne s3, zero, .L824
    smove t8, t6
    bra .L727
.L824:
    movei s0, 0
.L730:
    add.l t6, s2, 112
    ldu.l t7, 112[s2]
    ldu.l t1, 532[sp]
    bne t7, t1, .L825
    bra .L731
.L825:
    bra .L732
.L731:
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L732:
    and t7, s1, 4
    bne t7, zero, .L826
    bra .L733
.L826:
    bra .L746
.L733:
    beq s0, zero, .L827
    bra .L734
.L827:
    bra .L736
.L734:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l s3, 0[t7]
    bne s3, zero, .L828
    bra .L735
.L828:
    bra .L736
.L735:
    add.l t7, s2, 108
    ldu.l t0, 532[sp]
    st.l t0, 108[s2]
.L736:
    ldu.l t1, 532[sp]
    bne t7, t1, .L829
    bra .L737
.L829:
    bra .L741
.L737:
    movei t0, 6432
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    se t7, t8, zero
    or t8, s0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L738
    bra .L739
.L738:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L739:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    and t7, s1, 256
    or s3, t8, t7
    bne s3, zero, .L831
    bra .L740
.L831:
    bra .L741
.L740:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L741:
    add.l t7, s2, 108
    ldu.l t8, 108[s2]
    ldu.l t1, 532[sp]
    bne t8, t1, .L832
    bra .L742
.L832:
    bra .L746
.L742:
    movei t0, 6432
    adds.l t8, s2, t0
    ldu.l s3, 0[t8]
    bne s3, zero, .L743
    bra .L744
.L743:
    ldu.l t0, 532[sp]
    st.l t0, 0[t6]
    add.l t8, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L746
.L744:
    beq s0, zero, .L745
    bra .L746
.L745:
    st.l zero, 0[t7]
.L746:
    ldu.l t7, 0[t6]
    ldu.l t0, 532[sp]
    bne t0, t7, .L835
    bra .L747
.L835:
    bra .L749
.L747:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    movei t1, 1
    bne t7, t1, .L836
    bra .L748
.L836:
    bra .L749
.L748:
    ldu.l t6, 0[s7]
    movei t0, 6412
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    adds.l t7, t8, t6
    movei t1, 96
    slts t6, t1, t7
    movei t2, 96
    smove t8, t2
    cmove.ne t8, t6, t7
    st.l t8, 0[s7]
    ldu.l t0, 220[sp]
    ldu.l t6, 0[t0]
    movei t0, 6412
    adds.l t7, s2, t0
    add.l t7, t7, 4
    ldu.l t8, 0[t7]
    adds.l t7, t8, t6
    movei t1, 64
    slts t6, t1, t7
    movei t2, 64
    smove t8, t2
    cmove.ne t8, t6, t7
    ldu.l t1, 220[sp]
    st.l t8, 0[t1]
.L749:
    movei t1, 512
    and t6, s1, t1
    bne t6, zero, .L750
    bra .L751
.L750:
    movei t0, 4632
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    add.l t6, t7, -1
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 8
    ldu.l t8, 0[t7]
    movei t0, 4632
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 12
    ldu.l t6, 0[t7]
    ldu.l s0, 40[s8]
    ldu.l t7, 0[s7]
    subs.l s3, s0, t8
    adds.l t8, s3, t7
    st.l t8, 0[s7]
    ldu.l t8, 44[s8]
    ldu.l t0, 220[sp]
    ldu.l t7, 0[t0]
    subs.l s0, t8, t6
    adds.l t6, s0, t7
    ldu.l t1, 220[sp]
    st.l t6, 0[t1]
.L751:
    movei t1, 1024
    and t6, s1, t1
    bne t6, zero, .L752
    bra .L755
.L752:
    movei t0, 6432
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    bne t7, zero, .L753
    bra .L755
.L753:
    add.l t6, s2, 148
    ldu.l t7, 148[s2]
    bne t7, s8, .L754
    bra .L755
.L754:
    st.l zero, 0[s6]
.L755:
    ldu.l t7, 24[s8]
    ldu.l t8, 28[s8]
    ldu.l s0, 32[s8]
    ldu.l s1, 36[s8]
    ldu.l t0, 260[sp]
    ldu.l t6, 0[t0]
    add.l s3, t6, -1
    movei t0, 4464
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 4
    lsl t1, s3, t0
    adds.l s4, s4, t1
    ldu.l s5, 0[s4]
    movei t0, 4464
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 4
    lsl t1, s3, t0
    adds.l s4, s4, t1
    add.l s4, s4, 4
    ldu.l s6, 0[s4]
    movei t0, 4464
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 4
    lsl t1, s3, t0
    adds.l s4, s4, t1
    add.l s4, s4, 8
    ldu.l s7, 0[s4]
    movei t0, 4464
    adds.l s4, s2, t0
    add.l s4, s4, 4
    movei t0, 4
    lsl t1, s3, t0
    adds.l s4, s4, t1
    add.l s4, s4, 12
    ldu.l s3, 0[s4]
    slts s4, s5, t7
    smove s8, s5
    cmove.ne s8, s4, t7
    slts s4, s6, t8
    smove s9, s6
    cmove.ne s9, s4, t8
    adds.l s4, s0, t7
    adds.l t7, s7, s5
    slts s0, s4, t7
    smove s5, t7
    cmove.ne s5, s0, s4
    adds.l t7, s1, t8
    adds.l t8, s3, s6
    slts s0, t7, t8
    smove s1, t8
    cmove.ne s1, s0, t7
    slts t7, s1, s9
    subs.l t8, s1, s9
    smove s0, t8
    cmove.ne s0, t7, zero
    slts t7, s5, s8
    subs.l t8, s5, s8
    smove s1, t8
    cmove.ne s1, t7, zero
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    st.l s8, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    st.l s9, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    st.l s1, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    st.l s0, 0[t7]
    ldu.l t0, 260[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    ldu.l t1, 260[sp]
    st.l t7, 0[t1]
    movei a0, 1
.L630:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    movei t0, 552
    adds.l sp, sp, t0
    jump lr
push_container_body:
    movei t0, 880
    subs.l sp, sp, t0
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    smove s2, a0
    smove s5, a1
    smove s3, a2
    smove s4, a3
    smove s0, a4
    smove s1, a5
    smove t6, a6
    add.l s6, sp, 104
    add.l s7, sp, 244
    and t7, t6, 32
    bne t7, zero, .L924
    bra .L844
.L924:
    smove s8, s0
    smove s9, s1
    bra .L919
.L844:
    add.l s8, s2, 104
    ldu.l t6, 104[s2]
    ldu.l t8, 28[t6]
    ldu.l s9, 40[s5]
    ldu.l s10, 44[s5]
    ldu.l t6, 12[t6]
    movei t1, 1
    lsl t7, t6, t1
    adds.l t2, t7, s9
    st.l t2, 248[sp]
    adds.l s9, t7, s10
    movei t0, 4464
    adds.l s10, s2, t0
    ldu.l t6, 0[s10]
    add.l t7, t6, -1
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t2, t2, t1
    st.l t2, 252[sp]
    ldu.l t1, 0[t2]
    st.l t1, 256[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t2, t2, t1
    add.l t2, t2, 4
    st.l t2, 260[sp]
    ldu.l t1, 0[t2]
    st.l t1, 264[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t2, t2, t1
    add.l t2, t2, 8
    st.l t2, 268[sp]
    ldu.l t1, 0[t2]
    st.l t1, 272[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t7, t0
    adds.l t2, t2, t1
    add.l t2, t2, 12
    st.l t2, 276[sp]
    ldu.l t7, 0[t2]
    ldu.l t0, 256[sp]
    slts t2, t0, s3
    st.l t2, 280[sp]
    smove t0, t2
    ldu.l t2, 256[sp]
    smove t3, t2
    cmove.ne t3, t0, s3
    st.l t3, 284[sp]
    ldu.l t0, 264[sp]
    slts t2, t0, s4
    st.l t2, 288[sp]
    smove t0, t2
    ldu.l t2, 264[sp]
    smove t3, t2
    cmove.ne t3, t0, s4
    st.l t3, 292[sp]
    adds.l t2, s0, s3
    st.l t2, 296[sp]
    ldu.l t0, 272[sp]
    ldu.l t1, 256[sp]
    adds.l t2, t0, t1
    st.l t2, 300[sp]
    ldu.l t0, 296[sp]
    slts t2, t0, t2
    st.l t2, 304[sp]
    smove t0, t2
    ldu.l t1, 296[sp]
    ldu.l t2, 300[sp]
    smove t3, t2
    cmove.ne t3, t0, t1
    st.l t3, 308[sp]
    adds.l t2, s1, s4
    st.l t2, 312[sp]
    ldu.l t1, 264[sp]
    adds.l t2, t7, t1
    st.l t2, 316[sp]
    ldu.l t0, 312[sp]
    slts t7, t0, t2
    ldu.l t1, 312[sp]
    smove t3, t2
    cmove.ne t3, t7, t1
    st.l t3, 320[sp]
    ldu.l t1, 292[sp]
    slts t7, t3, t1
    ldu.l t1, 292[sp]
    subs.l t2, t3, t1
    st.l t2, 324[sp]
    smove t3, t2
    cmove.ne t3, t7, zero
    st.l t3, 328[sp]
    ldu.l t0, 308[sp]
    ldu.l t1, 284[sp]
    slts t7, t0, t1
    ldu.l t0, 308[sp]
    ldu.l t1, 284[sp]
    subs.l t2, t0, t1
    st.l t2, 332[sp]
    smove t3, t2
    cmove.ne t3, t7, zero
    st.l t3, 336[sp]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t0, 284[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l t0, 292[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 8
    ldu.l t0, 336[sp]
    st.l t0, 0[t7]
    movei t0, 4464
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t7, t7, t1
    add.l t7, t7, 12
    ldu.l t0, 328[sp]
    st.l t0, 0[t7]
    ldu.l t6, 0[s10]
    add.l t7, t6, 1
    st.l t7, 0[s10]
    ldu.l t1, 36[s5]
    st.l t1, 340[sp]
    slts t7, t1, s9
    smove t3, zero
    cmove.ne t3, t7, t8
    st.l t3, 344[sp]
    subs.l t2, s0, t3
    st.l t2, 348[sp]
    ldu.l t1, 32[s5]
    st.l t1, 352[sp]
    ldu.l t0, 248[sp]
    slts t7, t1, t0
    smove t3, zero
    cmove.ne t3, t7, t8
    st.l t3, 356[sp]
    subs.l t2, s1, t3
    st.l t2, 360[sp]
    smove t1, t2
    subs.l t2, s9, t2
    st.l t2, 364[sp]
    slts t7, zero, t2
    ldu.l t0, 360[sp]
    slts t8, zero, t0
    and t2, t8, t7
    movei t0, 1
    and t2, t2, t0
    st.l t2, 368[sp]
    smove t0, t2
    beq t2, zero, .L925
    bra .L845
.L925:
    bra .L880
.L845:
    movei t0, 4596
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    bge zero, t8, .L926
    bra .L846
.L926:
    movei t8, 33052
    movei t4, 16
    lsl t8, t8, t4
    movei t5, 40389
    adds.l t8, t8, t5
    bra .L847
.L846:
    add.l t7, t8, -1
    movei t0, 4596
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    smove t8, t7
.L847:
    st.l t8, 380[sp]
    # .str.25 -> t7
    movei t7, (.str.25) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (.str.25) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 11
    st.l t0, 392[sp]
.L848:
    ldu.l t0, 392[sp]
    add.l t8, t0, -1
    add.l t2, t7, 1
    st.l t2, 396[sp]
    ldu.b t1, 0[t7]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 400[sp]
    movei t0, 255
    and t2, t1, t0
    st.l t2, 404[sp]
    ldu.l t0, 380[sp]
    xor t2, t0, t2
    st.l t2, 408[sp]
    smove t0, t2
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu t2, t1
    getmd P, t2
    st.l t2, 412[sp]
    bne t8, zero, .L927
    bra .L849
.L927:
    ldu.l t0, 412[sp]
    st.l t0, 380[sp]
    ldu.l t7, 396[sp]
    smove t0, t8
    st.l t8, 392[sp]
    bra .L848
.L849:
    add.l t2, s2, 116
    st.l t2, 420[sp]
    ldu.l t0, 412[sp]
    st.l t0, 116[s2]
    ldu.l t0, 348[sp]
    adds.l t2, t0, s3
    st.l t2, 424[sp]
    ldu.l t7, 0[s8]
    ldu.l t1, 28[t7]
    st.l t1, 428[sp]
    movei t0, 6396
    adds.l t2, s2, t0
    st.l t2, 432[sp]
    ldu.l t7, 0[t2]
    movei t0, 6396
    adds.l t2, s2, t0
    add.l t2, t2, 4
    st.l t2, 436[sp]
    ldu.l t8, 0[t2]
    ldu.l t1, 424[sp]
    slts t2, t7, t1
    st.l t2, 440[sp]
    ldu.l t0, 428[sp]
    ldu.l t1, 424[sp]
    adds.l t2, t0, t1
    st.l t2, 444[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 448[sp]
    ldu.l t0, 440[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t0, t1
    st.l t3, 452[sp]
    slts t2, t8, s4
    st.l t2, 456[sp]
    smove t0, t3
    smove t3, t2
    cmove.ne t3, t0, t1
    st.l t3, 460[sp]
    ldu.l t0, 360[sp]
    adds.l t2, t0, s4
    st.l t2, 464[sp]
    slts t2, t8, t2
    se t2, t2, zero
    st.l t2, 468[sp]
    smove t0, t3
    smove t3, t2
    cmove.ne t3, t0, t1
    st.l t3, 472[sp]
    smove t0, t3
    beq t3, zero, .L850
    movei t0, 0
    st.l t0, 564[sp]
    bra .L855
.L850:
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    st.l t2, 476[sp]
    ldu.l t1, 0[t2]
    st.l t1, 480[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 4
    st.l t2, 484[sp]
    ldu.l t1, 0[t2]
    st.l t1, 488[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 8
    st.l t2, 492[sp]
    ldu.l t1, 0[t2]
    st.l t1, 496[sp]
    movei t0, 4464
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 4
    lsl t1, t6, t0
    adds.l t2, t2, t1
    add.l t2, t2, 12
    st.l t2, 500[sp]
    ldu.l t6, 0[t2]
    ldu.l t1, 480[sp]
    slts t2, t7, t1
    st.l t2, 504[sp]
    ldu.l t0, 496[sp]
    ldu.l t1, 480[sp]
    adds.l t2, t0, t1
    st.l t2, 508[sp]
    slts t2, t7, t2
    se t2, t2, zero
    st.l t2, 512[sp]
    ldu.l t0, 504[sp]
    movei t1, 1
    smove t7, t2
    cmove.ne t7, t0, t1
    ldu.l t1, 488[sp]
    slts t2, t8, t1
    st.l t2, 516[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t7, t1
    st.l t3, 520[sp]
    ldu.l t1, 488[sp]
    adds.l t7, t6, t1
    slts t6, t8, t7
    se t6, t6, zero
    smove t0, t3
    movei t1, 1
    smove t7, t6
    cmove.ne t7, t3, t1
    beq t7, zero, .L851
    movei t0, 0
    st.l t0, 564[sp]
    bra .L855
.L851:
    movei t0, 4428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    add.l t6, s2, 148
    smove t8, t7
.L852:
    add.l t7, t8, -1
    bne t8, zero, .L853
    movei t0, 0
    st.l t0, 564[sp]
    bra .L855
.L853:
    movei t0, 4428
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t2, t2, t1
    st.l t2, 532[sp]
    ldu.l t1, 0[t2]
    st.l t1, 536[sp]
    ldu.l t1, 0[t6]
    st.l t1, 540[sp]
    ldu.l t0, 536[sp]
    bne t0, t1, .L854
    movei t0, 1
    st.l t0, 564[sp]
    bra .L855
.L854:
    ldu.l t2, 536[sp]
    st.l t2, 548[sp]
    ldu.l t1, 0[t2]
    st.l t1, 552[sp]
    smove t0, t1
    bne t1, zero, .L932
    smove t8, t7
    bra .L852
.L932:
    movei t0, 0
    st.l t0, 564[sp]
.L855:
    add.l t6, s2, 112
    ldu.l t7, 112[s2]
    ldu.l t1, 412[sp]
    bne t7, t1, .L933
    bra .L856
.L933:
    bra .L857
.L856:
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L857:
    ldu.l t0, 564[sp]
    beq t0, zero, .L934
    bra .L858
.L934:
    bra .L860
.L858:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t1, 0[t7]
    st.l t1, 568[sp]
    smove t0, t1
    bne t1, zero, .L935
    bra .L859
.L935:
    bra .L860
.L859:
    add.l t7, s2, 108
    ldu.l t0, 412[sp]
    st.l t0, 108[s2]
.L860:
    ldu.l t1, 412[sp]
    bne t7, t1, .L936
    bra .L861
.L936:
    bra .L865
.L861:
    movei t0, 6432
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    se t7, t8, zero
    ldu.l t0, 564[sp]
    or t8, t0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L862
    bra .L863
.L862:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L863:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    bne t8, zero, .L938
    bra .L864
.L938:
    bra .L865
.L864:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L865:
    add.l t7, s2, 108
    ldu.l t8, 108[s2]
    ldu.l t1, 412[sp]
    bne t8, t1, .L939
    bra .L866
.L939:
    bra .L870
.L866:
    movei t0, 6432
    adds.l t8, s2, t0
    ldu.l t1, 0[t8]
    st.l t1, 576[sp]
    smove t0, t1
    bne t1, zero, .L867
    bra .L868
.L867:
    ldu.l t0, 412[sp]
    st.l t0, 0[t6]
    add.l t8, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L870
.L868:
    ldu.l t0, 564[sp]
    beq t0, zero, .L869
    bra .L870
.L869:
    st.l zero, 0[t7]
.L870:
    ldu.l t7, 0[t6]
    ldu.l t1, 412[sp]
    bne t7, t1, .L942
    bra .L871
.L942:
    bra .L873
.L871:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    movei t1, 1
    bne t7, t1, .L943
    bra .L872
.L943:
    bra .L873
.L872:
    movei t0, 6412
    adds.l t6, s2, t0
    add.l t6, t6, 4
    ldu.l t7, 0[t6]
    mulu t7, s9
    getmd P, t6
    ldu.l t1, 360[sp]
    div t6, t1
    getmd Q, t7
    add.l t6, s5, 48
    add.l t6, t6, 4
    ldu.l t8, 52[s5]
    adds.l t2, t8, t7
    st.l t2, 580[sp]
    smove t0, t2
    st.l t2, 52[s5]
.L873:
    add.l t2, s5, 48
    add.l t2, t2, 4
    st.l t2, 584[sp]
    ldu.l t6, 52[s5]
    slts t7, zero, t6
    smove t8, zero
    cmove.ne t8, t7, t6
    ldu.l t0, 364[sp]
    slts t6, t0, t8
    ldu.l t1, 364[sp]
    smove t7, t8
    cmove.ne t7, t6, t1
    st.l t7, 52[s5]
    add.l t2, s2, 8
    st.l t2, 588[sp]
    ldu.l t6, 8[s2]
    smove a0, s2
    ldu.l a1, 424[sp]
    smove a2, s4
    ldu.l a3, 428[sp]
    ldu.l a4, 360[sp]
    movei a5, 12
    callr lr, t6
    ldu.l t6, 0[s8]
    ldu.l t6, 32[t6]
    ldu.l t0, 360[sp]
    ldu.l t1, 360[sp]
    mulu t0, t1
    getmd P, t7
    div t7, s9
    getmd Q, t8
    slts t7, t8, t6
    smove s9, t8
    cmove.ne s9, t7, t6
    ldu.l t0, 584[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 360[sp]
    subs.l t7, t0, s9
    mulu t7, t6
    getmd P, t8
    ldu.l t1, 364[sp]
    div t8, t1
    getmd Q, t6
    adds.l a2, t6, s4
    ldu.l t0, 588[sp]
    ldu.l t6, 0[t0]
    smove a0, s2
    ldu.l a1, 424[sp]
    ldu.l a3, 428[sp]
    smove a4, s9
    movei a5, 13
    callr lr, t6
    ldu.l t0, 432[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 436[sp]
    ldu.l t7, 0[t0]
    slts t8, t6, s3
    ldu.l t0, 424[sp]
    slts s9, t6, t0
    se s9, s9, zero
    movei t1, 1
    smove t3, s9
    cmove.ne t3, t8, t1
    st.l t3, 592[sp]
    slts t8, t7, s4
    smove s9, t8
    cmove.ne s9, t3, t1
    ldu.l t0, 464[sp]
    slts t8, t7, t0
    se t8, t8, zero
    smove t3, t8
    cmove.ne t3, s9, t1
    st.l t3, 596[sp]
    smove t0, t3
    beq t3, zero, .L874
    bra .L881
.L874:
    ldu.l t8, 0[s10]
    add.l s9, t8, -1
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s9, t0
    adds.l t8, t8, t1
    ldu.l t1, 0[t8]
    st.l t1, 600[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s9, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 604[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s9, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 608[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s9, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l s9, 0[t8]
    ldu.l t1, 600[sp]
    slts t8, t6, t1
    ldu.l t0, 608[sp]
    ldu.l t1, 600[sp]
    adds.l t2, t0, t1
    st.l t2, 612[sp]
    slts t2, t6, t2
    se t2, t2, zero
    st.l t2, 616[sp]
    movei t1, 1
    smove t6, t2
    cmove.ne t6, t8, t1
    ldu.l t1, 604[sp]
    slts t8, t7, t1
    movei t1, 1
    smove t3, t8
    cmove.ne t3, t6, t1
    st.l t3, 620[sp]
    ldu.l t1, 604[sp]
    adds.l t6, s9, t1
    slts t8, t7, t6
    se t8, t8, zero
    smove t0, t3
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t3, t1
    beq t6, zero, .L875
    bra .L881
.L875:
    movei t0, 4428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    add.l t6, s2, 148
    smove t8, t7
.L876:
    add.l t7, t8, -1
    bne t8, zero, .L877
    bra .L881
.L877:
    movei t0, 4428
    adds.l s9, s2, t0
    add.l s9, s9, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l s9, s9, t1
    ldu.l t1, 0[s9]
    st.l t1, 628[sp]
    ldu.l s9, 0[t6]
    smove t0, t1
    bne t1, s9, .L878
    bra .L879
.L878:
    ldu.l s9, 628[sp]
    ldu.l t1, 0[s9]
    st.l t1, 636[sp]
    smove t0, t1
    bne t1, zero, .L948
    smove t8, t7
    bra .L876
.L948:
    bra .L881
.L879:
    add.l s9, s2, 156
    st.l s5, 156[s2]
    bra .L881
.L880:
    add.l t6, s5, 48
    add.l t6, t6, 4
    st.l zero, 52[s5]
.L881:
    ldu.l t0, 248[sp]
    ldu.l t1, 348[sp]
    subs.l s9, t0, t1
    slts t6, zero, s9
    ldu.l t0, 348[sp]
    slts t7, zero, t0
    and t8, t7, t6
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L949
    bra .L882
.L949:
    bra .L917
.L882:
    movei t0, 4596
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    bge zero, t7, .L950
    bra .L883
.L950:
    movei t7, 33052
    movei t4, 16
    lsl t7, t7, t4
    movei t5, 40389
    adds.l t7, t7, t5
    bra .L884
.L883:
    add.l t6, t7, -1
    movei t0, 4596
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t6, 0[t7]
    smove t7, t6
.L884:
    smove t6, t7
    # .str.26 -> t8
    movei t8, (.str.26) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (.str.26) & 0xFFFF
    adds.l t8, t8, t5
    movei t0, 11
    st.l t0, 656[sp]
.L885:
    ldu.l t0, 656[sp]
    add.l t7, t0, -1
    add.l t2, t8, 1
    st.l t2, 660[sp]
    ldu.b t1, 0[t8]
    movei t0, 255
    and t1, t1, t0
    st.l t1, 664[sp]
    movei t0, 255
    and t2, t1, t0
    st.l t2, 668[sp]
    xor t2, t6, t2
    st.l t2, 672[sp]
    smove t0, t2
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu t2, t1
    getmd P, t2
    st.l t2, 676[sp]
    bne t7, zero, .L951
    bra .L886
.L951:
    ldu.l t6, 676[sp]
    ldu.l t8, 660[sp]
    smove t0, t7
    st.l t7, 656[sp]
    bra .L885
.L886:
    add.l t2, s2, 116
    st.l t2, 684[sp]
    ldu.l t0, 676[sp]
    st.l t0, 116[s2]
    ldu.l t0, 360[sp]
    adds.l t2, t0, s4
    st.l t2, 688[sp]
    ldu.l t6, 0[s8]
    ldu.l t1, 28[t6]
    st.l t1, 692[sp]
    movei t0, 6396
    adds.l t2, s2, t0
    st.l t2, 696[sp]
    ldu.l t6, 0[t2]
    movei t0, 6396
    adds.l t2, s2, t0
    add.l t2, t2, 4
    st.l t2, 700[sp]
    ldu.l t7, 0[t2]
    slts t8, t6, s3
    ldu.l t0, 348[sp]
    adds.l t2, t0, s3
    st.l t2, 704[sp]
    slts t2, t6, t2
    se t2, t2, zero
    st.l t2, 708[sp]
    movei t1, 1
    smove t3, t2
    cmove.ne t3, t8, t1
    st.l t3, 712[sp]
    ldu.l t1, 688[sp]
    slts t8, t7, t1
    smove t0, t3
    movei t1, 1
    smove t3, t8
    cmove.ne t3, t0, t1
    st.l t3, 716[sp]
    ldu.l t0, 692[sp]
    ldu.l t1, 688[sp]
    adds.l t8, t0, t1
    slts t2, t7, t8
    se t2, t2, zero
    st.l t2, 720[sp]
    smove t0, t3
    movei t1, 1
    smove t8, t2
    cmove.ne t8, t3, t1
    beq t8, zero, .L887
    movei t0, 0
    st.l t0, 796[sp]
    bra .L892
.L887:
    ldu.l t8, 0[s10]
    add.l t2, t8, -1
    st.l t2, 724[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t2, t0
    adds.l t8, t8, t1
    ldu.l t1, 0[t8]
    st.l t1, 728[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t2, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 732[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t2, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 736[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, t2, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t1, 0[t8]
    st.l t1, 740[sp]
    ldu.l t1, 728[sp]
    slts t8, t6, t1
    ldu.l t0, 736[sp]
    ldu.l t1, 728[sp]
    adds.l t2, t0, t1
    st.l t2, 744[sp]
    slts t2, t6, t2
    se t2, t2, zero
    st.l t2, 748[sp]
    movei t1, 1
    smove t6, t2
    cmove.ne t6, t8, t1
    ldu.l t1, 732[sp]
    slts t8, t7, t1
    movei t1, 1
    smove t3, t8
    cmove.ne t3, t6, t1
    st.l t3, 752[sp]
    ldu.l t0, 740[sp]
    ldu.l t1, 732[sp]
    adds.l t6, t0, t1
    slts t8, t7, t6
    se t8, t8, zero
    smove t0, t3
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t3, t1
    beq t6, zero, .L888
    movei t0, 0
    st.l t0, 796[sp]
    bra .L892
.L888:
    movei t0, 4428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    add.l t6, s2, 148
    smove t8, t7
.L889:
    add.l t7, t8, -1
    bne t8, zero, .L890
    movei t0, 0
    st.l t0, 796[sp]
    bra .L892
.L890:
    movei t0, 4428
    adds.l t2, s2, t0
    add.l t2, t2, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t2, t2, t1
    st.l t2, 764[sp]
    ldu.l t1, 0[t2]
    st.l t1, 768[sp]
    ldu.l t1, 0[t6]
    st.l t1, 772[sp]
    ldu.l t0, 768[sp]
    bne t0, t1, .L891
    movei t0, 1
    st.l t0, 796[sp]
    bra .L892
.L891:
    ldu.l t2, 768[sp]
    st.l t2, 780[sp]
    ldu.l t1, 0[t2]
    st.l t1, 784[sp]
    smove t0, t1
    bne t1, zero, .L956
    smove t8, t7
    bra .L889
.L956:
    movei t0, 0
    st.l t0, 796[sp]
.L892:
    add.l t6, s2, 112
    ldu.l t7, 112[s2]
    ldu.l t1, 676[sp]
    bne t7, t1, .L957
    bra .L893
.L957:
    bra .L894
.L893:
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L894:
    ldu.l t0, 796[sp]
    beq t0, zero, .L958
    bra .L895
.L958:
    bra .L897
.L895:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t1, 0[t7]
    st.l t1, 800[sp]
    smove t0, t1
    bne t1, zero, .L959
    bra .L896
.L959:
    bra .L897
.L896:
    add.l t7, s2, 108
    ldu.l t0, 676[sp]
    st.l t0, 108[s2]
.L897:
    ldu.l t1, 676[sp]
    bne t7, t1, .L960
    bra .L898
.L960:
    bra .L902
.L898:
    movei t0, 6432
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    se t7, t8, zero
    ldu.l t0, 796[sp]
    or t8, t0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L899
    bra .L900
.L899:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L900:
    movei t0, 6428
    adds.l t7, s2, t0
    ldu.l t8, 0[t7]
    bne t8, zero, .L962
    bra .L901
.L962:
    bra .L902
.L901:
    st.l zero, 0[t6]
    add.l t7, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
.L902:
    add.l t7, s2, 108
    ldu.l t8, 108[s2]
    ldu.l t1, 676[sp]
    bne t8, t1, .L963
    bra .L903
.L963:
    bra .L907
.L903:
    movei t0, 6432
    adds.l t8, s2, t0
    ldu.l t1, 0[t8]
    st.l t1, 808[sp]
    smove t0, t1
    bne t1, zero, .L904
    bra .L905
.L904:
    ldu.l t0, 676[sp]
    st.l t0, 0[t6]
    add.l t8, s2, 140
    movei t0, 1
    st.l t0, 140[s2]
    bra .L907
.L905:
    ldu.l t0, 796[sp]
    beq t0, zero, .L906
    bra .L907
.L906:
    st.l zero, 0[t7]
.L907:
    ldu.l t7, 0[t6]
    ldu.l t1, 676[sp]
    bne t7, t1, .L966
    bra .L908
.L966:
    bra .L910
.L908:
    movei t0, 6428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    movei t1, 1
    bne t7, t1, .L967
    bra .L909
.L967:
    bra .L910
.L909:
    movei t0, 6412
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    ldu.l t1, 248[sp]
    mulu t7, t1
    getmd P, t6
    ldu.l t1, 348[sp]
    div t6, t1
    getmd Q, t7
    add.l t6, s5, 48
    ldu.l t8, 48[s5]
    adds.l t2, t8, t7
    st.l t2, 812[sp]
    smove t0, t2
    st.l t2, 48[s5]
.L910:
    add.l t2, s5, 48
    st.l t2, 816[sp]
    ldu.l t6, 48[s5]
    slts t7, zero, t6
    smove t8, zero
    cmove.ne t8, t7, t6
    slts t6, s9, t8
    smove t7, t8
    cmove.ne t7, t6, s9
    st.l t7, 48[s5]
    add.l t2, s2, 8
    st.l t2, 820[sp]
    ldu.l t6, 8[s2]
    smove a0, s2
    smove a1, s3
    ldu.l a2, 688[sp]
    ldu.l a3, 348[sp]
    ldu.l a4, 692[sp]
    movei a5, 12
    callr lr, t6
    ldu.l t6, 0[s8]
    ldu.l t6, 32[t6]
    ldu.l t0, 348[sp]
    ldu.l t1, 348[sp]
    mulu t0, t1
    getmd P, t7
    ldu.l t1, 248[sp]
    div t7, t1
    getmd Q, t8
    slts t7, t8, t6
    smove s8, t8
    cmove.ne s8, t7, t6
    ldu.l t0, 816[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 348[sp]
    subs.l t7, t0, s8
    mulu t7, t6
    getmd P, t8
    div t8, s9
    getmd Q, t6
    adds.l a1, t6, s3
    ldu.l t0, 820[sp]
    ldu.l t6, 0[t0]
    smove a0, s2
    ldu.l a2, 688[sp]
    smove a3, s8
    ldu.l a4, 692[sp]
    movei a5, 13
    callr lr, t6
    ldu.l t0, 696[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 700[sp]
    ldu.l t7, 0[t0]
    slts t8, t6, s3
    ldu.l t0, 704[sp]
    slts s8, t6, t0
    se s8, s8, zero
    movei t1, 1
    smove s9, s8
    cmove.ne s9, t8, t1
    slts t8, t7, s4
    smove s8, t8
    cmove.ne s8, s9, t1
    ldu.l t0, 688[sp]
    slts t8, t7, t0
    se t8, t8, zero
    smove s9, t8
    cmove.ne s9, s8, t1
    beq s9, zero, .L911
    bra .L918
.L911:
    ldu.l t8, 0[s10]
    add.l s8, t8, -1
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t8, t8, t1
    ldu.l s9, 0[t8]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t8, t8, t1
    add.l t8, t8, 4
    ldu.l t1, 0[t8]
    st.l t1, 824[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l t1, 0[t8]
    st.l t1, 828[sp]
    movei t0, 4464
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 4
    lsl t1, s8, t0
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l s8, 0[t8]
    slts t8, t6, s9
    ldu.l t0, 828[sp]
    adds.l t2, t0, s9
    st.l t2, 832[sp]
    smove t0, t2
    slts s9, t6, t2
    se s9, s9, zero
    movei t1, 1
    smove t6, s9
    cmove.ne t6, t8, t1
    ldu.l t1, 824[sp]
    slts t8, t7, t1
    movei t1, 1
    smove s9, t8
    cmove.ne s9, t6, t1
    ldu.l t1, 824[sp]
    adds.l t6, s8, t1
    slts t8, t7, t6
    se t8, t8, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, s9, t1
    beq t6, zero, .L912
    bra .L918
.L912:
    movei t0, 4428
    adds.l t6, s2, t0
    ldu.l t7, 0[t6]
    add.l t6, s2, 148
    smove t8, t7
.L913:
    add.l t7, t8, -1
    bne t8, zero, .L914
    bra .L918
.L914:
    movei t0, 4428
    adds.l s8, s2, t0
    add.l s8, s8, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l s8, s8, t1
    ldu.l s9, 0[s8]
    ldu.l s8, 0[t6]
    bne s9, s8, .L915
    bra .L916
.L915:
    smove s8, s9
    ldu.l s9, 0[s9]
    bne s9, zero, .L972
    smove t8, t7
    bra .L913
.L972:
    bra .L918
.L916:
    add.l s8, s2, 156
    st.l s5, 156[s2]
    bra .L918
.L917:
    add.l t6, s5, 48
    st.l zero, 48[s5]
.L918:
    ldu.l t6, 0[s10]
    add.l t7, t6, -1
    st.l t7, 0[s10]
    ldu.l s8, 348[sp]
    ldu.l s9, 360[sp]
.L919:
    ldu.l t7, 104[s2]
    ldu.l s0, 12[t7]
    adds.l s1, s0, s3
    movei t1, -2
    mulu s0, t1
    getmd P, s10
    adds.l t2, s10, s8
    st.l t2, 852[sp]
    ldu.l t1, 48[s5]
    st.l t1, 856[sp]
    ldu.l t1, 52[s5]
    st.l t1, 860[sp]
    st.l s6, 864[sp]
    smove t2, s7
    st.l s7, 868[sp]
    st.l zero, 0[s7]
    movei t6, 0
.L920:
    ldu.l t7, 864[sp]
    adds.l t7, t7, t6
    st.b zero, 0[t7]
    add.l t7, t6, 1
    movei t1, 140
    bne t7, t1, .L973
    bra .L921
.L973:
    smove t6, t7
    bra .L920
.L921:
    adds.l t8, s0, s4
    adds.l t6, s10, s9
    ldu.l t1, 856[sp]
    subs.l t7, s1, t1
    ldu.l t1, 860[sp]
    subs.l s0, t8, t1
    smove t8, s6
    st.l t7, 0[s6]
    st.l s0, 4[s6]
    ldu.l t0, 852[sp]
    st.l t0, 8[s6]
    st.l t6, 12[s6]
    movei t4, 65280
    movei t5, 16
    lsl t4, t4, t5
    st.l t4, 96[sp]
    movei t4, 65280
    movei t5, 16
    lsl t4, t4, t5
    movei t5, 0
    st.l t4, 100[sp]
    ldu.q t0, 96[sp]
    st.q t0, 48[s6]
    movei t0, 4632
    adds.l s0, s2, t0
    ldu.l t6, 0[s0]
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    smove a0, t7
    smove t0, t7
    ldu.l t1, 864[sp]
    movei t2, 140
.L974:
    beq t2, zero, .L975
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L974
.L975:
    ldu.l t6, 0[s0]
    add.l t7, t6, 1
    st.l t7, 0[s0]
    movei t0, 4632
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 56
    smove t8, t7
    movei t7, 0
.L922:
    ldu.l s0, 868[sp]
    adds.l s0, s0, t7
    ldu.b s1, 0[s0]
    movei t0, 255
    and s1, s1, t0
    adds.l s0, t8, t7
    st.b s1, 0[s0]
    add.l s0, t7, 1
    movei t1, 4
    bne s0, t1, .L976
    bra .L923
.L976:
    smove t7, s0
    bra .L922
.L923:
    movei t0, 4632
    adds.l s1, s2, t0
    add.l s1, s1, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l s1, s1, t1
    add.l s1, s1, 120
    movei t0, 1
    st.l t0, 0[s1]
    movei t0, 4632
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 32
    movei t0, 4632
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 136
    ldu.l s0, 0[t8]
    movei t0, 4632
    adds.l t8, s2, t0
    add.l t8, t8, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 128
    ldu.l s1, 0[t8]
    smove t8, t7
    move t7, s1
    movei t1, 32
    lsl s1, t7, t1
    move t7, s0
    or s0, s1, t7
    st.q s0, 0[t8]
    movei t0, 4632
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 40
    add.l t7, t7, 4
    st.l zero, 0[t7]
    movei t0, 4632
    adds.l t7, s2, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 124
    st.l zero, 0[t7]
    st.l s3, 24[s5]
    st.l s4, 28[s5]
    st.l s8, 32[s5]
    add.l t6, s5, 24
    add.l t6, t6, 12
    st.l s9, 36[s5]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    movei t0, 880
    adds.l sp, sp, t0
    jump lr
main:
    add.l sp, sp, -184
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    add.l s0, sp, 104
    add.l s1, sp, 108
    add.l s2, sp, 124
    add.l s3, sp, 128
    add.l s4, sp, 144
    smove s5, s2
    st.l zero, 124[sp]
    smove s6, s3
    smove s3, s4
    movei t0, 5
    st.l t0, 144[sp]
    movei t6, 0
.L980:
    # ctx -> t7
    movei t7, (ctx) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t7, t7, t5
    adds.l t7, t7, t6
    st.b zero, 0[t7]
    add.l t7, t6, 1
    movei t1, 6476
    bne t7, t1, .L994
    bra .L981
.L994:
    smove t6, t7
    bra .L980
.L981:
    # draw_frame -> t0
    movei t0, (draw_frame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (draw_frame) & 0xFFFF
    adds.l t0, t0, t5
    # ctx + 8 -> t1
    movei t1, (ctx + 8) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 8) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    # ctx + 12 -> t0
    movei t0, (ctx + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 12) & 0xFFFF
    adds.l t0, t0, t5
    # default_style -> t1
    movei t1, (default_style) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (default_style) & 0xFFFF
    adds.l t1, t1, t5
    movei t2, 92
.L995:
    beq t2, zero, .L996
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L995
.L996:
    # ctx + 12 -> t0
    movei t0, (ctx + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 12) & 0xFFFF
    adds.l t0, t0, t5
    # ctx + 104 -> t1
    movei t1, (ctx + 104) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 104) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    # text_width -> t0
    movei t0, (text_width) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (text_width) & 0xFFFF
    adds.l t0, t0, t5
    # ctx -> t1
    movei t1, (ctx) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    # text_height -> t0
    movei t0, (text_height) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (text_height) & 0xFFFF
    adds.l t0, t0, t5
    # ctx + 4 -> t1
    movei t1, (ctx + 4) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 4) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    # ctx + 292 -> t1
    movei t1, (ctx + 292) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 292) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # ctx + 4392 -> t1
    movei t1, (ctx + 4392) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 4392) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # ctx + 156 -> t1
    movei t1, (ctx + 156) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 156) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # ctx + 152 -> t0
    movei t0, (ctx + 152) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 152) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # ctx + 148 -> t1
    movei t1, (ctx + 148) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 148) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    st.l zero, 0[t0]
    # ctx + 6396 -> t0
    movei t0, (ctx + 6396) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 6396) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # ctx + 6404 -> t0
    movei t0, (ctx + 6404) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 6404) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    # ctx + 6412 -> t1
    movei t1, (ctx + 6412) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 6412) & 0xFFFF
    adds.l t1, t1, t5
    st.l t8, 0[t1]
    # ctx + 6400 -> t0
    movei t0, (ctx + 6400) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 6400) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # ctx + 6408 -> t0
    movei t0, (ctx + 6408) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 6408) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    # ctx + 6416 -> t1
    movei t1, (ctx + 6416) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 6416) & 0xFFFF
    adds.l t1, t1, t5
    st.l t8, 0[t1]
    # ctx + 144 -> t0
    movei t0, (ctx + 144) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 144) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    smove t1, t0
    st.l t7, 0[t0]
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    # .str.28 -> a1
    movei a1, (.str.28) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.28) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 10
    movei a3, 10
    movei a4, 200
    movei a5, 180
    movei a6, 0
    call lr, mu_begin_window_ex
    smove t6, a0
    bne a0, zero, .L982
    bra .L993
.L982:
    # ctx + 4632 -> t0
    movei t0, (ctx + 4632) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4632) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4632
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 120
    movei t0, 1
    st.l t0, 0[t6]
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4632
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 32
    # ctx -> t8
    movei t8, (ctx) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t8, t8, t5
    movei t0, 4632
    adds.l t8, t8, t0
    add.l t8, t8, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 136
    ldu.l s7, 0[t8]
    # ctx -> t8
    movei t8, (ctx) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t8, t8, t5
    movei t0, 4632
    adds.l t8, t8, t0
    add.l t8, t8, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 128
    ldu.l s8, 0[t8]
    smove t8, t6
    move t6, s8
    movei t1, 32
    lsl s8, t6, t1
    move t6, s7
    or s7, s8, t6
    st.q s7, 0[t8]
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4632
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 40
    add.l t6, t6, 4
    movei t0, 20
    st.l t0, 0[t6]
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4632
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 124
    st.l zero, 0[t6]
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    # .str.1.29 -> a1
    movei a1, (.str.1.29) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.1.29) & 0xFFFF
    adds.l a1, a1, t5
    call lr, mu_label
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    # .str.2.30 -> a1
    movei a1, (.str.2.30) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.2.30) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 0
    movei a3, 1
    call lr, mu_button_ex
    smove t6, a0
    bne a0, zero, .L983
    bra .L984
.L983:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
.L984:
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    # .str.3.31 -> a1
    movei a1, (.str.3.31) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.3.31) & 0xFFFF
    adds.l a1, a1, t5
    smove a2, s2
    call lr, mu_checkbox
    st.l a0, 152[sp]
    smove s7, s0
    st.l s6, 0[s0]
    # ctx + 4596 -> t0
    movei t0, (ctx + 4596) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4596) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    bge zero, t6, .L999
    bra .L985
.L999:
    movei t6, 33052
    movei t4, 16
    lsl t6, t6, t4
    movei t5, 40389
    adds.l t6, t6, t5
    bra .L986
.L985:
    add.l t7, t6, -1
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4596
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l t7, 0[t6]
    smove t6, t7
.L986:
    smove t7, t6
    smove t8, s7
    movei s0, 4
.L987:
    add.l t6, s0, -1
    add.l s8, t8, 1
    ldu.b s9, 0[t8]
    movei t0, 255
    and s9, s9, t0
    and s10, s9, t0
    xor s9, t7, s10
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu s9, t1
    getmd P, s10
    bne t6, zero, .L1000
    bra .L988
.L1000:
    smove t7, s10
    smove t8, s8
    smove s0, t6
    bra .L987
.L988:
    # ctx + 116 -> t1
    movei t1, (ctx + 116) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ctx + 116) & 0xFFFF
    adds.l t1, t1, t5
    st.l s10, 0[t1]
    smove s0, s1
    smove a0, s1
    # ctx -> a1
    movei a1, (ctx) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a1, a1, t5
    call lr, mu_layout_next
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    smove a1, s6
    movei a2, 16
    smove a3, s10
    smove a4, s1
    movei a5, 0
    call lr, mu_textbox_raw
    st.l a0, 172[sp]
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    smove a1, s4
    movei a2, 0
    movei a3, 10
    movei a4, 0
    # .str.4.32 -> a5
    movei a5, (.str.4.32) >> 16
    movei t4, 16
    lsl a5, a5, t4
    movei t5, (.str.4.32) & 0xFFFF
    adds.l a5, a5, t5
    movei a6, 1
    call lr, mu_slider_ex
    st.l a0, 176[sp]
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    smove a1, s4
    movei a2, 1
    # .str.4.32 -> a3
    movei a3, (.str.4.32) >> 16
    movei t4, 16
    lsl a3, a3, t4
    movei t5, (.str.4.32) & 0xFFFF
    adds.l a3, a3, t5
    movei a4, 1
    call lr, mu_number_ex
    st.l a0, 180[sp]
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    # .str.5.33 -> a1
    movei a1, (.str.5.33) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.5.33) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 1
    movei a3, 0
    call lr, header
    smove t6, a0
    and t7, a0, 1
    bne t7, zero, .L989
    bra .L990
.L989:
    # ctx + 104 -> t0
    movei t0, (ctx + 104) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 104) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    ldu.l t7, 20[t7]
    # ctx + 4632 -> t0
    movei t0, (ctx + 4632) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4632) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    add.l s0, t8, -1
    # ctx -> t8
    movei t8, (ctx) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t8, t8, t5
    movei t0, 4632
    adds.l t8, t8, t0
    add.l t8, t8, 4
    movei t0, 140
    mulu s0, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 136
    ldu.l s0, 0[t8]
    adds.l s1, s0, t7
    st.l s1, 0[t8]
    # ctx + 4596 -> t0
    movei t0, (ctx + 4596) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4596) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    # ctx + 116 -> t0
    movei t0, (ctx + 116) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 116) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    # ctx -> s0
    movei s0, (ctx) >> 16
    movei t4, 16
    lsl s0, s0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l s0, s0, t5
    movei t0, 4596
    adds.l s0, s0, t0
    add.l s0, s0, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l s0, s0, t1
    st.l t8, 0[s0]
    # ctx + 4596 -> t0
    movei t0, (ctx + 4596) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4596) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t8, t7, 1
    smove t1, t0
    st.l t8, 0[t0]
.L990:
    bne t6, zero, .L991
    bra .L992
.L991:
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    # .str.6.34 -> a1
    movei a1, (.str.6.34) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.6.34) & 0xFFFF
    adds.l a1, a1, t5
    call lr, mu_label
    # ctx + 104 -> t0
    movei t0, (ctx + 104) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 104) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t6, 20[t6]
    # ctx + 4632 -> t0
    movei t0, (ctx + 4632) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4632) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t8, t7, -1
    # ctx -> t7
    movei t7, (ctx) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 4632
    adds.l t7, t7, t0
    add.l t7, t7, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 136
    ldu.l t8, 0[t7]
    subs.l s0, t8, t6
    st.l s0, 0[t7]
    # ctx + 4596 -> t0
    movei t0, (ctx + 4596) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4596) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    smove t1, t0
    st.l t7, 0[t0]
.L992:
    # ctx + 4464 -> t0
    movei t0, (ctx + 4464) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4464) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t0]
    # ctx + 4428 -> t0
    movei t0, (ctx + 4428) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4428) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4428
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l t7, 0[t6]
    # ctx + 292 -> t0
    movei t0, (ctx + 292) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 292) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # ctx -> t8
    movei t8, (ctx) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t8, t8, t5
    add.l t8, t8, 292
    add.l t8, t8, 4
    adds.l t8, t8, t6
    movei t0, 1
    st.l t0, 0[t8]
    movei t0, 12
    st.l t0, 4[t8]
    # ctx + 292 -> t0
    movei t0, (ctx + 292) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 292) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l s0, t6, 12
    st.l s0, 0[t0]
    st.l zero, 8[t8]
    st.l t8, 4[t7]
    ldu.l t6, 0[t0]
    # ctx -> t8
    movei t8, (ctx) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t8, t8, t5
    add.l t8, t8, 292
    add.l t8, t8, 4
    adds.l t8, t8, t6
    ldu.l t7, 0[t7]
    st.l t8, 8[t7]
    # ctx + 4464 -> t0
    movei t0, (ctx + 4464) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4464) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t0]
    # ctx + 4428 -> t0
    movei t0, (ctx + 4428) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4428) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4428
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 2
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l t7, 0[t6]
    # ctx + 4632 -> t0
    movei t0, (ctx + 4632) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4632) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t8, t6, -1
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4632
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 48
    ldu.l s0, 0[t6]
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4632
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    ldu.l s1, 0[t6]
    subs.l t6, s0, s1
    st.l t6, 40[t7]
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4632
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 48
    add.l t6, t6, 4
    ldu.l s0, 0[t6]
    # ctx -> t6
    movei t6, (ctx) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ctx) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 4632
    adds.l t6, t6, t0
    add.l t6, t6, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    subs.l t6, s0, t8
    add.l t8, t7, 40
    add.l t8, t8, 4
    st.l t6, 44[t7]
    # ctx + 4428 -> t0
    movei t0, (ctx + 4428) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4428) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t0]
    # ctx + 4632 -> t0
    movei t0, (ctx + 4632) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4632) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t0]
    # ctx + 4596 -> t0
    movei t0, (ctx + 4596) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 4596) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    smove t1, t0
    st.l t7, 0[t0]
.L993:
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    call lr, mu_end
    # ctx + 292 -> t0
    movei t0, (ctx + 292) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ctx + 292) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t7, 0[s2]
    adds.l s0, t7, t6
    smove a0, s0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    ldu.q s8, 72[sp]
    ldu.q s9, 80[sp]
    ldu.q s10, 88[sp]
    add.l sp, sp, 184
    jump lr
text_width:
    add.l sp, sp, -48
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.l a0, 32[sp]
    smove t6, a1
    smove t7, a2
    bge a2, zero, .L1008
    movei t8, 0
    bra .L1006
.L1008:
    smove s0, t7
    bra .L1007
.L1006:
    smove t1, t8
    adds.l s0, t6, t8
    ldu.b s1, 0[s0]
    movei t0, 255
    and s1, s1, t0
    add.l s2, t8, 1
    bne s1, zero, .L1009
    smove s0, t8
    bra .L1007
.L1009:
    smove t8, s2
    bra .L1006
.L1007:
    movei t1, 7
    mulu s0, t1
    getmd P, a0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    add.l sp, sp, 48
    jump lr
text_height:
    add.l sp, sp, -16
    st.l a0, 8[sp]
    movei a0, 10
    add.l sp, sp, 16
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
default_style:    # 0x12110
    .data.b 0x00, 0x00, 0x00, 0x00, 0x44, 0x00, 0x00, 0x00, 0x0a, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00
    .data.b 0x04, 0x00, 0x00, 0x00, 0x18, 0x00, 0x00, 0x00, 0x18, 0x00, 0x00, 0x00, 0x0c, 0x00, 0x00, 0x00
    .data.b 0x08, 0x00, 0x00, 0x00, 0xe6, 0xe6, 0xe6, 0xff, 0x19, 0x19, 0x19, 0xff, 0x32, 0x32, 0x32, 0xff
    .data.b 0x19, 0x19, 0x19, 0xff, 0xf0, 0xf0, 0xf0, 0xff, 0x00, 0x00, 0x00, 0x00, 0x4b, 0x4b, 0x4b, 0xff
    .data.b 0x5f, 0x5f, 0x5f, 0xff, 0x73, 0x73, 0x73, 0xff, 0x1e, 0x1e, 0x1e, 0xff, 0x23, 0x23, 0x23, 0xff
    .data.b 0x28, 0x28, 0x28, 0xff, 0x2b, 0x2b, 0x2b, 0xff, 0x1e, 0x1e, 0x1e, 0xff
unclipped_rect:    # 0x1216c
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01
.str.18:    # 0x1217c
    .data.b 0x21, 0x74, 0x69, 0x74, 0x6c, 0x65, 0x00
.str.19:    # 0x12183
    .data.b 0x21, 0x63, 0x6c, 0x6f, 0x73, 0x65, 0x00
.str.20:    # 0x1218a
    .data.b 0x21, 0x72, 0x65, 0x73, 0x69, 0x7a, 0x65, 0x00
.str.25:    # 0x12192
    .data.b 0x21, 0x73, 0x63, 0x72, 0x6f, 0x6c, 0x6c, 0x62, 0x61, 0x72, 0x79, 0x00
.str.26:    # 0x1219e
    .data.b 0x21, 0x73, 0x63, 0x72, 0x6f, 0x6c, 0x6c, 0x62, 0x61, 0x72, 0x78, 0x00
ctx:    # 0x121ac
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
.str.28:    # 0x13af8
    .data.b 0x64, 0x65, 0x6d, 0x6f, 0x00
.str.1.29:    # 0x13afd
    .data.b 0x68, 0x65, 0x6c, 0x6c, 0x6f, 0x00
.str.2.30:    # 0x13b03
    .data.b 0x69, 0x6e, 0x63, 0x72, 0x65, 0x6d, 0x65, 0x6e, 0x74, 0x00
.str.3.31:    # 0x13b0d
    .data.b 0x66, 0x6c, 0x61, 0x67, 0x00
.str.4.32:    # 0x13b12
    .data.b 0x25, 0x2e, 0x32, 0x66, 0x00
.str.5.33:    # 0x13b17
    .data.b 0x73, 0x65, 0x63, 0x74, 0x69, 0x6f, 0x6e, 0x00
.str.6.34:    # 0x13b1f
    .data.b 0x69, 0x6e, 0x73, 0x69, 0x64, 0x65, 0x00
