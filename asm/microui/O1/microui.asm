# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x11068, fin des donnees 0x13db4

_start:
    movei zero, 0
    movei sp, 32776
    lsl sp, sp, 16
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
    lsl t1, a0, 2
    movei t2, 16399
    lsl t2, t2, 16
    add.l t1, t2, t1
    st.l a1, 0[t1]
    jump lr
__dsc_read:
    lsl t1, a0, 2
    ldu.l a0, 0[t1]
    jump lr
draw_frame:
    add.l sp, sp, -72
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    st.q s7, 56[sp]
    st.q s8, 64[sp]
    ldu.l r0, 4464[a0]
    ldu.l t7, 104[a0]
    add.l t6, a0, 104
    add.l t8, t7, 36
    lsl t1, a5, 2
    add.l t8, t8, a5<<2
    ldu.l t8, 0[t8]
    add.l t7, a0, 4464
    bge zero, r0, .L6
    bra .L7
.L6:
    bra .L6
.L7:
    add.l fp, r0, -1
    lsl t1, fp, 4
    add.l t0, a0, fp<<4
    ldu.l fp, 4480[t0]
    ldu.l s2, 4476[t0]
    ldu.l s1, 4472[t0]
    ldu.l s0, 4468[t0]
    slts r0, s0, a1
    smove s3, s0
    cmove.ne s3, r0, a1
    slts r0, s1, a2
    smove s4, s1
    cmove.ne s4, r0, a2
    adds.l r0, a3, a1
    adds.l s5, s2, s0
    slts s0, r0, s5
    smove s2, s5
    cmove.ne s2, s0, r0
    adds.l s0, a4, a2
    adds.l s5, fp, s1
    slts fp, s0, s5
    smove s1, s5
    cmove.ne s1, fp, s0
    slts fp, s2, s3
    slts s5, s1, s4
    subs.l s6, s2, s3
    smove s2, s6
    cmove.ne s2, fp, zero
    subs.l fp, s1, s4
    smove s1, fp
    cmove.ne s1, s5, zero
    slts fp, zero, s2
    slts s5, zero, s1
    smove s6, zero
    cmove.ne s6, fp, s5
    beq s6, zero, .L39
    bra .L8
.L39:
    bra .L11
.L8:
    ldu.l s5, 292[a0]
    add.l fp, a0, 292
    add.l s6, a0, 292
    add.l s6, s6, 4
    adds.l s6, s6, s5
    movei t1, 3876
    bge s5, t1, .L9
    bra .L10
.L9:
    bra .L9
.L10:
    movei t0, 3
    st.l t0, 0[s6]
    movei t0, 28
    st.l t0, 4[s6]
    ldu.l s5, 0[fp]
    add.l s7, s5, 28
    st.l s7, 0[fp]
    add.l fp, s6, 8
    smove s5, fp
    add.l fp, s6, 16
    st.l s3, 8[s6]
    smove s3, fp
    add.l fp, s6, 20
    st.l s4, 12[s6]
    st.l s2, 16[s6]
    smove s2, fp
    add.l fp, s6, 24
    st.l s1, 20[s6]
    smove s1, fp
    st.l t8, 24[s6]
.L11:
    movei t1, 13
    beq a5, t1, .L42
    bra .L41
.L42:
    bra .L4
.L41:
    movei t1, 12
    beq a5, t1, .L44
    bra .L43
.L44:
    bra .L4
.L43:
    movei t1, 3
    beq a5, t1, .L46
    bra .L12
.L46:
    bra .L4
.L12:
    ldu.l t8, 0[t6]
    ldu.b fp, 43[t8]
    add.l t6, t8, 36
    add.l t6, t6, 4
    add.l t6, t6, 3
    movei t0, 255
    and fp, fp, t0
    bne fp, zero, .L13
    bra .L4
.L13:
    ldu.l s1, 40[t8]
    ldu.l t8, 0[t7]
    add.l t6, a1, -1
    add.l fp, a2, -1
    bge zero, t8, .L14
    bra .L15
.L14:
    bra .L14
.L15:
    add.l s2, t8, -1
    lsl t1, s2, 4
    add.l t0, a0, s2<<4
    ldu.l s2, 4480[t0]
    ldu.l s5, 4476[t0]
    ldu.l s4, 4472[t0]
    ldu.l s3, 4468[t0]
    slts t8, s3, a1
    smove s6, s3
    cmove.ne s6, t8, a1
    slts t8, s4, fp
    smove s7, s4
    cmove.ne s7, t8, fp
    adds.l t8, s5, s3
    slts s3, r0, t8
    smove s5, t8
    cmove.ne s5, s3, r0
    adds.l t8, s2, s4
    slts s2, a2, t8
    smove s3, t8
    cmove.ne s3, s2, a2
    slts t8, s5, s6
    slts s2, s3, s7
    subs.l s4, s5, s6
    smove s5, s4
    cmove.ne s5, t8, zero
    subs.l t8, s3, s7
    smove s3, t8
    cmove.ne s3, s2, zero
    slts t8, zero, s5
    slts s2, zero, s3
    smove s4, zero
    cmove.ne s4, t8, s2
    beq s4, zero, .L49
    bra .L16
.L49:
    bra .L19
.L16:
    ldu.l s2, 292[a0]
    add.l t8, a0, 292
    add.l s4, a0, 292
    add.l s4, s4, 4
    adds.l s4, s4, s2
    movei t1, 3876
    bge s2, t1, .L17
    bra .L18
.L17:
    bra .L17
.L18:
    movei t0, 3
    st.l t0, 0[s4]
    movei t0, 28
    st.l t0, 4[s4]
    ldu.l s2, 0[t8]
    add.l s8, s2, 28
    st.l s8, 0[t8]
    add.l t8, s4, 24
    smove s2, t8
    st.l s6, 8[s4]
    st.l s7, 12[s4]
    st.l s5, 16[s4]
    st.l s3, 20[s4]
    st.l s1, 24[s4]
.L19:
    ldu.l t8, 0[t7]
    bge zero, t8, .L20
    bra .L21
.L20:
    bra .L20
.L21:
    add.l s2, t8, -1
    lsl t1, s2, 4
    add.l t0, a0, s2<<4
    ldu.l s2, 4480[t0]
    ldu.l s5, 4476[t0]
    ldu.l s4, 4472[t0]
    ldu.l s3, 4468[t0]
    slts t8, s3, a1
    smove s6, s3
    cmove.ne s6, t8, a1
    slts t8, s4, s0
    smove s7, s4
    cmove.ne s7, t8, s0
    adds.l t8, s5, s3
    slts s3, r0, t8
    smove s5, t8
    cmove.ne s5, s3, r0
    add.l t8, s0, 1
    adds.l s0, s2, s4
    slts s2, t8, s0
    smove s3, s0
    cmove.ne s3, s2, t8
    slts t8, s5, s6
    slts s0, s3, s7
    subs.l s2, s5, s6
    smove s4, s2
    cmove.ne s4, t8, zero
    subs.l t8, s3, s7
    smove s2, t8
    cmove.ne s2, s0, zero
    slts t8, zero, s4
    slts s0, zero, s2
    smove s3, zero
    cmove.ne s3, t8, s0
    beq s3, zero, .L52
    bra .L22
.L52:
    bra .L25
.L22:
    ldu.l s0, 292[a0]
    add.l t8, a0, 292
    add.l s3, a0, 292
    add.l s3, s3, 4
    adds.l s3, s3, s0
    movei t1, 3876
    bge s0, t1, .L23
    bra .L24
.L23:
    bra .L23
.L24:
    movei t0, 3
    st.l t0, 0[s3]
    movei t0, 28
    st.l t0, 4[s3]
    ldu.l s0, 0[t8]
    add.l s5, s0, 28
    st.l s5, 0[t8]
    add.l t8, s3, 24
    smove s0, t8
    st.l s6, 8[s3]
    st.l s7, 12[s3]
    st.l s4, 16[s3]
    st.l s2, 20[s3]
    st.l s1, 24[s3]
.L25:
    ldu.l t8, 0[t7]
    bge zero, t8, .L26
    bra .L27
.L26:
    bra .L26
.L27:
    add.l s0, t8, -1
    lsl t1, s0, 4
    add.l t0, a0, s0<<4
    ldu.l s0, 4480[t0]
    ldu.l s4, 4476[t0]
    ldu.l s3, 4472[t0]
    ldu.l s2, 4468[t0]
    slts t8, s2, t6
    smove s5, s2
    cmove.ne s5, t8, t6
    slts t6, s3, fp
    smove t8, s3
    cmove.ne t8, t6, fp
    adds.l t6, s4, s2
    slts s2, a1, t6
    smove s4, t6
    cmove.ne s4, s2, a1
    add.l t6, a2, 1
    adds.l s2, t6, a4
    adds.l t6, s0, s3
    slts s0, s2, t6
    smove s3, t6
    cmove.ne s3, s0, s2
    slts t6, s4, s5
    slts s0, s3, t8
    subs.l s6, s4, s5
    smove s4, s6
    cmove.ne s4, t6, zero
    subs.l t6, s3, t8
    smove s3, t6
    cmove.ne s3, s0, zero
    slts t6, zero, s4
    slts s0, zero, s3
    smove s6, zero
    cmove.ne s6, t6, s0
    beq s6, zero, .L55
    bra .L28
.L55:
    bra .L31
.L28:
    ldu.l s0, 292[a0]
    add.l t6, a0, 292
    add.l s6, a0, 292
    add.l s6, s6, 4
    adds.l s6, s6, s0
    movei t1, 3876
    bge s0, t1, .L29
    bra .L30
.L29:
    bra .L29
.L30:
    movei t0, 3
    st.l t0, 0[s6]
    movei t0, 28
    st.l t0, 4[s6]
    ldu.l s0, 0[t6]
    add.l s7, s0, 28
    st.l s7, 0[t6]
    add.l t6, s6, 12
    smove s0, t6
    add.l t6, s6, 24
    st.l s5, 8[s6]
    st.l t8, 12[s6]
    smove t8, t6
    st.l s4, 16[s6]
    st.l s3, 20[s6]
    st.l s1, 24[s6]
.L31:
    ldu.l t6, 0[t7]
    bge zero, t6, .L32
    bra .L33
.L32:
    bra .L32
.L33:
    add.l t7, t6, -1
    lsl t1, t7, 4
    add.l t0, a0, t7<<4
    ldu.l t7, 4480[t0]
    ldu.l s3, 4476[t0]
    ldu.l s0, 4472[t0]
    ldu.l t8, 4468[t0]
    slts t6, t8, r0
    smove s4, t8
    cmove.ne s4, t6, r0
    slts t6, s0, fp
    smove s5, s0
    cmove.ne s5, t6, fp
    add.l t6, r0, 1
    adds.l r0, s3, t8
    slts t8, t6, r0
    smove fp, r0
    cmove.ne fp, t8, t6
    adds.l t6, t7, s0
    slts t7, s2, t6
    smove t8, t6
    cmove.ne t8, t7, s2
    slts t6, fp, s4
    slts t7, t8, s5
    subs.l r0, fp, s4
    smove fp, r0
    cmove.ne fp, t6, zero
    subs.l t6, t8, s5
    smove t8, t6
    cmove.ne t8, t7, zero
    slts t6, zero, fp
    slts t7, zero, t8
    smove r0, zero
    cmove.ne r0, t6, t7
    beq r0, zero, .L58
    bra .L34
.L58:
    bra .L4
.L34:
    ldu.l t7, 292[a0]
    add.l t6, a0, 292
    add.l r0, a0, 292
    add.l r0, r0, 4
    adds.l r0, r0, t7
    movei t1, 3876
    bge t7, t1, .L35
    bra .L36
.L35:
    bra .L35
.L36:
    movei t0, 3
    st.l t0, 0[r0]
    movei t0, 28
    st.l t0, 4[r0]
    ldu.l t7, 0[t6]
    add.l s0, t7, 28
    st.l s0, 0[t6]
    st.l s4, 8[r0]
    st.l s5, 12[r0]
    st.l fp, 16[r0]
    st.l t8, 20[r0]
    st.l s1, 24[r0]
.L4:
    ldu.q s8, 64[sp]
    ldu.q s7, 56[sp]
    ldu.q s6, 48[sp]
    ldu.q s5, 40[sp]
    ldu.q s4, 32[sp]
    ldu.q s3, 24[sp]
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 72
    jump lr
mu_end:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    ldu.l t7, 4332[a0]
    add.l t6, a0, 4332
    bne t7, zero, .L63
    bra .L64
.L63:
    bra .L63
.L64:
    ldu.l t7, 4464[a0]
    add.l t6, a0, 4464
    bne t7, zero, .L65
    bra .L66
.L65:
    bra .L65
.L66:
    ldu.l t7, 4980[a0]
    add.l t6, a0, 4980
    bne t7, zero, .L67
    bra .L68
.L67:
    bra .L67
.L68:
    ldu.l t7, 5112[a0]
    add.l t6, a0, 5112
    bne t7, zero, .L69
    bra .L70
.L69:
    bra .L69
.L70:
    ldu.l t7, 156[a0]
    add.l t6, a0, 156
    bne t7, zero, .L71
    bra .L72
.L71:
    ldu.l r0, 48[t7]
    ldu.l t8, 11220[a0]
    adds.l fp, r0, t8
    st.l fp, 48[t7]
    ldu.l t8, 11224[a0]
    add.l t6, t7, 48
    ldu.l t7, 52[t7]
    add.l t6, t6, 4
    adds.l r0, t7, t8
    st.l r0, 0[t6]
.L72:
    ldu.l t7, 140[a0]
    add.l t6, a0, 140
    bne t7, zero, .L92
    bra .L73
.L92:
    bra .L74
.L73:
    st.l zero, 112[a0]
.L74:
    st.l zero, 0[t6]
    ldu.l t7, 11232[a0]
    add.l t6, a0, 11232
    bne t7, zero, .L75
    bra .L78
.L75:
    ldu.l t8, 152[a0]
    add.l t7, a0, 152
    bne t8, zero, .L76
    bra .L78
.L76:
    ldu.l fp, 136[a0]
    add.l t7, t8, 56
    ldu.l t8, 56[t8]
    add.l r0, a0, 136
    slts s0, t8, fp
    movei t1, -1
    slts s1, t1, t8
    and t8, s1, s0
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L95
    bra .L77
.L95:
    bra .L78
.L77:
    add.l t8, fp, 1
    st.l t8, 0[r0]
    st.l t8, 0[t7]
.L78:
    movei t0, 0
    st.l zero, 11240[a0]
    st.b zero, 11244[a0]
    st.l zero, 0[t6]
    add.l t6, a0, 11204
    add.l t7, a0, 11196
    smove t8, t7
    smove t7, t6
    st.q t0, 11220[a0]
    ldu.q t6, 0[t8]
    st.q t6, 0[t7]
    ldu.l t7, 4200[a0]
    add.l t6, a0, 4200
    bge zero, t7, .L96
    bra .L79
.L96:
    bra .L61
.L79:
    add.l t6, a0, 292
    add.l t6, t6, 4
    add.l t6, t6, 8
    smove t8, t6
    add.l t6, t7, -1
    add.l r0, a0, 292
    movei fp, 0
.L80:
    lsl t1, fp, 2
    add.l t0, a0, fp<<2
    ldu.l s1, 4204[t0]
    bne fp, zero, .L97
    bra .L81
.L97:
    bra .L82
.L81:
    ldu.l s2, 0[s1]
    add.l s0, s2, 12
    st.l s0, 0[t8]
    bra .L83
.L82:
    ldu.l s3, 0[s1]
    add.l s0, fp, -1
    lsl t1, s0, 2
    add.l t0, a0, s0<<2
    ldu.l s0, 4204[t0]
    add.l s2, s3, 12
    ldu.l s3, 4[s0]
    add.l s0, s3, 8
    st.l s2, 8[s3]
.L83:
    bne fp, t6, .L98
    bra .L84
.L98:
    bra .L85
.L84:
    ldu.l s0, 0[r0]
    add.l s2, a0, 292
    add.l s2, s2, 4
    smove t1, s0
    adds.l s2, s2, s0
    ldu.l s0, 4[s1]
    add.l s1, s0, 8
    st.l s2, 8[s0]
.L85:
    add.l s0, fp, 1
    bne s0, t7, .L99
    bra .L61
.L99:
    smove fp, s0
    bra .L80
.L61:
    ldu.q s3, 24[sp]
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 40
    jump lr
mu_draw_box:
    add.l sp, sp, -56
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    ldu.l r0, 4464[a0]
    ldu.l t8, 0[a5]
    add.l t6, a1, 1
    add.l t7, a0, 4464
    bge zero, r0, .L103
    bra .L104
.L103:
    bra .L103
.L104:
    add.l fp, r0, -1
    lsl t1, fp, 4
    add.l t0, a0, fp<<4
    ldu.l fp, 4480[t0]
    ldu.l s2, 4476[t0]
    ldu.l s1, 4472[t0]
    ldu.l s0, 4468[t0]
    slts r0, s0, t6
    smove s3, s0
    cmove.ne s3, r0, t6
    slts r0, s1, a2
    smove s4, s1
    cmove.ne s4, r0, a2
    add.l r0, a1, -1
    adds.l s5, r0, a3
    adds.l r0, s2, s0
    slts s0, s5, r0
    smove s2, r0
    cmove.ne s2, s0, s5
    add.l r0, a2, 1
    adds.l s0, fp, s1
    slts fp, r0, s0
    smove s1, s0
    cmove.ne s1, fp, r0
    slts r0, s2, s3
    slts fp, s1, s4
    subs.l s0, s2, s3
    smove s2, s0
    cmove.ne s2, r0, zero
    subs.l r0, s1, s4
    smove s0, r0
    cmove.ne s0, fp, zero
    slts r0, zero, s2
    slts fp, zero, s0
    smove s1, zero
    cmove.ne s1, r0, fp
    beq s1, zero, .L128
    bra .L105
.L128:
    bra .L108
.L105:
    ldu.l fp, 292[a0]
    add.l r0, a0, 292
    add.l s1, a0, 292
    add.l s1, s1, 4
    adds.l s1, s1, fp
    movei t1, 3876
    bge fp, t1, .L106
    bra .L107
.L106:
    bra .L106
.L107:
    movei t0, 3
    st.l t0, 0[s1]
    movei t0, 28
    st.l t0, 4[s1]
    ldu.l fp, 0[r0]
    add.l s6, fp, 28
    st.l s6, 0[r0]
    st.l s3, 8[s1]
    st.l s4, 12[s1]
    st.l s2, 16[s1]
    st.l s0, 20[s1]
    st.l t8, 24[s1]
.L108:
    adds.l r0, a4, a2
    add.l fp, r0, -1
    ldu.l r0, 0[t7]
    bge zero, r0, .L109
    bra .L110
.L109:
    bra .L109
.L110:
    add.l s0, r0, -1
    lsl t1, s0, 4
    add.l t0, a0, s0<<4
    ldu.l s0, 4480[t0]
    ldu.l s3, 4476[t0]
    ldu.l s2, 4472[t0]
    ldu.l s1, 4468[t0]
    slts r0, s1, t6
    smove s4, s1
    cmove.ne s4, r0, t6
    slts r0, s2, fp
    smove s6, s2
    cmove.ne s6, r0, fp
    adds.l r0, s3, s1
    slts fp, s5, r0
    smove s1, r0
    cmove.ne s1, fp, s5
    adds.l r0, a4, a2
    adds.l fp, s0, s2
    slts s0, r0, fp
    smove s2, fp
    cmove.ne s2, s0, r0
    slts r0, s1, s4
    slts fp, s2, s6
    subs.l s0, s1, s4
    smove s1, s0
    cmove.ne s1, r0, zero
    subs.l r0, s2, s6
    smove s0, r0
    cmove.ne s0, fp, zero
    slts r0, zero, s1
    slts fp, zero, s0
    smove s2, zero
    cmove.ne s2, r0, fp
    beq s2, zero, .L131
    bra .L111
.L131:
    bra .L114
.L111:
    ldu.l fp, 292[a0]
    add.l r0, a0, 292
    add.l s2, a0, 292
    add.l s2, s2, 4
    adds.l s2, s2, fp
    movei t1, 3876
    bge fp, t1, .L112
    bra .L113
.L112:
    bra .L112
.L113:
    movei t0, 3
    st.l t0, 0[s2]
    movei t0, 28
    st.l t0, 4[s2]
    ldu.l fp, 0[r0]
    add.l s3, fp, 28
    st.l s3, 0[r0]
    add.l r0, s2, 24
    smove fp, r0
    st.l s4, 8[s2]
    st.l s6, 12[s2]
    st.l s1, 16[s2]
    st.l s0, 20[s2]
    st.l t8, 24[s2]
.L114:
    ldu.l r0, 0[t7]
    bge zero, r0, .L115
    bra .L116
.L115:
    bra .L115
.L116:
    add.l fp, r0, -1
    lsl t1, fp, 4
    add.l t0, a0, fp<<4
    ldu.l fp, 4480[t0]
    ldu.l s2, 4476[t0]
    ldu.l s1, 4472[t0]
    ldu.l s0, 4468[t0]
    slts r0, s0, a1
    smove s3, s0
    cmove.ne s3, r0, a1
    slts r0, s1, a2
    smove s4, s1
    cmove.ne s4, r0, a2
    adds.l r0, s2, s0
    slts s0, t6, r0
    smove s2, r0
    cmove.ne s2, s0, t6
    adds.l t6, a4, a2
    adds.l r0, fp, s1
    slts fp, t6, r0
    smove s0, r0
    cmove.ne s0, fp, t6
    slts r0, s2, s3
    slts fp, s0, s4
    subs.l s1, s2, s3
    smove s2, s1
    cmove.ne s2, r0, zero
    subs.l r0, s0, s4
    smove s0, r0
    cmove.ne s0, fp, zero
    slts r0, zero, s2
    slts fp, zero, s0
    smove s1, zero
    cmove.ne s1, r0, fp
    beq s1, zero, .L134
    bra .L117
.L134:
    bra .L120
.L117:
    ldu.l fp, 292[a0]
    add.l r0, a0, 292
    add.l s1, a0, 292
    add.l s1, s1, 4
    adds.l s1, s1, fp
    movei t1, 3876
    bge fp, t1, .L118
    bra .L119
.L118:
    bra .L118
.L119:
    movei t0, 3
    st.l t0, 0[s1]
    movei t0, 28
    st.l t0, 4[s1]
    ldu.l fp, 0[r0]
    add.l s5, fp, 28
    st.l s5, 0[r0]
    st.l s3, 8[s1]
    st.l s4, 12[s1]
    st.l s2, 16[s1]
    st.l s0, 20[s1]
    st.l t8, 24[s1]
.L120:
    adds.l r0, a3, a1
    add.l fp, r0, -1
    ldu.l r0, 0[t7]
    bge zero, r0, .L121
    bra .L122
.L121:
    bra .L121
.L122:
    add.l t7, r0, -1
    lsl t1, t7, 4
    add.l t0, a0, t7<<4
    ldu.l t7, 4480[t0]
    ldu.l s2, 4476[t0]
    ldu.l s1, 4472[t0]
    ldu.l s0, 4468[t0]
    slts r0, s0, fp
    smove s3, s0
    cmove.ne s3, r0, fp
    slts r0, s1, a2
    smove fp, s1
    cmove.ne fp, r0, a2
    adds.l r0, a3, a1
    adds.l s4, s2, s0
    slts s0, r0, s4
    smove s2, s4
    cmove.ne s2, s0, r0
    adds.l r0, t7, s1
    slts t7, t6, r0
    smove s0, r0
    cmove.ne s0, t7, t6
    slts t6, s2, s3
    slts t7, s0, fp
    subs.l r0, s2, s3
    smove s1, r0
    cmove.ne s1, t6, zero
    subs.l t6, s0, fp
    smove r0, t6
    cmove.ne r0, t7, zero
    slts t6, zero, s1
    slts t7, zero, r0
    smove s0, zero
    cmove.ne s0, t6, t7
    beq s0, zero, .L137
    bra .L123
.L137:
    bra .L101
.L123:
    ldu.l t7, 292[a0]
    add.l t6, a0, 292
    add.l s0, a0, 292
    add.l s0, s0, 4
    adds.l s0, s0, t7
    movei t1, 3876
    bge t7, t1, .L124
    bra .L125
.L124:
    bra .L124
.L125:
    movei t0, 3
    st.l t0, 0[s0]
    movei t0, 28
    st.l t0, 4[s0]
    ldu.l t7, 0[t6]
    add.l s2, t7, 28
    st.l s2, 0[t6]
    st.l s3, 8[s0]
    st.l fp, 12[s0]
    st.l s1, 16[s0]
    st.l r0, 20[s0]
    st.l t8, 24[s0]
.L101:
    ldu.q s6, 48[sp]
    ldu.q s5, 40[sp]
    ldu.q s4, 32[sp]
    ldu.q s3, 24[sp]
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 56
    jump lr
mu_draw_text:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    ldu.l t7, 0[a0]
    smove a0, a1
    smove a1, a2
    smove a2, a3
    callr lr, t7
    ldu.l t7, 4[a0]
    smove s0, a0
    smove t1, t7
    smove a0, a1
    callr lr, t7
    ldu.l t8, 4464[a0]
    smove t6, a0
    add.l t7, a0, 4464
    bge zero, t8, .L142
    bra .L143
.L142:
    bra .L142
.L143:
    add.l t7, t8, -1
    lsl t1, t7, 4
    add.l t0, a0, t7<<4
    ldu.l t7, 4480[t0]
    ldu.l s1, 4476[t0]
    ldu.l fp, 4472[t0]
    ldu.l r0, 4468[t0]
    adds.l t8, s1, r0
    bge t8, a4, .L144
    movei t6, 2
    bra .L148
.L144:
    adds.l s2, s0, a4
    bge s2, r0, .L145
    movei t6, 2
    bra .L148
.L145:
    adds.l s0, t7, fp
    bge s0, a5, .L146
    movei t6, 2
    bra .L148
.L146:
    adds.l s3, t6, a5
    bge s3, fp, .L147
    movei t6, 2
    bra .L148
.L147:
    slts t6, a4, r0
    slts s4, t8, s2
    movei t1, 1
    smove t8, s4
    cmove.ne t8, t6, t1
    slts t6, a5, fp
    smove s2, t6
    cmove.ne s2, t8, t1
    slts t6, s0, s3
    smove t8, t6
    cmove.ne t8, s2, t1
    movei t0, 1
    and t6, t8, t0
.L148:
    movei t1, 2
    beq t6, t1, .L169
    bra .L168
.L169:
    bra .L140
.L168:
    movei t1, 1
    beq t6, t1, .L171
    bra .L152
.L171:
    bra .L149
    bra .L152
.L149:
    ldu.l s0, 292[a0]
    add.l t8, a0, 292
    add.l s2, a0, 292
    add.l s2, s2, 4
    adds.l s2, s2, s0
    movei t1, 3880
    bge s0, t1, .L150
    bra .L151
.L150:
    bra .L150
.L151:
    movei t0, 2
    st.l t0, 0[s2]
    movei t0, 24
    st.l t0, 4[s2]
    ldu.l s0, 0[t8]
    add.l s3, s0, 24
    st.l s3, 0[t8]
    add.l t8, s2, 8
    smove s0, t8
    add.l t8, s2, 20
    st.l r0, 8[s2]
    smove r0, t8
    st.l fp, 12[s2]
    st.l s1, 16[s2]
    st.l t7, 20[s2]
.L152:
    bge a3, zero, .L173
    movei t7, 0
    bra .L153
.L173:
    bra .L154
.L153:
    smove t1, t7
    adds.l t0, a2, t7
    ldu.b r0, 0[t0]
    movei t0, 255
    and r0, r0, t0
    add.l fp, t7, 1
    bne r0, zero, .L174
    smove a3, t7
    bra .L154
.L174:
    smove t7, fp
    bra .L153
.L154:
    ldu.l r0, 292[a0]
    add.l t7, a3, 28
    add.l t8, a0, 292
    add.l fp, a0, 292
    add.l fp, fp, 4
    adds.l fp, fp, r0
    adds.l s0, r0, t7
    movei t1, 3904
    bge s0, t1, .L155
    bra .L156
.L155:
    bra .L155
.L156:
    movei t0, 4
    st.l t0, 0[fp]
    st.l t7, 4[fp]
    ldu.l r0, 0[t8]
    adds.l s0, r0, t7
    add.l t7, fp, 24
    st.l s0, 0[t8]
    bne a3, zero, .L176
    bra .L158
.L176:
    smove r0, t7
    smove s0, a3
.L157:
    ldu.b s3, 0[a2]
    add.l s1, s0, -1
    add.l s2, a2, 1
    movei t0, 255
    and s3, s3, t0
    add.l s4, r0, 1
    st.b s3, 0[r0]
    bne s1, zero, .L177
    bra .L158
.L177:
    smove a2, s2
    smove r0, s4
    smove s0, s1
    bra .L157
.L158:
    smove t1, a3
    adds.l s3, t7, a3
    st.b zero, 0[s3]
    st.l a4, 12[fp]
    st.l a5, 16[fp]
    ldu.l s0, 0[a6]
    add.l t7, fp, 20
    smove r0, t7
    add.l t7, fp, 8
    st.l s0, 0[r0]
    smove r0, t7
    st.l a1, 8[fp]
    bne t6, zero, .L159
    bra .L140
.L159:
    ldu.l t6, 0[t8]
    add.l t7, a0, 292
    add.l t7, t7, 4
    adds.l t7, t7, t6
    movei t1, 3880
    bge t6, t1, .L160
    bra .L161
.L160:
    bra .L160
.L161:
    movei t0, 2
    st.l t0, 0[t7]
    movei t0, 24
    st.l t0, 4[t7]
    ldu.l t6, 0[t8]
    add.l r0, t6, 24
    movei t0, 256
    lsl t0, t0, 16
    st.l r0, 0[t8]
    st.l zero, 8[t7]
    st.l zero, 12[t7]
    st.l t0, 16[t7]
    movei t0, 256
    lsl t0, t0, 16
    st.l t0, 20[t7]
.L140:
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 48
    jump lr
mu_draw_icon:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    ldu.l t7, 4464[a0]
    add.l t6, a0, 4464
    bge zero, t7, .L183
    bra .L184
.L183:
    bra .L183
.L184:
    add.l t6, t7, -1
    lsl t1, t6, 4
    add.l t0, a0, t6<<4
    ldu.l t6, 4480[t0]
    ldu.l fp, 4476[t0]
    ldu.l r0, 4472[t0]
    ldu.l t8, 4468[t0]
    adds.l t7, fp, t8
    bge t7, a2, .L185
    movei t7, 2
    bra .L189
.L185:
    adds.l s0, a4, a2
    bge s0, t8, .L186
    movei t7, 2
    bra .L189
.L186:
    adds.l s1, t6, r0
    bge s1, a3, .L187
    movei t7, 2
    bra .L189
.L187:
    adds.l s2, a5, a3
    bge s2, r0, .L188
    movei t7, 2
    bra .L189
.L188:
    slts s3, a2, t8
    slts s4, t7, s0
    movei t1, 1
    smove t7, s4
    cmove.ne t7, s3, t1
    slts s0, a3, r0
    smove s3, s0
    cmove.ne s3, t7, t1
    slts t7, s1, s2
    smove s0, t7
    cmove.ne s0, s3, t1
    movei t0, 1
    and t7, s0, t0
.L189:
    movei t1, 2
    beq t7, t1, .L206
    bra .L205
.L206:
    bra .L181
.L205:
    movei t1, 1
    beq t7, t1, .L208
    bra .L193
.L208:
    bra .L190
    bra .L193
.L190:
    ldu.l s1, 292[a0]
    add.l s0, a0, 292
    add.l s2, a0, 292
    add.l s2, s2, 4
    adds.l s2, s2, s1
    movei t1, 3880
    bge s1, t1, .L191
    bra .L192
.L191:
    bra .L191
.L192:
    movei t0, 2
    st.l t0, 0[s2]
    movei t0, 24
    st.l t0, 4[s2]
    ldu.l s1, 0[s0]
    add.l s3, s1, 24
    st.l s3, 0[s0]
    add.l s0, s2, 8
    smove s1, s0
    st.l t8, 8[s2]
    add.l t8, s2, 12
    smove s0, t8
    st.l r0, 12[s2]
    st.l fp, 16[s2]
    st.l t6, 20[s2]
.L193:
    ldu.l t8, 292[a0]
    add.l t6, a0, 292
    add.l r0, a0, 292
    add.l r0, r0, 4
    adds.l r0, r0, t8
    movei t1, 3872
    bge t8, t1, .L194
    bra .L195
.L194:
    bra .L194
.L195:
    movei t0, 5
    st.l t0, 0[r0]
    movei t0, 32
    st.l t0, 4[r0]
    ldu.l t8, 0[t6]
    add.l fp, t8, 32
    add.l t8, r0, 28
    st.l fp, 0[t6]
    st.l a1, 24[r0]
    st.l a2, 8[r0]
    st.l a3, 12[r0]
    st.l a4, 16[r0]
    st.l a5, 20[r0]
    smove r0, a6
    smove fp, t8
    ldu.l t8, 0[a6]
    st.l t8, 0[fp]
    bne t7, zero, .L196
    bra .L181
.L196:
    ldu.l t7, 0[t6]
    add.l t8, a0, 292
    add.l t8, t8, 4
    adds.l t8, t8, t7
    movei t1, 3880
    bge t7, t1, .L197
    bra .L198
.L197:
    bra .L197
.L198:
    movei t0, 2
    st.l t0, 0[t8]
    movei t0, 24
    st.l t0, 4[t8]
    ldu.l t7, 0[t6]
    add.l r0, t7, 24
    movei t0, 256
    lsl t0, t0, 16
    st.l r0, 0[t6]
    st.l zero, 8[t8]
    st.l zero, 12[t8]
    st.l t0, 16[t8]
    movei t0, 256
    lsl t0, t0, 16
    st.l t0, 20[t8]
.L181:
    ldu.q s4, 32[sp]
    ldu.q s3, 24[sp]
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 40
    jump lr
mu_layout_next:
    add.l sp, sp, -80
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    st.q s7, 56[sp]
    st.q s8, 64[sp]
    ldu.l t8, 104[a1]
    ldu.l t7, 5112[a1]
    add.l t6, t7, -1
    add.l t7, a1, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 132
    ldu.l r0, 0[t7]
    bne r0, zero, .L216
    bra .L217
.L216:
    st.l zero, 0[t7]
    add.l t7, a1, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 16
    ldu.l fp, 0[t7]
    add.l t7, a1, 5112
    add.l t7, t7, 4
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 16
    add.l t7, t7, 4
    ldu.l s0, 0[t7]
    add.l t7, a1, 5112
    add.l t7, t7, 4
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 16
    add.l t7, t7, 8
    ldu.l s1, 0[t7]
    add.l t7, a1, 5112
    add.l t7, t7, 4
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 16
    add.l t7, t7, 12
    ldu.l s2, 0[t7]
    movei t1, 2
    bne r0, t1, .L234
    smove t8, fp
    smove t6, s0
    smove s3, s1
    smove s4, s2
    bra .L232
.L234:
    smove r0, s1
    smove s6, s0
    smove t7, fp
    smove s7, s2
    bra .L231
.L217:
    add.l t7, a1, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 124
    ldu.l r0, 0[t7]
    add.l s3, a1, 5112
    add.l s3, s3, 4
    mulu t6, t0
    getmd P, t1
    adds.l s3, s3, t1
    add.l s3, s3, 120
    ldu.l s4, 0[s3]
    bne r0, s4, .L235
    bra .L218
.L235:
    bra .L219
.L218:
    add.l r0, a1, 5112
    add.l r0, r0, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 32
    add.l s4, a1, 5112
    add.l s4, s4, 4
    mulu t6, t0
    getmd P, t1
    adds.l s4, s4, t1
    add.l s4, s4, 136
    ldu.l s5, 0[s4]
    add.l s4, a1, 5112
    add.l s4, s4, 4
    mulu t6, t0
    getmd P, t1
    adds.l s4, s4, t1
    add.l s4, s4, 128
    ldu.l s6, 0[s4]
    smove s4, r0
    move r0, s6
    lsl s6, r0, 32
    move r0, s5
    or s5, s6, r0
    st.q s5, 0[s4]
    st.l zero, 0[t7]
.L219:
    add.l r0, a1, 5112
    add.l r0, r0, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 32
    ldu.l s4, 0[r0]
    add.l r0, a1, 5112
    add.l r0, r0, 4
    mulu t6, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 32
    add.l r0, r0, 4
    ldu.l s5, 0[r0]
    ldu.l r0, 0[s3]
    bge zero, r0, .L236
    bra .L220
.L236:
    bra .L221
.L220:
    ldu.l r0, 0[t7]
    add.l s3, a1, 5112
    add.l s3, s3, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l s3, s3, t1
    add.l s3, s3, 56
    lsl t1, r0, 2
    add.l s3, s3, r0<<2
    bra .L222
.L221:
    add.l r0, a1, 5112
    add.l r0, r0, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 40
    smove s3, r0
.L222:
    ldu.l r0, 0[s3]
    add.l s3, a1, 5112
    add.l s3, s3, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l s3, s3, t1
    add.l s3, s3, 40
    add.l s3, s3, 4
    ldu.l s6, 0[s3]
    bne r0, zero, .L237
    bra .L223
.L237:
    smove s8, r0
    bra .L224
.L223:
    ldu.l s8, 12[t8]
    ldu.l s7, 4[t8]
    lsl s3, s8, 1
    add.l s8, s7, s8<<1
.L224:
    bne s6, zero, .L238
    bra .L225
.L238:
    smove s7, s6
    bra .L226
.L225:
    ldu.l s7, 12[t8]
    ldu.l s3, 8[t8]
    lsl r0, s7, 1
    add.l s7, s3, s7<<1
.L226:
    bge s8, zero, .L239
    bra .L227
.L239:
    smove r0, s8
    bra .L228
.L227:
    add.l r0, a1, 5112
    add.l r0, r0, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 8
    ldu.l s3, 0[r0]
    movei t0, 1
    subs.l r0, t0, s4
    adds.l s6, r0, s8
    adds.l r0, s6, s3
.L228:
    bge s7, zero, .L240
    bra .L229
.L240:
    smove s3, s7
    bra .L230
.L229:
    add.l s3, a1, 5112
    add.l s3, s3, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l s3, s3, t1
    add.l s3, s3, 12
    ldu.l s6, 0[s3]
    movei t0, 1
    subs.l s3, t0, s5
    adds.l s8, s3, s7
    adds.l s3, s8, s6
.L230:
    ldu.l s6, 0[t7]
    add.l s7, s6, 1
    smove s6, s5
    st.l s7, 0[t7]
    smove t7, s4
    smove s7, s3
.L231:
    ldu.l t8, 16[t8]
    adds.l s3, t8, r0
    add.l s4, a1, 5112
    add.l s4, s4, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l s4, s4, t1
    add.l s4, s4, 32
    ldu.l s5, 0[s4]
    adds.l s8, s3, s5
    add.l s3, a1, 5112
    add.l s3, s3, 4
    st.l s8, 0[s4]
    mulu t6, t0
    getmd P, t1
    adds.l s3, s3, t1
    add.l s3, s3, 128
    ldu.l s4, 0[s3]
    adds.l s5, s7, s6
    adds.l s8, s5, t8
    slts t8, s8, s4
    smove s5, s8
    cmove.ne s5, t8, s4
    add.l t8, a1, 5112
    add.l t8, t8, 4
    st.l s5, 0[s3]
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    ldu.l s3, 0[t8]
    adds.l t8, s3, t7
    add.l t7, a1, 5112
    add.l t7, t7, 4
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 4
    ldu.l s3, 0[t7]
    adds.l t7, s3, s6
    add.l s3, a1, 5112
    add.l s3, s3, 4
    mulu t6, t0
    getmd P, t1
    adds.l s3, s3, t1
    add.l s3, s3, 48
    ldu.l s4, 0[s3]
    adds.l s5, t8, r0
    slts s6, s5, s4
    smove s8, s5
    cmove.ne s8, s6, s4
    st.l s8, 0[s3]
    add.l s3, a1, 5112
    add.l s3, s3, 4
    mulu t6, t0
    getmd P, t1
    adds.l s3, s3, t1
    add.l s3, s3, 48
    add.l s3, s3, 4
    ldu.l t6, 0[s3]
    adds.l s4, t7, s7
    slts s5, s4, t6
    smove s6, s4
    cmove.ne s6, s5, t6
    smove t6, t7
    st.l s6, 0[s3]
    smove s3, r0
    smove s4, s7
.L232:
    add.l t7, a1, 120
    add.l r0, a1, 120
    st.l t8, 120[a1]
    st.l t6, 124[a1]
    smove t6, a0
    smove t8, t7
    smove t0, a0
    smove t1, t7
    movei t2, 16
    st.l s3, 128[a1]
    st.l s4, 132[a1]
.L241:
    beq t2, zero, .L214
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L241
.L214:
    ldu.q s8, 64[sp]
    ldu.q s7, 56[sp]
    ldu.q s6, 48[sp]
    ldu.q s5, 40[sp]
    ldu.q s4, 32[sp]
    ldu.q s3, 24[sp]
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 80
    jump lr
mu_draw_control_text:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    ldu.l t7, 0[a0]
    ldu.l t6, 104[a0]
    ldu.l s1, 0[t6]
    add.l s0, a0, 104
    smove t1, t7
    smove a0, s1
    movei a2, -1
    callr lr, t7
    ldu.l t6, 4464[a0]
    smove s2, a0
    add.l s3, a0, 4464
    bge zero, t6, .L246
    bra .L247
.L246:
    bra .L246
.L247:
    add.l t7, t6, -1
    add.l t0, a0, t7<<4
    ldu.l fp, 4472[t0]
    ldu.l r0, 4468[t0]
    movei t1, 32
    bge t6, t1, .L248
    bra .L249
.L248:
    bra .L248
.L249:
    add.l t0, a0, t7<<4
    ldu.l t7, 4476[t0]
    ldu.l s4, 4480[t0]
    slts t8, r0, a2
    smove s5, r0
    cmove.ne s5, t8, a2
    slts t8, fp, a3
    smove s6, fp
    cmove.ne s6, t8, a3
    adds.l s7, a4, a2
    adds.l t8, t7, r0
    slts t7, s7, t8
    smove r0, t8
    cmove.ne r0, t7, s7
    adds.l t7, a5, a3
    adds.l t8, s4, fp
    slts fp, t7, t8
    smove s4, t8
    cmove.ne s4, fp, t7
    slts t7, r0, s5
    slts t8, s4, s6
    subs.l fp, r0, s5
    smove r0, fp
    cmove.ne r0, t7, zero
    subs.l t7, s4, s6
    smove fp, t7
    cmove.ne fp, t8, zero
    add.l t7, a0, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    st.l s5, 0[t7]
    add.l t7, a0, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 4
    st.l s6, 0[t7]
    add.l t7, a0, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 8
    st.l r0, 0[t7]
    add.l t7, a0, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 12
    st.l fp, 0[t7]
    ldu.l t6, 0[s3]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    ldu.l t7, 4[a0]
    smove t1, t7
    smove a0, s1
    callr lr, t7
    smove t6, a0
    and t7, a7, 1
    bne t7, zero, .L250
    bra .L251
.L250:
    subs.l t7, a4, s2
    movei t1, 2
    div t7, t1
    getmd Q, t8
    adds.l t7, t8, a2
    bra .L254
.L251:
    ldu.l fp, 0[s0]
    and t8, a7, 2
    add.l s4, fp, 12
    ldu.l fp, 12[fp]
    bne t8, zero, .L252
    bra .L253
.L252:
    adds.l t8, s2, fp
    subs.l r0, s7, t8
    smove t7, r0
    bra .L254
.L253:
    adds.l t8, fp, a2
    smove t7, t8
.L254:
    subs.l t8, a5, t6
    movei t1, 2
    div t8, t1
    getmd Q, t6
    adds.l a5, t6, a3
    ldu.l t6, 0[s0]
    add.l a6, t6, 36
    lsl t1, a6, 2
    add.l a6, a6, a6<<2
    smove a2, a1
    smove a1, s1
    movei a3, -1
    smove a4, t7
    call lr, mu_draw_text
    ldu.l t6, 0[s3]
    bge zero, t6, .L255
    bra .L256
.L255:
    bra .L255
.L256:
    add.l t7, t6, -1
    st.l t7, 0[s3]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 72
    jump lr
mu_text:
    add.l sp, sp, -344
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove s0, a0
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
    add.l s1, sp, 104
    add.l s2, sp, 244
    add.l s3, sp, 248
    add.l s4, sp, 264
    add.l s5, sp, 268
    add.l s6, sp, 272
    smove s7, s4
    movei t0, -1
    st.l t0, 264[sp]
    ldu.l s4, 104[a0]
    ldu.l t6, 36[s4]
    ldu.l s8, 0[s4]
    smove s9, s5
    smove s4, s3
    smove a0, s3
    smove a1, s0
    st.l t6, 268[sp]
    call lr, mu_layout_next
    ldu.l t1, 4[s3]
    ldu.l s10, 0[s3]
    st.l t1, 288[sp]
    ldu.l t1, 8[s3]
    st.l t1, 292[sp]
    ldu.l s3, 12[s3]
    smove t2, s2
    st.l s1, 296[sp]
    st.l s2, 300[sp]
    st.l zero, 0[s2]
    ldu.l t6, 296[sp]
    movei t7, 140
.L265:
    add.l t8, t7, -1
    add.l r0, t6, 1
    st.b zero, 0[t6]
    bne t8, zero, .L285
    bra .L266
.L285:
    smove t6, r0
    smove t7, t8
    bra .L265
.L266:
    smove s2, s5
    st.l s10, 0[s1]
    ldu.l t0, 288[sp]
    st.l t0, 4[s1]
    ldu.l t0, 292[sp]
    add.l t6, s1, 48
    smove t7, t6
    movei t4, 65280
    lsl t4, t4, 16
    movei t5, 0
    st.l t0, 8[s1]
    st.l s3, 12[s1]
    st.l t4, 96[sp]
    movei t4, 65280
    lsl t4, t4, 16
    st.l t4, 100[sp]
    ldu.q t0, 96[sp]
    st.q t0, 48[s1]
    ldu.l t6, 5112[s0]
    add.l s1, s0, 5112
    movei t1, 16
    bge t6, t1, .L267
    bra .L268
.L267:
    bra .L267
.L268:
    add.l t7, s0, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    ldu.l t1, 296[sp]
    smove a0, t7
    smove t0, t7
    movei t2, 140
.L287:
    beq t2, zero, .L288
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L287
.L288:
    ldu.l t6, 0[s1]
    add.l t7, t6, 1
    st.l t7, 0[s1]
    add.l t7, s0, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 56
    smove t8, t7
    ldu.l t7, 300[sp]
    smove r0, t8
    movei fp, 4
.L269:
    ldu.b s5, 0[t7]
    add.l t8, fp, -1
    add.l s3, t7, 1
    movei t0, 255
    and s5, s5, t0
    add.l s10, r0, 1
    st.b s5, 0[r0]
    bne t8, zero, .L289
    bra .L270
.L289:
    smove t7, s3
    smove r0, s10
    smove fp, t8
    bra .L269
.L270:
    add.l s5, s0, 5112
    add.l s5, s5, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l s5, s5, t1
    add.l s5, s5, 120
    movei t0, 1
    add.l t7, s0, 5112
    add.l t7, t7, 4
    st.l t0, 0[s5]
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 32
    add.l t8, s0, 5112
    add.l t8, t8, 4
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 136
    ldu.l r0, 0[t8]
    add.l t8, s0, 5112
    add.l t8, t8, 4
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 128
    ldu.l fp, 0[t8]
    smove t8, t7
    move t7, fp
    lsl fp, t7, 32
    move t7, r0
    or r0, fp, t7
    add.l t7, s0, 5112
    add.l t7, t7, 4
    st.q r0, 0[t8]
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 40
    add.l t7, t7, 4
    st.l zero, 0[t7]
    add.l t7, s0, 5112
    add.l t7, t7, 4
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 124
    st.l zero, 0[t7]
    ldu.l t7, 4[s0]
    smove a0, s8
    callr lr, t7
    ldu.l t6, 0[s1]
    add.l t7, t6, -1
    add.l t6, s0, 5112
    add.l t6, t6, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 56
    smove fp, s7
    movei r0, 4
.L271:
    ldu.b s4, 0[fp]
    add.l t8, r0, -1
    add.l s3, fp, 1
    movei t0, 255
    and s4, s4, t0
    add.l s5, t6, 1
    st.b s4, 0[t6]
    bne t8, zero, .L290
    bra .L272
.L290:
    smove fp, s3
    smove t6, s5
    smove r0, t8
    bra .L271
.L272:
    add.l s4, s0, 5112
    add.l s4, s4, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l s4, s4, t1
    add.l s4, s4, 120
    movei t0, 1
    add.l t6, s0, 5112
    add.l t6, t6, 4
    st.l t0, 0[s4]
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 32
    add.l t8, s0, 5112
    add.l t8, t8, 4
    mulu t7, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 136
    ldu.l r0, 0[t8]
    add.l t8, s0, 5112
    add.l t8, t8, 4
    mulu t7, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 128
    ldu.l fp, 0[t8]
    smove t8, t6
    move t6, fp
    lsl fp, t6, 32
    move t6, r0
    or r0, fp, t6
    add.l t6, s0, 5112
    add.l t6, t6, 4
    st.q r0, 0[t8]
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 40
    add.l t6, t6, 4
    st.l a0, 0[t6]
    add.l t6, s0, 5112
    add.l t6, t6, 4
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 124
    smove s3, s6
    smove s4, s0
    add.l s5, s6, 8
    smove s10, s6
    add.l t2, s6, 4
    st.l zero, 0[t6]
    st.l t2, 304[sp]
.L273:
    smove a0, s6
    smove a1, s0
    call lr, mu_layout_next
    ldu.l t1, 0[s5]
    movei t0, 0
    st.l t1, 308[sp]
    st.l a1, 312[sp]
    st.l t0, 316[sp]
    st.l a1, 320[sp]
.L274:
    ldu.l t0, 312[sp]
    st.l t0, 324[sp]
.L275:
    ldu.l t0, 324[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L292
    bra .L291
.L292:
    bra .L277
.L291:
    movei t1, 32
    beq t6, t1, .L294
    bra .L293
.L294:
    bra .L277
.L293:
    movei t1, 10
    beq t6, t1, .L296
    bra .L276
.L296:
    bra .L277
.L276:
    ldu.l t6, 324[sp]
    add.l t6, t6, 1
    st.l t6, 324[sp]
    bra .L275
.L277:
    ldu.l a1, 312[sp]
    ldu.l t0, 324[sp]
    ldu.l t7, 0[s4]
    smove t6, t0
    ldu.l t0, 312[sp]
    smove t8, t0
    subs.l a2, t6, t0
    smove a0, s8
    callr lr, t7
    ldu.l t1, 316[sp]
    adds.l t2, a0, t1
    st.l t2, 328[sp]
    ldu.l t0, 320[sp]
    ldu.l t1, 308[sp]
    slts t6, t1, t2
    se t6, t6, zero
    se t7, t0, a1
    movei t1, 1
    smove t3, t7
    cmove.ne t3, t6, t1
    smove t0, t3
    st.l t3, 332[sp]
    beq t3, zero, .L297
    bra .L278
.L297:
    ldu.l t0, 320[sp]
    ldu.l t8, 328[sp]
    ldu.l t7, 324[sp]
    st.l t0, 336[sp]
    bra .L279
.L278:
    ldu.l a1, 324[sp]
    ldu.l t6, 0[s4]
    smove a0, s8
    movei a2, 1
    callr lr, t6
    ldu.l t0, 324[sp]
    ldu.l t7, 324[sp]
    ldu.l t1, 328[sp]
    adds.l t6, a0, t1
    add.l t7, t7, 1
    smove t8, t6
    st.l t0, 336[sp]
.L279:
    ldu.l t0, 332[sp]
    beq t0, zero, .L298
    bra .L280
.L298:
    bra .L281
.L280:
    ldu.l t0, 336[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L300
    bra .L299
.L300:
    bra .L281
.L299:
    movei t1, 10
    beq t6, t1, .L302
    bra .L301
.L302:
    bra .L281
.L301:
    st.l t7, 312[sp]
    st.l t8, 316[sp]
    ldu.l t0, 336[sp]
    st.l t0, 320[sp]
    bra .L274
.L281:
    ldu.l a4, 0[s10]
    ldu.l t0, 336[sp]
    smove t7, a1
    subs.l a3, t0, a1
    ldu.l t0, 304[sp]
    ldu.l a5, 0[t0]
    smove a0, s0
    smove a2, a1
    smove a1, s8
    smove a6, s2
    call lr, mu_draw_text
    ldu.l t2, 336[sp]
    add.l t2, t2, 1
    st.l t2, 340[sp]
    ldu.l t0, 336[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L303
    bra .L282
.L303:
    ldu.l a1, 340[sp]
    bra .L273
.L282:
    ldu.l t6, 0[s1]
    add.l t7, t6, -1
    bge zero, t6, .L283
    bra .L284
.L283:
    bra .L283
.L284:
    add.l t8, t6, -2
    add.l t6, s0, 5112
    add.l t6, t6, 4
    movei t0, 140
    st.l t7, 0[s1]
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 32
    ldu.l r0, 0[t6]
    add.l fp, s0, 5112
    add.l fp, fp, 4
    mulu t7, t0
    getmd P, t1
    adds.l fp, fp, t1
    add.l fp, fp, 32
    ldu.l s1, 0[fp]
    add.l fp, s0, 5112
    add.l fp, fp, 4
    mulu t7, t0
    getmd P, t1
    adds.l fp, fp, t1
    ldu.l s2, 0[fp]
    adds.l fp, s2, s1
    add.l s1, s0, 5112
    add.l s1, s1, 4
    mulu t8, t0
    getmd P, t1
    adds.l s1, s1, t1
    ldu.l s2, 0[s1]
    subs.l s1, fp, s2
    slts fp, s1, r0
    smove s2, s1
    cmove.ne s2, fp, r0
    st.l s2, 0[t6]
    add.l t6, s0, 5112
    add.l t6, t6, 4
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 128
    ldu.l r0, 0[t6]
    add.l fp, s0, 5112
    add.l fp, fp, 4
    mulu t7, t0
    getmd P, t1
    adds.l fp, fp, t1
    add.l fp, fp, 128
    ldu.l s1, 0[fp]
    add.l fp, s0, 5112
    add.l fp, fp, 4
    mulu t7, t0
    getmd P, t1
    adds.l fp, fp, t1
    add.l fp, fp, 4
    ldu.l s2, 0[fp]
    adds.l fp, s2, s1
    add.l s1, s0, 5112
    add.l s1, s1, 4
    mulu t8, t0
    getmd P, t1
    adds.l s1, s1, t1
    add.l s1, s1, 4
    ldu.l s2, 0[s1]
    subs.l s1, fp, s2
    slts fp, s1, r0
    smove s2, s1
    cmove.ne s2, fp, r0
    st.l s2, 0[t6]
    add.l t6, s0, 5112
    add.l t6, t6, 4
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 48
    ldu.l r0, 0[t6]
    add.l fp, s0, 5112
    add.l fp, fp, 4
    mulu t7, t0
    getmd P, t1
    adds.l fp, fp, t1
    add.l fp, fp, 48
    ldu.l s1, 0[fp]
    slts fp, s1, r0
    smove s2, s1
    cmove.ne s2, fp, r0
    st.l s2, 0[t6]
    add.l t6, s0, 5112
    add.l t6, t6, 4
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 48
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    add.l r0, s0, 5112
    add.l r0, r0, 4
    mulu t7, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 48
    add.l r0, r0, 4
    ldu.l t7, 0[r0]
    slts r0, t7, t8
    smove fp, t7
    cmove.ne fp, r0, t8
    st.l fp, 0[t6]
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 344
    jump lr
mu_button_ex:
    add.l sp, sp, -120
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
    add.l t6, sp, 96
    add.l s0, sp, 100
    st.l a2, 96[sp]
    bne a1, zero, .L352
    bra .L313
.L352:
    movei t7, 0
.L308:
    smove t1, t7
    adds.l t0, a1, t7
    ldu.b r0, 0[t0]
    movei t0, 255
    and r0, r0, t0
    add.l fp, t7, 1
    bne r0, zero, .L353
    bra .L309
.L353:
    smove t7, fp
    bra .L308
.L309:
    ldu.l r0, 4980[a0]
    add.l t8, a0, 4980
    bge zero, r0, .L354
    bra .L310
.L354:
    movei t8, 33052
    lsl t8, t8, 16
    movei t4, 40389
    adds.l t8, t8, t4
    bra .L311
.L310:
    add.l t8, r0, -1
    lsl t1, t8, 2
    add.l t0, a0, t8<<2
    ldu.l t8, 4984[t0]
.L311:
    bne t7, zero, .L355
    bra .L317
.L355:
    smove r0, t8
    smove fp, a1
    smove s2, t7
.L312:
    ldu.b s4, 0[fp]
    add.l t7, s2, -1
    add.l s3, fp, 1
    movei t0, 255
    and s4, s4, t0
    and s5, s4, t0
    xor s4, r0, s5
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s4, t1
    getmd P, s5
    bne t7, zero, .L356
    smove t8, s5
    bra .L317
.L356:
    smove r0, s5
    smove fp, s3
    smove s2, t7
    bra .L312
.L313:
    ldu.l t7, 4980[a0]
    smove s4, t6
    add.l t6, a0, 4980
    bge zero, t7, .L357
    bra .L314
.L357:
    movei t6, 33052
    lsl t6, t6, 16
    movei t4, 40389
    adds.l t6, t6, t4
    bra .L315
.L314:
    add.l t0, a0, t7<<2
    ldu.l t6, 4980[t0]
.L315:
    smove t7, s4
    movei r0, 4
.L316:
    ldu.b s3, 0[t7]
    add.l fp, r0, -1
    add.l s2, t7, 1
    movei t0, 255
    and s3, s3, t0
    and s4, s3, t0
    xor s3, t6, s4
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s3, t1
    getmd P, s4
    bne fp, zero, .L358
    smove t8, s4
    bra .L317
.L358:
    smove t6, s4
    smove t7, s2
    smove r0, fp
    bra .L316
.L317:
    smove s2, s0
    smove a1, a0
    st.l t8, 116[a0]
    smove a0, s0
    call lr, mu_layout_next
    ldu.l r0, 11200[a0]
    ldu.l t7, 11196[a0]
    ldu.l s5, 8[s0]
    ldu.l s4, 4[s0]
    ldu.l s3, 0[s0]
    ldu.l s0, 12[s0]
    slts t6, t7, s3
    adds.l fp, s5, s3
    slts s6, t7, fp
    se s6, s6, zero
    movei t1, 1
    smove fp, s6
    cmove.ne fp, t6, t1
    slts t6, r0, s4
    smove s6, t6
    cmove.ne s6, fp, t1
    adds.l t6, s0, s4
    slts fp, r0, t6
    se fp, fp, zero
    smove t6, fp
    cmove.ne t6, s6, t1
    beq t6, zero, .L318
    movei fp, 0
    bra .L325
.L318:
    ldu.l fp, 4464[a0]
    add.l t6, a0, 4464
    bge zero, fp, .L319
    bra .L320
.L319:
    bra .L319
.L320:
    add.l t6, fp, -1
    add.l t0, a0, t6<<4
    ldu.l t6, 4480[t0]
    ldu.l s8, 4476[t0]
    ldu.l s7, 4472[t0]
    ldu.l s6, 4468[t0]
    slts fp, t7, s6
    adds.l s9, s8, s6
    slts s6, t7, s9
    se s6, s6, zero
    movei t1, 1
    smove t7, s6
    cmove.ne t7, fp, t1
    slts fp, r0, s7
    smove s6, fp
    cmove.ne s6, t7, t1
    adds.l t7, t6, s7
    slts t6, r0, t7
    se t6, t6, zero
    smove t7, t6
    cmove.ne t7, s6, t1
    beq t7, zero, .L321
    movei fp, 0
    bra .L325
.L321:
    ldu.l t7, 4332[a0]
    add.l t6, a0, 148
.L322:
    add.l r0, t7, -1
    bne t7, zero, .L323
    movei fp, 0
    bra .L325
.L323:
    ldu.l fp, 0[t6]
    lsl t1, r0, 2
    add.l t0, a0, r0<<2
    ldu.l s6, 4336[t0]
    bne s6, fp, .L324
    movei fp, 1
    bra .L325
.L324:
    smove fp, s6
    ldu.l s6, 0[s6]
    bne s6, zero, .L364
    smove t7, r0
    bra .L322
.L364:
    movei fp, 0
.L325:
    ldu.l t7, 112[a0]
    add.l t6, a0, 112
    bne t7, t8, .L365
    bra .L326
.L365:
    bra .L327
.L326:
    movei t0, 1
    st.l t0, 140[a0]
.L327:
    and t7, a3, 4
    bne t7, zero, .L366
    bra .L328
.L366:
    bra .L341
.L328:
    beq fp, zero, .L367
    bra .L329
.L367:
    bra .L331
.L329:
    ldu.l s6, 11228[a0]
    add.l t7, a0, 11228
    bne s6, zero, .L368
    bra .L330
.L368:
    bra .L331
.L330:
    add.l t7, a0, 108
    st.l t8, 108[a0]
.L331:
    bne t7, t8, .L369
    bra .L332
.L369:
    bra .L336
.L332:
    ldu.l r0, 11232[a0]
    se t7, r0, zero
    or r0, fp, t7
    movei t0, 1
    and r0, r0, t0
    beq r0, zero, .L333
    bra .L334
.L333:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[a0]
.L334:
    ldu.l r0, 11228[a0]
    and t7, a3, 256
    or s6, r0, t7
    bne s6, zero, .L371
    bra .L335
.L371:
    bra .L336
.L335:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[a0]
.L336:
    ldu.l r0, 108[a0]
    add.l t7, a0, 108
    bne r0, t8, .L372
    bra .L337
.L372:
    bra .L341
.L337:
    ldu.l s6, 11232[a0]
    add.l r0, a0, 11232
    bne s6, zero, .L338
    bra .L339
.L338:
    add.l r0, a0, 140
    movei t0, 1
    st.l t8, 0[t6]
    st.l t0, 140[a0]
    bra .L341
.L339:
    beq fp, zero, .L340
    bra .L341
.L340:
    st.l zero, 0[t7]
.L341:
    ldu.l r0, 11232[a0]
    add.l t7, a0, 11232
    movei t1, 1
    bne r0, t1, .L375
    bra .L342
.L375:
    movei t7, 0
    bra .L343
.L342:
    ldu.l t7, 0[t6]
    se r0, t7, t8
    movei t1, 2
    smove t7, zero
    cmove.ne t7, r0, t1
.L343:
    and r0, a3, 8
    bne r0, zero, .L376
    bra .L344
.L376:
    bra .L347
.L344:
    ldu.l r0, 0[t6]
    bne r0, t8, .L345
    movei t8, 8
    bra .L346
.L345:
    ldu.l r0, 108[a0]
    se t6, r0, t8
    movei t1, 7
    movei t2, 6
    smove t8, t2
    cmove.ne t8, t6, t1
.L346:
    ldu.l r0, 8[a0]
    add.l t6, a0, 8
    smove t1, r0
    smove a1, s3
    smove a2, s4
    smove a3, s5
    smove a4, s0
    smove a5, t8
    callr lr, r0
.L347:
    bne a1, zero, .L348
    bra .L349
.L348:
    smove a2, s3
    smove a4, s5
    smove a5, s0
    movei a6, 0
    smove a7, a3
    smove a3, s4
    call lr, mu_draw_control_text
.L349:
    bne a2, zero, .L350
    bra .L351
.L350:
    ldu.l t8, 104[a0]
    add.l t6, a0, 104
    add.l a6, t8, 36
    smove a1, a2
    smove a2, s3
    smove a3, s4
    smove a4, s5
    smove a5, s0
    call lr, mu_draw_icon
.L351:
    smove a0, t7
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 120
    jump lr
mu_checkbox:
    add.l sp, sp, -128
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
    add.l t6, sp, 104
    add.l s0, sp, 108
    st.l a2, 104[sp]
    ldu.l t8, 4980[a0]
    smove t7, t6
    add.l t6, a0, 4980
    bge zero, t8, .L417
    bra .L383
.L417:
    movei t6, 33052
    lsl t6, t6, 16
    movei t4, 40389
    adds.l t6, t6, t4
    bra .L384
.L383:
    add.l t0, a0, t8<<2
    ldu.l t6, 4980[t0]
.L384:
    smove t8, t7
    movei r0, 4
.L385:
    ldu.b s1, 0[t8]
    add.l t7, r0, -1
    add.l fp, t8, 1
    movei t0, 255
    and s1, s1, t0
    and s2, s1, t0
    xor s1, t6, s2
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s1, t1
    getmd P, s2
    bne t7, zero, .L418
    bra .L386
.L418:
    smove t6, s2
    smove t8, fp
    smove r0, t7
    bra .L385
.L386:
    smove s1, s0
    smove a1, a0
    st.l s2, 116[a0]
    smove a0, s0
    call lr, mu_layout_next
    ldu.l t8, 11200[a0]
    ldu.l t7, 11196[a0]
    ldu.l s6, 12[s0]
    ldu.l s5, 4[s0]
    ldu.l s4, 0[s0]
    smove s3, s0
    add.l s7, s0, 8
    ldu.l s0, 8[s0]
    slts t6, t7, s4
    adds.l r0, s0, s4
    slts fp, t7, r0
    se fp, fp, zero
    movei t1, 1
    smove r0, fp
    cmove.ne r0, t6, t1
    slts t6, t8, s5
    smove fp, t6
    cmove.ne fp, r0, t1
    adds.l t6, s6, s5
    slts r0, t8, t6
    se r0, r0, zero
    smove t6, r0
    cmove.ne t6, fp, t1
    beq t6, zero, .L387
    movei r0, 0
    bra .L394
.L387:
    ldu.l r0, 4464[a0]
    add.l t6, a0, 4464
    bge zero, r0, .L388
    bra .L389
.L388:
    bra .L388
.L389:
    add.l t6, r0, -1
    add.l t0, a0, t6<<4
    ldu.l t6, 4480[t0]
    ldu.l s9, 4476[t0]
    ldu.l s8, 4472[t0]
    ldu.l fp, 4468[t0]
    slts r0, t7, fp
    adds.l s10, s9, fp
    slts fp, t7, s10
    se fp, fp, zero
    movei t1, 1
    smove t7, fp
    cmove.ne t7, r0, t1
    slts r0, t8, s8
    smove fp, r0
    cmove.ne fp, t7, t1
    adds.l t7, t6, s8
    slts t6, t8, t7
    se t6, t6, zero
    smove t7, t6
    cmove.ne t7, fp, t1
    beq t7, zero, .L390
    movei r0, 0
    bra .L394
.L390:
    ldu.l t7, 4332[a0]
    add.l t6, a0, 148
.L391:
    add.l t8, t7, -1
    bne t7, zero, .L392
    movei r0, 0
    bra .L394
.L392:
    ldu.l r0, 0[t6]
    lsl t1, t8, 2
    add.l t0, a0, t8<<2
    ldu.l fp, 4336[t0]
    bne fp, r0, .L393
    movei r0, 1
    bra .L394
.L393:
    smove r0, fp
    ldu.l fp, 0[fp]
    bne fp, zero, .L424
    smove t7, t8
    bra .L391
.L424:
    movei r0, 0
.L394:
    ldu.l t7, 112[a0]
    add.l t6, a0, 112
    bne t7, s2, .L425
    bra .L395
.L425:
    bra .L396
.L395:
    add.l t7, a0, 140
    movei t0, 1
    st.l t0, 140[a0]
.L396:
    beq r0, zero, .L426
    bra .L397
.L426:
    bra .L399
.L397:
    ldu.l fp, 11228[a0]
    add.l t7, a0, 11228
    bne fp, zero, .L427
    bra .L398
.L427:
    bra .L399
.L398:
    add.l t7, a0, 108
    st.l s2, 108[a0]
.L399:
    bne t7, s2, .L428
    bra .L400
.L428:
    bra .L404
.L400:
    ldu.l t8, 11232[a0]
    se t7, t8, zero
    or t8, r0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L401
    bra .L402
.L401:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[a0]
.L402:
    ldu.l t8, 11228[a0]
    add.l t7, a0, 11228
    bne t8, zero, .L430
    bra .L403
.L430:
    bra .L404
.L403:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[a0]
.L404:
    ldu.l t8, 108[a0]
    add.l t7, a0, 108
    bne t8, s2, .L431
    bra .L405
.L431:
    bra .L409
.L405:
    ldu.l fp, 11232[a0]
    add.l t8, a0, 11232
    bne fp, zero, .L406
    bra .L407
.L406:
    add.l t8, a0, 140
    movei t0, 1
    st.l s2, 0[t6]
    st.l t0, 140[a0]
    bra .L409
.L407:
    beq r0, zero, .L408
    bra .L409
.L408:
    st.l zero, 0[t7]
.L409:
    ldu.l r0, 11232[a0]
    add.l t8, a0, 11232
    movei t1, 1
    bne r0, t1, .L434
    bra .L410
.L434:
    movei s8, 0
    bra .L412
.L410:
    ldu.l t8, 0[t6]
    bne t8, s2, .L435
    bra .L411
.L435:
    movei s8, 0
    bra .L412
.L411:
    ldu.l t8, 0[a2]
    se r0, t8, zero
    movei t0, 1
    and t8, r0, t0
    movei s8, 4
    st.l t8, 0[a2]
.L412:
    ldu.l t8, 0[t6]
    bne t8, s2, .L413
    movei t6, 11
    bra .L414
.L413:
    ldu.l t6, 0[t7]
    se t7, t6, s2
    movei t1, 10
    movei t2, 9
    smove t6, t2
    cmove.ne t6, t7, t1
.L414:
    ldu.l t8, 8[a0]
    add.l t7, a0, 8
    smove t1, t8
    smove a1, s4
    smove a2, s5
    smove a3, s6
    smove a4, s6
    smove a5, t6
    callr lr, t8
    ldu.l t6, 0[a2]
    bne t6, zero, .L415
    bra .L416
.L415:
    ldu.l t7, 104[a0]
    add.l t6, a0, 104
    add.l a6, t7, 36
    movei a1, 2
    smove a2, s4
    smove a3, s5
    smove a4, s6
    smove a5, s6
    call lr, mu_draw_icon
.L416:
    adds.l t6, s6, s4
    subs.l t7, s0, s6
    smove a2, t6
    smove a3, s5
    smove a4, t7
    smove a5, s6
    movei a6, 0
    movei a7, 0
    st.l t6, 0[s3]
    st.l t7, 0[s7]
    call lr, mu_draw_control_text
    smove a0, s8
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 128
    jump lr
mu_textbox_raw:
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
    ldu.l t8, 11200[a0]
    ldu.l t7, 11196[a0]
    ldu.l s5, 12[a4]
    ldu.l s4, 8[a4]
    ldu.l s3, 4[a4]
    ldu.l s2, 0[a4]
    add.l s0, sp, 104
    smove s1, s0
    slts t6, t7, s2
    adds.l s6, s4, s2
    slts r0, t7, s6
    se r0, r0, zero
    movei t1, 1
    smove fp, r0
    cmove.ne fp, t6, t1
    slts t6, t8, s3
    smove r0, t6
    cmove.ne r0, fp, t1
    adds.l s7, s5, s3
    slts t6, t8, s7
    se t6, t6, zero
    smove fp, t6
    cmove.ne fp, r0, t1
    beq fp, zero, .L441
    movei r0, 0
    bra .L448
.L441:
    ldu.l r0, 4464[a0]
    add.l t6, a0, 4464
    bge zero, r0, .L442
    bra .L443
.L442:
    bra .L442
.L443:
    add.l t6, r0, -1
    add.l t0, a0, t6<<4
    ldu.l t6, 4480[t0]
    ldu.l s9, 4476[t0]
    ldu.l s8, 4472[t0]
    ldu.l fp, 4468[t0]
    slts r0, t7, fp
    adds.l s10, s9, fp
    slts fp, t7, s10
    se fp, fp, zero
    movei t1, 1
    smove t7, fp
    cmove.ne t7, r0, t1
    slts r0, t8, s8
    smove fp, r0
    cmove.ne fp, t7, t1
    adds.l t7, t6, s8
    slts t6, t8, t7
    se t6, t6, zero
    smove t7, t6
    cmove.ne t7, fp, t1
    beq t7, zero, .L444
    movei r0, 0
    bra .L448
.L444:
    ldu.l t7, 4332[a0]
    add.l t6, a0, 148
.L445:
    add.l t8, t7, -1
    bne t7, zero, .L446
    movei r0, 0
    bra .L448
.L446:
    ldu.l r0, 0[t6]
    lsl t1, t8, 2
    add.l t0, a0, t8<<2
    ldu.l fp, 4336[t0]
    bne fp, r0, .L447
    movei r0, 1
    bra .L448
.L447:
    smove r0, fp
    ldu.l fp, 0[fp]
    bne fp, zero, .L500
    smove t7, t8
    bra .L445
.L500:
    movei r0, 0
.L448:
    ldu.l t6, 112[a0]
    add.l s8, a0, 112
    bne t6, a3, .L501
    bra .L449
.L501:
    bra .L450
.L449:
    movei t0, 1
    st.l t0, 140[a0]
.L450:
    and t6, a5, 4
    bne t6, zero, .L502
    bra .L451
.L502:
    bra .L462
.L451:
    beq r0, zero, .L503
    bra .L452
.L503:
    bra .L454
.L452:
    ldu.l t8, 11228[a0]
    add.l t6, a0, 11228
    bne t8, zero, .L504
    bra .L453
.L504:
    bra .L454
.L453:
    add.l t6, a0, 108
    st.l a3, 108[a0]
.L454:
    bne t6, a3, .L505
    bra .L455
.L505:
    bra .L457
.L455:
    ldu.l t7, 11232[a0]
    se t6, t7, zero
    or t7, r0, t6
    movei t0, 1
    and t7, t7, t0
    beq t7, zero, .L456
    bra .L457
.L456:
    movei t0, 1
    st.l zero, 0[s8]
    st.l t0, 140[a0]
.L457:
    ldu.l t7, 108[a0]
    add.l t6, a0, 108
    bne t7, a3, .L507
    bra .L458
.L507:
    bra .L462
.L458:
    ldu.l t8, 11232[a0]
    add.l t7, a0, 11232
    bne t8, zero, .L459
    bra .L460
.L459:
    add.l t7, a0, 140
    movei t0, 1
    st.l a3, 0[s8]
    st.l t0, 140[a0]
    bra .L462
.L460:
    beq r0, zero, .L461
    bra .L462
.L461:
    st.l zero, 0[t6]
.L462:
    ldu.l t6, 0[s8]
    bne t6, a3, .L510
    movei t6, 0
    bra .L463
.L510:
    movei t6, 0
    bra .L475
.L463:
    smove t1, t6
    adds.l t0, a1, t6
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    add.l r0, t6, 1
    bne t8, zero, .L511
    bra .L464
.L511:
    smove t6, r0
    bra .L463
.L464:
    movei t1, -1
    xor t7, t6, t1
    adds.l t8, t7, a2
    movei t7, 0
.L465:
    smove t1, t7
    adds.l t0, a0, t7
    ldu.b fp, 11244[t0]
    movei t0, 255
    and fp, fp, t0
    add.l s9, t7, 1
    bne fp, zero, .L512
    bra .L466
.L512:
    smove t7, s9
    bra .L465
.L466:
    slts r0, t8, t7
    smove fp, t7
    cmove.ne fp, r0, t8
    bge zero, fp, .L513
    bra .L467
.L513:
    movei t7, 0
    bra .L470
.L467:
    add.l t7, a0, 11244
    adds.l t8, a1, t6
    smove r0, t8
    smove s9, fp
.L468:
    ldu.b t1, 0[t7]
    add.l t8, s9, -1
    add.l s10, t7, 1
    movei t0, 255
    and t1, t1, t0
    add.l t2, r0, 1
    smove t0, t1
    st.l t1, 108[sp]
    st.l t2, 112[sp]
    st.b t1, 0[r0]
    bne t8, zero, .L514
    bra .L469
.L514:
    ldu.l r0, 112[sp]
    smove t7, s10
    smove s9, t8
    bra .L468
.L469:
    adds.l t2, fp, t6
    smove t1, t2
    adds.l t7, a1, t2
    st.l t2, 120[sp]
    st.b zero, 0[t7]
    ldu.l t6, 120[sp]
    movei t7, 4
.L470:
    ldu.l r0, 11240[a0]
    add.l t8, a0, 11240
    and fp, r0, 8
    sen r0, fp, zero
    slts fp, zero, t6
    smove s9, zero
    cmove.ne s9, r0, fp
    beq s9, zero, .L515
    bra .L471
.L515:
    bra .L473
.L471:
    add.l r0, t6, -1
    adds.l t0, a1, r0
    ldu.b s9, 0[t0]
    movei t0, 255
    and s9, s9, t0
    movei t1, 192
    and fp, s9, t1
    and fp, fp, t0
    movei t1, 128
    se s9, fp, t1
    movei t1, 1
    slts fp, t1, t6
    smove s10, zero
    cmove.ne s10, s9, fp
    beq s10, zero, .L472
    smove t6, r0
    bra .L471
.L472:
    smove t1, r0
    adds.l fp, a1, r0
    movei t7, 4
    st.b zero, 0[fp]
.L473:
    ldu.l t6, 0[t8]
    and t8, t6, 16
    bne t8, zero, .L474
    smove t6, t7
    bra .L475
.L474:
    movei t0, 1
    or t6, t7, 2
    st.l zero, 0[s8]
    st.l t0, 140[a0]
.L475:
    and t7, a5, 8
    bne t7, zero, .L518
    bra .L476
.L518:
    bra .L479
.L476:
    ldu.l t7, 0[s8]
    bne t7, a3, .L477
    movei t8, 11
    bra .L478
.L477:
    ldu.l t8, 108[a0]
    se t7, t8, a3
    movei t1, 10
    movei t2, 9
    smove t8, t2
    cmove.ne t8, t7, t1
.L478:
    ldu.l r0, 8[a0]
    add.l t7, a0, 8
    smove t1, r0
    smove a1, s2
    smove a2, s3
    smove a3, s4
    smove a4, s5
    smove a5, t8
    callr lr, r0
.L479:
    ldu.l t7, 0[s8]
    bne t7, a3, .L520
    bra .L480
.L520:
    bra .L493
.L480:
    ldu.l t7, 104[a0]
    ldu.l s10, 36[t7]
    smove s8, s0
    add.l s9, a0, 104
    st.l s10, 0[s0]
    ldu.l t8, 0[a0]
    ldu.l s0, 0[t7]
    smove a0, s0
    movei a2, -1
    callr lr, t8
    st.l a0, 124[sp]
    ldu.l t8, 4[a0]
    smove a0, s0
    callr lr, t8
    st.l a0, 128[sp]
    ldu.l t1, 124[sp]
    ldu.l t7, 0[s9]
    ldu.l t7, 12[t7]
    adds.l t8, t7, t1
    movei t1, -1
    xor r0, t8, t1
    adds.l t8, s4, r0
    slts r0, t8, t7
    smove fp, t7
    cmove.ne fp, r0, t8
    adds.l s9, fp, s2
    subs.l t7, s5, a0
    movei t1, 2
    div t7, t1
    getmd Q, t8
    adds.l t2, t8, s3
    st.l t2, 132[sp]
    add.l t2, a0, 4464
    st.l t2, 136[sp]
    ldu.l t7, 4464[a0]
    smove t0, t2
    bge zero, t7, .L481
    bra .L482
.L481:
    bra .L481
.L482:
    add.l t8, t7, -1
    add.l t0, a0, t8<<4
    ldu.l t2, 4472[t0]
    ldu.l fp, 4468[t0]
    movei t1, 32
    st.l t2, 140[sp]
    bge t7, t1, .L483
    bra .L484
.L483:
    bra .L483
.L484:
    add.l t0, a0, t8<<4
    ldu.l t2, 4480[t0]
    st.l t2, 144[sp]
    ldu.l t8, 4476[t0]
    slts r0, fp, s2
    smove t3, fp
    cmove.ne t3, r0, s2
    st.l t3, 148[sp]
    ldu.l t2, 140[sp]
    ldu.l t0, 140[sp]
    slts r0, t0, s3
    smove t3, t2
    cmove.ne t3, r0, s3
    st.l t3, 152[sp]
    ldu.l t1, 140[sp]
    ldu.l t0, 144[sp]
    adds.l r0, t8, fp
    slts t8, s6, r0
    smove fp, r0
    cmove.ne fp, t8, s6
    adds.l t8, t0, t1
    ldu.l t0, 148[sp]
    ldu.l t1, 148[sp]
    slts r0, s7, t8
    smove s6, t8
    cmove.ne s6, r0, s7
    slts t8, fp, t1
    ldu.l t1, 148[sp]
    slts r0, s6, t3
    subs.l s7, fp, t1
    smove fp, s7
    cmove.ne fp, t8, zero
    subs.l t8, s6, t3
    smove s6, t8
    cmove.ne s6, r0, zero
    add.l t8, a0, 4464
    add.l t8, t8, 4
    add.l t8, t8, t7<<4
    st.l t0, 0[t8]
    ldu.l t0, 152[sp]
    add.l t8, a0, 4464
    add.l t8, t8, 4
    add.l t8, t8, t7<<4
    add.l t8, t8, 4
    st.l t0, 0[t8]
    add.l t8, a0, 4464
    add.l t8, t8, 4
    add.l t8, t8, t7<<4
    add.l t8, t8, 8
    st.l fp, 0[t8]
    add.l t8, a0, 4464
    add.l t8, t8, 4
    add.l t8, t8, t7<<4
    add.l t8, t8, 12
    st.l s6, 0[t8]
    ldu.l t1, 136[sp]
    ldu.l t0, 136[sp]
    ldu.l t7, 0[t0]
    add.l t8, t7, 1
    st.l t8, 0[t1]
    ldu.l a5, 132[sp]
    smove a2, a1
    smove a1, s0
    movei a3, -1
    smove a4, s9
    smove a6, s1
    call lr, mu_draw_text
    ldu.l t0, 136[sp]
    ldu.l t8, 0[t0]
    ldu.l t1, 124[sp]
    adds.l t7, s9, t1
    bge zero, t8, .L485
    bra .L486
.L485:
    bra .L485
.L486:
    ldu.l t1, 132[sp]
    add.l r0, t8, -1
    add.l t0, a0, r0<<4
    ldu.l r0, 4480[t0]
    ldu.l s1, 4476[t0]
    ldu.l s0, 4472[t0]
    ldu.l fp, 4468[t0]
    ldu.l t0, 132[sp]
    slts t8, fp, t7
    smove s6, fp
    cmove.ne s6, t8, t7
    slts t8, s0, t1
    ldu.l t1, 132[sp]
    smove s7, s0
    cmove.ne s7, t8, t1
    ldu.l t1, 128[sp]
    add.l t8, t7, 1
    adds.l t7, s1, fp
    slts fp, t8, t7
    smove s1, t7
    cmove.ne s1, fp, t8
    adds.l t7, t0, t1
    adds.l t8, r0, s0
    slts r0, t7, t8
    smove fp, t8
    cmove.ne fp, r0, t7
    slts t7, s1, s6
    slts t8, fp, s7
    subs.l r0, s1, s6
    smove s0, r0
    cmove.ne s0, t7, zero
    subs.l t7, fp, s7
    smove r0, t7
    cmove.ne r0, t8, zero
    slts t7, zero, s0
    slts t8, zero, r0
    smove fp, zero
    cmove.ne fp, t7, t8
    beq fp, zero, .L524
    bra .L487
.L524:
    bra .L490
.L487:
    ldu.l t8, 292[a0]
    add.l t7, a0, 292
    add.l fp, a0, 292
    add.l fp, fp, 4
    adds.l fp, fp, t8
    movei t1, 3876
    bge t8, t1, .L488
    bra .L489
.L488:
    bra .L488
.L489:
    movei t0, 3
    st.l t0, 0[fp]
    movei t0, 28
    st.l t0, 4[fp]
    ldu.l t8, 0[t7]
    add.l s1, t8, 28
    st.l s1, 0[t7]
    add.l t7, fp, 24
    smove t8, t7
    st.l s6, 8[fp]
    st.l s7, 12[fp]
    st.l s0, 16[fp]
    st.l r0, 20[fp]
    st.l s10, 24[fp]
.L490:
    ldu.l t0, 136[sp]
    ldu.l t7, 0[t0]
    bge zero, t7, .L491
    bra .L492
.L491:
    bra .L491
.L492:
    ldu.l t1, 136[sp]
    add.l t8, t7, -1
    st.l t8, 0[t1]
    bra .L494
.L493:
    smove a2, s2
    smove a3, s3
    smove a4, s4
    movei a6, 0
    smove a7, a5
    smove a5, s5
    call lr, mu_draw_control_text
.L494:
    smove a0, t6
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 160
    jump lr
mu_slider_ex:
    add.l sp, sp, -320
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    smove s1, a0
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    fst vs0, 96[sp]
    fst vs1, 100[sp]
    fst vs2, 104[sp]
    fmove vs2, va0
    fmove vs1, va1
    fmove vs0, va2
    smove s0, a2
    fst vs3, 108[sp]
    fst vs4, 112[sp]
    add.l s2, sp, 128
    add.l s3, sp, 144
    add.l t6, sp, 148
    add.l s4, sp, 276
    st.l a1, 144[sp]
    ldu.l t8, 4980[s1]
    fld vs3, 0[a1]
    smove s5, t6
    smove t6, s3
    add.l t7, s1, 4980
    bge zero, t8, .L580
    bra .L530
.L580:
    movei t7, 33052
    lsl t7, t7, 16
    movei t4, 40389
    adds.l t7, t7, t4
    bra .L531
.L530:
    add.l t0, s1, t8<<2
    ldu.l t7, 4980[t0]
.L531:
    smove r0, t6
    movei t8, 4
.L532:
    ldu.b s3, 0[r0]
    add.l t6, t8, -1
    add.l fp, r0, 1
    movei t0, 255
    and s3, s3, t0
    and s6, s3, t0
    xor s3, t7, s6
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s3, t1
    getmd P, s6
    bne t6, zero, .L581
    bra .L533
.L581:
    smove t7, s6
    smove r0, fp
    smove t8, t6
    bra .L532
.L533:
    smove s3, s4
    smove a0, s4
    smove a1, s1
    st.l s6, 116[s1]
    call lr, mu_layout_next
    ldu.l s9, 8[s4]
    ldu.l s8, 4[s4]
    ldu.l s7, 0[s4]
    ldu.l s4, 12[s4]
    smove s10, s2
    add.l t2, s1, 11232
    st.l s7, 0[s2]
    st.l s8, 4[s2]
    st.l s9, 8[s2]
    st.l s4, 12[s2]
    st.l t2, 292[sp]
    ldu.l t6, 11232[s1]
    smove t0, t2
    movei t1, 1
    bne t6, t1, .L582
    bra .L534
.L582:
    bra .L537
.L534:
    ldu.l t7, 11236[s1]
    and t6, t7, 1
    bne t6, zero, .L535
    bra .L537
.L535:
    ldu.l t7, 108[s1]
    add.l t6, s1, 108
    bne t7, s6, .L584
    bra .L536
.L584:
    bra .L537
.L536:
    add.l t6, s1, 288
    add.l a0, s1, 160
    fmove va0, vs3
    ftoi a2, va0
    # .str.4.32 -> a1
    add.l a1, zero, 0x80013d6c
    movei a3, 0
    movei a4, 0
    movei a5, 0
    movei a6, 0
    movei a7, 0
    st.l s6, 288[s1]
    call lr, sprintf
    st.l a0, 296[sp]
.L537:
    add.l t2, s1, 288
    st.l t2, 300[sp]
    ldu.l t6, 288[s1]
    smove t0, t2
    bne t6, s6, .L585
    bra .L538
.L585:
    fmove vs4, vs3
    movei s2, 1
    bra .L541
.L538:
    add.l t2, s1, 160
    smove a0, s1
    smove a1, t2
    movei a2, 127
    smove a3, s6
    smove a4, s2
    movei a5, 0
    st.l t2, 304[sp]
    call lr, mu_textbox_raw
    and t6, a0, 2
    bne t6, zero, .L586
    bra .L539
.L586:
    bra .L540
.L539:
    ldu.l t7, 112[s1]
    add.l t6, s1, 112
    bne t7, s6, .L540
    fmove vs4, vs3
    movei s2, 0
    bra .L541
.L540:
    ldu.l a0, 304[sp]
    call lr, atoi
    ldu.l t1, 300[sp]
    itof va0, a0
    fmove vt0, va0
    fmove vs4, vt0
    movei s2, 1
    st.l zero, 0[t1]
.L541:
    beq s2, zero, .L588
    bra .L542
.L588:
    movei s10, 0
    bra .L579
.L542:
    ldu.l t8, 11200[s1]
    ldu.l t7, 11196[s1]
    slts t6, t7, s7
    adds.l r0, s9, s7
    slts fp, t7, r0
    se fp, fp, zero
    movei t1, 1
    smove r0, fp
    cmove.ne r0, t6, t1
    slts t6, t8, s8
    smove fp, t6
    cmove.ne fp, r0, t1
    adds.l t6, s4, s8
    slts r0, t8, t6
    se r0, r0, zero
    smove t6, r0
    cmove.ne t6, fp, t1
    beq t6, zero, .L543
    movei fp, 0
    bra .L550
.L543:
    ldu.l r0, 4464[s1]
    add.l t6, s1, 4464
    bge zero, r0, .L544
    bra .L545
.L544:
    bra .L544
.L545:
    add.l t6, r0, -1
    add.l t0, s1, t6<<4
    ldu.l t6, 4480[t0]
    ldu.l s10, 4476[t0]
    ldu.l s2, 4472[t0]
    ldu.l fp, 4468[t0]
    slts r0, t7, fp
    adds.l t2, s10, fp
    smove t0, t2
    slts fp, t7, t2
    se fp, fp, zero
    movei t1, 1
    smove s10, fp
    cmove.ne s10, r0, t1
    slts r0, t8, s2
    smove fp, r0
    cmove.ne fp, s10, t1
    adds.l r0, t6, s2
    slts t6, t8, r0
    se t6, t6, zero
    smove t8, t6
    cmove.ne t8, fp, t1
    st.l t2, 308[sp]
    beq t8, zero, .L546
    movei fp, 0
    bra .L550
.L546:
    ldu.l t8, 4332[s1]
    add.l t6, s1, 148
.L547:
    add.l r0, t8, -1
    bne t8, zero, .L548
    movei fp, 0
    bra .L550
.L548:
    ldu.l fp, 0[t6]
    lsl t1, r0, 2
    add.l t0, s1, r0<<2
    ldu.l s2, 4336[t0]
    bne s2, fp, .L549
    movei fp, 1
    bra .L550
.L549:
    smove fp, s2
    ldu.l s2, 0[s2]
    bne s2, zero, .L594
    smove t8, r0
    bra .L547
.L594:
    movei fp, 0
.L550:
    ldu.l t6, 112[s1]
    add.l s2, s1, 112
    bne t6, s6, .L595
    bra .L551
.L595:
    bra .L552
.L551:
    movei t0, 1
    st.l t0, 140[s1]
.L552:
    and t6, a3, 4
    bne t6, zero, .L596
    bra .L553
.L596:
    bra .L566
.L553:
    beq fp, zero, .L597
    bra .L554
.L597:
    bra .L556
.L554:
    ldu.l r0, 11228[s1]
    add.l t6, s1, 11228
    bne r0, zero, .L598
    bra .L555
.L598:
    bra .L556
.L555:
    add.l t6, s1, 108
    st.l s6, 108[s1]
.L556:
    bne t6, s6, .L599
    bra .L557
.L599:
    bra .L561
.L557:
    ldu.l t0, 292[sp]
    ldu.l t6, 0[t0]
    se t8, t6, zero
    or t6, fp, t8
    movei t0, 1
    and t6, t6, t0
    beq t6, zero, .L558
    bra .L559
.L558:
    movei t0, 1
    st.l zero, 0[s2]
    st.l t0, 140[s1]
.L559:
    ldu.l t8, 11228[s1]
    and t6, a3, 256
    or r0, t8, t6
    bne r0, zero, .L601
    bra .L560
.L601:
    bra .L561
.L560:
    movei t0, 1
    st.l zero, 0[s2]
    st.l t0, 140[s1]
.L561:
    ldu.l t8, 108[s1]
    add.l t6, s1, 108
    bne t8, s6, .L602
    bra .L562
.L602:
    bra .L566
.L562:
    ldu.l t0, 292[sp]
    ldu.l t8, 0[t0]
    bne t8, zero, .L563
    bra .L564
.L563:
    add.l t8, s1, 140
    movei t0, 1
    st.l s6, 0[s2]
    st.l t0, 140[s1]
    bra .L566
.L564:
    beq fp, zero, .L565
    bra .L566
.L565:
    st.l zero, 0[t6]
.L566:
    ldu.l t6, 0[s2]
    bne t6, s6, .L605
    bra .L567
.L605:
    fmove vt1, vs4
    bra .L570
.L567:
    ldu.l t0, 292[sp]
    ldu.l t6, 0[t0]
    ldu.l r0, 11228[s1]
    or fp, t6, r0
    movei t1, 1
    bne fp, t1, .L606
    bra .L568
.L606:
    fmove vt1, vs4
    bra .L570
.L568:
    subs.l t6, t7, s7
    itof va0, t6
    fmove vt0, va0
    fmove va0, vs1
    fmove va1, vs2
    fsub va0, va0, va1
    fmove vt1, va0
    fmove va0, vt1
    fmove va1, vt0
    fmul va0, va0, va1
    fmove vt2, va0
    itof va0, s9
    fmove vt0, va0
    fmove va0, vt2
    fmove va1, vt0
    fdiv va0, va1
    setef va0
    fmove vt1, va0
    fmove va0, vt1
    fmove va1, vs2
    fadd va0, va0, va1
    fmove vt0, va0
    fmove va0, vs0
    movei t0, 0
    st.l t0, 120[sp]
    fld va1, 120[sp]
    feq t2, va0, va1
    xor t2, t2, 1
    smove t6, t2
    beq t2, zero, .L607
    bra .L569
.L607:
    fmove vt1, vt0
    bra .L570
.L569:
    fmove va0, vs0
    movei t0, 16128
    lsl t0, t0, 16
    movei t4, 0
    st.l t0, 120[sp]
    fld va1, 120[sp]
    fmul va0, va0, va1
    fmove vt1, va0
    fmove va0, vt1
    fmove va1, vt0
    fadd va0, va0, va1
    fmove vt2, va0
    fmove va0, vt2
    fmove va1, vs0
    fdiv va0, va1
    setef va0
    fmove vt1, va0
    fmove va0, vt1
    ftoi t6, va0
    itof va0, t6
    fmove vt1, va0
    fmove va0, vt1
    fmove va1, vs0
    fmul va0, va0, va1
    fmove vt2, va0
    fmove vt1, vt2
.L570:
    fmove va0, vt1
    fmove va1, vs2
    flt t2, va0, va1
    smove t6, t2
    fmove va0, vt1
    fmove va1, vs2
    itof va2, t6
    fcmove va0, va1, va2
    fmove vt0, va0
    fmove va0, vt0
    fmove va1, vs1
    flt t2, va1, va0
    smove t6, t2
    fmove va0, vt0
    fmove va1, vs1
    itof va2, t6
    fcmove va0, va1, va2
    fmove vs0, va0
    fmove va0, vs0
    fst va0, 0[a1]
    fmove va0, vs3
    fmove va1, vs0
    feq t2, va0, va1
    xor t2, t2, 1
    movei t1, 4
    smove s10, zero
    cmove.ne s10, t2, t1
    and t6, a3, 8
    bne t6, zero, .L608
    bra .L571
.L608:
    bra .L574
.L571:
    bne t6, s6, .L572
    movei t7, 11
    bra .L573
.L572:
    ldu.l t7, 108[s1]
    se t6, t7, s6
    movei t1, 10
    movei t2, 9
    smove t7, t2
    cmove.ne t7, t6, t1
.L573:
    ldu.l t8, 8[s1]
    add.l t6, s1, 8
    smove t1, t8
    smove a0, s1
    smove a1, s7
    smove a2, s8
    smove a3, s9
    smove a4, s4
    smove a5, t7
    callr lr, t8
.L574:
    ldu.l t7, 104[s1]
    add.l t6, t7, 32
    ldu.l t7, 32[t7]
    fmove va0, vs0
    fmove va1, vs2
    fsub va0, va0, va1
    fmove vt0, va0
    subs.l t6, s9, t7
    itof va0, t6
    fmove vt1, va0
    fmove va0, vt0
    fmove va1, vt1
    fmul va0, va0, va1
    fmove vt2, va0
    fmove va0, vs1
    fmove va1, vs2
    fsub va0, va0, va1
    fmove vt0, va0
    fmove va0, vt2
    fmove va1, vt0
    fdiv va0, va1
    setef va0
    fmove vt1, va0
    fmove va0, vt1
    ftoi t6, va0
    adds.l a1, s7, t6
    bne t6, zero, .L610
    bra .L575
.L610:
    bra .L578
.L575:
    ldu.l t6, 0[s2]
    bne t6, s6, .L576
    movei r0, 8
    bra .L577
.L576:
    ldu.l r0, 108[s1]
    se t6, r0, s6
    movei t1, 7
    movei t2, 6
    smove r0, t2
    cmove.ne r0, t6, t1
.L577:
    ldu.l fp, 8[s1]
    add.l t6, s1, 8
    smove t1, fp
    smove a0, s1
    smove a2, s8
    smove a3, t7
    smove a4, s4
    smove a5, r0
    callr lr, fp
.L578:
    fmove va0, vs0
    ftoi a2, va0
    smove a0, s5
    smove a1, s0
    movei a3, 0
    movei a4, 0
    movei a5, 0
    movei a6, 0
    movei a7, 0
    call lr, sprintf
    st.l a0, 316[sp]
    smove a0, s1
    smove a1, s5
    smove a2, s7
    smove a4, s9
    smove a5, s4
    movei a6, 0
    smove a7, a3
    smove a3, s8
    call lr, mu_draw_control_text
.L579:
    smove a0, s10
    fld vs4, 112[sp]
    fld vs3, 108[sp]
    fld vs2, 104[sp]
    fld vs1, 100[sp]
    fld vs0, 96[sp]
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 320
    jump lr
mu_number_ex:
    add.l sp, sp, -304
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    smove s1, a0
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    fst vs0, 96[sp]
    fmove vs0, va0
    smove s0, a2
    fst vs1, 100[sp]
    add.l s2, sp, 112
    add.l s3, sp, 128
    add.l t6, sp, 132
    add.l s4, sp, 260
    st.l a1, 128[sp]
    ldu.l t8, 4980[s1]
    smove s5, t6
    smove t6, s3
    add.l t7, s1, 4980
    bge zero, t8, .L661
    bra .L615
.L661:
    movei t7, 33052
    lsl t7, t7, 16
    movei t4, 40389
    adds.l t7, t7, t4
    bra .L616
.L615:
    add.l t0, s1, t8<<2
    ldu.l t7, 4980[t0]
.L616:
    smove t8, t6
    movei r0, 4
.L617:
    ldu.b s3, 0[t8]
    add.l t6, r0, -1
    add.l fp, t8, 1
    movei t0, 255
    and s3, s3, t0
    and s6, s3, t0
    xor s3, t7, s6
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s3, t1
    getmd P, s6
    bne t6, zero, .L662
    bra .L618
.L662:
    smove t7, s6
    smove t8, fp
    smove r0, t6
    bra .L617
.L618:
    smove s3, s4
    smove a0, s4
    smove a1, s1
    st.l s6, 116[s1]
    call lr, mu_layout_next
    ldu.l s9, 8[s4]
    ldu.l s8, 4[s4]
    ldu.l s7, 0[s4]
    ldu.l s4, 12[s4]
    fld vs1, 0[a1]
    smove s10, s2
    add.l t2, s1, 11232
    st.l s7, 0[s2]
    st.l s8, 4[s2]
    st.l s9, 8[s2]
    st.l s4, 12[s2]
    st.l t2, 276[sp]
    ldu.l t6, 11232[s1]
    smove t0, t2
    movei t1, 1
    bne t6, t1, .L663
    bra .L619
.L663:
    bra .L622
.L619:
    ldu.l t7, 11236[s1]
    and t6, t7, 1
    bne t6, zero, .L620
    bra .L622
.L620:
    ldu.l t7, 108[s1]
    add.l t6, s1, 108
    bne t7, s6, .L665
    bra .L621
.L665:
    bra .L622
.L621:
    add.l t6, s1, 288
    add.l a0, s1, 160
    fmove va0, vs1
    ftoi a2, va0
    # .str.4.32 -> a1
    add.l a1, zero, 0x80013d6c
    movei a3, 0
    movei a4, 0
    movei a5, 0
    movei a6, 0
    movei a7, 0
    st.l s6, 288[s1]
    call lr, sprintf
    st.l a0, 280[sp]
.L622:
    add.l t2, s1, 288
    st.l t2, 284[sp]
    ldu.l t6, 288[s1]
    smove t0, t2
    bne t6, s6, .L666
    bra .L623
.L666:
    bra .L627
.L623:
    add.l t2, s1, 160
    smove a0, s1
    smove a1, t2
    movei a2, 127
    smove a3, s6
    smove a4, s2
    movei a5, 0
    st.l t2, 288[sp]
    call lr, mu_textbox_raw
    and t6, a0, 2
    bne t6, zero, .L667
    bra .L624
.L667:
    bra .L625
.L624:
    ldu.l t7, 112[s1]
    add.l t6, s1, 112
    bne t7, s6, .L625
    bra .L659
.L625:
    ldu.l a0, 288[sp]
    call lr, atoi
    itof va0, a0
    fmove vt0, va0
    fmove va0, vt0
    fst va0, 0[a1]
    ldu.l t1, 284[sp]
    st.l zero, 0[t1]
.L627:
    ldu.l t8, 11200[s1]
    ldu.l t7, 11196[s1]
    slts t6, t7, s7
    adds.l r0, s9, s7
    slts fp, t7, r0
    se fp, fp, zero
    movei t1, 1
    smove r0, fp
    cmove.ne r0, t6, t1
    slts t6, t8, s8
    smove fp, t6
    cmove.ne fp, r0, t1
    adds.l t6, s4, s8
    slts r0, t8, t6
    se r0, r0, zero
    smove t6, r0
    cmove.ne t6, fp, t1
    beq t6, zero, .L628
    movei r0, 0
    bra .L635
.L628:
    ldu.l r0, 4464[s1]
    add.l t6, s1, 4464
    bge zero, r0, .L629
    bra .L630
.L629:
    bra .L629
.L630:
    add.l t6, r0, -1
    add.l t0, s1, t6<<4
    ldu.l t2, 4476[t0]
    ldu.l s2, 4472[t0]
    ldu.l fp, 4468[t0]
    st.l t2, 292[sp]
    ldu.l t6, 4480[t0]
    slts r0, t7, fp
    adds.l t2, t2, fp
    smove t0, t2
    slts fp, t7, t2
    se fp, fp, zero
    movei t1, 1
    smove t7, fp
    cmove.ne t7, r0, t1
    slts r0, t8, s2
    smove fp, r0
    cmove.ne fp, t7, t1
    adds.l t7, t6, s2
    slts t6, t8, t7
    se t6, t6, zero
    smove t7, t6
    cmove.ne t7, fp, t1
    st.l t2, 296[sp]
    beq t7, zero, .L631
    movei r0, 0
    bra .L635
.L631:
    ldu.l t7, 4332[s1]
    add.l t6, s1, 148
.L632:
    add.l t8, t7, -1
    bne t7, zero, .L633
    movei r0, 0
    bra .L635
.L633:
    ldu.l r0, 0[t6]
    lsl t1, t8, 2
    add.l t0, s1, t8<<2
    ldu.l fp, 4336[t0]
    bne fp, r0, .L634
    movei r0, 1
    bra .L635
.L634:
    smove r0, fp
    ldu.l fp, 0[fp]
    bne fp, zero, .L674
    smove t7, t8
    bra .L632
.L674:
    movei r0, 0
.L635:
    ldu.l t7, 112[s1]
    add.l t6, s1, 112
    bne t7, s6, .L675
    bra .L636
.L675:
    bra .L637
.L636:
    movei t0, 1
    st.l t0, 140[s1]
.L637:
    and t7, a3, 4
    bne t7, zero, .L676
    bra .L638
.L676:
    bra .L651
.L638:
    beq r0, zero, .L677
    bra .L639
.L677:
    bra .L641
.L639:
    ldu.l fp, 11228[s1]
    add.l t7, s1, 11228
    bne fp, zero, .L678
    bra .L640
.L678:
    bra .L641
.L640:
    add.l t7, s1, 108
    st.l s6, 108[s1]
.L641:
    bne t7, s6, .L679
    bra .L642
.L679:
    bra .L646
.L642:
    ldu.l t0, 276[sp]
    ldu.l t7, 0[t0]
    se t8, t7, zero
    or t7, r0, t8
    movei t0, 1
    and t7, t7, t0
    beq t7, zero, .L643
    bra .L644
.L643:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[s1]
.L644:
    ldu.l t8, 11228[s1]
    and t7, a3, 256
    or fp, t8, t7
    bne fp, zero, .L681
    bra .L645
.L681:
    bra .L646
.L645:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[s1]
.L646:
    ldu.l t8, 108[s1]
    add.l t7, s1, 108
    bne t8, s6, .L682
    bra .L647
.L682:
    bra .L651
.L647:
    ldu.l t0, 276[sp]
    ldu.l t8, 0[t0]
    bne t8, zero, .L648
    bra .L649
.L648:
    add.l t8, s1, 140
    movei t0, 1
    st.l s6, 0[t6]
    st.l t0, 140[s1]
    bra .L651
.L649:
    beq r0, zero, .L650
    bra .L651
.L650:
    st.l zero, 0[t7]
.L651:
    ldu.l t7, 0[t6]
    bne t7, s6, .L685
    bra .L652
.L685:
    bra .L654
.L652:
    ldu.l t8, 11228[s1]
    add.l t7, s1, 11228
    movei t1, 1
    bne t8, t1, .L686
    bra .L653
.L686:
    bra .L654
.L653:
    ldu.l t8, 11212[s1]
    add.l t7, s1, 11212
    itof va0, t8
    fmove vt0, va0
    fmove va0, vt0
    fld vt0, 0[a1]
    fmove va1, vs0
    fmul va0, va0, va1
    fmove vt1, va0
    fmove va0, vt0
    fmove va1, vt1
    fadd va0, va0, va1
    fmove vt2, va0
    fmove va0, vt2
    fst va0, 0[a1]
.L654:
    fld vt0, 0[a1]
    fmove va0, vt0
    fmove va1, vs1
    feq t2, va0, va1
    xor t2, t2, 1
    movei t1, 4
    smove s2, zero
    cmove.ne s2, t2, t1
    and t7, a3, 8
    bne t7, zero, .L687
    bra .L655
.L687:
    bra .L658
.L655:
    bne t7, s6, .L656
    movei t7, 11
    bra .L657
.L656:
    ldu.l t7, 108[s1]
    se t6, t7, s6
    movei t1, 10
    movei t2, 9
    smove t7, t2
    cmove.ne t7, t6, t1
.L657:
    ldu.l t8, 8[s1]
    add.l t6, s1, 8
    smove t1, t8
    smove a0, s1
    smove a1, s7
    smove a2, s8
    smove a3, s9
    smove a4, s4
    smove a5, t7
    callr lr, t8
.L658:
    fld vt0, 0[a1]
    fmove va0, vt0
    ftoi a2, va0
    smove a0, s5
    smove a1, s0
    movei a3, 0
    movei a4, 0
    movei a5, 0
    movei a6, 0
    movei a7, 0
    call lr, sprintf
    st.l a0, 300[sp]
    smove a0, s1
    smove a1, s5
    smove a2, s7
    smove a4, s9
    smove a5, s4
    movei a6, 0
    smove a7, a3
    smove a3, s8
    call lr, mu_draw_control_text
    bra .L660
.L659:
    movei s2, 0
.L660:
    smove a0, s2
    fld vs1, 100[sp]
    fld vs0, 96[sp]
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 304
    jump lr
header:
    add.l sp, sp, -176
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove s0, a1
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
    add.l s1, sp, 104
    add.l s2, sp, 108
    movei t6, 0
.L692:
    smove t1, t6
    adds.l t0, s0, t6
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    add.l r0, t6, 1
    bne t8, zero, .L745
    bra .L693
.L745:
    smove t6, r0
    bra .L692
.L693:
    ldu.l t8, 4980[a0]
    add.l t7, a0, 4980
    bge zero, t8, .L746
    bra .L694
.L746:
    movei t7, 33052
    lsl t7, t7, 16
    movei t4, 40389
    adds.l t7, t7, t4
    bra .L695
.L694:
    add.l t7, t8, -1
    lsl t1, t7, 2
    add.l t0, a0, t7<<2
    ldu.l t7, 4984[t0]
.L695:
    bne t6, zero, .L747
    bra .L697
.L747:
    smove fp, t7
    smove t8, s0
    smove r0, t6
.L696:
    ldu.b s4, 0[t8]
    add.l t6, r0, -1
    add.l s3, t8, 1
    movei t0, 255
    and s4, s4, t0
    and s5, s4, t0
    xor s4, fp, s5
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s4, t1
    getmd P, s5
    bne t6, zero, .L748
    smove t7, s5
    bra .L697
.L748:
    smove fp, s5
    smove t8, s3
    smove r0, t6
    bra .L696
.L697:
    movei t6, 0
    st.l t7, 116[a0]
.L698:
    lsl t1, t6, 3
    add.l t0, a0, t6<<3
    ldu.l r0, 10812[t0]
    bne r0, t7, .L699
    bra .L700
.L699:
    add.l t8, t6, 1
    movei t1, 48
    bne t8, t1, .L750
    movei t6, -1
    bra .L700
.L750:
    smove t6, t8
    bra .L698
.L700:
    smove s3, s1
    movei t0, -1
    st.l t0, 0[s1]
    ldu.l r0, 5112[a0]
    add.l t8, r0, -1
    add.l r0, a0, 5112
    add.l r0, r0, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 56
    smove fp, r0
    smove r0, s1
    smove s4, fp
    movei s1, 4
.L701:
    ldu.b s6, 0[r0]
    add.l fp, s1, -1
    add.l s5, r0, 1
    movei t0, 255
    and s6, s6, t0
    add.l s7, s4, 1
    st.b s6, 0[s4]
    bne fp, zero, .L751
    bra .L702
.L751:
    smove r0, s5
    smove s4, s7
    smove s1, fp
    bra .L701
.L702:
    add.l s6, a0, 5112
    add.l s6, s6, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l s6, s6, t1
    add.l s6, s6, 120
    movei t0, 1
    add.l r0, a0, 5112
    add.l r0, r0, 4
    st.l t0, 0[s6]
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 32
    add.l fp, a0, 5112
    add.l fp, fp, 4
    mulu t8, t0
    getmd P, t1
    adds.l fp, fp, t1
    add.l fp, fp, 136
    ldu.l s1, 0[fp]
    add.l fp, a0, 5112
    add.l fp, fp, 4
    mulu t8, t0
    getmd P, t1
    adds.l fp, fp, t1
    add.l fp, fp, 128
    ldu.l s4, 0[fp]
    smove fp, r0
    move r0, s4
    lsl s4, r0, 32
    move r0, s1
    or s1, s4, r0
    add.l r0, a0, 5112
    add.l r0, r0, 4
    st.q s1, 0[fp]
    mulu t8, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 40
    add.l r0, r0, 4
    st.l zero, 0[r0]
    add.l r0, a0, 5112
    add.l r0, r0, 4
    mulu t8, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 124
    movei t1, -1
    slts s1, t1, t6
    xor t8, t6, t1
    lsr s4, t8, 31
    smove a1, a0
    smove a0, s2
    st.l zero, 0[r0]
    call lr, mu_layout_next
    ldu.l fp, 11200[a0]
    ldu.l r0, 11196[a0]
    ldu.l s8, 8[s2]
    ldu.l s7, 4[s2]
    ldu.l s6, 0[s2]
    ldu.l s2, 12[s2]
    slts t8, r0, s6
    adds.l s5, s8, s6
    slts s9, r0, s5
    se s9, s9, zero
    movei t1, 1
    smove s5, s9
    cmove.ne s5, t8, t1
    slts t8, fp, s7
    smove s9, t8
    cmove.ne s9, s5, t1
    adds.l t8, s2, s7
    slts s5, fp, t8
    se s5, s5, zero
    smove t8, s5
    cmove.ne t8, s9, t1
    beq t8, zero, .L703
    movei s5, 0
    bra .L710
.L703:
    ldu.l s5, 4464[a0]
    add.l t8, a0, 4464
    bge zero, s5, .L704
    bra .L705
.L704:
    bra .L704
.L705:
    add.l t8, s5, -1
    add.l t0, a0, t8<<4
    ldu.l t2, 4476[t0]
    ldu.l s10, 4472[t0]
    ldu.l s9, 4468[t0]
    st.l t2, 124[sp]
    ldu.l t8, 4480[t0]
    slts s5, r0, s9
    adds.l t2, t2, s9
    smove t0, t2
    slts s9, r0, t2
    se s9, s9, zero
    movei t1, 1
    smove r0, s9
    cmove.ne r0, s5, t1
    slts s5, fp, s10
    smove s9, s5
    cmove.ne s9, r0, t1
    adds.l r0, t8, s10
    slts t8, fp, r0
    se t8, t8, zero
    smove r0, t8
    cmove.ne r0, s9, t1
    st.l t2, 128[sp]
    beq r0, zero, .L706
    movei s5, 0
    bra .L710
.L706:
    ldu.l r0, 4332[a0]
    add.l t8, a0, 148
.L707:
    add.l fp, r0, -1
    bne r0, zero, .L708
    movei s5, 0
    bra .L710
.L708:
    ldu.l s5, 0[t8]
    lsl t1, fp, 2
    add.l t0, a0, fp<<2
    ldu.l s9, 4336[t0]
    bne s9, s5, .L709
    movei s5, 1
    bra .L710
.L709:
    smove s5, s9
    ldu.l s9, 0[s9]
    bne s9, zero, .L757
    smove r0, fp
    bra .L707
.L757:
    movei s5, 0
.L710:
    ldu.l r0, 112[a0]
    add.l t8, a0, 112
    bne r0, t7, .L758
    bra .L711
.L758:
    bra .L712
.L711:
    add.l r0, a0, 140
    movei t0, 1
    st.l t0, 140[a0]
.L712:
    beq s5, zero, .L759
    bra .L713
.L759:
    bra .L715
.L713:
    ldu.l s9, 11228[a0]
    add.l r0, a0, 11228
    bne s9, zero, .L760
    bra .L714
.L760:
    bra .L715
.L714:
    add.l r0, a0, 108
    st.l t7, 108[a0]
.L715:
    bne r0, t7, .L761
    bra .L716
.L761:
    bra .L720
.L716:
    ldu.l fp, 11232[a0]
    se r0, fp, zero
    or fp, s5, r0
    movei t0, 1
    and fp, fp, t0
    beq fp, zero, .L717
    bra .L718
.L717:
    movei t0, 1
    st.l zero, 0[t8]
    st.l t0, 140[a0]
.L718:
    ldu.l fp, 11228[a0]
    add.l r0, a0, 11228
    bne fp, zero, .L763
    bra .L719
.L763:
    bra .L720
.L719:
    movei t0, 1
    st.l zero, 0[t8]
    st.l t0, 140[a0]
.L720:
    ldu.l fp, 108[a0]
    add.l r0, a0, 108
    bne fp, t7, .L764
    bra .L721
.L764:
    bra .L725
.L721:
    ldu.l s9, 11232[a0]
    add.l fp, a0, 11232
    bne s9, zero, .L722
    bra .L723
.L722:
    add.l fp, a0, 140
    movei t0, 1
    st.l t7, 0[t8]
    st.l t0, 140[a0]
    bra .L725
.L723:
    beq s5, zero, .L724
    bra .L725
.L724:
    st.l zero, 0[r0]
.L725:
    ldu.l s5, 11232[a0]
    add.l fp, a0, 11232
    movei t1, 1
    bne s5, t1, .L767
    bra .L726
.L767:
    movei fp, 0
    bra .L727
.L726:
    ldu.l fp, 0[t8]
    se s5, fp, t7
    movei t0, 1
    and fp, s5, t0
.L727:
    movei t0, -1
    bge t0, t6, .L768
    bra .L728
.L768:
    bra .L732
.L728:
    bne fp, s4, .L729
    bra .L730
.L729:
    ldu.l s4, 144[a0]
    smove fp, t6
    smove s9, s4
    bra .L738
.L730:
    add.l fp, a0, 10812
    lsl t1, t6, 3
    add.l fp, fp, t6<<3
    smove s9, fp
    movei fp, 8
.L731:
    add.l s10, fp, -1
    add.l t2, s9, 1
    st.l t2, 132[sp]
    st.b zero, 0[s9]
    bne s10, zero, .L770
    bra .L739
.L770:
    ldu.l s9, 132[sp]
    smove fp, s10
    bra .L731
.L732:
    bne fp, s4, .L733
    bra .L739
.L733:
    ldu.l s5, 144[a0]
    smove fp, s5
    movei s9, -1
    movei s10, 0
.L734:
    add.l t0, a0, s10<<3
    ldu.l t2, 10816[t0]
    st.l t2, 144[sp]
    slts t2, t2, fp
    smove t3, s9
    cmove.ne t3, t2, s10
    st.l t2, 148[sp]
    st.l t3, 152[sp]
    ldu.l t1, 144[sp]
    smove t3, fp
    cmove.ne t3, t2, t1
    add.l t2, s10, 1
    smove t0, t2
    movei t1, 48
    st.l t3, 156[sp]
    st.l t2, 160[sp]
    bne t2, t1, .L772
    bra .L735
.L772:
    ldu.l s10, 160[sp]
    ldu.l s9, 152[sp]
    ldu.l fp, 156[sp]
    bra .L734
.L735:
    ldu.l t1, 152[sp]
    movei t0, -1
    bge t0, t1, .L736
    bra .L737
.L736:
    bra .L736
.L737:
    ldu.l t1, 152[sp]
    add.l fp, a0, 10812
    lsl t1, t1, 3
    adds.l fp, fp, t1
    st.l t7, 0[fp]
    ldu.l fp, 152[sp]
    smove s9, s5
.L738:
    add.l s4, a0, 10812
    lsl t1, fp, 3
    add.l s4, s4, fp<<3
    add.l s4, s4, 4
    st.l s9, 0[s4]
.L739:
    bne a2, zero, .L740
    bra .L741
.L740:
    ldu.l fp, 0[r0]
    bne fp, t7, .L775
    movei t7, 7
    bra .L743
.L775:
    bra .L744
.L741:
    ldu.l fp, 0[t8]
    bne fp, t7, .L742
    movei t7, 8
    bra .L743
.L742:
    ldu.l t8, 0[r0]
    se r0, t8, t7
    movei t1, 7
    movei t2, 6
    smove t7, t2
    cmove.ne t7, r0, t1
.L743:
    ldu.l r0, 8[a0]
    add.l t8, a0, 8
    smove t1, r0
    smove a1, s6
    smove a2, s7
    smove a3, s8
    smove a4, s2
    smove a5, t7
    callr lr, r0
.L744:
    movei t1, 4096
    and t7, a3, t1
    se t8, t7, zero
    slts t7, t6, zero
    smove s4, s1
    cmove.ne s4, t8, t7
    ldu.l t7, 104[a0]
    movei t1, 3
    movei t2, 4
    smove a1, t2
    cmove.ne a1, s4, t1
    add.l s1, a0, 104
    add.l a6, t7, 36
    smove a2, s6
    smove a3, s7
    smove a4, s2
    smove a5, s2
    call lr, mu_draw_icon
    ldu.l t6, 0[s1]
    ldu.l t6, 12[t6]
    subs.l t7, s2, t6
    adds.l a2, t7, s6
    subs.l a4, s8, t7
    smove a1, s0
    smove a3, s7
    smove a5, s2
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_text
    movei t1, 1
    xor t6, s4, t1
    movei t0, 1
    and t6, t6, t0
    and s0, t6, t0
    smove a0, s0
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 176
    jump lr
mu_begin_window_ex:
    add.l sp, sp, -280
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    smove s1, a0
    smove s0, a6
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    movei t6, 0
.L780:
    smove t1, t6
    adds.l t0, a1, t6
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    add.l r0, t6, 1
    bne t8, zero, .L927
    bra .L781
.L927:
    smove t6, r0
    bra .L780
.L781:
    ldu.l t7, 4980[s1]
    add.l s2, s1, 4980
    bge zero, t7, .L928
    bra .L782
.L928:
    movei t8, 33052
    lsl t8, t8, 16
    movei t4, 40389
    adds.l t8, t8, t4
    bra .L783
.L782:
    add.l t8, t7, -1
    lsl t1, t8, 2
    add.l t0, s1, t8<<2
    ldu.l t8, 4984[t0]
.L783:
    bne t6, zero, .L929
    bra .L785
.L929:
    smove t7, t8
    smove r0, a1
    smove fp, t6
.L784:
    ldu.b s4, 0[r0]
    add.l t6, fp, -1
    add.l s3, r0, 1
    movei t0, 255
    and s4, s4, t0
    and s5, s4, t0
    xor s4, t7, s5
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s4, t1
    getmd P, s5
    bne t6, zero, .L930
    smove t8, s5
    bra .L785
.L930:
    smove t7, s5
    smove r0, s3
    smove fp, t6
    bra .L784
.L785:
    add.l s3, s1, 116
    movei t6, 0
    st.l t8, 116[s1]
.L786:
    lsl t1, t6, 3
    add.l t0, s1, t6<<3
    ldu.l r0, 7356[t0]
    bne r0, t8, .L787
    bra .L788
.L787:
    add.l t7, t6, 1
    movei t1, 48
    bne t7, t1, .L932
    movei t6, -1
    bra .L788
.L932:
    smove t6, t7
    bra .L786
.L788:
    movei t0, -1
    bge t0, t6, .L933
    bra .L789
.L933:
    bra .L791
.L789:
    add.l t7, s1, 7740
    add.l t7, t7, t6<<6
    add.l t0, s1, t6<<6
    ldu.l fp, 7800[t0]
    sen r0, fp, zero
    movei t1, 2048
    and fp, s0, t1
    se s4, fp, zero
    or fp, s4, r0
    movei t0, 1
    and fp, fp, t0
    beq fp, zero, .L934
    bra .L790
.L934:
    smove t6, t7
    bra .L799
.L790:
    ldu.l fp, 144[s1]
    add.l r0, s1, 7356
    lsl t1, t6, 3
    add.l r0, r0, t6<<3
    add.l r0, r0, 4
    smove t6, t7
    st.l fp, 0[r0]
    bra .L799
.L791:
    movei t1, 2048
    and t6, s0, t1
    bne t6, zero, .L935
    bra .L792
.L935:
    movei t6, 0
    bra .L799
.L792:
    ldu.l r0, 144[s1]
    smove t6, r0
    movei fp, -1
    movei s4, 0
.L793:
    add.l t0, s1, s4<<3
    ldu.l s6, 7360[t0]
    slts s5, s6, t6
    smove s7, fp
    cmove.ne s7, s5, s4
    smove s8, t6
    cmove.ne s8, s5, s6
    add.l s5, s4, 1
    movei t1, 48
    bne s5, t1, .L936
    bra .L794
.L936:
    smove t6, s8
    smove fp, s7
    smove s4, s5
    bra .L793
.L794:
    movei t0, -1
    bge t0, s7, .L795
    bra .L796
.L795:
    bra .L795
.L796:
    add.l t6, s1, 7356
    add.l t6, t6, s7<<3
    st.l t8, 0[t6]
    add.l t6, s1, 7356
    add.l t6, t6, s7<<3
    add.l t6, t6, 4
    st.l r0, 0[t6]
    add.l t6, s1, 7740
    lsl t1, s7, 6
    add.l t6, t6, s7<<6
    smove r0, t6
    movei fp, 64
.L797:
    add.l s4, fp, -1
    add.l s5, r0, 1
    st.b zero, 0[r0]
    bne s4, zero, .L938
    bra .L798
.L938:
    smove r0, s5
    smove fp, s4
    bra .L797
.L798:
    add.l s6, s1, 7740
    add.l s6, s6, s7<<6
    add.l s6, s6, 60
    movei t0, 1
    st.l t0, 0[s6]
    ldu.l fp, 136[s1]
    add.l s4, fp, 1
    add.l r0, s1, 7740
    lsl t1, s7, 6
    add.l r0, r0, s7<<6
    add.l r0, r0, 56
    st.l s4, 136[s1]
    st.l s4, 0[r0]
.L799:
    bne t6, zero, .L800
    movei a0, 0
    bra .L778
.L800:
    ldu.l t7, 60[t6]
    add.l s4, t6, 60
    bne t7, zero, .L801
    movei a0, 0
    bra .L778
.L801:
    ldu.l t7, 0[s2]
    movei t1, 32
    bge t7, t1, .L802
    bra .L803
.L802:
    bra .L802
.L803:
    add.l r0, s1, 4980
    add.l r0, r0, 4
    lsl t1, t7, 2
    add.l r0, r0, t7<<2
    st.l t8, 0[r0]
    ldu.l t7, 0[s2]
    add.l t8, t7, 1
    st.l t8, 0[s2]
    ldu.l t7, 16[t6]
    add.l s5, t6, 8
    add.l s5, s5, 8
    bne t7, zero, .L942
    bra .L804
.L942:
    bra .L805
.L804:
    st.l a2, 8[t6]
    st.l a3, 12[t6]
    st.l a4, 0[s5]
    st.l a5, 20[t6]
.L805:
    ldu.l t7, 4332[s1]
    add.l s6, s1, 4332
    movei t1, 32
    bge t7, t1, .L806
    bra .L807
.L806:
    bra .L806
.L807:
    add.l t8, s1, 4332
    add.l t8, t8, 4
    add.l t8, t8, t7<<2
    st.l t6, 0[t8]
    add.l t8, t7, 1
    st.l t8, 0[s6]
    ldu.l t8, 4200[s1]
    add.l t7, s1, 4200
    movei t1, 32
    bge t8, t1, .L808
    bra .L809
.L808:
    bra .L808
.L809:
    add.l r0, s1, 4200
    add.l r0, r0, 4
    add.l r0, r0, t8<<2
    st.l t6, 0[r0]
    add.l r0, t8, 1
    st.l r0, 0[t7]
    ldu.l t8, 292[s1]
    add.l t7, s1, 292
    add.l r0, s1, 292
    add.l r0, r0, 4
    adds.l r0, r0, t8
    movei t1, 3892
    bge t8, t1, .L810
    bra .L811
.L810:
    bra .L810
.L811:
    movei t0, 1
    st.l t0, 0[r0]
    movei t0, 12
    st.l t0, 4[r0]
    ldu.l t8, 0[t7]
    add.l fp, t8, 12
    st.l fp, 0[t7]
    st.l zero, 8[r0]
    st.l r0, 0[t6]
    ldu.l t1, 11196[s1]
    ldu.l fp, 20[t6]
    ldu.l r0, 0[s5]
    ldu.l t8, 12[t6]
    ldu.l t7, 8[t6]
    add.l s7, t6, 8
    add.l s8, t6, 8
    add.l s8, s8, 4
    add.l s9, t6, 8
    add.l s9, s9, 12
    add.l s10, s1, 11196
    add.l t2, s1, 11196
    add.l t2, t2, 4
    st.l t1, 96[sp]
    st.l t2, 100[sp]
    ldu.l t1, 11200[s1]
    st.l t1, 104[sp]
    ldu.l t0, 96[sp]
    slts t2, t0, t7
    st.l t2, 108[sp]
    adds.l t2, r0, t7
    st.l t2, 112[sp]
    ldu.l t0, 108[sp]
    ldu.l t1, 96[sp]
    slts t7, t1, t2
    se t7, t7, zero
    movei t1, 1
    smove r0, t7
    cmove.ne r0, t0, t1
    ldu.l t0, 104[sp]
    slts t7, t0, t8
    smove t3, t7
    cmove.ne t3, r0, t1
    st.l t3, 116[sp]
    ldu.l t1, 104[sp]
    adds.l t7, fp, t8
    slts t8, t1, t7
    se t8, t8, zero
    smove t0, t3
    movei t1, 1
    smove t7, t8
    cmove.ne t7, t3, t1
    beq t7, zero, .L812
    bra .L815
.L812:
    ldu.l t8, 152[s1]
    add.l t7, s1, 152
    bne t8, zero, .L813
    bra .L814
.L813:
    ldu.l fp, 56[t6]
    add.l r0, t8, 56
    ldu.l t8, 56[t8]
    bge t8, fp, .L948
    bra .L814
.L948:
    bra .L815
.L814:
    st.l t6, 0[t7]
.L815:
    add.l t2, s1, 4464
    st.l t2, 120[sp]
    ldu.l t7, 4464[s1]
    smove t0, t2
    movei t1, 32
    bge t7, t1, .L816
    bra .L817
.L816:
    bra .L816
.L817:
    add.l t8, s1, 4464
    add.l t8, t8, 4
    add.l t8, t8, t7<<4
    smove a0, t8
    smove t0, t8
    # unclipped_rect -> t1
    add.l t1, zero, 0x800110c4
    movei t2, 16
.L950:
    beq t2, zero, .L951
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L950
.L951:
    ldu.l t1, 120[sp]
    ldu.l t0, 120[sp]
    ldu.l t7, 0[t0]
    add.l t8, t7, 1
    st.l t8, 0[t1]
    ldu.l t1, 0[s7]
    st.l t1, 124[sp]
    ldu.l t1, 0[s8]
    st.l t1, 128[sp]
    ldu.l t1, 0[s5]
    st.l t1, 132[sp]
    ldu.l t1, 0[s9]
    st.l t1, 136[sp]
    movei t1, -1
    xor t2, s0, t1
    smove t0, t2
    and t7, t2, 8
    st.l t2, 140[sp]
    bne t7, zero, .L818
    bra .L819
.L818:
    ldu.l a4, 136[sp]
    ldu.l a3, 132[sp]
    ldu.l a2, 128[sp]
    ldu.l a1, 124[sp]
    ldu.l t8, 8[s1]
    add.l t7, s1, 8
    smove t1, t8
    smove a0, s1
    movei a5, 2
    callr lr, t8
.L819:
    ldu.l t0, 140[sp]
    and t7, t0, 128
    bne t7, zero, .L820
    ldu.l t8, 136[sp]
    ldu.l t7, 128[sp]
    bra .L883
.L820:
    add.l t2, s1, 104
    st.l t2, 144[sp]
    ldu.l t7, 104[s1]
    ldu.l t1, 24[t7]
    smove t0, t2
    st.l t1, 148[sp]
    ldu.l a4, 148[sp]
    ldu.l a3, 132[sp]
    ldu.l a2, 128[sp]
    ldu.l a1, 124[sp]
    ldu.l t8, 8[s1]
    smove t1, t8
    smove a0, s1
    movei a5, 3
    callr lr, t8
    ldu.l t7, 0[s2]
    bge zero, t7, .L954
    bra .L821
.L954:
    movei t8, 33052
    lsl t8, t8, 16
    movei t4, 40389
    adds.l t8, t8, t4
    bra .L822
.L821:
    add.l t0, s1, t7<<2
    ldu.l t8, 4980[t0]
.L822:
    # .str.18 -> r0
    add.l r0, zero, 0x800110d4
    movei t7, 6
.L823:
    add.l fp, t7, -1
    add.l t2, r0, 1
    st.l t2, 152[sp]
    ldu.b t1, 0[r0]
    movei t0, 255
    and t1, t1, t0
    movei t0, 255
    and t2, t1, t0
    st.l t1, 156[sp]
    st.l t2, 160[sp]
    xor t2, t8, t2
    smove t0, t2
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    st.l t2, 164[sp]
    mulu t2, t1
    getmd P, t2
    st.l t2, 168[sp]
    bne fp, zero, .L955
    bra .L824
.L955:
    ldu.l r0, 152[sp]
    ldu.l t8, 168[sp]
    smove t7, fp
    bra .L823
.L824:
    ldu.l t0, 168[sp]
    st.l t0, 0[s3]
    ldu.l t1, 124[sp]
    ldu.l t0, 100[sp]
    ldu.l t8, 0[t0]
    ldu.l t0, 132[sp]
    ldu.l t7, 0[s10]
    slts r0, t7, t1
    ldu.l t1, 124[sp]
    adds.l t2, t0, t1
    slts fp, t7, t2
    se fp, fp, zero
    movei t1, 1
    smove t3, fp
    cmove.ne t3, r0, t1
    st.l t2, 176[sp]
    st.l t3, 180[sp]
    ldu.l t0, 148[sp]
    ldu.l t1, 128[sp]
    slts r0, t8, t1
    movei t1, 1
    smove fp, r0
    cmove.ne fp, t3, t1
    ldu.l t1, 128[sp]
    adds.l t2, t0, t1
    slts r0, t8, t2
    se r0, r0, zero
    movei t1, 1
    smove t3, r0
    cmove.ne t3, fp, t1
    smove t0, t3
    st.l t2, 184[sp]
    st.l t3, 188[sp]
    beq t3, zero, .L825
    movei fp, 0
    bra .L832
.L825:
    ldu.l t0, 120[sp]
    ldu.l r0, 0[t0]
    bge zero, r0, .L826
    bra .L827
.L826:
    bra .L826
.L827:
    add.l fp, r0, -1
    add.l t0, s1, fp<<4
    ldu.l t2, 4468[t0]
    st.l t2, 192[sp]
    ldu.l t2, 4472[t0]
    st.l t2, 196[sp]
    ldu.l t2, 4476[t0]
    st.l t2, 200[sp]
    ldu.l t1, 192[sp]
    ldu.l fp, 4480[t0]
    slts r0, t7, t1
    ldu.l t1, 192[sp]
    adds.l t2, t2, t1
    st.l t2, 204[sp]
    slts t2, t7, t2
    se t2, t2, zero
    movei t1, 1
    smove t7, t2
    cmove.ne t7, r0, t1
    st.l t2, 208[sp]
    ldu.l t1, 196[sp]
    slts r0, t8, t1
    movei t1, 1
    smove t3, r0
    cmove.ne t3, t7, t1
    st.l t3, 212[sp]
    ldu.l t1, 196[sp]
    adds.l t7, fp, t1
    slts r0, t8, t7
    se r0, r0, zero
    smove t0, t3
    movei t1, 1
    smove t7, r0
    cmove.ne t7, t3, t1
    beq t7, zero, .L828
    movei fp, 0
    bra .L832
.L828:
    ldu.l t7, 0[s6]
    add.l t8, s1, 148
.L829:
    add.l r0, t7, -1
    bne t7, zero, .L830
    movei fp, 0
    bra .L832
.L830:
    lsl t1, r0, 2
    add.l t0, s1, r0<<2
    ldu.l t2, 4336[t0]
    st.l t2, 216[sp]
    ldu.l fp, 0[t8]
    smove t0, t2
    bne t2, fp, .L831
    movei fp, 1
    bra .L832
.L831:
    ldu.l fp, 216[sp]
    ldu.l t1, 0[fp]
    smove t0, t1
    st.l t1, 224[sp]
    bne t1, zero, .L961
    smove t7, r0
    bra .L829
.L961:
    movei fp, 0
.L832:
    add.l t2, s1, 112
    st.l t2, 228[sp]
    ldu.l t1, 168[sp]
    ldu.l t7, 112[s1]
    smove t0, t2
    bne t7, t1, .L962
    bra .L833
.L962:
    bra .L834
.L833:
    movei t0, 1
    st.l t0, 140[s1]
.L834:
    and t7, s0, 4
    bne t7, zero, .L963
    bra .L835
.L963:
    bra .L848
.L835:
    beq fp, zero, .L964
    bra .L836
.L964:
    bra .L838
.L836:
    ldu.l r0, 11228[s1]
    add.l t7, s1, 11228
    bne r0, zero, .L965
    bra .L837
.L965:
    bra .L838
.L837:
    ldu.l t0, 168[sp]
    add.l t7, s1, 108
    st.l t0, 108[s1]
.L838:
    ldu.l t1, 168[sp]
    bne t7, t1, .L966
    bra .L839
.L966:
    bra .L843
.L839:
    ldu.l t8, 11232[s1]
    se t7, t8, zero
    or t8, fp, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L840
    bra .L841
.L840:
    ldu.l t1, 228[sp]
    movei t0, 1
    st.l zero, 0[t1]
    st.l t0, 140[s1]
.L841:
    ldu.l t8, 11228[s1]
    and t7, s0, 256
    or r0, t8, t7
    bne r0, zero, .L968
    bra .L842
.L968:
    bra .L843
.L842:
    ldu.l t1, 228[sp]
    movei t0, 1
    st.l zero, 0[t1]
    st.l t0, 140[s1]
.L843:
    ldu.l t1, 168[sp]
    ldu.l t8, 108[s1]
    add.l t7, s1, 108
    bne t8, t1, .L969
    bra .L844
.L969:
    bra .L848
.L844:
    ldu.l r0, 11232[s1]
    add.l t8, s1, 11232
    bne r0, zero, .L845
    bra .L846
.L845:
    ldu.l t1, 228[sp]
    ldu.l t0, 168[sp]
    add.l t8, s1, 140
    st.l t0, 0[t1]
    movei t0, 1
    st.l t0, 140[s1]
    bra .L848
.L846:
    beq fp, zero, .L847
    bra .L848
.L847:
    st.l zero, 0[t7]
.L848:
    ldu.l a5, 148[sp]
    ldu.l a4, 132[sp]
    ldu.l a3, 128[sp]
    ldu.l a2, 124[sp]
    smove a0, s1
    movei a6, 4
    smove a7, s0
    call lr, mu_draw_control_text
    ldu.l t0, 228[sp]
    ldu.l t7, 0[t0]
    ldu.l t0, 168[sp]
    bne t0, t7, .L972
    bra .L849
.L972:
    bra .L851
.L849:
    ldu.l t8, 11228[s1]
    add.l t7, s1, 11228
    movei t1, 1
    bne t8, t1, .L973
    bra .L850
.L973:
    bra .L851
.L850:
    ldu.l t7, 0[s7]
    ldu.l t8, 11212[s1]
    adds.l r0, t7, t8
    st.l r0, 0[s7]
    ldu.l t7, 0[s8]
    ldu.l t8, 11216[s1]
    adds.l r0, t7, t8
    st.l r0, 0[s8]
.L851:
    ldu.l t1, 148[sp]
    ldu.l t0, 136[sp]
    subs.l s7, t0, t1
    ldu.l t0, 140[sp]
    and t7, t0, 64
    bne t7, zero, .L852
    ldu.l t7, 184[sp]
    smove t8, s7
    bra .L883
.L852:
    ldu.l t7, 0[s2]
    bge zero, t7, .L975
    bra .L853
.L975:
    movei t8, 33052
    lsl t8, t8, 16
    movei t4, 40389
    adds.l t8, t8, t4
    bra .L854
.L853:
    add.l t0, s1, t7<<2
    ldu.l t8, 4980[t0]
.L854:
    # .str.19 -> r0
    add.l r0, zero, 0x800110db
    movei t7, 6
.L855:
    ldu.b t1, 0[r0]
    add.l fp, t7, -1
    add.l s8, r0, 1
    movei t0, 255
    and t1, t1, t0
    movei t0, 255
    and t2, t1, t0
    st.l t1, 236[sp]
    st.l t2, 240[sp]
    xor t2, t8, t2
    smove t0, t2
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    st.l t2, 244[sp]
    mulu t2, t1
    getmd P, t2
    st.l t2, 248[sp]
    bne fp, zero, .L976
    bra .L856
.L976:
    ldu.l t8, 248[sp]
    smove r0, s8
    smove t7, fp
    bra .L855
.L856:
    ldu.l t0, 248[sp]
    st.l t0, 0[s3]
    ldu.l a5, 148[sp]
    ldu.l a4, 148[sp]
    ldu.l a3, 128[sp]
    ldu.l t1, 148[sp]
    ldu.l t0, 176[sp]
    subs.l s8, t0, t1
    ldu.l t0, 144[sp]
    ldu.l t7, 0[t0]
    add.l a6, t7, 36
    add.l a6, a6, 16
    smove a0, s1
    movei a1, 1
    smove a2, s8
    call lr, mu_draw_icon
    ldu.l t1, 128[sp]
    ldu.l t0, 100[sp]
    ldu.l t8, 0[t0]
    ldu.l t0, 176[sp]
    ldu.l t7, 0[s10]
    slts r0, t7, s8
    slts fp, t7, t0
    se fp, fp, zero
    or s8, r0, fp
    movei t0, 1
    and s8, s8, t0
    ldu.l t0, 184[sp]
    slts r0, t8, t1
    movei t1, 1
    smove fp, r0
    cmove.ne fp, s8, t1
    slts r0, t8, t0
    se r0, r0, zero
    smove s8, r0
    cmove.ne s8, fp, t1
    beq s8, zero, .L857
    movei fp, 0
    bra .L864
.L857:
    ldu.l t0, 120[sp]
    ldu.l r0, 0[t0]
    bge zero, r0, .L858
    bra .L859
.L858:
    bra .L858
.L859:
    add.l fp, r0, -1
    add.l t0, s1, fp<<4
    ldu.l t2, 4472[t0]
    ldu.l s8, 4468[t0]
    st.l t2, 256[sp]
    ldu.l t2, 4476[t0]
    st.l t2, 260[sp]
    ldu.l fp, 4480[t0]
    slts r0, t7, s8
    adds.l t2, t2, s8
    smove t0, t2
    slts s8, t7, t2
    se s8, s8, zero
    movei t1, 1
    smove t7, s8
    cmove.ne t7, r0, t1
    st.l t2, 264[sp]
    ldu.l t1, 256[sp]
    slts r0, t8, t1
    movei t1, 1
    smove s8, r0
    cmove.ne s8, t7, t1
    ldu.l t1, 256[sp]
    adds.l t7, fp, t1
    slts r0, t8, t7
    se r0, r0, zero
    movei t1, 1
    smove t7, r0
    cmove.ne t7, s8, t1
    beq t7, zero, .L860
    movei fp, 0
    bra .L864
.L860:
    ldu.l t7, 0[s6]
    add.l t8, s1, 148
.L861:
    add.l r0, t7, -1
    bne t7, zero, .L862
    movei fp, 0
    bra .L864
.L862:
    ldu.l fp, 0[t8]
    lsl t1, r0, 2
    add.l t0, s1, r0<<2
    ldu.l s8, 4336[t0]
    bne s8, fp, .L863
    movei fp, 1
    bra .L864
.L863:
    smove fp, s8
    ldu.l s8, 0[s8]
    bne s8, zero, .L982
    smove t7, r0
    bra .L861
.L982:
    movei fp, 0
.L864:
    ldu.l t1, 248[sp]
    ldu.l t0, 228[sp]
    ldu.l t7, 0[t0]
    bne t7, t1, .L983
    bra .L865
.L983:
    bra .L866
.L865:
    add.l t7, s1, 140
    movei t0, 1
    st.l t0, 140[s1]
.L866:
    bne t7, zero, .L984
    bra .L867
.L984:
    bra .L880
.L867:
    beq fp, zero, .L985
    bra .L868
.L985:
    bra .L870
.L868:
    ldu.l r0, 11228[s1]
    add.l t7, s1, 11228
    bne r0, zero, .L986
    bra .L869
.L986:
    bra .L870
.L869:
    ldu.l t0, 248[sp]
    add.l t7, s1, 108
    st.l t0, 108[s1]
.L870:
    ldu.l t1, 248[sp]
    bne t7, t1, .L987
    bra .L871
.L987:
    bra .L875
.L871:
    ldu.l t8, 11232[s1]
    se t7, t8, zero
    or t8, fp, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L872
    bra .L873
.L872:
    ldu.l t1, 228[sp]
    movei t0, 1
    st.l zero, 0[t1]
    st.l t0, 140[s1]
.L873:
    ldu.l t8, 11228[s1]
    and t7, s0, 256
    or r0, t8, t7
    bne r0, zero, .L989
    bra .L874
.L989:
    bra .L875
.L874:
    ldu.l t1, 228[sp]
    movei t0, 1
    st.l zero, 0[t1]
    st.l t0, 140[s1]
.L875:
    ldu.l t1, 248[sp]
    ldu.l t8, 108[s1]
    add.l t7, s1, 108
    bne t8, t1, .L990
    bra .L876
.L990:
    bra .L880
.L876:
    ldu.l r0, 11232[s1]
    add.l t8, s1, 11232
    bne r0, zero, .L877
    bra .L878
.L877:
    ldu.l t1, 228[sp]
    ldu.l t0, 248[sp]
    add.l t8, s1, 140
    st.l t0, 0[t1]
    movei t0, 1
    st.l t0, 140[s1]
    bra .L880
.L878:
    beq fp, zero, .L879
    bra .L880
.L879:
    st.l zero, 0[t7]
.L880:
    ldu.l t8, 11232[s1]
    add.l t7, s1, 11232
    movei t1, 1
    bne t8, t1, .L993
    bra .L881
.L993:
    ldu.l t7, 184[sp]
    smove t8, s7
    bra .L883
.L881:
    ldu.l t0, 228[sp]
    ldu.l t7, 0[t0]
    ldu.l t0, 248[sp]
    bne t0, t7, .L994
    bra .L882
.L994:
    ldu.l t7, 184[sp]
    smove t8, s7
    bra .L883
.L882:
    st.l zero, 0[s4]
    ldu.l t7, 184[sp]
    smove t8, s7
.L883:
    ldu.l a4, 132[sp]
    ldu.l a2, 124[sp]
    smove a0, s1
    smove a1, t6
    smove a3, t7
    smove a5, t8
    smove a6, s0
    call lr, push_container_body
    ldu.l t0, 140[sp]
    and t7, t0, 16
    bne t7, zero, .L884
    bra .L915
.L884:
    ldu.l t7, 0[s2]
    ldu.l t8, 104[s1]
    ldu.l t8, 24[t8]
    bge zero, t7, .L996
    bra .L885
.L996:
    movei r0, 33052
    lsl r0, r0, 16
    movei t4, 40389
    adds.l r0, r0, t4
    bra .L886
.L885:
    add.l t0, s1, t7<<2
    ldu.l r0, 4980[t0]
.L886:
    # .str.20 -> fp
    add.l fp, zero, 0x800110e2
    movei t7, 7
.L887:
    ldu.b s8, 0[fp]
    add.l s2, t7, -1
    add.l s7, fp, 1
    movei t0, 255
    and s8, s8, t0
    and t2, s8, t0
    xor s8, r0, t2
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    st.l t2, 272[sp]
    mulu s8, t1
    getmd P, t2
    st.l t2, 276[sp]
    bne s2, zero, .L997
    bra .L888
.L997:
    ldu.l r0, 276[sp]
    smove fp, s7
    smove t7, s2
    bra .L887
.L888:
    ldu.l t0, 276[sp]
    st.l t0, 0[s3]
    ldu.l t1, 124[sp]
    ldu.l t0, 132[sp]
    adds.l t7, t0, t1
    ldu.l t1, 128[sp]
    ldu.l t0, 136[sp]
    subs.l r0, t7, t8
    adds.l fp, t0, t1
    ldu.l t0, 100[sp]
    ldu.l s3, 0[t0]
    subs.l s2, fp, t8
    ldu.l t8, 0[s10]
    slts s7, t8, r0
    slts r0, t8, t7
    se r0, r0, zero
    or t7, s7, r0
    movei t0, 1
    and t7, t7, t0
    slts r0, s3, s2
    movei t1, 1
    smove s2, r0
    cmove.ne s2, t7, t1
    slts t7, s3, fp
    se t7, t7, zero
    smove r0, t7
    cmove.ne r0, s2, t1
    beq r0, zero, .L889
    movei fp, 0
    bra .L896
.L889:
    ldu.l t0, 120[sp]
    ldu.l t7, 0[t0]
    bge zero, t7, .L890
    bra .L891
.L890:
    bra .L890
.L891:
    add.l r0, t7, -1
    add.l t0, s1, r0<<4
    ldu.l r0, 4480[t0]
    ldu.l s7, 4476[t0]
    ldu.l s2, 4472[t0]
    ldu.l fp, 4468[t0]
    slts t7, t8, fp
    adds.l s8, s7, fp
    slts fp, t8, s8
    se fp, fp, zero
    movei t1, 1
    smove t8, fp
    cmove.ne t8, t7, t1
    slts t7, s3, s2
    smove fp, t7
    cmove.ne fp, t8, t1
    adds.l t7, r0, s2
    slts t8, s3, t7
    se t8, t8, zero
    smove t7, t8
    cmove.ne t7, fp, t1
    beq t7, zero, .L892
    movei fp, 0
    bra .L896
.L892:
    ldu.l t7, 0[s6]
    add.l t8, s1, 148
.L893:
    add.l r0, t7, -1
    bne t7, zero, .L894
    movei fp, 0
    bra .L896
.L894:
    ldu.l fp, 0[t8]
    lsl t1, r0, 2
    add.l t0, s1, r0<<2
    ldu.l s2, 4336[t0]
    bne s2, fp, .L895
    movei fp, 1
    bra .L896
.L895:
    smove fp, s2
    ldu.l s2, 0[s2]
    bne s2, zero, .L1003
    smove t7, r0
    bra .L893
.L1003:
    movei fp, 0
.L896:
    ldu.l t1, 276[sp]
    ldu.l t8, 112[s1]
    add.l t7, s1, 112
    bne t8, t1, .L1004
    bra .L897
.L1004:
    bra .L898
.L897:
    movei t0, 1
    st.l t0, 140[s1]
.L898:
    and t8, s0, 4
    bne t8, zero, .L1005
    bra .L899
.L1005:
    bra .L912
.L899:
    beq fp, zero, .L1006
    bra .L900
.L1006:
    bra .L902
.L900:
    ldu.l s2, 11228[s1]
    add.l t8, s1, 11228
    bne s2, zero, .L1007
    bra .L901
.L1007:
    bra .L902
.L901:
    ldu.l t0, 276[sp]
    add.l t8, s1, 108
    st.l t0, 108[s1]
.L902:
    ldu.l t1, 276[sp]
    bne t8, t1, .L1008
    bra .L903
.L1008:
    bra .L907
.L903:
    ldu.l r0, 11232[s1]
    se t8, r0, zero
    or r0, fp, t8
    movei t0, 1
    and r0, r0, t0
    beq r0, zero, .L904
    bra .L905
.L904:
    movei t0, 1
    st.l zero, 0[t7]
    st.l t0, 140[s1]
.L905:
    ldu.l r0, 11228[s1]
    and t8, s0, 256
    or s2, r0, t8
    bne s2, zero, .L1010
    bra .L906
.L1010:
    bra .L907
.L906:
    movei t0, 1
    st.l zero, 0[t7]
    st.l t0, 140[s1]
.L907:
    ldu.l t1, 276[sp]
    ldu.l r0, 108[s1]
    add.l t8, s1, 108
    bne r0, t1, .L1011
    bra .L908
.L1011:
    bra .L912
.L908:
    ldu.l s2, 11232[s1]
    add.l r0, s1, 11232
    bne s2, zero, .L909
    bra .L910
.L909:
    ldu.l t0, 276[sp]
    add.l r0, s1, 140
    st.l t0, 0[t7]
    movei t0, 1
    st.l t0, 140[s1]
    bra .L912
.L910:
    beq fp, zero, .L911
    bra .L912
.L911:
    st.l zero, 0[t8]
.L912:
    ldu.l t0, 276[sp]
    ldu.l t8, 0[t7]
    bne t0, t8, .L1014
    bra .L913
.L1014:
    bra .L915
.L913:
    ldu.l t8, 11228[s1]
    add.l t7, s1, 11228
    movei t1, 1
    bne t8, t1, .L1015
    bra .L914
.L1015:
    bra .L915
.L914:
    ldu.l r0, 11212[s1]
    ldu.l t7, 0[s5]
    adds.l t8, r0, t7
    movei t1, 96
    slts t7, t1, t8
    movei t2, 96
    smove r0, t2
    cmove.ne r0, t7, t8
    st.l r0, 0[s5]
    ldu.l r0, 11216[s1]
    ldu.l t7, 0[s9]
    adds.l t8, r0, t7
    movei t1, 64
    slts t7, t1, t8
    movei t2, 64
    smove r0, t2
    cmove.ne r0, t7, t8
    st.l r0, 0[s9]
.L915:
    movei t1, 512
    and t7, s0, t1
    bne t7, zero, .L916
    bra .L917
.L916:
    ldu.l t8, 5112[s1]
    add.l t7, t8, -1
    add.l t8, s1, 5112
    add.l t8, t8, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 8
    ldu.l r0, 0[t8]
    add.l t8, s1, 5112
    add.l t8, t8, 4
    mulu t7, t0
    getmd P, t1
    ldu.l fp, 40[t6]
    adds.l t8, t8, t1
    add.l t8, t8, 12
    ldu.l t7, 0[t8]
    ldu.l t8, 0[s5]
    subs.l s2, fp, r0
    adds.l r0, s2, t8
    st.l r0, 0[s5]
    ldu.l t8, 0[s9]
    ldu.l r0, 44[t6]
    subs.l fp, r0, t7
    adds.l t7, fp, t8
    st.l t7, 0[s9]
.L917:
    movei t1, 1024
    and t7, s0, t1
    bne t7, zero, .L918
    bra .L921
.L918:
    ldu.l t8, 11232[s1]
    add.l t7, s1, 11232
    bne t8, zero, .L919
    bra .L921
.L919:
    ldu.l t8, 148[s1]
    add.l t7, s1, 148
    bne t8, t6, .L920
    bra .L921
.L920:
    st.l zero, 0[s4]
.L921:
    ldu.l t0, 120[sp]
    ldu.l t7, 0[t0]
    ldu.l fp, 32[t6]
    ldu.l r0, 28[t6]
    ldu.l t8, 24[t6]
    ldu.l t6, 36[t6]
    bge zero, t7, .L922
    bra .L923
.L922:
    bra .L922
.L923:
    add.l s0, t7, -1
    add.l t0, s1, s0<<4
    ldu.l s4, 4472[t0]
    ldu.l s3, 4468[t0]
    movei t1, 32
    bge t7, t1, .L924
    bra .L925
.L924:
    bra .L924
.L925:
    add.l t0, s1, s0<<4
    ldu.l s0, 4476[t0]
    ldu.l s5, 4480[t0]
    slts s2, s3, t8
    smove s6, s3
    cmove.ne s6, s2, t8
    slts s2, s4, r0
    smove s7, s4
    cmove.ne s7, s2, r0
    adds.l s2, fp, t8
    adds.l t8, s0, s3
    slts fp, s2, t8
    smove s0, t8
    cmove.ne s0, fp, s2
    adds.l t8, t6, r0
    adds.l t6, s5, s4
    slts r0, t8, t6
    smove fp, t6
    cmove.ne fp, r0, t8
    slts t6, s0, s6
    slts t8, fp, s7
    subs.l r0, s0, s6
    smove s0, r0
    cmove.ne s0, t6, zero
    subs.l t6, fp, s7
    smove r0, t6
    cmove.ne r0, t8, zero
    add.l t6, s1, 4464
    add.l t6, t6, 4
    add.l t6, t6, t7<<4
    st.l s6, 0[t6]
    add.l t6, s1, 4464
    add.l t6, t6, 4
    add.l t6, t6, t7<<4
    add.l t6, t6, 4
    st.l s7, 0[t6]
    add.l t6, s1, 4464
    add.l t6, t6, 4
    add.l t6, t6, t7<<4
    add.l t6, t6, 8
    st.l s0, 0[t6]
    add.l t6, s1, 4464
    add.l t6, t6, 4
    add.l t6, t6, t7<<4
    add.l t6, t6, 12
    st.l r0, 0[t6]
    ldu.l t1, 120[sp]
    ldu.l t0, 120[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    movei a0, 1
    st.l t7, 0[t1]
.L778:
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 280
    jump lr
push_container_body:
    add.l sp, sp, -440
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove s0, a0
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    smove s2, a1
    smove s1, a2
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    add.l s3, sp, 104
    add.l s4, sp, 244
    and t6, a6, 32
    bne t6, zero, .L1121
    bra .L1025
.L1121:
    smove s9, a4
    smove s5, a5
    bra .L1114
.L1025:
    ldu.l fp, 44[s2]
    ldu.l r0, 40[s2]
    ldu.l t6, 104[s0]
    ldu.l t8, 28[t6]
    ldu.l t6, 12[t6]
    add.l s5, s0, 104
    lsl t7, t6, 1
    add.l s6, r0, t6<<1
    ldu.l t6, 4464[s0]
    adds.l s7, t7, fp
    add.l s8, s0, 4464
    bge zero, t6, .L1026
    bra .L1027
.L1026:
    bra .L1026
.L1027:
    add.l t7, t6, -1
    add.l t0, s0, t7<<4
    ldu.l s9, 4472[t0]
    ldu.l fp, 4468[t0]
    movei t1, 32
    bge t6, t1, .L1028
    bra .L1029
.L1028:
    bra .L1028
.L1029:
    add.l t0, s0, t7<<4
    ldu.l t7, 4476[t0]
    ldu.l s10, 4480[t0]
    slts r0, fp, s1
    smove t3, fp
    cmove.ne t3, r0, s1
    slts r0, s9, a3
    st.l t3, 248[sp]
    smove t3, s9
    cmove.ne t3, r0, a3
    adds.l r0, a4, s1
    adds.l t2, t7, fp
    st.l t3, 252[sp]
    st.l t2, 256[sp]
    ldu.l t0, 248[sp]
    ldu.l t1, 248[sp]
    slts t7, r0, t2
    smove fp, t2
    cmove.ne fp, t7, r0
    adds.l t7, a5, a3
    adds.l r0, s10, s9
    slts s9, t7, r0
    smove s10, r0
    cmove.ne s10, s9, t7
    slts t7, fp, t1
    ldu.l t1, 248[sp]
    slts r0, s10, t3
    subs.l s9, fp, t1
    smove fp, s9
    cmove.ne fp, t7, zero
    subs.l t7, s10, t3
    smove s9, t7
    cmove.ne s9, r0, zero
    add.l t7, s0, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    st.l t0, 0[t7]
    ldu.l t0, 252[sp]
    add.l t7, s0, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 4
    st.l t0, 0[t7]
    add.l t7, s0, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 8
    st.l fp, 0[t7]
    add.l t7, s0, 4464
    add.l t7, t7, 4
    lsl t1, t6, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 12
    st.l s9, 0[t7]
    ldu.l t6, 0[s8]
    add.l t7, t6, 1
    st.l t7, 0[s8]
    ldu.l r0, 36[s2]
    slts t7, r0, s7
    smove r0, zero
    cmove.ne r0, t7, t8
    subs.l s9, a4, r0
    ldu.l r0, 32[s2]
    slts t7, r0, s6
    smove r0, zero
    cmove.ne r0, t7, t8
    subs.l s10, a5, r0
    subs.l t2, s7, s10
    slts t7, zero, t2
    slts t8, zero, s10
    and r0, t8, t7
    movei t0, 1
    and r0, r0, t0
    st.l t2, 260[sp]
    beq r0, zero, .L1124
    bra .L1030
.L1124:
    bra .L1069
.L1030:
    ldu.l t8, 4980[s0]
    add.l t7, s0, 4980
    bge zero, t8, .L1125
    bra .L1031
.L1125:
    movei t7, 33052
    lsl t7, t7, 16
    movei t4, 40389
    adds.l t7, t7, t4
    bra .L1032
.L1031:
    add.l t0, s0, t8<<2
    ldu.l t7, 4980[t0]
.L1032:
    # .str.25 -> t8
    add.l t8, zero, 0x800110ea
    movei r0, 11
.L1033:
    add.l fp, r0, -1
    add.l t2, t8, 1
    st.l t2, 264[sp]
    ldu.b t1, 0[t8]
    movei t0, 255
    and t1, t1, t0
    movei t0, 255
    and t2, t1, t0
    st.l t1, 268[sp]
    st.l t2, 272[sp]
    xor t2, t7, t2
    smove t0, t2
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    st.l t2, 276[sp]
    mulu t2, t1
    getmd P, t2
    st.l t2, 280[sp]
    bne fp, zero, .L1126
    bra .L1034
.L1126:
    ldu.l t8, 264[sp]
    ldu.l t7, 280[sp]
    smove r0, fp
    bra .L1033
.L1034:
    add.l t2, s0, 116
    st.l t2, 288[sp]
    ldu.l t0, 280[sp]
    adds.l t2, s9, s1
    st.l t0, 116[s0]
    st.l t2, 292[sp]
    ldu.l t7, 0[s5]
    ldu.l t1, 28[t7]
    add.l t2, s0, 11196
    st.l t1, 296[sp]
    st.l t2, 300[sp]
    ldu.l t7, 11196[s0]
    add.l t2, s0, 11196
    add.l t2, t2, 4
    st.l t2, 304[sp]
    ldu.l t0, 296[sp]
    ldu.l t1, 292[sp]
    ldu.l t8, 11200[s0]
    slts r0, t7, t1
    ldu.l t1, 292[sp]
    adds.l fp, t0, t1
    slts t2, t7, fp
    se t2, t2, zero
    movei t1, 1
    smove fp, t2
    cmove.ne fp, r0, t1
    slts r0, t8, a3
    smove t3, r0
    cmove.ne t3, fp, t1
    st.l t2, 308[sp]
    adds.l t2, s10, a3
    slts r0, t8, t2
    se r0, r0, zero
    smove t0, t3
    smove fp, r0
    cmove.ne fp, t3, t1
    st.l t3, 312[sp]
    st.l t2, 316[sp]
    beq fp, zero, .L1035
    movei r0, 0
    bra .L1042
.L1035:
    movei t0, -1
    bge t0, t6, .L1036
    bra .L1037
.L1036:
    bra .L1036
.L1037:
    add.l t0, s0, t6<<4
    ldu.l t2, 4472[t0]
    ldu.l fp, 4468[t0]
    st.l t2, 320[sp]
    ldu.l t2, 4476[t0]
    st.l t2, 324[sp]
    ldu.l t6, 4480[t0]
    slts r0, t7, fp
    adds.l t2, t2, fp
    smove t0, t2
    slts fp, t7, t2
    se fp, fp, zero
    movei t1, 1
    smove t7, fp
    cmove.ne t7, r0, t1
    st.l t2, 328[sp]
    ldu.l t1, 320[sp]
    slts r0, t8, t1
    movei t1, 1
    smove fp, r0
    cmove.ne fp, t7, t1
    ldu.l t1, 320[sp]
    adds.l t7, t6, t1
    slts t6, t8, t7
    se t6, t6, zero
    movei t1, 1
    smove t7, t6
    cmove.ne t7, fp, t1
    beq t7, zero, .L1038
    movei r0, 0
    bra .L1042
.L1038:
    ldu.l t7, 4332[s0]
    add.l t6, s0, 148
.L1039:
    add.l t8, t7, -1
    bne t7, zero, .L1040
    movei r0, 0
    bra .L1042
.L1040:
    ldu.l r0, 0[t6]
    lsl t1, t8, 2
    add.l t0, s0, t8<<2
    ldu.l fp, 4336[t0]
    bne fp, r0, .L1041
    movei r0, 1
    bra .L1042
.L1041:
    smove r0, fp
    ldu.l fp, 0[fp]
    bne fp, zero, .L1132
    smove t7, t8
    bra .L1039
.L1132:
    movei r0, 0
.L1042:
    ldu.l t1, 280[sp]
    ldu.l t7, 112[s0]
    add.l t6, s0, 112
    bne t7, t1, .L1133
    bra .L1043
.L1133:
    bra .L1044
.L1043:
    add.l t7, s0, 140
    movei t0, 1
    st.l t0, 140[s0]
.L1044:
    beq r0, zero, .L1134
    bra .L1045
.L1134:
    bra .L1047
.L1045:
    ldu.l fp, 11228[s0]
    add.l t7, s0, 11228
    bne fp, zero, .L1135
    bra .L1046
.L1135:
    bra .L1047
.L1046:
    ldu.l t0, 280[sp]
    add.l t7, s0, 108
    st.l t0, 108[s0]
.L1047:
    ldu.l t1, 280[sp]
    bne t7, t1, .L1136
    bra .L1048
.L1136:
    bra .L1052
.L1048:
    ldu.l t8, 11232[s0]
    se t7, t8, zero
    or t8, r0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L1049
    bra .L1050
.L1049:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[s0]
.L1050:
    ldu.l t8, 11228[s0]
    add.l t7, s0, 11228
    bne t8, zero, .L1138
    bra .L1051
.L1138:
    bra .L1052
.L1051:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[s0]
.L1052:
    ldu.l t1, 280[sp]
    ldu.l t8, 108[s0]
    add.l t7, s0, 108
    bne t8, t1, .L1139
    bra .L1053
.L1139:
    bra .L1057
.L1053:
    ldu.l fp, 11232[s0]
    add.l t8, s0, 11232
    bne fp, zero, .L1054
    bra .L1055
.L1054:
    ldu.l t0, 280[sp]
    add.l t8, s0, 140
    st.l t0, 0[t6]
    movei t0, 1
    st.l t0, 140[s0]
    bra .L1057
.L1055:
    beq r0, zero, .L1056
    bra .L1057
.L1056:
    st.l zero, 0[t7]
.L1057:
    ldu.l t1, 280[sp]
    ldu.l t7, 0[t6]
    bne t7, t1, .L1142
    bra .L1058
.L1142:
    bra .L1060
.L1058:
    ldu.l t7, 11228[s0]
    add.l t6, s0, 11228
    movei t1, 1
    bne t7, t1, .L1143
    bra .L1059
.L1143:
    bra .L1060
.L1059:
    ldu.l t7, 11216[s0]
    mulu t7, s7
    getmd P, t6
    div t6, s10
    getmd Q, t7
    ldu.l t8, 52[s2]
    adds.l r0, t8, t7
    st.l r0, 52[s2]
.L1060:
    add.l t2, s2, 48
    add.l t2, t2, 4
    st.l t2, 336[sp]
    ldu.l t1, 260[sp]
    ldu.l t0, 260[sp]
    ldu.l t6, 52[s2]
    slts t7, zero, t6
    smove t8, zero
    cmove.ne t8, t7, t6
    slts t6, t0, t8
    smove t7, t8
    cmove.ne t7, t6, t1
    add.l t2, s0, 8
    st.l t7, 52[s2]
    st.l t2, 340[sp]
    ldu.l a1, 292[sp]
    ldu.l t6, 8[s0]
    smove a0, s0
    smove a2, a3
    ldu.l a3, 296[sp]
    smove a4, s10
    movei a5, 12
    callr lr, t6
    ldu.l t6, 0[s5]
    ldu.l t6, 32[t6]
    mulu s10, s10
    getmd P, t7
    div t7, s7
    getmd Q, t8
    ldu.l t0, 336[sp]
    slts t7, t8, t6
    smove r0, t8
    cmove.ne r0, t7, t6
    ldu.l t6, 0[t0]
    subs.l t7, s10, r0
    mulu t7, t6
    getmd P, t8
    ldu.l t1, 260[sp]
    div t8, t1
    getmd Q, t6
    ldu.l a1, 292[sp]
    ldu.l t0, 340[sp]
    adds.l a2, t6, a3
    ldu.l a3, 296[sp]
    ldu.l t6, 0[t0]
    smove a0, s0
    smove a4, r0
    movei a5, 13
    callr lr, t6
    ldu.l t0, 300[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 304[sp]
    ldu.l t7, 0[t0]
    ldu.l t0, 292[sp]
    slts t8, t6, s1
    slts r0, t6, t0
    ldu.l t0, 316[sp]
    se r0, r0, zero
    movei t1, 1
    smove fp, r0
    cmove.ne fp, t8, t1
    slts t8, t7, a3
    smove r0, t8
    cmove.ne r0, fp, t1
    slts t8, t7, t0
    se t8, t8, zero
    smove fp, t8
    cmove.ne fp, r0, t1
    beq fp, zero, .L1061
    bra .L1070
.L1061:
    ldu.l t8, 0[s8]
    bge zero, t8, .L1062
    bra .L1063
.L1062:
    bra .L1062
.L1063:
    add.l r0, t8, -1
    add.l t0, s0, r0<<4
    ldu.l t2, 4476[t0]
    ldu.l s7, 4472[t0]
    ldu.l fp, 4468[t0]
    st.l t2, 344[sp]
    ldu.l r0, 4480[t0]
    slts t8, t6, fp
    adds.l t2, t2, fp
    smove t0, t2
    slts fp, t6, t2
    se fp, fp, zero
    movei t1, 1
    smove t6, fp
    cmove.ne t6, t8, t1
    slts t8, t7, s7
    smove fp, t8
    cmove.ne fp, t6, t1
    adds.l t6, r0, s7
    slts t8, t7, t6
    se t8, t8, zero
    smove t6, t8
    cmove.ne t6, fp, t1
    st.l t2, 348[sp]
    beq t6, zero, .L1064
    bra .L1070
.L1064:
    ldu.l t7, 4332[s0]
    add.l t6, s0, 148
.L1065:
    add.l t8, t7, -1
    bne t7, zero, .L1066
    bra .L1070
.L1066:
    ldu.l r0, 0[t6]
    lsl t1, t8, 2
    add.l t0, s0, t8<<2
    ldu.l fp, 4336[t0]
    bne fp, r0, .L1067
    bra .L1068
.L1067:
    smove r0, fp
    ldu.l fp, 0[fp]
    bne fp, zero, .L1149
    smove t7, t8
    bra .L1065
.L1149:
    bra .L1070
.L1068:
    add.l r0, s0, 156
    st.l s2, 156[s0]
    bra .L1070
.L1069:
    st.l zero, 52[s2]
.L1070:
    subs.l s7, s6, s9
    slts t6, zero, s7
    slts t7, zero, s9
    and t8, t7, t6
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L1150
    bra .L1071
.L1150:
    bra .L1110
.L1071:
    ldu.l t7, 4980[s0]
    add.l t6, s0, 4980
    bge zero, t7, .L1151
    bra .L1072
.L1151:
    movei t6, 33052
    lsl t6, t6, 16
    movei t4, 40389
    adds.l t6, t6, t4
    bra .L1073
.L1072:
    add.l t0, s0, t7<<2
    ldu.l t6, 4980[t0]
.L1073:
    # .str.26 -> t7
    add.l t7, zero, 0x800110f6
    movei t8, 11
.L1074:
    ldu.b t1, 0[t7]
    add.l r0, t8, -1
    add.l fp, t7, 1
    movei t0, 255
    and t1, t1, t0
    movei t0, 255
    and t2, t1, t0
    st.l t1, 352[sp]
    st.l t2, 356[sp]
    xor t2, t6, t2
    smove t0, t2
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    st.l t2, 360[sp]
    mulu t2, t1
    getmd P, t2
    st.l t2, 364[sp]
    bne r0, zero, .L1152
    bra .L1075
.L1152:
    ldu.l t6, 364[sp]
    smove t7, fp
    smove t8, r0
    bra .L1074
.L1075:
    add.l t2, s0, 116
    st.l t2, 372[sp]
    ldu.l t0, 364[sp]
    adds.l t2, s10, a3
    st.l t0, 116[s0]
    st.l t2, 376[sp]
    ldu.l t6, 0[s5]
    ldu.l t1, 28[t6]
    add.l t2, s0, 11196
    st.l t1, 380[sp]
    st.l t2, 384[sp]
    ldu.l t6, 11196[s0]
    add.l t2, s0, 11196
    add.l t2, t2, 4
    st.l t2, 388[sp]
    ldu.l t7, 11200[s0]
    slts t8, t6, s1
    adds.l t2, s9, s1
    st.l t2, 392[sp]
    ldu.l t0, 380[sp]
    slts r0, t6, t2
    se r0, r0, zero
    movei t1, 1
    smove fp, r0
    cmove.ne fp, t8, t1
    ldu.l t1, 376[sp]
    slts t8, t7, t1
    movei t1, 1
    smove r0, t8
    cmove.ne r0, fp, t1
    ldu.l t1, 376[sp]
    adds.l t8, t0, t1
    slts fp, t7, t8
    se fp, fp, zero
    movei t1, 1
    smove t8, fp
    cmove.ne t8, r0, t1
    beq t8, zero, .L1076
    movei r0, 0
    bra .L1083
.L1076:
    ldu.l t8, 0[s8]
    bge zero, t8, .L1077
    bra .L1078
.L1077:
    bra .L1077
.L1078:
    add.l r0, t8, -1
    add.l t0, s0, r0<<4
    ldu.l t2, 4472[t0]
    ldu.l fp, 4468[t0]
    st.l t2, 396[sp]
    ldu.l t2, 4476[t0]
    st.l t2, 400[sp]
    ldu.l r0, 4480[t0]
    slts t8, t6, fp
    adds.l t2, t2, fp
    smove t0, t2
    slts fp, t6, t2
    se fp, fp, zero
    movei t1, 1
    smove t6, fp
    cmove.ne t6, t8, t1
    st.l t2, 404[sp]
    ldu.l t1, 396[sp]
    slts t8, t7, t1
    movei t1, 1
    smove fp, t8
    cmove.ne fp, t6, t1
    ldu.l t1, 396[sp]
    adds.l t6, r0, t1
    slts t8, t7, t6
    se t8, t8, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, fp, t1
    beq t6, zero, .L1079
    movei r0, 0
    bra .L1083
.L1079:
    ldu.l t7, 4332[s0]
    add.l t6, s0, 148
.L1080:
    add.l t8, t7, -1
    bne t7, zero, .L1081
    movei r0, 0
    bra .L1083
.L1081:
    ldu.l r0, 0[t6]
    lsl t1, t8, 2
    add.l t0, s0, t8<<2
    ldu.l fp, 4336[t0]
    bne fp, r0, .L1082
    movei r0, 1
    bra .L1083
.L1082:
    smove r0, fp
    ldu.l fp, 0[fp]
    bne fp, zero, .L1158
    smove t7, t8
    bra .L1080
.L1158:
    movei r0, 0
.L1083:
    ldu.l t1, 364[sp]
    ldu.l t7, 112[s0]
    add.l t6, s0, 112
    bne t7, t1, .L1159
    bra .L1084
.L1159:
    bra .L1085
.L1084:
    add.l t7, s0, 140
    movei t0, 1
    st.l t0, 140[s0]
.L1085:
    beq r0, zero, .L1160
    bra .L1086
.L1160:
    bra .L1088
.L1086:
    ldu.l fp, 11228[s0]
    add.l t7, s0, 11228
    bne fp, zero, .L1161
    bra .L1087
.L1161:
    bra .L1088
.L1087:
    ldu.l t0, 364[sp]
    add.l t7, s0, 108
    st.l t0, 108[s0]
.L1088:
    ldu.l t1, 364[sp]
    bne t7, t1, .L1162
    bra .L1089
.L1162:
    bra .L1093
.L1089:
    ldu.l t8, 11232[s0]
    se t7, t8, zero
    or t8, r0, t7
    movei t0, 1
    and t8, t8, t0
    beq t8, zero, .L1090
    bra .L1091
.L1090:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[s0]
.L1091:
    ldu.l t8, 11228[s0]
    add.l t7, s0, 11228
    bne t8, zero, .L1164
    bra .L1092
.L1164:
    bra .L1093
.L1092:
    movei t0, 1
    st.l zero, 0[t6]
    st.l t0, 140[s0]
.L1093:
    ldu.l t1, 364[sp]
    ldu.l t8, 108[s0]
    add.l t7, s0, 108
    bne t8, t1, .L1165
    bra .L1094
.L1165:
    bra .L1098
.L1094:
    ldu.l fp, 11232[s0]
    add.l t8, s0, 11232
    bne fp, zero, .L1095
    bra .L1096
.L1095:
    ldu.l t0, 364[sp]
    add.l t8, s0, 140
    st.l t0, 0[t6]
    movei t0, 1
    st.l t0, 140[s0]
    bra .L1098
.L1096:
    beq r0, zero, .L1097
    bra .L1098
.L1097:
    st.l zero, 0[t7]
.L1098:
    ldu.l t1, 364[sp]
    ldu.l t7, 0[t6]
    bne t7, t1, .L1168
    bra .L1099
.L1168:
    bra .L1101
.L1099:
    ldu.l t7, 11228[s0]
    add.l t6, s0, 11228
    movei t1, 1
    bne t7, t1, .L1169
    bra .L1100
.L1169:
    bra .L1101
.L1100:
    ldu.l t7, 11212[s0]
    mulu t7, s6
    getmd P, t6
    div t6, s9
    getmd Q, t7
    ldu.l t8, 48[s2]
    adds.l r0, t8, t7
    st.l r0, 48[s2]
.L1101:
    add.l t2, s2, 48
    st.l t2, 412[sp]
    ldu.l t6, 48[s2]
    slts t7, zero, t6
    smove t8, zero
    cmove.ne t8, t7, t6
    slts t6, s7, t8
    smove t7, t8
    cmove.ne t7, t6, s7
    add.l t2, s0, 8
    st.l t7, 48[s2]
    st.l t2, 416[sp]
    ldu.l a4, 380[sp]
    ldu.l a2, 376[sp]
    ldu.l t6, 8[s0]
    smove a0, s0
    smove a1, s1
    smove a3, s9
    movei a5, 12
    callr lr, t6
    ldu.l t6, 0[s5]
    ldu.l t6, 32[t6]
    mulu s9, s9
    getmd P, t7
    div t7, s6
    getmd Q, t8
    ldu.l t0, 412[sp]
    slts t7, t8, t6
    smove r0, t8
    cmove.ne r0, t7, t6
    ldu.l t6, 0[t0]
    subs.l t7, s9, r0
    mulu t7, t6
    getmd P, t8
    div t8, s7
    getmd Q, t6
    ldu.l a4, 380[sp]
    ldu.l a2, 376[sp]
    ldu.l t0, 416[sp]
    adds.l a1, t6, s1
    ldu.l t6, 0[t0]
    smove a0, s0
    smove a3, r0
    movei a5, 13
    callr lr, t6
    ldu.l t0, 384[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 388[sp]
    ldu.l t7, 0[t0]
    ldu.l t0, 392[sp]
    slts t8, t6, s1
    slts r0, t6, t0
    ldu.l t0, 376[sp]
    se r0, r0, zero
    movei t1, 1
    smove fp, r0
    cmove.ne fp, t8, t1
    slts t8, t7, a3
    smove r0, t8
    cmove.ne r0, fp, t1
    slts t8, t7, t0
    se t8, t8, zero
    smove fp, t8
    cmove.ne fp, r0, t1
    beq fp, zero, .L1102
    bra .L1111
.L1102:
    ldu.l t8, 0[s8]
    bge zero, t8, .L1103
    bra .L1104
.L1103:
    bra .L1103
.L1104:
    add.l r0, t8, -1
    add.l t0, s0, r0<<4
    ldu.l r0, 4480[t0]
    ldu.l s6, 4476[t0]
    ldu.l s5, 4472[t0]
    ldu.l fp, 4468[t0]
    slts t8, t6, fp
    adds.l s7, s6, fp
    slts fp, t6, s7
    se fp, fp, zero
    movei t1, 1
    smove t6, fp
    cmove.ne t6, t8, t1
    slts t8, t7, s5
    smove fp, t8
    cmove.ne fp, t6, t1
    adds.l t6, r0, s5
    slts t8, t7, t6
    se t8, t8, zero
    smove t6, t8
    cmove.ne t6, fp, t1
    beq t6, zero, .L1105
    bra .L1111
.L1105:
    ldu.l t7, 4332[s0]
    add.l t6, s0, 148
.L1106:
    add.l t8, t7, -1
    bne t7, zero, .L1107
    bra .L1111
.L1107:
    ldu.l r0, 0[t6]
    lsl t1, t8, 2
    add.l t0, s0, t8<<2
    ldu.l fp, 4336[t0]
    bne fp, r0, .L1108
    bra .L1109
.L1108:
    smove r0, fp
    ldu.l fp, 0[fp]
    bne fp, zero, .L1175
    smove t7, t8
    bra .L1106
.L1175:
    bra .L1111
.L1109:
    add.l r0, s0, 156
    st.l s2, 156[s0]
    bra .L1111
.L1110:
    st.l zero, 48[s2]
.L1111:
    ldu.l t6, 0[s8]
    bge zero, t6, .L1112
    bra .L1113
.L1112:
    bra .L1112
.L1113:
    add.l t7, t6, -1
    smove s5, s10
    st.l t7, 0[s8]
.L1114:
    ldu.l t7, 104[s0]
    ldu.l s6, 12[t7]
    adds.l s7, s6, s1
    movei t1, -2
    mulu s6, t1
    getmd P, s8
    ldu.l t1, 48[s2]
    adds.l s10, s8, s9
    st.l t1, 420[sp]
    ldu.l t1, 52[s2]
    smove t2, s4
    st.l t1, 424[sp]
    st.l s3, 428[sp]
    st.l s4, 432[sp]
    st.l zero, 0[s4]
    ldu.l t6, 428[sp]
    movei t7, 140
.L1115:
    add.l t8, t7, -1
    add.l r0, t6, 1
    st.b zero, 0[t6]
    bne t8, zero, .L1177
    bra .L1116
.L1177:
    smove t6, r0
    smove t7, t8
    bra .L1115
.L1116:
    ldu.l t1, 420[sp]
    adds.l fp, s6, a3
    adds.l t6, s8, s5
    subs.l t7, s7, t1
    ldu.l t1, 424[sp]
    subs.l t8, fp, t1
    smove r0, s3
    st.l t7, 0[s3]
    st.l t8, 4[s3]
    st.l s10, 8[s3]
    st.l t6, 12[s3]
    add.l t6, s3, 48
    smove t7, t6
    movei t4, 65280
    lsl t4, t4, 16
    movei t5, 0
    st.l t4, 96[sp]
    movei t4, 65280
    lsl t4, t4, 16
    st.l t4, 100[sp]
    ldu.q t0, 96[sp]
    st.q t0, 48[s3]
    ldu.l t6, 5112[s0]
    add.l s3, s0, 5112
    movei t1, 16
    bge t6, t1, .L1117
    bra .L1118
.L1117:
    bra .L1117
.L1118:
    add.l t7, s0, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    ldu.l t1, 428[sp]
    smove a0, t7
    smove t0, t7
    movei t2, 140
.L1179:
    beq t2, zero, .L1180
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L1179
.L1180:
    ldu.l t6, 0[s3]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    add.l t7, s0, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 56
    smove t8, t7
    ldu.l t7, 432[sp]
    smove r0, t8
    movei fp, 4
.L1119:
    ldu.b s4, 0[t7]
    add.l t8, fp, -1
    add.l s3, t7, 1
    movei t0, 255
    and s4, s4, t0
    add.l s6, r0, 1
    st.b s4, 0[r0]
    bne t8, zero, .L1181
    bra .L1120
.L1181:
    smove t7, s3
    smove r0, s6
    smove fp, t8
    bra .L1119
.L1120:
    add.l s4, s0, 5112
    add.l s4, s4, 4
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l s4, s4, t1
    add.l s4, s4, 120
    movei t0, 1
    add.l t7, s0, 5112
    add.l t7, t7, 4
    st.l t0, 0[s4]
    movei t0, 140
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 32
    add.l t8, s0, 5112
    add.l t8, t8, 4
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 136
    ldu.l r0, 0[t8]
    add.l t8, s0, 5112
    add.l t8, t8, 4
    mulu t6, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 128
    ldu.l fp, 0[t8]
    smove t8, t7
    move t7, fp
    lsl fp, t7, 32
    move t7, r0
    or r0, fp, t7
    add.l t7, s0, 5112
    add.l t7, t7, 4
    st.q r0, 0[t8]
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 40
    add.l t7, t7, 4
    st.l zero, 0[t7]
    add.l t7, s0, 5112
    add.l t7, t7, 4
    mulu t6, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 124
    st.l zero, 0[t7]
    st.l s1, 24[s2]
    st.l a3, 28[s2]
    st.l s9, 32[s2]
    st.l s5, 36[s2]
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 440
    jump lr
mu_end_window:
    add.l sp, sp, -16
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    ldu.l t7, 4464[a0]
    add.l t6, a0, 4464
    bge zero, t7, .L1185
    bra .L1186
.L1185:
    bra .L1185
.L1186:
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.l t8, 4332[a0]
    add.l t7, a0, 4332
    bge zero, t8, .L1187
    bra .L1188
.L1187:
    bra .L1187
.L1188:
    ldu.l fp, 292[a0]
    add.l t0, a0, t8<<2
    ldu.l r0, 4332[t0]
    add.l t8, a0, 292
    add.l s0, a0, 292
    add.l s0, s0, 4
    adds.l s0, s0, fp
    movei t1, 3892
    bge fp, t1, .L1189
    bra .L1190
.L1189:
    bra .L1189
.L1190:
    movei t0, 1
    st.l t0, 0[s0]
    movei t0, 12
    st.l t0, 4[s0]
    ldu.l fp, 0[t8]
    add.l s1, fp, 12
    add.l fp, r0, 4
    st.l s1, 0[t8]
    smove s1, fp
    st.l zero, 8[s0]
    st.l s0, 4[r0]
    ldu.l r0, 0[r0]
    ldu.l fp, 0[t8]
    add.l t8, a0, 292
    add.l t8, t8, 4
    smove t1, fp
    adds.l t8, t8, fp
    add.l fp, r0, 8
    st.l t8, 8[r0]
    ldu.l t8, 0[t6]
    bge zero, t8, .L1191
    bra .L1192
.L1191:
    bra .L1191
.L1192:
    add.l r0, t8, -1
    st.l r0, 0[t6]
    ldu.l t6, 0[t7]
    bge zero, t6, .L1193
    bra .L1194
.L1193:
    bra .L1193
.L1194:
    ldu.l r0, 5112[a0]
    add.l t0, a0, t6<<2
    ldu.l t8, 4332[t0]
    add.l t6, a0, 5112
    add.l fp, r0, -1
    add.l r0, a0, 5112
    add.l r0, r0, 4
    movei t0, 140
    mulu fp, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 48
    ldu.l s0, 0[r0]
    add.l r0, a0, 5112
    add.l r0, r0, 4
    mulu fp, t0
    getmd P, t1
    adds.l r0, r0, t1
    ldu.l s1, 0[r0]
    subs.l r0, s0, s1
    st.l r0, 40[t8]
    add.l r0, a0, 5112
    add.l r0, r0, 4
    mulu fp, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 48
    add.l r0, r0, 4
    ldu.l s0, 0[r0]
    add.l r0, a0, 5112
    add.l r0, r0, 4
    mulu fp, t0
    getmd P, t1
    adds.l r0, r0, t1
    add.l r0, r0, 4
    ldu.l fp, 0[r0]
    subs.l r0, s0, fp
    add.l fp, t8, 40
    add.l fp, fp, 4
    st.l r0, 44[t8]
    ldu.l t8, 0[t7]
    add.l r0, t8, -1
    st.l r0, 0[t7]
    ldu.l t7, 5112[a0]
    bge zero, t7, .L1195
    bra .L1196
.L1195:
    bra .L1195
.L1196:
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.l t7, 4980[a0]
    add.l t6, a0, 4980
    bge zero, t7, .L1197
    bra .L1198
.L1197:
    bra .L1197
.L1198:
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 16
    jump lr
mu_begin_panel_ex:
    add.l sp, sp, -104
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    smove s1, a0
    smove s0, a2
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    st.q s8, 72[sp]
    add.l s2, sp, 88
    movei t6, 0
.L1209:
    smove t1, t6
    adds.l t0, a1, t6
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    add.l r0, t6, 1
    bne t8, zero, .L1239
    bra .L1210
.L1239:
    smove t6, r0
    bra .L1209
.L1210:
    ldu.l t8, 4980[s1]
    add.l t7, s1, 4980
    movei t1, 32
    bge t8, t1, .L1211
    bra .L1212
.L1211:
    bra .L1211
.L1212:
    bge zero, t8, .L1241
    bra .L1213
.L1241:
    movei r0, 33052
    lsl r0, r0, 16
    movei t4, 40389
    adds.l r0, r0, t4
    bra .L1214
.L1213:
    add.l r0, t8, -1
    lsl t1, r0, 2
    add.l t0, s1, r0<<2
    ldu.l r0, 4984[t0]
.L1214:
    bne t6, zero, .L1242
    bra .L1216
.L1242:
    smove fp, r0
    smove s3, a1
    smove s4, t6
.L1215:
    ldu.b s6, 0[s3]
    add.l t6, s4, -1
    add.l s5, s3, 1
    movei t0, 255
    and s6, s6, t0
    and s7, s6, t0
    xor s6, fp, s7
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s6, t1
    getmd P, s7
    bne t6, zero, .L1243
    smove r0, s7
    bra .L1216
.L1243:
    smove fp, s7
    smove s3, s5
    smove s4, t6
    bra .L1215
.L1216:
    add.l fp, s1, 4980
    add.l fp, fp, 4
    add.l fp, fp, t8<<2
    st.l r0, 116[s1]
    st.l r0, 0[fp]
    ldu.l t8, 0[t7]
    add.l r0, t8, 1
    st.l r0, 0[t7]
    ldu.l t7, 116[s1]
    movei t6, 0
.L1217:
    lsl t1, t6, 3
    add.l t0, s1, t6<<3
    ldu.l r0, 7356[t0]
    bne r0, t7, .L1218
    bra .L1219
.L1218:
    add.l t8, t6, 1
    movei t1, 48
    bne t8, t1, .L1245
    movei t6, -1
    bra .L1219
.L1245:
    smove t6, t8
    bra .L1217
.L1219:
    movei t0, -1
    bge t0, t6, .L1246
    bra .L1220
.L1246:
    bra .L1222
.L1220:
    add.l t8, s1, 7740
    add.l t8, t8, t6<<6
    add.l t0, s1, t6<<6
    ldu.l fp, 7800[t0]
    sen r0, fp, zero
    movei t1, 2048
    and fp, s0, t1
    se s3, fp, zero
    or fp, s3, r0
    movei t0, 1
    and fp, fp, t0
    beq fp, zero, .L1247
    bra .L1221
.L1247:
    smove t6, t8
    bra .L1230
.L1221:
    ldu.l fp, 144[s1]
    add.l r0, s1, 7356
    lsl t1, t6, 3
    add.l r0, r0, t6<<3
    add.l r0, r0, 4
    smove t6, t8
    st.l fp, 0[r0]
    bra .L1230
.L1222:
    movei t1, 2048
    and t6, s0, t1
    bne t6, zero, .L1248
    bra .L1223
.L1248:
    movei t6, 0
    bra .L1230
.L1223:
    ldu.l r0, 144[s1]
    smove t6, r0
    movei fp, -1
    movei s3, 0
.L1224:
    add.l t0, s1, s3<<3
    ldu.l s5, 7360[t0]
    slts s4, s5, t6
    smove s6, fp
    cmove.ne s6, s4, s3
    smove s7, t6
    cmove.ne s7, s4, s5
    add.l s4, s3, 1
    movei t1, 48
    bne s4, t1, .L1249
    bra .L1225
.L1249:
    smove t6, s7
    smove fp, s6
    smove s3, s4
    bra .L1224
.L1225:
    movei t0, -1
    bge t0, s6, .L1226
    bra .L1227
.L1226:
    bra .L1226
.L1227:
    add.l t6, s1, 7356
    add.l t6, t6, s6<<3
    st.l t7, 0[t6]
    add.l t6, s1, 7356
    add.l t6, t6, s6<<3
    add.l t6, t6, 4
    st.l r0, 0[t6]
    add.l t6, s1, 7740
    lsl t1, s6, 6
    add.l t6, t6, s6<<6
    smove t7, t6
    movei r0, 64
.L1228:
    add.l fp, r0, -1
    add.l s3, t7, 1
    st.b zero, 0[t7]
    bne fp, zero, .L1251
    bra .L1229
.L1251:
    smove t7, s3
    smove r0, fp
    bra .L1228
.L1229:
    add.l s4, s1, 7740
    add.l s4, s4, s6<<6
    add.l s4, s4, 60
    movei t0, 1
    st.l t0, 0[s4]
    ldu.l r0, 136[s1]
    add.l fp, r0, 1
    add.l t7, s1, 7740
    add.l t7, t7, s6<<6
    add.l t7, t7, 56
    st.l fp, 136[s1]
    st.l fp, 0[t7]
.L1230:
    add.l s3, t6, 8
    smove s4, s2
    smove a0, s2
    smove a1, s1
    call lr, mu_layout_next
    smove a0, s3
    smove t0, s3
    smove t1, s4
    movei t2, 16
.L1252:
    beq t2, zero, .L1253
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L1252
.L1253:
    and t7, s0, 8
    bne t7, zero, .L1254
    bra .L1231
.L1254:
    bra .L1232
.L1231:
    ldu.l a4, 20[t6]
    ldu.l a3, 16[t6]
    ldu.l a2, 12[t6]
    ldu.l a1, 0[s3]
    ldu.l t8, 8[s1]
    add.l t7, t6, 8
    add.l t7, t7, 12
    smove t1, t8
    smove a0, s1
    movei a5, 5
    callr lr, t8
.L1232:
    ldu.l t8, 4332[s1]
    add.l t7, s1, 4332
    movei t1, 32
    bge t8, t1, .L1233
    bra .L1234
.L1233:
    bra .L1233
.L1234:
    add.l r0, s1, 4332
    add.l r0, r0, 4
    lsl t1, t8, 2
    add.l r0, r0, t8<<2
    st.l t6, 0[r0]
    add.l r0, t8, 1
    st.l r0, 0[t7]
    ldu.l a5, 20[t6]
    ldu.l a4, 16[t6]
    ldu.l a3, 12[t6]
    ldu.l a2, 0[s3]
    smove a0, s1
    smove a1, t6
    smove a6, s0
    call lr, push_container_body
    ldu.l s0, 4464[s1]
    ldu.l fp, 32[t6]
    ldu.l r0, 28[t6]
    ldu.l t8, 24[t6]
    ldu.l t6, 36[t6]
    add.l t7, s1, 4464
    bge zero, s0, .L1235
    bra .L1236
.L1235:
    bra .L1235
.L1236:
    add.l s2, s0, -1
    add.l t0, s1, s2<<4
    ldu.l s5, 4472[t0]
    ldu.l s4, 4468[t0]
    movei t1, 32
    bge s0, t1, .L1237
    bra .L1238
.L1237:
    bra .L1237
.L1238:
    add.l t0, s1, s2<<4
    ldu.l s2, 4476[t0]
    ldu.l s6, 4480[t0]
    slts s3, s4, t8
    smove s7, s4
    cmove.ne s7, s3, t8
    slts s3, s5, r0
    smove s8, s5
    cmove.ne s8, s3, r0
    adds.l s3, fp, t8
    adds.l t8, s2, s4
    slts fp, s3, t8
    smove s2, t8
    cmove.ne s2, fp, s3
    adds.l t8, t6, r0
    adds.l t6, s6, s5
    slts r0, t8, t6
    smove fp, t6
    cmove.ne fp, r0, t8
    slts t6, s2, s7
    slts t8, fp, s8
    subs.l r0, s2, s7
    smove s2, r0
    cmove.ne s2, t6, zero
    subs.l t6, fp, s8
    smove r0, t6
    cmove.ne r0, t8, zero
    add.l t6, s1, 4464
    add.l t6, t6, 4
    add.l t6, t6, s0<<4
    st.l s7, 0[t6]
    add.l t6, s1, 4464
    add.l t6, t6, 4
    add.l t6, t6, s0<<4
    add.l t6, t6, 4
    st.l s8, 0[t6]
    add.l t6, s1, 4464
    add.l t6, t6, 4
    add.l t6, t6, s0<<4
    add.l t6, t6, 8
    st.l s2, 0[t6]
    add.l t6, s1, 4464
    add.l t6, t6, 4
    add.l t6, t6, s0<<4
    add.l t6, t6, 12
    st.l r0, 0[t6]
    ldu.l t6, 0[t7]
    add.l t8, t6, 1
    st.l t8, 0[t7]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 104
    jump lr
main:
    add.l sp, sp, -152
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    add.l s0, sp, 72
    add.l s1, sp, 76
    add.l s2, sp, 92
    add.l s3, sp, 108
    add.l s4, sp, 112
    add.l s5, sp, 116
    # twidth -> t0
    add.l t0, zero, 0xf350
    # ctx -> t1
    add.l t1, zero, 0x80011104
    st.l t0, 0[t1]
    # theight -> t0
    add.l t0, zero, 0xf380
    # ctx + 4 -> t1
    add.l t1, zero, 0x80011108
    # ctx -> t7
    add.l t7, zero, 0x80011104
    movei t6, 11276
    st.l t0, 0[t1]
.L1261:
    add.l t8, t6, -1
    add.l r0, t7, 1
    st.b zero, 0[t7]
    bne t8, zero, .L1305
    bra .L1262
.L1305:
    smove t7, r0
    smove t6, t8
    bra .L1261
.L1262:
    # draw_frame -> t0
    add.l t0, zero, 0x1b8
    # ctx + 8 -> t1
    add.l t1, zero, 0x8001110c
    st.l t0, 0[t1]
    # ctx + 12 -> t0
    add.l t0, zero, 0x80011110
    # default_style -> t1
    add.l t1, zero, 0x80011068
    movei t2, 92
.L1306:
    beq t2, zero, .L1307
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L1306
.L1307:
    # ctx + 12 -> t0
    add.l t0, zero, 0x80011110
    # ctx + 104 -> t1
    add.l t1, zero, 0x8001116c
    st.l t0, 0[t1]
    # ctx -> t0
    add.l t0, zero, 0x80011104
    ldu.l t6, 0[t0]
    se t7, t6, zero
    # ctx + 4 -> t0
    add.l t0, zero, 0x80011108
    ldu.l t6, 0[t0]
    se t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L1308
    bra .L1263
.L1308:
    bra .L1264
.L1263:
    bra .L1263
.L1264:
    # ctx + 292 -> t1
    add.l t1, zero, 0x80011228
    st.l zero, 0[t1]
    # ctx + 4200 -> t1
    add.l t1, zero, 0x8001216c
    st.l zero, 0[t1]
    # ctx + 156 -> t1
    add.l t1, zero, 0x800111a0
    # ctx + 152 -> t0
    add.l t0, zero, 0x8001119c
    st.l zero, 0[t1]
    ldu.l t6, 0[t0]
    # ctx + 148 -> t1
    add.l t1, zero, 0x80011198
    st.l t6, 0[t1]
    st.l zero, 0[t0]
    # ctx + 11196 -> t0
    add.l t0, zero, 0x80013cc0
    ldu.l t6, 0[t0]
    # ctx + 11204 -> t0
    add.l t0, zero, 0x80013cc8
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    # ctx + 11212 -> t1
    add.l t1, zero, 0x80013cd0
    # ctx + 11200 -> t0
    add.l t0, zero, 0x80013cc4
    st.l t8, 0[t1]
    ldu.l t6, 0[t0]
    # ctx + 11208 -> t0
    add.l t0, zero, 0x80013ccc
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    # ctx + 11216 -> t1
    add.l t1, zero, 0x80013cd4
    # ctx + 144 -> t0
    add.l t0, zero, 0x80011194
    st.l t8, 0[t1]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    st.l t7, 0[t0]
    # ctx + 5112 -> t0
    add.l t0, zero, 0x800124fc
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    # ctx -> t6
    add.l t6, zero, 0x80011104
    add.l t6, t6, 5112
    add.l t6, t6, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 120
    movei t0, 1
    st.l t0, 0[t6]
    # ctx -> t6
    add.l t6, zero, 0x80011104
    add.l t6, t6, 5112
    add.l t6, t6, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 32
    # ctx -> t8
    add.l t8, zero, 0x80011104
    add.l t8, t8, 5112
    add.l t8, t8, 4
    mulu t7, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 136
    ldu.l r0, 0[t8]
    # ctx -> t8
    add.l t8, zero, 0x80011104
    add.l t8, t8, 5112
    add.l t8, t8, 4
    mulu t7, t0
    getmd P, t1
    adds.l t8, t8, t1
    add.l t8, t8, 128
    ldu.l fp, 0[t8]
    smove t8, t6
    move t6, fp
    lsl fp, t6, 32
    move t6, r0
    or r0, fp, t6
    # ctx -> t6
    add.l t6, zero, 0x80011104
    add.l t6, t6, 5112
    add.l t6, t6, 4
    st.q r0, 0[t8]
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 40
    add.l t6, t6, 4
    movei t0, 10
    st.l t0, 0[t6]
    # ctx -> t6
    add.l t6, zero, 0x80011104
    add.l t6, t6, 5112
    add.l t6, t6, 4
    movei t0, 140
    mulu t7, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 124
    smove s6, s2
    smove a0, s2
    # ctx -> a1
    add.l a1, zero, 0x80011104
    st.l zero, 0[t6]
    call lr, mu_layout_next
    ldu.l a5, 12[s2]
    ldu.l a4, 8[s2]
    ldu.l a3, 4[s2]
    ldu.l a2, 0[s2]
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.28 -> a1
    add.l a1, zero, 0x80013d10
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_text
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.1.29 -> a1
    add.l a1, zero, 0x80013d16
    call lr, mu_text
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.2.30 -> a1
    add.l a1, zero, 0x80013d1b
    movei a2, 0
    movei a3, 0
    call lr, mu_button_ex
    st.l a0, 120[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.3.31 -> a1
    add.l a1, zero, 0x80013d1f
    # state -> a2
    add.l a2, zero, 0x80013d24
    call lr, mu_checkbox
    smove s2, s0
    # buf -> t0
    add.l t0, zero, 0x80013d28
    st.l a0, 124[sp]
    st.l t0, 0[s0]
    # ctx + 4980 -> t0
    add.l t0, zero, 0x80012478
    ldu.l t6, 0[t0]
    bge zero, t6, .L1309
    bra .L1265
.L1309:
    movei t7, 33052
    lsl t7, t7, 16
    movei t4, 40389
    adds.l t7, t7, t4
    bra .L1266
.L1265:
    add.l t7, t6, -1
    # ctx -> t0
    add.l t0, zero, 0x80011104
    add.l t0, t0, t7<<2
    ldu.l t7, 4984[t0]
.L1266:
    smove t6, s2
    movei t8, 4
.L1267:
    ldu.b s0, 0[t6]
    add.l r0, t8, -1
    add.l fp, t6, 1
    movei t0, 255
    and s0, s0, t0
    and s6, s0, t0
    xor s0, t7, s6
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s0, t1
    getmd P, s6
    bne r0, zero, .L1310
    bra .L1268
.L1310:
    smove t7, s6
    smove t6, fp
    smove t8, r0
    bra .L1267
.L1268:
    # ctx + 116 -> t1
    add.l t1, zero, 0x80011178
    smove s0, s1
    smove a0, s1
    # ctx -> a1
    add.l a1, zero, 0x80011104
    st.l s6, 0[t1]
    call lr, mu_layout_next
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # buf -> a1
    add.l a1, zero, 0x80013d28
    movei a2, 64
    smove a3, s6
    smove a4, s1
    movei a5, 0
    call lr, mu_textbox_raw
    st.l a0, 128[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # value -> a1
    add.l a1, zero, 0x80013d68
    # .str.4.32 -> a2
    add.l a2, zero, 0x80013d6c
    movei a3, 0
    movei t0, 0
    st.l t0, 64[sp]
    fld va0, 64[sp]
    movei t0, 16256
    lsl t0, t0, 16
    movei t4, 0
    st.l t0, 64[sp]
    fld va1, 64[sp]
    movei t0, 15820
    lsl t0, t0, 16
    movei t4, 52429
    adds.l t0, t0, t4
    st.l t0, 64[sp]
    fld va2, 64[sp]
    call lr, mu_slider_ex
    st.l a0, 132[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # value -> a1
    add.l a1, zero, 0x80013d68
    # .str.4.32 -> a2
    add.l a2, zero, 0x80013d6c
    movei a3, 0
    movei t0, 15820
    lsl t0, t0, 16
    movei t4, 52429
    adds.l t0, t0, t4
    st.l t0, 64[sp]
    fld va0, 64[sp]
    call lr, mu_number_ex
    st.l a0, 136[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.5.33 -> a1
    add.l a1, zero, 0x80013d71
    movei a2, 0
    movei a3, 0
    call lr, header
    st.l a0, 140[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.6.34 -> a1
    add.l a1, zero, 0x80013d75
    movei a2, 1
    movei a3, 0
    call lr, header
    and t6, a0, 1
    bne t6, zero, .L1269
    bra .L1272
.L1269:
    # ctx + 104 -> t0
    add.l t0, zero, 0x8001116c
    ldu.l t6, 0[t0]
    ldu.l t6, 20[t6]
    # ctx + 5112 -> t0
    add.l t0, zero, 0x800124fc
    ldu.l t7, 0[t0]
    add.l t8, t7, -1
    # ctx -> t7
    add.l t7, zero, 0x80011104
    add.l t7, t7, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 136
    ldu.l t8, 0[t7]
    adds.l r0, t8, t6
    # ctx + 4980 -> t0
    add.l t0, zero, 0x80012478
    st.l r0, 0[t7]
    ldu.l t6, 0[t0]
    movei t1, 32
    bge t6, t1, .L1270
    bra .L1271
.L1270:
    bra .L1270
.L1271:
    # ctx + 116 -> t0
    add.l t0, zero, 0x80011178
    ldu.l t7, 0[t0]
    # ctx -> t8
    add.l t8, zero, 0x80011104
    add.l t8, t8, 4980
    add.l t8, t8, 4
    add.l t8, t8, t6<<2
    # ctx + 4980 -> t0
    add.l t0, zero, 0x80012478
    st.l t7, 0[t8]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    st.l t7, 0[t0]
.L1272:
    # ctx + 104 -> t0
    add.l t0, zero, 0x8001116c
    ldu.l t6, 0[t0]
    ldu.l t6, 20[t6]
    # ctx + 5112 -> t0
    add.l t0, zero, 0x800124fc
    ldu.l t7, 0[t0]
    add.l t8, t7, -1
    # ctx -> t7
    add.l t7, zero, 0x80011104
    add.l t7, t7, 5112
    add.l t7, t7, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t7, t7, t1
    add.l t7, t7, 136
    ldu.l t8, 0[t7]
    subs.l r0, t8, t6
    # ctx + 4980 -> t0
    add.l t0, zero, 0x80012478
    st.l r0, 0[t7]
    ldu.l t6, 0[t0]
    bge zero, t6, .L1273
    bra .L1274
.L1273:
    bra .L1273
.L1274:
    add.l t7, t6, -1
    # ctx + 4980 -> t1
    add.l t1, zero, 0x80012478
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.7.35 -> a1
    add.l a1, zero, 0x80013d7a
    movei a2, 0
    movei a3, 0
    movei a4, 100
    movei a5, 100
    movei a6, 0
    st.l t7, 0[t1]
    call lr, mu_begin_window_ex
    st.l a0, 144[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011104
    call lr, mu_end_window
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.8.36 -> a1
    add.l a1, zero, 0x80013d7e
    movei a2, 0
    call lr, mu_begin_panel_ex
    # ctx + 4464 -> t0
    add.l t0, zero, 0x80012274
    ldu.l t6, 0[t0]
    bge zero, t6, .L1275
    bra .L1276
.L1275:
    bra .L1275
.L1276:
    add.l t7, t6, -1
    # ctx + 4464 -> t1
    add.l t1, zero, 0x80012274
    # ctx + 4332 -> t0
    add.l t0, zero, 0x800121f0
    st.l t7, 0[t1]
    ldu.l t6, 0[t0]
    bge zero, t6, .L1277
    bra .L1278
.L1277:
    bra .L1277
.L1278:
    add.l t7, t6, -1
    # ctx -> t0
    add.l t0, zero, 0x80011104
    add.l t0, t0, t7<<2
    ldu.l t7, 4336[t0]
    # ctx + 5112 -> t0
    add.l t0, zero, 0x800124fc
    ldu.l t6, 0[t0]
    add.l t8, t6, -1
    # ctx -> t6
    add.l t6, zero, 0x80011104
    add.l t6, t6, 5112
    add.l t6, t6, 4
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 48
    ldu.l r0, 0[t6]
    # ctx -> t6
    add.l t6, zero, 0x80011104
    add.l t6, t6, 5112
    add.l t6, t6, 4
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    ldu.l fp, 0[t6]
    subs.l t6, r0, fp
    st.l t6, 40[t7]
    # ctx -> t6
    add.l t6, zero, 0x80011104
    add.l t6, t6, 5112
    add.l t6, t6, 4
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 48
    add.l t6, t6, 4
    ldu.l r0, 0[t6]
    # ctx -> t6
    add.l t6, zero, 0x80011104
    add.l t6, t6, 5112
    add.l t6, t6, 4
    mulu t8, t0
    getmd P, t1
    adds.l t6, t6, t1
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    subs.l t6, r0, t8
    add.l t8, t7, 40
    add.l t8, t8, 4
    # ctx + 4332 -> t0
    add.l t0, zero, 0x800121f0
    st.l t6, 44[t7]
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    smove t1, t0
    st.l t7, 0[t0]
    # ctx + 5112 -> t0
    add.l t0, zero, 0x800124fc
    ldu.l t6, 0[t0]
    bge zero, t6, .L1279
    bra .L1280
.L1279:
    bra .L1279
.L1280:
    add.l t7, t6, -1
    # ctx + 5112 -> t1
    add.l t1, zero, 0x800124fc
    # ctx + 4980 -> t0
    add.l t0, zero, 0x80012478
    st.l t7, 0[t1]
    ldu.l t6, 0[t0]
    bge zero, t6, .L1281
    bra .L1282
.L1281:
    bra .L1281
.L1282:
    add.l t7, t6, -1
    # ctx + 4980 -> t1
    add.l t1, zero, 0x80012478
    # ctx + 4464 -> t0
    add.l t0, zero, 0x80012274
    st.l t7, 0[t1]
    ldu.l t6, 0[t0]
    bge zero, t6, .L1283
    bra .L1284
.L1283:
    bra .L1283
.L1284:
    add.l t7, t6, -1
    # ctx -> t0
    add.l t0, zero, 0x80011104
    add.l t0, t0, t7<<4
    ldu.l t7, 4480[t0]
    ldu.l fp, 4476[t0]
    ldu.l r0, 4472[t0]
    ldu.l t8, 4468[t0]
    slts t6, zero, t8
    smove s0, zero
    cmove.ne s0, t6, t8
    slts t6, zero, r0
    smove s1, zero
    cmove.ne s1, t6, r0
    adds.l t6, fp, t8
    movei t1, 5
    slts t8, t6, t1
    movei t2, 5
    smove fp, t2
    cmove.ne fp, t8, t6
    adds.l t6, t7, r0
    slts t7, t6, t1
    smove t8, t2
    cmove.ne t8, t7, t6
    slts t6, fp, s0
    slts t7, t8, s1
    subs.l r0, fp, s0
    smove fp, r0
    cmove.ne fp, t6, zero
    subs.l t6, t8, s1
    smove t8, t6
    cmove.ne t8, t7, zero
    slts t6, zero, fp
    slts t7, zero, t8
    smove r0, zero
    cmove.ne r0, t6, t7
    beq r0, zero, .L1319
    bra .L1285
.L1319:
    bra .L1288
.L1285:
    # ctx + 292 -> t0
    add.l t0, zero, 0x80011228
    ldu.l t6, 0[t0]
    # ctx -> t7
    add.l t7, zero, 0x80011104
    add.l t7, t7, 292
    add.l t7, t7, 4
    adds.l t7, t7, t6
    movei t1, 3876
    bge t6, t1, .L1286
    bra .L1287
.L1286:
    bra .L1286
.L1287:
    movei t0, 3
    st.l t0, 0[t7]
    movei t0, 28
    st.l t0, 4[t7]
    # ctx + 292 -> t0
    add.l t0, zero, 0x80011228
    ldu.l t6, 0[t0]
    add.l r0, t6, 28
    add.l t6, t7, 20
    st.l r0, 0[t0]
    smove r0, t6
    movei t0, 1027
    lsl t0, t0, 16
    movei t4, 513
    adds.l t0, t0, t4
    st.l s0, 8[t7]
    st.l s1, 12[t7]
    st.l fp, 16[t7]
    st.l t8, 20[t7]
    st.l t0, 24[t7]
.L1288:
    movei t0, 1
    st.b t0, 0[s3]
    movei t0, 2
    st.b t0, 1[s3]
    movei t0, 3
    st.b t0, 2[s3]
    movei t0, 4
    # ctx -> a0
    add.l a0, zero, 0x80011104
    movei a1, 0
    movei a2, 0
    movei a3, 5
    movei a4, 5
    smove a5, s3
    st.b t0, 3[s3]
    call lr, mu_draw_box
    movei t0, 1
    st.b t0, 0[s4]
    movei t0, 2
    st.b t0, 1[s4]
    movei t0, 3
    st.b t0, 2[s4]
    movei t0, 4
    # ctx -> a0
    add.l a0, zero, 0x80011104
    movei a1, 0
    # .str.9.37 -> a2
    add.l a2, zero, 0x80013d84
    movei a3, 3
    movei a4, 0
    movei a5, 0
    smove a6, s4
    st.b t0, 3[s4]
    call lr, mu_draw_text
    movei t0, 1
    st.b t0, 0[s5]
    movei t0, 2
    st.b t0, 1[s5]
    movei t0, 3
    st.b t0, 2[s5]
    movei t0, 4
    # ctx -> a0
    add.l a0, zero, 0x80011104
    movei a1, 1
    movei a2, 0
    movei a3, 0
    movei a4, 5
    movei a5, 5
    smove a6, s5
    st.b t0, 3[s5]
    call lr, mu_draw_icon
    # ctx + 112 -> t0
    add.l t0, zero, 0x80011174
    ldu.l t6, 0[t0]
    movei t1, 1
    se t7, t6, t1
    # ctx + 108 -> t0
    add.l t0, zero, 0x80011170
    ldu.l t6, 0[t0]
    se t8, t6, t1
    movei t0, 1
    and t6, t8, t0
    movei t1, 2
    smove a5, t6
    cmove.ne a5, t7, t1
    # ctx + 8 -> t0
    add.l t0, zero, 0x8001110c
    ldu.l t6, 0[t0]
    smove t1, t6
    # ctx -> a0
    add.l a0, zero, 0x80011104
    movei a1, 0
    movei a2, 0
    movei a3, 5
    movei a4, 5
    callr lr, t6
    # ctx -> a0
    add.l a0, zero, 0x80011104
    # .str.9.37 -> a1
    add.l a1, zero, 0x80013d84
    movei a2, 0
    movei a3, 0
    movei a4, 5
    movei a5, 5
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_text
    # ctx + 4464 -> t0
    add.l t0, zero, 0x80012274
    ldu.l t6, 0[t0]
    bge zero, t6, .L1289
    bra .L1290
.L1289:
    bra .L1289
.L1290:
    add.l t7, t6, -1
    # ctx -> t0
    add.l t0, zero, 0x80011104
    add.l t0, t0, t7<<4
    ldu.l fp, 4472[t0]
    ldu.l r0, 4468[t0]
    movei t1, 32
    bge t6, t1, .L1291
    bra .L1292
.L1291:
    bra .L1291
.L1292:
    # ctx -> t0
    add.l t0, zero, 0x80011104
    add.l t0, t0, t7<<4
    ldu.l t7, 4476[t0]
    ldu.l s0, 4480[t0]
    slts t8, zero, r0
    smove s1, zero
    cmove.ne s1, t8, r0
    slts t8, zero, fp
    smove s2, zero
    cmove.ne s2, t8, fp
    adds.l t8, t7, r0
    movei t1, 10
    slts t7, t8, t1
    movei t2, 10
    smove r0, t2
    cmove.ne r0, t7, t8
    adds.l t7, s0, fp
    slts t8, t7, t1
    smove fp, t2
    cmove.ne fp, t8, t7
    slts t7, r0, s1
    slts t8, fp, s2
    subs.l s0, r0, s1
    smove r0, s0
    cmove.ne r0, t7, zero
    subs.l t7, fp, s2
    smove fp, t7
    cmove.ne fp, t8, zero
    # ctx -> t7
    add.l t7, zero, 0x80011104
    add.l t7, t7, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    st.l s1, 0[t7]
    # ctx -> t7
    add.l t7, zero, 0x80011104
    add.l t7, t7, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 4
    st.l s2, 0[t7]
    # ctx -> t7
    add.l t7, zero, 0x80011104
    add.l t7, t7, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 8
    st.l r0, 0[t7]
    # ctx -> t7
    add.l t7, zero, 0x80011104
    add.l t7, t7, 4464
    add.l t7, t7, 4
    add.l t7, t7, t6<<4
    add.l t7, t7, 12
    # ctx + 4464 -> t0
    add.l t0, zero, 0x80012274
    st.l fp, 0[t7]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    smove t1, t0
    st.l t7, 0[t0]
    movei t0, -1
    bge t0, t6, .L1293
    bra .L1294
.L1293:
    bra .L1293
.L1294:
    # ctx + 4464 -> t1
    add.l t1, zero, 0x80012274
    # ctx + 4980 -> t0
    add.l t0, zero, 0x80012478
    st.l t6, 0[t1]
    ldu.l t6, 0[t0]
    movei t1, 32
    bge t6, t1, .L1295
    bra .L1296
.L1295:
    bra .L1295
.L1296:
    bge zero, t6, .L1325
    bra .L1297
.L1325:
    movei t7, 33052
    lsl t7, t7, 16
    movei t4, 40389
    adds.l t7, t7, t4
    bra .L1298
.L1297:
    add.l t7, t6, -1
    # ctx -> t0
    add.l t0, zero, 0x80011104
    add.l t0, t0, t7<<2
    ldu.l t7, 4984[t0]
.L1298:
    # .str.10.38 -> t8
    add.l t8, zero, 0x80013d88
    movei r0, 2
.L1299:
    ldu.b s1, 0[t8]
    add.l fp, r0, -1
    add.l s0, t8, 1
    movei t0, 255
    and s1, s1, t0
    and s2, s1, t0
    xor s1, t7, s2
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s1, t1
    getmd P, s2
    bne fp, zero, .L1326
    bra .L1300
.L1326:
    smove t7, s2
    smove t8, s0
    smove r0, fp
    bra .L1299
.L1300:
    # ctx + 116 -> t1
    add.l t1, zero, 0x80011178
    # ctx -> t7
    add.l t7, zero, 0x80011104
    add.l t7, t7, 4980
    add.l t7, t7, 4
    add.l t7, t7, t6<<2
    # ctx + 4980 -> t0
    add.l t0, zero, 0x80012478
    st.l s2, 0[t1]
    st.l s2, 0[t7]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    smove t1, t0
    st.l t7, 0[t0]
    movei t0, -1
    bge t0, t6, .L1301
    bra .L1302
.L1301:
    bra .L1301
.L1302:
    # ctx + 4980 -> t1
    add.l t1, zero, 0x80012478
    movei t0, 1
    st.l t6, 0[t1]
    # ctx + 112 -> t1
    add.l t1, zero, 0x80011174
    st.l t0, 0[t1]
    # ctx + 140 -> t1
    add.l t1, zero, 0x80011190
    st.l t0, 0[t1]
    # ctx + 4332 -> t0
    add.l t0, zero, 0x800121f0
    ldu.l t6, 0[t0]
    bge zero, t6, .L1303
    bra .L1304
.L1303:
    bra .L1303
.L1304:
    add.l t7, t6, -1
    # ctx -> t0
    add.l t0, zero, 0x80011104
    add.l t0, t0, t7<<2
    ldu.l t7, 4336[t0]
    # ctx + 136 -> t0
    add.l t0, zero, 0x8001118c
    ldu.l t6, 0[t0]
    add.l t8, t6, 1
    # ctx -> a0
    add.l a0, zero, 0x80011104
    st.l t8, 0[t0]
    st.l t8, 56[t7]
    call lr, mu_end
    movei a0, 0
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 152
    jump lr
twidth:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    smove a0, a2
    add.l sp, sp, 8
    jump lr
theight:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    movei a0, 10
    add.l sp, sp, 8
    jump lr
print_unsigned:
    add.l sp, sp, -144
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove s0, a1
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
    add.l s1, sp, 104
    and t6, a4, 1
    se t7, t6, zero
    # .str.2.40 -> t1
    add.l t1, zero, 0x80013da3
    # .str.1.41 -> t2
    add.l t2, zero, 0x80013d92
    smove s2, t2
    cmove.ne s2, t7, t1
    and t6, a4, 4
    sen s3, t6, zero
    smove s4, s1
    bne a2, zero, .L1351
    bra .L1338
.L1351:
    movei t6, 0
    bra .L1339
.L1338:
    movei t0, 48
    movei t8, 1
    st.b t0, 0[s4]
    bra .L1340
.L1339:
    divu a2, a3
    getmd Q, t3
    mulu t3, a3
    getmd P, t3
    subs.l t7, a2, t3
    adds.l t0, s2, t7
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    add.l t8, t6, 1
    smove t1, t6
    adds.l r0, s1, t6
    st.b t7, 0[r0]
    divu a2, a3
    getmd Q, t7
    bgeu a2, a3, .L1352
    bra .L1340
.L1352:
    smove a2, t7
    smove t6, t8
    bra .L1339
.L1340:
    movei t0, 255
    and s2, a6, t0
    sen t6, a6, zero
    movei t0, 1
    and t7, t6, t0
    adds.l s5, t8, t7
    and s6, a4, 6
    se t6, s6, zero
    slts s7, s5, a5
    smove t7, zero
    cmove.ne t7, t6, s7
    subs.l s8, a5, s5
    slts s9, zero, s8
    smove t6, zero
    cmove.ne t6, t7, s9
    beq t6, zero, .L1353
    smove s10, s8
    bra .L1341
.L1353:
    bra .L1342
.L1341:
    add.l t2, s10, -1
    smove t1, a0
    smove a0, s0
    movei a1, 32
    st.l t2, 136[sp]
    callr lr, t1
    movei t0, 1
    bge t0, s10, .L1342
    ldu.l s10, 136[sp]
    bra .L1341
.L1342:
    bne a6, zero, .L1343
    bra .L1344
.L1343:
    smove t1, a0
    smove a0, s0
    smove a1, s2
    callr lr, t1
.L1344:
    movei t1, 2
    se t6, s6, t1
    smove t7, zero
    cmove.ne t7, t6, s7
    smove t6, zero
    cmove.ne t6, t7, s9
    beq t6, zero, .L1356
    smove s2, s8
    bra .L1345
.L1356:
    bra .L1347
.L1345:
    add.l s6, s2, -1
    smove t1, a0
    smove a0, s0
    movei a1, 48
    callr lr, t1
    movei t0, 1
    bge t0, s2, .L1347
    smove s2, s6
    bra .L1345
.L1347:
    add.l s2, t8, -1
    adds.l t0, s1, s2
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    smove a1, t7
    smove t1, a0
    smove a0, s0
    callr lr, t1
    movei t0, 1
    bge t0, t8, .L1348
    smove t8, s2
    bra .L1347
.L1348:
    smove t6, zero
    cmove.ne t6, s3, s7
    smove t7, zero
    cmove.ne t7, t6, s9
    beq t7, zero, .L1359
    bra .L1349
.L1359:
    bra .L1350
.L1349:
    add.l s1, s8, -1
    smove t1, a0
    smove a0, s0
    movei a1, 32
    callr lr, t1
    movei t0, 1
    bge t0, s8, .L1350
    smove s8, s1
    bra .L1349
.L1350:
    smove s2, s5
    cmove.ne s2, s7, a5
    smove a0, s2
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 144
    jump lr
sbuf_out:
    ldu.l t8, 0[a0]
    movei t0, 255
    and t6, a1, t0
    add.l r0, t8, 1
    st.l r0, 0[a0]
    st.b t6, 0[t8]
    jump lr
sprintf:
    add.l sp, sp, -424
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
    smove s2, s0
    smove s3, s1
    smove s4, s0
    movei s0, 0
    movei s5, 0
    smove s6, a1
    st.l a2, 108[sp]
    st.l a3, 112[sp]
    st.l a4, 116[sp]
    st.l a5, 120[sp]
    st.l a6, 124[sp]
    st.l a7, 128[sp]
    st.l a0, 104[sp]
.L1367:
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L1405
    bra .L1404
.L1405:
    bra .L1403
.L1404:
    movei t1, 37
    beq t6, t1, .L1407
    bra .L1368
.L1407:
    bra .L1369
.L1368:
    ldu.l t7, 0[s4]
    add.l s7, s6, 1
    add.l t8, t7, 1
    add.l s8, s5, 1
    movei r0, 0
    smove fp, s0
    st.l t8, 0[s4]
    st.b t6, 0[t7]
    st.l s8, 412[sp]
    st.l s7, 416[sp]
    bra .L1402
.L1369:
    ldu.b t7, 1[s6]
    add.l t6, s6, 1
    movei t0, 255
    and t7, t7, t0
    movei t1, 37
    bne t7, t1, .L1408
    bra .L1370
.L1408:
    movei t8, 0
    movei t0, 0
    smove t7, t6
    st.l t0, 132[sp]
    st.l t0, 136[sp]
    bra .L1371
.L1370:
    ldu.l t7, 0[s4]
    add.l t8, t7, 1
    movei t0, 37
    add.l s9, s5, 1
    add.l s10, s6, 2
    movei r0, 0
    smove fp, s0
    st.l t8, 0[s4]
    st.b t0, 0[t7]
    st.l s9, 412[sp]
    st.l s10, 416[sp]
    bra .L1402
.L1371:
    ldu.b t6, 0[t7]
    movei t0, 255
    and t6, t6, t0
    movei t1, 45
    beq t6, t1, .L1410
    bra .L1409
.L1410:
    bra .L1373
.L1409:
    movei t1, 48
    beq t6, t1, .L1412
    bra .L1411
.L1412:
    bra .L1373
.L1411:
    movei t1, 43
    beq t6, t1, .L1414
    bra .L1372
.L1414:
    bra .L1373
.L1372:
    movei t1, 208
    adds.l r0, t6, t1
    movei t0, 255
    and r0, r0, t0
    movei t1, 10
    bgeu r0, t1, .L1415
    movei t0, 0
    st.l t6, 148[sp]
    st.l t7, 152[sp]
    st.l t0, 156[sp]
    bra .L1374
.L1415:
    movei r0, 0
    st.l t7, 176[sp]
    st.l t6, 180[sp]
    bra .L1375
.L1373:
    ldu.l t2, 136[sp]
    movei t1, 45
    se r0, t6, t1
    movei t1, 1
    smove fp, t2
    ldu.l t2, 132[sp]
    cmove.ne fp, r0, t1
    movei t1, 48
    se r0, t6, t1
    movei t1, 1
    smove t3, t2
    cmove.ne t3, r0, t1
    movei t1, 43
    se r0, t6, t1
    movei t1, 1
    st.l t3, 140[sp]
    smove t3, t8
    cmove.ne t3, r0, t1
    st.l t3, 144[sp]
    ldu.l t0, 140[sp]
    add.l r0, t7, 1
    smove t8, t3
    smove t7, r0
    st.l t0, 132[sp]
    st.l fp, 136[sp]
    bra .L1371
.L1374:
    ldu.l t0, 148[sp]
    smove r0, t0
    ldu.l t0, 156[sp]
    movei t1, 10
    mulu t0, t1
    getmd P, fp
    add.l t2, r0, -48
    adds.l r0, t2, fp
    st.l t2, 160[sp]
    ldu.l fp, 152[sp]
    add.l fp, fp, 1
    ldu.b t1, 0[fp]
    movei t0, 255
    and t1, t1, t0
    smove t0, t1
    st.l t1, 164[sp]
    movei t1, 208
    adds.l t2, t0, t1
    movei t0, 255
    and t2, t2, t0
    smove t0, t2
    movei t1, 10
    st.l t2, 168[sp]
    bgeu t2, t1, .L1416
    ldu.l t0, 164[sp]
    st.l t0, 148[sp]
    st.l fp, 152[sp]
    st.l r0, 156[sp]
    bra .L1374
.L1416:
    st.l fp, 176[sp]
    ldu.l t0, 164[sp]
    st.l t0, 180[sp]
.L1375:
    ldu.l t0, 180[sp]
    movei t1, 108
    beq t0, t1, .L1418
    bra .L1417
.L1418:
    bra .L1376
.L1417:
    movei t1, 104
    beq t0, t1, .L1420
    bra .L1419
.L1420:
    bra .L1376
.L1419:
    ldu.l t6, 176[sp]
    bra .L1377
.L1376:
    ldu.l t6, 176[sp]
    add.l t6, t6, 1
.L1377:
    ldu.b t1, 0[t6]
    movei t0, 255
    and t1, t1, t0
    smove t7, t1
    smove t0, t1
    st.l t1, 184[sp]
    bne t1, zero, .L1378
    movei r0, 1
    smove fp, s0
    st.l s5, 412[sp]
    st.l t6, 416[sp]
    bra .L1402
.L1378:
    add.l t2, t6, 1
    movei t1, 6
    st.l t2, 188[sp]
    bge s0, t1, .L1422
    bra .L1379
.L1422:
    movei t0, 0
    st.l t0, 196[sp]
    bra .L1380
.L1379:
    add.l t0, s1, s0<<2
    ldu.l t2, 0[t0]
    smove t0, t2
    st.l t2, 192[sp]
    st.l t2, 196[sp]
.L1380:
    add.l t2, s0, 1
    movei t1, 99
    st.l t2, 200[sp]
    beq t7, t1, .L1424
    bra .L1423
.L1424:
    bra .L1381
.L1423:
    movei t1, 115
    beq t7, t1, .L1426
    bra .L1425
.L1426:
    bra .L1386
.L1425:
    movei t1, 100
    beq t7, t1, .L1428
    bra .L1427
.L1428:
    bra .L1395
.L1427:
    movei t1, 105
    beq t7, t1, .L1430
    bra .L1429
.L1430:
    bra .L1395
.L1429:
    movei t1, 117
    beq t7, t1, .L1432
    bra .L1431
.L1432:
    bra .L1396
.L1431:
    movei t1, 120
    beq t7, t1, .L1434
    bra .L1433
.L1434:
    bra .L1397
.L1433:
    movei t1, 88
    beq t7, t1, .L1436
    bra .L1435
.L1436:
    bra .L1398
.L1435:
    movei t1, 111
    beq t7, t1, .L1438
    bra .L1437
.L1438:
    bra .L1399
.L1437:
    movei t1, 112
    beq t7, t1, .L1440
    bra .L1401
.L1440:
    bra .L1400
    bra .L1401
.L1381:
    ldu.l t0, 136[sp]
    se t7, t0, zero
    movei t1, 1
    slts fp, t1, r0
    smove t3, zero
    cmove.ne t3, t7, fp
    smove t0, t3
    st.l t3, 204[sp]
    beq t3, zero, .L1441
    smove t7, r0
    bra .L1382
.L1441:
    bra .L1383
.L1382:
    add.l t2, t7, -1
    st.l t2, 208[sp]
    ldu.l t1, 0[s4]
    add.l t2, t1, 1
    st.l t1, 212[sp]
    st.l t2, 216[sp]
    st.l t2, 0[s4]
    ldu.l t1, 212[sp]
    movei t0, 32
    st.b t0, 0[t1]
    movei t0, 2
    bge t0, t7, .L1383
    ldu.l t7, 208[sp]
    bra .L1382
.L1383:
    ldu.l t0, 196[sp]
    movei t1, 255
    and t2, t0, t1
    st.l t2, 224[sp]
    ldu.l t7, 0[s4]
    add.l t2, t7, 1
    st.l t2, 228[sp]
    st.l t2, 0[s4]
    ldu.l t0, 224[sp]
    st.b t0, 0[t7]
    ldu.l t0, 136[sp]
    sen t7, t0, zero
    smove t3, zero
    cmove.ne t3, t7, fp
    smove t0, t3
    st.l t3, 232[sp]
    beq t3, zero, .L1443
    smove t7, r0
    bra .L1384
.L1443:
    bra .L1385
.L1384:
    add.l t2, t7, -1
    st.l t2, 236[sp]
    ldu.l t1, 0[s4]
    add.l t2, t1, 1
    st.l t1, 240[sp]
    st.l t2, 244[sp]
    st.l t2, 0[s4]
    ldu.l t1, 240[sp]
    movei t0, 32
    st.b t0, 0[t1]
    movei t0, 2
    bge t0, t7, .L1385
    ldu.l t7, 236[sp]
    bra .L1384
.L1385:
    movei t2, 1
    smove t3, t2
    cmove.ne t3, fp, r0
    adds.l t2, t3, s5
    st.l t3, 252[sp]
    st.l t2, 256[sp]
    ldu.l fp, 200[sp]
    movei r0, 0
    st.l t2, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
    bra .L1402
.L1386:
    ldu.l t0, 196[sp]
    smove t7, t0
    ldu.l t0, 196[sp]
    se fp, t0, zero
    # .str.39 -> t1
    add.l t1, zero, 0x80013d8b
    smove t3, t7
    cmove.ne t3, fp, t1
    movei t7, 0
    st.l t3, 260[sp]
.L1387:
    ldu.l t0, 260[sp]
    smove t1, t7
    adds.l t0, t0, t7
    ldu.b t2, 0[t0]
    movei t0, 255
    and t2, t2, t0
    st.l t2, 264[sp]
    add.l t2, t7, 1
    st.l t2, 268[sp]
    ldu.l t0, 264[sp]
    bne t0, zero, .L1445
    bra .L1388
.L1445:
    ldu.l t7, 268[sp]
    bra .L1387
.L1388:
    ldu.l t0, 136[sp]
    se fp, t0, zero
    slts t2, t7, r0
    smove t3, zero
    cmove.ne t3, fp, t2
    st.l t2, 272[sp]
    subs.l t2, r0, t7
    st.l t3, 276[sp]
    st.l t2, 280[sp]
    slts t2, zero, t2
    smove t0, t3
    smove t1, t2
    smove t3, zero
    cmove.ne t3, t0, t2
    smove t0, t3
    st.l t2, 284[sp]
    st.l t3, 288[sp]
    beq t3, zero, .L1446
    ldu.l t0, 280[sp]
    st.l t0, 292[sp]
    bra .L1389
.L1446:
    bra .L1390
.L1389:
    ldu.l t0, 292[sp]
    add.l t2, t0, -1
    st.l t2, 296[sp]
    ldu.l t1, 0[s4]
    add.l t2, t1, 1
    st.l t1, 300[sp]
    st.l t2, 304[sp]
    st.l t2, 0[s4]
    ldu.l t1, 300[sp]
    movei t0, 32
    st.b t0, 0[t1]
    ldu.l t1, 292[sp]
    movei t0, 1
    bge t0, t1, .L1390
    ldu.l t0, 296[sp]
    st.l t0, 292[sp]
    bra .L1389
.L1390:
    ldu.l t0, 260[sp]
    ldu.b t1, 0[t0]
    movei t0, 255
    and t1, t1, t0
    smove t0, t1
    st.l t1, 312[sp]
    bne t1, zero, .L1448
    bra .L1392
.L1448:
    ldu.l t0, 312[sp]
    st.l t0, 320[sp]
    ldu.l t0, 260[sp]
    st.l t0, 324[sp]
.L1391:
    ldu.l t2, 324[sp]
    add.l t2, t2, 1
    st.l t2, 328[sp]
    ldu.l t1, 0[s4]
    add.l t2, t1, 1
    st.l t1, 332[sp]
    st.l t2, 336[sp]
    st.l t2, 0[s4]
    ldu.l t1, 332[sp]
    ldu.l t0, 320[sp]
    st.b t0, 0[t1]
    ldu.l t0, 328[sp]
    ldu.b t1, 0[t0]
    movei t0, 255
    and t1, t1, t0
    smove t0, t1
    st.l t1, 340[sp]
    bne t1, zero, .L1449
    bra .L1392
.L1449:
    ldu.l t0, 340[sp]
    st.l t0, 320[sp]
    ldu.l t0, 328[sp]
    st.l t0, 324[sp]
    bra .L1391
.L1392:
    movei t1, 1
    xor t2, fp, t1
    movei t0, 1
    and t2, t2, t0
    st.l t2, 348[sp]
    ldu.l t1, 272[sp]
    smove fp, zero
    cmove.ne fp, t2, t1
    ldu.l t1, 284[sp]
    smove t3, zero
    cmove.ne t3, fp, t1
    smove t0, t3
    st.l t3, 352[sp]
    beq t3, zero, .L1450
    ldu.l fp, 280[sp]
    bra .L1393
.L1450:
    bra .L1394
.L1393:
    add.l t2, fp, -1
    st.l t2, 356[sp]
    ldu.l t1, 0[s4]
    add.l t2, t1, 1
    st.l t1, 360[sp]
    st.l t2, 364[sp]
    st.l t2, 0[s4]
    ldu.l t1, 360[sp]
    movei t0, 32
    st.b t0, 0[t1]
    movei t0, 1
    bge t0, fp, .L1394
    ldu.l fp, 356[sp]
    bra .L1393
.L1394:
    ldu.l t0, 272[sp]
    smove t3, t7
    cmove.ne t3, t0, r0
    adds.l t2, t3, s5
    st.l t3, 372[sp]
    st.l t2, 376[sp]
    ldu.l fp, 200[sp]
    movei r0, 0
    st.l t2, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
    bra .L1402
.L1395:
    ldu.l t1, 196[sp]
    ldu.l t0, 196[sp]
    slts t7, t0, zero
    subs.l fp, zero, t1
    se t2, t8, zero
    smove t0, t2
    st.l t2, 380[sp]
    movei t2, 43
    smove t8, t2
    ldu.l t2, 196[sp]
    cmove.ne t8, t0, zero
    ldu.l t0, 132[sp]
    movei t1, 45
    smove a6, t8
    cmove.ne a6, t7, t1
    smove a2, t2
    cmove.ne a2, t7, fp
    se t7, t0, zero
    ldu.l t0, 136[sp]
    movei t2, 2
    smove fp, t2
    cmove.ne fp, t7, zero
    se t7, t0, zero
    movei t2, 4
    smove t3, t2
    cmove.ne t3, t7, zero
    or a4, t3, fp
    # sbuf_out -> a0
    add.l a0, zero, 0xf868
    smove a1, s2
    movei a3, 10
    smove a5, r0
    st.l t3, 384[sp]
    call lr, print_unsigned
    adds.l t2, a0, s5
    st.l t2, 388[sp]
    ldu.l fp, 200[sp]
    movei r0, 0
    st.l t2, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
    bra .L1402
.L1396:
    ldu.l a2, 196[sp]
    ldu.l t0, 132[sp]
    se t7, t0, zero
    ldu.l t0, 136[sp]
    movei t2, 2
    smove t8, t2
    cmove.ne t8, t7, zero
    se t7, t0, zero
    movei t2, 4
    smove fp, t2
    cmove.ne fp, t7, zero
    or a4, fp, t8
    # sbuf_out -> a0
    add.l a0, zero, 0xf868
    smove a1, s2
    movei a3, 10
    smove a5, r0
    movei a6, 0
    call lr, print_unsigned
    adds.l t2, a0, s5
    st.l t2, 392[sp]
    ldu.l fp, 200[sp]
    movei r0, 0
    st.l t2, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
    bra .L1402
.L1397:
    ldu.l a2, 196[sp]
    ldu.l t0, 132[sp]
    se t7, t0, zero
    ldu.l t0, 136[sp]
    movei t2, 2
    smove t8, t2
    cmove.ne t8, t7, zero
    se t7, t0, zero
    movei t2, 4
    smove fp, t2
    cmove.ne fp, t7, zero
    or a4, fp, t8
    # sbuf_out -> a0
    add.l a0, zero, 0xf868
    smove a1, s2
    movei a3, 16
    smove a5, r0
    movei a6, 0
    call lr, print_unsigned
    adds.l t2, a0, s5
    st.l t2, 396[sp]
    ldu.l fp, 200[sp]
    movei r0, 0
    st.l t2, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
    bra .L1402
.L1398:
    ldu.l a2, 196[sp]
    ldu.l t0, 132[sp]
    se t7, t0, zero
    ldu.l t0, 136[sp]
    movei t1, 1
    movei t2, 3
    smove t8, t2
    cmove.ne t8, t7, t1
    se t7, t0, zero
    movei t2, 4
    smove fp, t2
    cmove.ne fp, t7, zero
    or a4, fp, t8
    # sbuf_out -> a0
    add.l a0, zero, 0xf868
    smove a1, s2
    movei a3, 16
    smove a5, r0
    movei a6, 0
    call lr, print_unsigned
    adds.l t2, a0, s5
    st.l t2, 400[sp]
    ldu.l fp, 200[sp]
    movei r0, 0
    st.l t2, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
    bra .L1402
.L1399:
    ldu.l a2, 196[sp]
    ldu.l t0, 132[sp]
    se t7, t0, zero
    ldu.l t0, 136[sp]
    movei t2, 2
    smove t8, t2
    cmove.ne t8, t7, zero
    se t7, t0, zero
    movei t2, 4
    smove fp, t2
    cmove.ne fp, t7, zero
    or a4, fp, t8
    # sbuf_out -> a0
    add.l a0, zero, 0xf868
    smove a1, s2
    movei a3, 8
    smove a5, r0
    movei a6, 0
    call lr, print_unsigned
    adds.l t2, a0, s5
    st.l t2, 404[sp]
    ldu.l fp, 200[sp]
    movei r0, 0
    st.l t2, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
    bra .L1402
.L1400:
    ldu.l t7, 0[s4]
    add.l t8, t7, 1
    movei t0, 48
    st.l t8, 0[s4]
    st.b t0, 0[t7]
    ldu.l t7, 0[s4]
    add.l t8, t7, 1
    movei t0, 120
    add.l t2, s5, 2
    st.l t8, 0[s4]
    st.b t0, 0[t7]
    st.l t2, 408[sp]
    ldu.l a2, 196[sp]
    # sbuf_out -> a0
    add.l a0, zero, 0xf868
    smove a1, s2
    movei a3, 16
    movei a4, 0
    movei a5, 0
    movei a6, 0
    call lr, print_unsigned
    ldu.l fp, 200[sp]
    ldu.l t0, 408[sp]
    adds.l t7, t0, a0
    movei r0, 0
    st.l t7, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
    bra .L1402
.L1401:
    ldu.l t8, 0[s4]
    add.l r0, t8, 1
    movei t0, 37
    st.l r0, 0[s4]
    st.b t0, 0[t8]
    ldu.l t8, 0[s4]
    add.l r0, t8, 1
    st.l r0, 0[s4]
    ldu.l t0, 184[sp]
    st.b t0, 0[t8]
    ldu.l fp, 200[sp]
    add.l t8, s5, 2
    movei r0, 0
    st.l t8, 412[sp]
    ldu.l t0, 188[sp]
    st.l t0, 416[sp]
.L1402:
    beq r0, zero, .L1452
    ldu.l s5, 412[sp]
    bra .L1403
.L1452:
    ldu.l s6, 416[sp]
    ldu.l s5, 412[sp]
    smove s0, fp
    bra .L1367
.L1403:
    ldu.l t6, 0[s4]
    smove a0, s5
    st.b zero, 0[t6]
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 424
    jump lr
atoi:
    add.l sp, sp, -32
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    bne a0, zero, .L1456
    movei a0, 0
    bra .L1454
.L1456:
    ldu.b t6, 0[a0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 32
    beq t6, t1, .L1465
    bra .L1464
.L1465:
    bra .L1457
.L1464:
    movei t1, 9
    beq t6, t1, .L1467
    bra .L1466
.L1467:
    bra .L1457
.L1466:
    movei t1, 10
    beq t6, t1, .L1469
    bra .L1468
.L1469:
    bra .L1457
.L1468:
    movei t1, 13
    beq t6, t1, .L1471
    bra .L1470
.L1471:
    bra .L1457
.L1470:
    movei t1, 12
    beq t6, t1, .L1473
    bra .L1472
.L1473:
    bra .L1457
.L1472:
    movei t1, 11
    beq t6, t1, .L1475
    bra .L1474
.L1475:
    bra .L1457
.L1474:
    movei t1, 43
    beq t6, t1, .L1477
    bra .L1476
.L1477:
    bra .L1458
.L1476:
    movei t1, 45
    beq t6, t1, .L1479
    bra .L1478
.L1479:
    bra .L1458
.L1478:
    smove t7, a0
    movei t8, 0
    bra .L1459
.L1457:
    add.l t7, a0, 1
    smove a0, t7
    bra .L1456
.L1458:
    movei t1, 45
    se t8, t6, t1
    movei t0, 1
    and t6, t8, t0
    add.l t7, a0, 1
    smove t8, t6
.L1459:
    ldu.b t6, 0[t7]
    movei t0, 255
    and t6, t6, t0
    movei t1, 208
    adds.l r0, t6, t1
    and r0, r0, t0
    movei t1, 10
    bgeu r0, t1, .L1480
    movei r0, 0
    smove fp, t7
    bra .L1460
.L1480:
    movei t7, 0
    bra .L1461
.L1460:
    movei t1, 10
    mulu r0, t1
    getmd P, s0
    add.l s1, t6, -48
    adds.l t7, s1, s0
    ldu.b s1, 1[fp]
    add.l s0, fp, 1
    movei t0, 255
    and s1, s1, t0
    movei t1, 208
    adds.l s2, s1, t1
    and s2, s2, t0
    movei t1, 10
    bgeu s2, t1, .L1461
    smove t6, s1
    smove r0, t7
    smove fp, s0
    bra .L1460
.L1461:
    subs.l t8, zero, t7
    smove a0, t8
    cmove.ne a0, t8, t7
.L1454:
    ldu.q s3, 24[sp]
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 32
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
default_style:    # 0x11068
    .data.b 0x00, 0x00, 0x00, 0x00, 0x44, 0x00, 0x00, 0x00, 0x0a, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00
    .data.b 0x04, 0x00, 0x00, 0x00, 0x18, 0x00, 0x00, 0x00, 0x18, 0x00, 0x00, 0x00, 0x0c, 0x00, 0x00, 0x00
    .data.b 0x08, 0x00, 0x00, 0x00, 0xe6, 0xe6, 0xe6, 0xff, 0x19, 0x19, 0x19, 0xff, 0x32, 0x32, 0x32, 0xff
    .data.b 0x19, 0x19, 0x19, 0xff, 0xf0, 0xf0, 0xf0, 0xff, 0x00, 0x00, 0x00, 0x00, 0x4b, 0x4b, 0x4b, 0xff
    .data.b 0x5f, 0x5f, 0x5f, 0xff, 0x73, 0x73, 0x73, 0xff, 0x1e, 0x1e, 0x1e, 0xff, 0x23, 0x23, 0x23, 0xff
    .data.b 0x28, 0x28, 0x28, 0xff, 0x2b, 0x2b, 0x2b, 0xff, 0x1e, 0x1e, 0x1e, 0xff
unclipped_rect:    # 0x110c4
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01
.str.18:    # 0x110d4
    .data.b 0x21, 0x74, 0x69, 0x74, 0x6c, 0x65, 0x00
.str.19:    # 0x110db
    .data.b 0x21, 0x63, 0x6c, 0x6f, 0x73, 0x65, 0x00
.str.20:    # 0x110e2
    .data.b 0x21, 0x72, 0x65, 0x73, 0x69, 0x7a, 0x65, 0x00
.str.25:    # 0x110ea
    .data.b 0x21, 0x73, 0x63, 0x72, 0x6f, 0x6c, 0x6c, 0x62, 0x61, 0x72, 0x79, 0x00
.str.26:    # 0x110f6
    .data.b 0x21, 0x73, 0x63, 0x72, 0x6f, 0x6c, 0x6c, 0x62, 0x61, 0x72, 0x78, 0x00
ctx:    # 0x11104
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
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
.str.28:    # 0x13d10
    .data.b 0x6c, 0x61, 0x62, 0x65, 0x6c, 0x00
.str.1.29:    # 0x13d16
    .data.b 0x74, 0x65, 0x78, 0x74, 0x00
.str.2.30:    # 0x13d1b
    .data.b 0x62, 0x74, 0x6e, 0x00
.str.3.31:    # 0x13d1f
    .data.b 0x63, 0x68, 0x6b, 0x00
state:    # 0x13d24
    .data.b 0x00, 0x00, 0x00, 0x00
buf:    # 0x13d28
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
value:    # 0x13d68
    .data.b 0x00, 0x00, 0x80, 0x3f
.str.4.32:    # 0x13d6c
    .data.b 0x25, 0x2e, 0x33, 0x67, 0x00
.str.5.33:    # 0x13d71
    .data.b 0x68, 0x64, 0x72, 0x00
.str.6.34:    # 0x13d75
    .data.b 0x74, 0x72, 0x65, 0x65, 0x00
.str.7.35:    # 0x13d7a
    .data.b 0x77, 0x69, 0x6e, 0x00
.str.8.36:    # 0x13d7e
    .data.b 0x70, 0x61, 0x6e, 0x65, 0x6c, 0x00
.str.9.37:    # 0x13d84
    .data.b 0x74, 0x78, 0x74, 0x00
.str.10.38:    # 0x13d88
    .data.b 0x69, 0x64, 0x00
.str.39:    # 0x13d8b
    .data.b 0x28, 0x6e, 0x75, 0x6c, 0x6c, 0x29, 0x00
.str.1.41:    # 0x13d92
    .data.b 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46
    .data.b 0x00
.str.2.40:    # 0x13da3
    .data.b 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66
    .data.b 0x00
