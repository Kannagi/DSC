# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x10cb0, fin des donnees 0x13dc4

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
mu_vec2:
    add.l sp, sp, -16
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    st.l a2, 8[sp]
    st.l a1, 0[a0]
    ldu.l t6, 8[sp]
    st.l t6, 4[a0]
    add.l sp, sp, 16
    jump lr
mu_rect:
    add.l sp, sp, -32
    st.q s0, 0[sp]
    st.l a0, 8[sp]
    st.l a1, 12[sp]
    st.l a2, 16[sp]
    st.l a3, 20[sp]
    st.l a4, 24[sp]
    st.l a1, 0[a0]
    ldu.l t6, 16[sp]
    st.l t6, 4[a0]
    ldu.l t6, 20[sp]
    st.l t6, 8[a0]
    ldu.l t6, 24[sp]
    st.l t6, 12[a0]
    ldu.q s0, 0[sp]
    add.l sp, sp, 32
    jump lr
mu_color:
    add.l sp, sp, -32
    st.q s0, 0[sp]
    movei t0, 255
    and t7, a1, t0
    st.l a0, 8[sp]
    st.l a1, 12[sp]
    st.l a2, 16[sp]
    st.l a3, 20[sp]
    st.l a4, 24[sp]
    st.b t7, 0[a0]
    ldu.l t6, 16[sp]
    and t7, t6, t0
    st.b t7, 1[a0]
    ldu.l t6, 20[sp]
    and t7, t6, t0
    st.b t7, 2[a0]
    ldu.l t6, 24[sp]
    and t7, t6, t0
    st.b t7, 3[a0]
    ldu.q s0, 0[sp]
    add.l sp, sp, 32
    jump lr
mu_init:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 16
    movei a1, 0
    movei a2, 11276
    st.l a0, 16[sp]
    call lr, memset
    st.l a0, 20[sp]
    ldu.l t6, 0[s0]
    # draw_frame -> t0
    add.l t0, zero, 0x448
    st.l t0, 8[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 12
    smove a0, t7
    smove t0, t7
    # default_style -> t1
    add.l t1, zero, 0x80010cb0
    movei t2, 92
.L15:
    beq t2, zero, .L16
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L15
.L16:
    ldu.l t6, 0[s0]
    add.l t7, t6, 12
    ldu.l t6, 0[s0]
    st.l t7, 104[t6]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
draw_frame:
    add.l sp, sp, -80
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    add.l s0, sp, 40
    add.l s1, sp, 56
    add.l s2, sp, 60
    add.l s3, sp, 64
    st.l a1, 40[sp]
    st.l a2, 44[sp]
    st.l a3, 48[sp]
    st.l a4, 52[sp]
    st.l a0, 56[sp]
    st.l a5, 60[sp]
    ldu.l t7, 56[sp]
    ldu.l t7, 104[t7]
    add.l t8, t7, 36
    smove t7, a5
    add.l a5, t8, t7<<2
    add.l t7, s0, 12
    call lr, mu_draw_rect
    ldu.l t6, 0[s2]
    movei t1, 12
    bne t6, t1, .L20
    bra .L18
.L20:
    ldu.l t6, 0[s2]
    movei t1, 13
    bne t6, t1, .L21
    bra .L18
.L21:
    ldu.l t6, 0[s2]
    movei t1, 3
    bne t6, t1, .L28
    bra .L18
.L28:
    bra .L23
    bra .L18
.L23:
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    add.l t7, t6, 36
    add.l t6, t7, 4
    add.l t7, t6, 3
    ldu.b t6, 3[t6]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L29
    bra .L24
.L29:
    bra .L18
.L24:
    ldu.l a4, 12[s0]
    ldu.l a3, 8[s0]
    ldu.l a2, 4[s0]
    ldu.l a1, 0[s0]
    ldu.l s2, 0[s1]
    smove a0, s3
    movei a5, 1
    call lr, expand_rect
    ldu.l a4, 12[s3]
    ldu.l a3, 8[s3]
    ldu.l a2, 4[s3]
    ldu.l a1, 0[s3]
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    add.l t7, t6, 36
    add.l a5, t7, 4
    add.l t7, s3, 12
    smove a0, s2
    call lr, mu_draw_box
.L18:
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 80
    jump lr
mu_draw_rect:
    add.l sp, sp, -104
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    add.l s0, sp, 48
    add.l s1, sp, 64
    add.l s2, sp, 68
    add.l s3, sp, 72
    add.l s4, sp, 88
    add.l t6, s0, 12
    st.l a1, 48[sp]
    smove a1, a0
    st.l a2, 52[sp]
    st.l a3, 56[sp]
    st.l a4, 60[sp]
    st.l a0, 64[sp]
    smove a0, s3
    call lr, mu_get_clip_rect
    smove a0, s4
    smove a1, s0
    smove a2, s3
    call lr, intersect_rects
    smove a0, s0
    smove a1, s4
    smove t0, s0
    smove t1, s4
    movei t2, 16
.L36:
    beq t2, zero, .L37
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L36
.L37:
    ldu.l t7, 8[s0]
    add.l t6, s0, 8
    bge zero, t7, .L38
    bra .L33
.L38:
    bra .L31
.L33:
    ldu.l t7, 12[s0]
    add.l t6, s0, 12
    bge zero, t7, .L39
    bra .L34
.L39:
    bra .L31
.L34:
    ldu.l a0, 0[s1]
    movei a1, 3
    movei a2, 28
    call lr, mu_push_command
    st.l a0, 0[s2]
    ldu.l t6, 0[s2]
    smove t7, t6
    add.l t6, t6, 8
    smove a0, t6
    smove a1, s0
    smove t0, t6
    smove t1, s0
    movei t2, 16
.L40:
    beq t2, zero, .L41
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L40
.L41:
    ldu.l t6, 0[s2]
    smove t7, t6
    add.l t6, t6, 24
    smove a0, t6
    smove a1, a5
    smove t0, t6
    smove t1, a5
    movei t2, 4
.L42:
    beq t2, zero, .L31
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L42
.L31:
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 104
    jump lr
expand_rect:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    subs.l fp, a1, a5
    subs.l s0, a2, a5
    movei t1, 2
    st.l a0, 16[sp]
    st.l a1, 20[sp]
    st.l a2, 24[sp]
    st.l a3, 28[sp]
    st.l a4, 32[sp]
    st.l a5, 36[sp]
    mulu a5, t1
    getmd P, s1
    adds.l t6, a3, s1
    mulu a5, t1
    getmd P, t8
    ldu.q s1, 8[sp]
    adds.l r0, a4, t8
    smove a1, fp
    smove a2, s0
    ldu.q s0, 0[sp]
    smove a3, t6
    smove a4, r0
    add.l sp, sp, 40
    jump mu_rect
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 40
    jump lr
mu_draw_box:
    add.l sp, sp, -152
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    add.l s0, sp, 64
    add.l s1, sp, 80
    add.l s2, sp, 84
    add.l s3, sp, 100
    add.l s4, sp, 116
    add.l s5, sp, 132
    smove s6, a0
    st.l a1, 64[sp]
    add.l a1, a1, 1
    st.l a2, 68[sp]
    st.l a3, 72[sp]
    add.l a3, a3, -2
    st.l a4, 76[sp]
    st.l a0, 80[sp]
    smove a0, s2
    movei a4, 1
    call lr, mu_rect
    ldu.l a4, 12[s2]
    ldu.l a3, 8[s2]
    ldu.l a2, 4[s2]
    ldu.l a1, 0[s2]
    smove a0, s6
    call lr, mu_draw_rect
    ldu.l r0, 12[s0]
    ldu.l t8, 4[s0]
    ldu.l t7, 0[s0]
    ldu.l s2, 0[s1]
    add.l a1, t7, 1
    adds.l t7, t8, r0
    ldu.l r0, 8[s0]
    add.l a2, t7, -1
    add.l a3, r0, -2
    smove a0, s3
    movei a4, 1
    call lr, mu_rect
    ldu.l a4, 12[s3]
    ldu.l a3, 8[s3]
    ldu.l a2, 4[s3]
    ldu.l a1, 0[s3]
    smove a0, s2
    call lr, mu_draw_rect
    ldu.l a4, 12[s0]
    ldu.l a2, 4[s0]
    ldu.l a1, 0[s0]
    ldu.l s2, 0[s1]
    smove a0, s4
    movei a3, 1
    call lr, mu_rect
    ldu.l a4, 12[s4]
    ldu.l a3, 8[s4]
    ldu.l a2, 4[s4]
    ldu.l a1, 0[s4]
    smove a0, s2
    call lr, mu_draw_rect
    ldu.l a4, 12[s0]
    ldu.l a2, 4[s0]
    ldu.l t8, 8[s0]
    ldu.l t7, 0[s0]
    ldu.l s2, 0[s1]
    adds.l t6, t7, t8
    add.l a1, t6, -1
    smove a0, s5
    movei a3, 1
    call lr, mu_rect
    ldu.q s6, 56[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    ldu.l fp, 12[s5]
    ldu.l r0, 8[s5]
    ldu.l t8, 4[s5]
    ldu.l t7, 0[s5]
    ldu.q s5, 48[sp]
    smove a0, s2
    ldu.q s2, 24[sp]
    smove a1, t7
    smove a2, t8
    smove a3, r0
    smove a4, fp
    add.l sp, sp, 152
    jump mu_draw_rect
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
mu_get_clip_rect:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove s0, a0
    st.q s1, 16[sp]
    add.l s1, sp, 28
    st.l a0, 24[sp]
    st.l a1, 28[sp]
    ldu.l t6, 0[s1]
    add.l t7, t6, 4464
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L54
    bra .L56
.L54:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 262
    # .str.11 -> a4
    add.l a4, zero, 0x80010ece
    call lr, fprintf
    st.l a0, 32[sp]
    call lr, abort
.L56:
    ldu.l t6, 0[s1]
    add.l t7, t6, 4464
    add.l t6, t7, 4
    ldu.l t7, 0[s1]
    ldu.l t8, 4464[t7]
    add.l t7, t8, -1
    add.l t8, t6, t7<<4
    smove t6, s0
    smove t7, t8
    smove t0, s0
    smove t1, t8
    movei t2, 16
.L58:
    beq t2, zero, .L51
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L58
.L51:
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 40
    jump lr
intersect_rects:
    add.l sp, sp, -136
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
    add.l t7, sp, 76
    add.l s1, sp, 80
    add.l s2, sp, 84
    add.l s3, sp, 100
    add.l s4, sp, 116
    add.l s5, sp, 120
    add.l s6, sp, 124
    add.l s7, sp, 128
    smove t8, a0
    smove t6, a1
    st.l a0, 72[sp]
    smove a0, s2
    smove t0, s2
    smove t1, a1
    movei t2, 16
    st.l a1, 76[sp]
    st.l a2, 80[sp]
.L79:
    beq t2, zero, .L80
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L79
.L80:
    ldu.l t6, 0[s1]
    smove a0, s3
    smove a1, t6
    smove t0, s3
    smove t1, t6
    movei t2, 16
.L81:
    beq t2, zero, .L82
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L81
.L82:
    ldu.l t8, 0[s3]
    ldu.l t7, 0[s2]
    smove t6, s3
    bge t8, t7, .L83
    bra .L63
.L83:
    bra .L64
.L63:
    ldu.l t7, 0[s2]
    smove t6, s2
    bra .L65
.L64:
    ldu.l t8, 0[s3]
    smove t7, t8
.L65:
    st.l t7, 0[s4]
    ldu.l t8, 4[s3]
    ldu.l t7, 4[s2]
    add.l t6, s3, 4
    bge t8, t7, .L84
    bra .L66
.L84:
    bra .L67
.L66:
    ldu.l t7, 4[s2]
    add.l t6, s2, 4
    bra .L68
.L67:
    ldu.l t8, 4[s3]
    smove t7, t8
.L68:
    st.l t7, 0[s5]
    ldu.l r0, 8[s3]
    ldu.l t8, 8[s2]
    ldu.l t7, 0[s2]
    adds.l t6, t7, t8
    ldu.l t8, 0[s3]
    adds.l t7, t8, r0
    bge t6, t7, .L85
    bra .L69
.L85:
    bra .L70
.L69:
    ldu.l t8, 8[s2]
    ldu.l t7, 0[s2]
    adds.l t6, t7, t8
    bra .L71
.L70:
    ldu.l r0, 8[s3]
    ldu.l t8, 0[s3]
    adds.l t7, t8, r0
    smove t6, t7
.L71:
    st.l t6, 0[s6]
    ldu.l r0, 12[s3]
    ldu.l t8, 12[s2]
    ldu.l t7, 4[s2]
    adds.l t6, t7, t8
    ldu.l t8, 4[s3]
    adds.l t7, t8, r0
    bge t6, t7, .L86
    bra .L72
.L86:
    bra .L73
.L72:
    ldu.l t8, 12[s2]
    ldu.l t7, 4[s2]
    adds.l t6, t7, t8
    bra .L74
.L73:
    ldu.l r0, 12[s3]
    ldu.l t8, 4[s3]
    adds.l t7, t8, r0
    smove t6, t7
.L74:
    st.l t6, 0[s7]
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s6]
    bge t6, t7, .L87
    bra .L75
.L87:
    bra .L76
.L75:
    ldu.l t6, 0[s4]
    st.l t6, 0[s6]
.L76:
    ldu.l t7, 0[s5]
    ldu.l t6, 0[s7]
    bge t6, t7, .L88
    bra .L77
.L88:
    bra .L78
.L77:
    ldu.l t6, 0[s5]
    st.l t6, 0[s7]
.L78:
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.l lr, 0[sp]
    ldu.l r0, 0[s4]
    ldu.l t8, 0[s6]
    ldu.q s6, 56[sp]
    ldu.l t7, 0[s5]
    ldu.l t6, 0[s4]
    ldu.q s4, 40[sp]
    subs.l fp, t8, r0
    ldu.l r0, 0[s5]
    ldu.q s5, 48[sp]
    ldu.l t8, 0[s7]
    ldu.q s7, 64[sp]
    subs.l s1, t8, r0
    smove a0, s0
    ldu.q s0, 8[sp]
    smove a1, t6
    smove a2, t7
    smove a3, fp
    smove a4, s1
    ldu.q s1, 16[sp]
    add.l sp, sp, 136
    jump mu_rect
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 136
    jump lr
mu_push_command:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    add.l s3, sp, 52
    st.l a0, 40[sp]
    st.l a1, 44[sp]
    st.l a2, 48[sp]
    ldu.l t8, 292[a0]
    add.l t7, a0, 292
    add.l t6, t7, 4
    smove t7, t6
    adds.l t6, t7, t8
    st.l t6, 52[sp]
    ldu.l t6, 0[s0]
    ldu.l t7, 292[t6]
    ldu.l t6, 0[s2]
    adds.l t8, t7, t6
    movei t1, 3904
    bge t8, t1, .L93
    bra .L95
.L93:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 430
    # .str.15 -> a4
    add.l a4, zero, 0x80010f0a
    call lr, fprintf
    st.l a0, 56[sp]
    call lr, abort
.L95:
    ldu.l t7, 0[s3]
    ldu.l t6, 0[s1]
    st.l t6, 0[t7]
    ldu.l t7, 0[s3]
    ldu.l t6, 0[s2]
    add.l t7, t7, 4
    st.l t6, 0[t7]
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s2]
    add.l t8, t7, 292
    smove t7, t8
    ldu.l t8, 0[t8]
    adds.l r0, t8, t6
    st.l r0, 0[t7]
    ldu.l a0, 0[s3]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 64
    jump lr
mu_begin:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 16
    st.l a0, 16[sp]
    ldu.l t6, 0[s0]
    smove t7, t6
    ldu.l t6, 0[t6]
    beq t6, zero, .L105
    bra .L101
.L105:
    bra .L102
.L101:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4
    ldu.l t6, 4[t6]
    beq t6, zero, .L102
    bra .L104
.L102:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 140
    # .str.2 -> a4
    add.l a4, zero, 0x80010d4f
    call lr, fprintf
    st.l a0, 20[sp]
    call lr, abort
.L104:
    ldu.l t6, 0[s0]
    st.l zero, 292[t6]
    ldu.l t6, 0[s0]
    st.l zero, 4200[t6]
    ldu.l t6, 0[s0]
    st.l zero, 156[t6]
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s0]
    ldu.l t6, 152[t6]
    st.l t6, 148[t7]
    ldu.l t6, 0[s0]
    st.l zero, 152[t6]
    ldu.l t6, 0[s0]
    ldu.l t7, 11196[t6]
    ldu.l t6, 0[s0]
    ldu.l t8, 11204[t6]
    subs.l t6, t7, t8
    ldu.l t7, 0[s0]
    st.l t6, 11212[t7]
    ldu.l t6, 0[s0]
    add.l t7, t6, 11196
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s0]
    add.l t8, t6, 11204
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    subs.l t6, t7, t8
    ldu.l t7, 0[s0]
    add.l t8, t7, 11212
    add.l t7, t8, 4
    st.l t6, 0[t7]
    ldu.l t6, 0[s0]
    add.l t7, t6, 144
    ldu.l t6, 144[t6]
    add.l t8, t6, 1
    st.l t8, 0[t7]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
mu_end:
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
    add.l s0, sp, 72
    add.l s1, sp, 76
    add.l s2, sp, 80
    add.l s3, sp, 84
    add.l s4, sp, 92
    add.l s5, sp, 96
    add.l s6, sp, 100
    st.l a0, 72[sp]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    smove t6, t7
    ldu.l t7, 0[t7]
    bne t7, zero, .L111
    bra .L114
.L111:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 160
    # .str.3 -> a4
    add.l a4, zero, 0x80010d73
    call lr, fprintf
    st.l a0, 104[sp]
    call lr, abort
.L114:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4464
    smove t6, t7
    ldu.l t7, 0[t7]
    bne t7, zero, .L115
    bra .L118
.L115:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 161
    # .str.4 -> a4
    add.l a4, zero, 0x80010d91
    call lr, fprintf
    st.l a0, 108[sp]
    call lr, abort
.L118:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    bne t7, zero, .L119
    bra .L122
.L119:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 162
    # .str.5 -> a4
    add.l a4, zero, 0x80010daa
    call lr, fprintf
    st.l a0, 112[sp]
    call lr, abort
.L122:
    ldu.l t6, 0[s0]
    add.l t7, t6, 5112
    smove t6, t7
    ldu.l t7, 0[t7]
    bne t7, zero, .L123
    bra .L125
.L123:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 163
    # .str.6 -> a4
    add.l a4, zero, 0x80010dc1
    call lr, fprintf
    st.l a0, 116[sp]
    call lr, abort
.L125:
    ldu.l t6, 0[s0]
    add.l t7, t6, 156
    ldu.l t6, 156[t6]
    beq t6, zero, .L148
    bra .L126
.L148:
    bra .L127
.L126:
    ldu.l t6, 0[s0]
    ldu.l t7, 11220[t6]
    ldu.l t6, 0[s0]
    ldu.l t6, 156[t6]
    add.l t8, t6, 48
    smove t6, t8
    ldu.l t8, 0[t8]
    adds.l r0, t8, t7
    st.l r0, 0[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 11220
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s0]
    ldu.l t6, 156[t6]
    add.l t8, t6, 48
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    adds.l r0, t8, t7
    st.l r0, 0[t6]
.L127:
    ldu.l t6, 0[s0]
    add.l t7, t6, 140
    ldu.l t6, 140[t6]
    beq t6, zero, .L128
    bra .L129
.L128:
    ldu.l t6, 0[s0]
    st.l zero, 112[t6]
.L129:
    ldu.l t6, 0[s0]
    st.l zero, 140[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 11232
    ldu.l t6, 11232[t6]
    beq t6, zero, .L150
    bra .L130
.L150:
    bra .L134
.L130:
    ldu.l t6, 0[s0]
    add.l t7, t6, 152
    ldu.l t6, 152[t6]
    beq t6, zero, .L151
    bra .L131
.L151:
    bra .L134
.L131:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s0]
    ldu.l t6, 152[t6]
    ldu.l t6, 56[t6]
    add.l t8, t7, 136
    ldu.l t7, 136[t7]
    bge t6, t7, .L152
    bra .L132
.L152:
    bra .L134
.L132:
    ldu.l t6, 0[s0]
    ldu.l t6, 152[t6]
    add.l t7, t6, 56
    ldu.l t6, 56[t6]
    blt t6, zero, .L153
    bra .L133
.L153:
    bra .L134
.L133:
    ldu.l t7, 0[s0]
    ldu.l a1, 152[t7]
    ldu.l a0, 0[s0]
    add.l t8, t7, 152
    call lr, mu_bring_to_front
.L134:
    ldu.l t6, 0[s0]
    st.l zero, 11240[t6]
    ldu.l t6, 0[s0]
    st.b zero, 11244[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 11232
    st.l zero, 11232[t6]
    ldu.l t6, 0[s0]
    add.l s7, t6, 11220
    smove a0, s3
    movei a1, 0
    movei a2, 0
    call lr, mu_vec2
    smove a0, s7
    smove a1, s3
    smove t0, s7
    smove t1, s3
    movei t2, 8
.L154:
    beq t2, zero, .L155
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L154
.L155:
    ldu.l t6, 0[s0]
    add.l t7, t6, 11204
    ldu.l t6, 0[s0]
    add.l t8, t6, 11196
    smove a0, t7
    smove a1, t8
    smove t0, t7
    smove t1, t8
    movei t2, 8
.L156:
    beq t2, zero, .L157
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L156
.L157:
    ldu.l t6, 0[s0]
    ldu.l t7, 4200[t6]
    st.l t7, 0[s2]
    ldu.l a1, 0[s2]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4200
    add.l t6, t7, 4
    smove a0, t6
    movei a2, 4
    # compare_zindex -> a3
    add.l a3, zero, 0x2110
    call lr, qsort
    st.l zero, 0[s1]
.L135:
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s1]
    bge t6, t7, .L158
    bra .L136
.L158:
    bra .L108
.L136:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4200
    add.l t6, t7, 4
    ldu.l t7, 0[s1]
    lsl t1, t7, 2
    add.l t0, t6, t7<<2
    ldu.l t6, 0[t0]
    st.l t6, 0[s4]
    ldu.l t6, 0[s1]
    bne t6, zero, .L159
    bra .L137
.L159:
    bra .L138
.L137:
    ldu.l t6, 0[s0]
    add.l t7, t6, 292
    add.l t6, t7, 4
    st.l t6, 0[s5]
    ldu.l t7, 0[s5]
    ldu.l t6, 0[s4]
    ldu.l t6, 0[t6]
    add.l t6, t6, 12
    smove t8, t7
    add.l t7, t7, 8
    st.l t6, 0[t7]
    bra .L139
.L138:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4200
    add.l t6, t7, 4
    ldu.l t7, 0[s1]
    add.l t8, t7, -1
    lsl t1, t8, 2
    add.l t0, t6, t8<<2
    ldu.l t6, 0[t0]
    st.l t6, 0[s6]
    ldu.l t7, 0[s6]
    ldu.l t7, 4[t7]
    ldu.l t6, 0[s4]
    ldu.l t6, 0[t6]
    add.l t6, t6, 12
    add.l t7, t7, 8
    st.l t6, 0[t7]
.L139:
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s1]
    add.l t8, t7, -1
    bne t6, t8, .L160
    bra .L140
.L160:
    bra .L142
.L140:
    ldu.l t6, 0[s0]
    add.l t7, t6, 292
    add.l t6, t7, 4
    smove t7, t6
    ldu.l t6, 0[s0]
    ldu.l t8, 292[t6]
    smove t1, t8
    adds.l t6, t7, t8
    ldu.l t7, 0[s4]
    ldu.l t7, 4[t7]
    smove t8, t7
    add.l t7, t7, 8
    st.l t6, 0[t7]
.L142:
    ldu.l t6, 0[s1]
    add.l t7, t6, 1
    st.l t7, 0[s1]
    bra .L135
.L108:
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
mu_bring_to_front:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    ldu.l t8, 0[sp]
    add.l t6, t8, 136
    ldu.l t8, 136[t8]
    add.l r0, t8, 1
    st.l r0, 0[t6]
    ldu.l t6, 4[sp]
    st.l r0, 56[t6]
    add.l sp, sp, 8
    jump lr
compare_zindex:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    ldu.l t6, 0[a1]
    ldu.l t6, 56[t6]
    ldu.l t8, 0[sp]
    ldu.l t8, 0[t8]
    ldu.l a0, 56[t8]
    subs.l a0, a0, t6
    add.l sp, sp, 8
    jump lr
mu_set_focus:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    ldu.l t7, 0[sp]
    st.l a1, 112[t7]
    ldu.l t7, 0[sp]
    movei t0, 1
    st.l t0, 140[t7]
    add.l sp, sp, 8
    jump lr
mu_get_id:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 24
    add.l t6, sp, 28
    add.l t7, sp, 32
    add.l t8, sp, 36
    add.l s1, sp, 40
    st.l a0, 24[sp]
    st.l a1, 28[sp]
    st.l a2, 32[sp]
    ldu.l fp, 4980[a0]
    smove r0, fp
    st.l fp, 36[sp]
    bge zero, fp, .L176
    bra .L173
.L176:
    bra .L174
.L173:
    ldu.l r0, 0[s0]
    add.l fp, r0, 4980
    add.l r0, fp, 4
    ldu.l fp, 0[t8]
    add.l t8, fp, -1
    lsl t1, t8, 2
    add.l t0, r0, t8<<2
    ldu.l t8, 0[t0]
    bra .L175
.L174:
    movei t8, 33052
    lsl t8, t8, 16
    movei t4, 40389
    adds.l t8, t8, t4
.L175:
    st.l t8, 0[s1]
    ldu.l a2, 0[t7]
    ldu.l a1, 0[t6]
    smove a0, s1
    call lr, hash
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s1]
    st.l t6, 116[t7]
    ldu.l a0, 0[s1]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 48
    jump lr
hash:
    add.l sp, sp, -24
    st.q s0, 0[sp]
    add.l t6, sp, 8
    add.l t8, sp, 16
    add.l r0, sp, 20
    st.l a0, 8[sp]
    st.l a1, 12[sp]
    st.l a2, 16[sp]
    st.l a1, 20[sp]
.L180:
    ldu.l t7, 0[t8]
    add.l fp, t7, -1
    st.l fp, 0[t8]
    beq t7, zero, .L183
    bra .L181
.L183:
    bra .L178
.L181:
    ldu.l t7, 0[t6]
    ldu.l fp, 0[t7]
    ldu.l t7, 0[r0]
    add.l s0, t7, 1
    st.l s0, 0[r0]
    ldu.b s0, 0[t7]
    movei t0, 255
    and s0, s0, t0
    and t7, s0, t0
    xor s0, fp, t7
    movei t1, 256
    lsl t1, t1, 16
    movei t4, 403
    adds.l t1, t1, t4
    mulu s0, t1
    getmd P, t7
    ldu.l fp, 0[t6]
    st.l t7, 0[fp]
    bra .L180
.L178:
    ldu.q s0, 0[sp]
    add.l sp, sp, 24
    jump lr
mu_push_id:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 32
    add.l s1, sp, 36
    add.l s2, sp, 40
    st.l a0, 32[sp]
    st.l a1, 36[sp]
    st.l a2, 40[sp]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 32
    bge t7, t1, .L189
    bra .L191
.L189:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 241
    # .str.7 -> a4
    add.l a4, zero, 0x80010ddc
    call lr, fprintf
    st.l a0, 44[sp]
    call lr, abort
.L191:
    ldu.l a2, 0[s2]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    call lr, mu_get_id
    ldu.l t6, 0[s0]
    add.l t7, t6, 4980
    add.l t6, t7, 4
    ldu.l t7, 0[s0]
    ldu.l t8, 4980[t7]
    add.l t7, t6, t8<<2
    st.l a0, 0[t7]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 48
    jump lr
mu_pop_id:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 16
    st.l a0, 16[sp]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L199
    bra .L201
.L199:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 246
    # .str.8 -> a4
    add.l a4, zero, 0x80010e39
    call lr, fprintf
    st.l a0, 20[sp]
    call lr, abort
.L201:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
mu_push_clip_rect:
    add.l sp, sp, -104
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    add.l s0, sp, 48
    add.l s1, sp, 64
    add.l s2, sp, 68
    add.l s3, sp, 84
    add.l t6, s0, 12
    st.l a1, 48[sp]
    smove a1, a0
    st.l a2, 52[sp]
    st.l a3, 56[sp]
    st.l a4, 60[sp]
    st.l a0, 64[sp]
    smove a0, s2
    call lr, mu_get_clip_rect
    ldu.l t6, 0[s1]
    add.l t7, t6, 4464
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 32
    bge t7, t1, .L209
    bra .L211
.L209:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 252
    # .str.9 -> a4
    add.l a4, zero, 0x80010e51
    call lr, fprintf
    st.l a0, 100[sp]
    call lr, abort
.L211:
    ldu.l t6, 0[s1]
    add.l t7, t6, 4464
    add.l t6, t7, 4
    ldu.l t7, 0[s1]
    add.l t8, t7, 4464
    smove t7, t8
    ldu.l t8, 0[t8]
    add.l s4, t6, t8<<4
    smove a0, s3
    smove a1, s0
    smove a2, s2
    call lr, intersect_rects
    smove a0, s4
    smove a1, s3
    smove t0, s4
    smove t1, s3
    movei t2, 16
.L214:
    beq t2, zero, .L215
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L214
.L215:
    ldu.l t6, 0[s1]
    add.l t7, t6, 4464
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 104
    jump lr
mu_pop_clip_rect:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 16
    st.l a0, 16[sp]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4464
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L221
    bra .L223
.L221:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 257
    # .str.10 -> a4
    add.l a4, zero, 0x80010eb4
    call lr, fprintf
    st.l a0, 20[sp]
    call lr, abort
.L223:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4464
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
mu_check_clip:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 32
    add.l s1, sp, 36
    add.l s2, sp, 56
    st.l a1, 36[sp]
    smove a1, a0
    st.l a2, 40[sp]
    st.l a3, 44[sp]
    st.l a4, 48[sp]
    st.l a0, 52[sp]
    smove a0, s2
    call lr, mu_get_clip_rect
    ldu.l r0, 8[s2]
    ldu.l t8, 0[s2]
    ldu.l t7, 0[s1]
    adds.l t6, t8, r0
    bge t6, t7, .L229
    bra .L232
.L229:
    ldu.l t8, 8[s1]
    ldu.l t7, 0[s1]
    adds.l t6, t7, t8
    ldu.l t8, 0[s2]
    smove t7, s2
    bge t6, t8, .L230
    bra .L232
.L230:
    ldu.l r0, 12[s2]
    ldu.l t8, 4[s2]
    ldu.l t7, 4[s1]
    adds.l t6, t8, r0
    bge t6, t7, .L231
    bra .L232
.L231:
    ldu.l t8, 12[s1]
    ldu.l t7, 4[s1]
    adds.l t6, t7, t8
    ldu.l t8, 4[s2]
    add.l t7, s2, 4
    bge t6, t8, .L243
    bra .L232
.L243:
    bra .L233
.L232:
    movei t0, 2
    st.l t0, 0[s0]
    bra .L239
.L233:
    ldu.l t8, 0[s2]
    ldu.l t7, 0[s1]
    smove t6, s2
    blt t7, t8, .L244
    bra .L234
.L244:
    bra .L238
.L234:
    ldu.l r0, 8[s2]
    ldu.l t8, 8[s1]
    ldu.l t7, 0[s1]
    adds.l t6, t7, t8
    ldu.l t8, 0[s2]
    adds.l t7, t8, r0
    blt t7, t6, .L245
    bra .L235
.L245:
    bra .L238
.L235:
    ldu.l t8, 4[s2]
    ldu.l t7, 4[s1]
    add.l t6, s2, 4
    blt t7, t8, .L246
    bra .L236
.L246:
    bra .L238
.L236:
    ldu.l r0, 12[s2]
    ldu.l t8, 12[s1]
    ldu.l t7, 4[s1]
    adds.l t6, t7, t8
    ldu.l t8, 4[s2]
    adds.l t7, t8, r0
    blt t7, t6, .L247
    bra .L237
.L247:
    bra .L238
.L237:
    st.l zero, 0[s0]
    bra .L239
.L238:
    movei t0, 1
    st.l t0, 0[s0]
.L239:
    ldu.l a0, 0[s0]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 72
    jump lr
mu_get_current_container:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 16
    st.l a0, 16[sp]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L252
    bra .L254
.L252:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 306
    # .str.12 -> a4
    add.l a4, zero, 0x80010ee6
    call lr, fprintf
    st.l a0, 20[sp]
    call lr, abort
.L254:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    add.l t6, t7, 4
    ldu.l t7, 0[s0]
    ldu.l t8, 4332[t7]
    add.l t0, t6, t8<<2
    ldu.l a0, -4[t0]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
get_container:
    add.l sp, sp, -88
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    add.l s5, sp, 76
    st.l a0, 60[sp]
    st.l a1, 64[sp]
    st.l a2, 68[sp]
    ldu.l a3, 64[sp]
    ldu.l t7, 60[sp]
    add.l t8, t7, 7356
    smove a1, t8
    movei a2, 48
    call lr, mu_pool_get
    st.l a0, 0[s5]
    ldu.l t6, 0[s5]
    blt t6, zero, .L267
    bra .L259
.L267:
    bra .L263
.L259:
    ldu.l t6, 0[s1]
    add.l t7, t6, 7740
    ldu.l t6, 0[s5]
    lsl t1, t6, 6
    add.l t8, t7, t6<<6
    ldu.l t7, 60[t8]
    add.l t6, t8, 60
    beq t7, zero, .L260
    bra .L261
.L260:
    ldu.l t6, 0[s3]
    movei t1, -1
    xor t7, t6, t1
    movei t1, 2048
    and t6, t7, t1
    beq t6, zero, .L269
    bra .L261
.L269:
    bra .L262
.L261:
    ldu.l a2, 0[s5]
    ldu.l t7, 0[s1]
    ldu.l a0, 0[s1]
    add.l t8, t7, 7356
    smove a1, t8
    call lr, mu_pool_update
.L262:
    ldu.l t6, 0[s1]
    add.l t7, t6, 7740
    ldu.l t6, 0[s5]
    lsl t1, t6, 6
    add.l t8, t7, t6<<6
    st.l t8, 0[s0]
    bra .L266
.L263:
    ldu.l t6, 0[s3]
    movei t1, 2048
    and t7, t6, t1
    beq t7, zero, .L270
    bra .L264
.L270:
    bra .L265
.L264:
    st.l zero, 0[s0]
    bra .L266
.L265:
    ldu.l a3, 0[s2]
    ldu.l t7, 0[s1]
    ldu.l a0, 0[s1]
    add.l t8, t7, 7356
    smove a1, t8
    movei a2, 48
    call lr, mu_pool_init
    st.l a0, 0[s5]
    ldu.l t6, 0[s1]
    add.l t7, t6, 7740
    ldu.l t6, 0[s5]
    add.l t8, t7, t6<<6
    st.l t8, 0[s4]
    ldu.l t6, 0[s4]
    smove a0, t6
    movei a1, 0
    movei a2, 64
    call lr, memset
    st.l a0, 80[sp]
    ldu.l t6, 0[s4]
    movei t0, 1
    st.l t0, 60[t6]
    ldu.l a1, 0[s4]
    ldu.l a0, 0[s1]
    call lr, mu_bring_to_front
    ldu.l t6, 0[s4]
    st.l t6, 0[s0]
.L266:
    ldu.l a0, 0[s0]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 88
    jump lr
mu_pool_get:
    add.l sp, sp, -56
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    add.l t6, sp, 24
    add.l t8, sp, 32
    add.l r0, sp, 36
    add.l fp, sp, 40
    add.l s0, sp, 44
    smove t1, a0
    st.l a0, 28[sp]
    st.l a1, 32[sp]
    st.l a2, 36[sp]
    st.l a3, 40[sp]
    st.l a0, 48[sp]
    st.l zero, 44[sp]
.L274:
    ldu.l s1, 0[r0]
    ldu.l t7, 0[s0]
    bge t7, s1, .L281
    bra .L275
.L281:
    bra .L279
.L275:
    ldu.l s1, 0[s0]
    ldu.l t7, 0[t8]
    lsl t1, s1, 3
    add.l s2, t7, s1<<3
    ldu.l t7, 0[fp]
    ldu.l s1, 0[s2]
    bne s1, t7, .L282
    bra .L276
.L282:
    bra .L278
.L276:
    ldu.l t7, 0[s0]
    st.l t7, 0[t6]
    bra .L280
.L278:
    ldu.l t7, 0[s0]
    add.l s1, t7, 1
    st.l s1, 0[s0]
    bra .L274
.L279:
    movei t0, -1
    st.l t0, 0[t6]
.L280:
    ldu.l a0, 0[t6]
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 56
    jump lr
mu_pool_update:
    add.l sp, sp, -16
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    st.l a2, 8[sp]
    ldu.l r0, 0[sp]
    ldu.l r0, 144[r0]
    add.l t8, a1, a2<<3
    st.l r0, 4[t8]
    add.l sp, sp, 16
    jump lr
mu_pool_init:
    add.l sp, sp, -80
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    add.l s0, sp, 48
    add.l s1, sp, 52
    add.l t6, sp, 56
    add.l s2, sp, 60
    add.l t7, sp, 64
    add.l s3, sp, 68
    add.l t8, sp, 72
    movei t0, -1
    st.l a0, 48[sp]
    st.l a1, 52[sp]
    st.l a2, 56[sp]
    st.l a3, 60[sp]
    st.l t0, 68[sp]
    ldu.l r0, 144[a0]
    st.l r0, 72[sp]
    st.l zero, 64[sp]
.L289:
    ldu.l fp, 0[t6]
    ldu.l r0, 0[t7]
    bge r0, fp, .L299
    bra .L290
.L299:
    bra .L295
.L290:
    ldu.l fp, 0[t7]
    ldu.l r0, 0[s1]
    lsl t1, fp, 3
    add.l s4, r0, fp<<3
    ldu.l r0, 0[t8]
    ldu.l fp, 4[s4]
    bge fp, r0, .L300
    bra .L291
.L300:
    bra .L293
.L291:
    ldu.l fp, 0[t7]
    ldu.l r0, 0[s1]
    lsl t1, fp, 3
    add.l s4, r0, fp<<3
    ldu.l fp, 4[s4]
    st.l fp, 0[t8]
    ldu.l r0, 0[t7]
    st.l r0, 0[s3]
.L293:
    ldu.l r0, 0[t7]
    add.l fp, r0, 1
    st.l fp, 0[t7]
    bra .L289
.L295:
    ldu.l t6, 0[s3]
    movei t0, -1
    bge t0, t6, .L296
    bra .L298
.L296:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 355
    # .str.13 -> a4
    add.l a4, zero, 0x80010f03
    call lr, fprintf
    st.l a0, 76[sp]
    call lr, abort
.L298:
    ldu.l t8, 0[s3]
    ldu.l t7, 0[s1]
    ldu.l t6, 0[s2]
    add.l r0, t7, t8<<3
    st.l t6, 0[r0]
    ldu.l a2, 0[s3]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    call lr, mu_pool_update
    ldu.l a0, 0[s3]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 80
    jump lr
mu_set_clip:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 24
    add.l s1, sp, 44
    st.l a1, 24[sp]
    movei a1, 2
    st.l a2, 28[sp]
    movei a2, 24
    st.l a3, 32[sp]
    st.l a4, 36[sp]
    st.l a0, 40[sp]
    call lr, mu_push_command
    st.l a0, 0[s1]
    ldu.l t6, 0[s1]
    smove t7, t6
    add.l t6, t6, 8
    smove a0, t6
    smove a1, s0
    smove t0, t6
    smove t1, s0
    movei t2, 16
.L305:
    beq t2, zero, .L303
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L305
.L303:
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 48
    jump lr
mu_draw_text:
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
    add.l s0, sp, 96
    add.l s1, sp, 104
    add.l s2, sp, 108
    add.l s3, sp, 112
    add.l s4, sp, 116
    add.l s5, sp, 120
    add.l s6, sp, 124
    add.l s7, sp, 140
    add.l s8, sp, 144
    st.l a4, 96[sp]
    st.l a5, 100[sp]
    st.l a0, 104[sp]
    st.l a1, 108[sp]
    st.l a2, 112[sp]
    st.l a3, 116[sp]
    ldu.l t6, 0[a0]
    smove s9, a4
    smove s10, a5
    smove a0, a1
    smove a1, a2
    smove a2, a3
    callr lr, t6
    st.l a0, 160[sp]
    ldu.l a0, 0[s2]
    ldu.l t6, 0[s1]
    ldu.l t6, 4[t6]
    callr lr, t6
    ldu.l a3, 160[sp]
    smove a4, a0
    smove a0, s6
    smove a1, s9
    smove a2, s10
    call lr, mu_rect
    ldu.l a4, 12[s6]
    ldu.l a3, 8[s6]
    ldu.l a2, 4[s6]
    ldu.l a1, 0[s6]
    ldu.l a0, 0[s1]
    add.l t7, s6, 12
    call lr, mu_check_clip
    st.l a0, 0[s7]
    ldu.l t6, 0[s7]
    movei t1, 2
    bne t6, t1, .L318
    bra .L308
.L318:
    bra .L311
    bra .L308
.L311:
    ldu.l t6, 0[s7]
    movei t1, 1
    bne t6, t1, .L319
    bra .L312
.L319:
    bra .L313
.L312:
    ldu.l a1, 0[s1]
    ldu.l s6, 0[s1]
    smove a0, s8
    call lr, mu_get_clip_rect
    ldu.l a4, 12[s8]
    ldu.l a3, 8[s8]
    ldu.l a2, 4[s8]
    ldu.l a1, 0[s8]
    add.l t6, s8, 12
    smove a0, s6
    call lr, mu_set_clip
.L313:
    ldu.l t6, 0[s4]
    bge t6, zero, .L320
    bra .L314
.L320:
    bra .L315
.L314:
    ldu.l a0, 0[s3]
    call lr, strlen
    st.l a0, 0[s4]
.L315:
    ldu.l t7, 0[s4]
    ldu.l a0, 0[s1]
    add.l a2, t7, 28
    movei a1, 4
    call lr, mu_push_command
    st.l a0, 0[s5]
    ldu.l a2, 0[s4]
    ldu.l a1, 0[s3]
    ldu.l t6, 0[s5]
    add.l t6, t6, 24
    smove a0, t6
    call lr, memcpy
    st.l a0, 164[sp]
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s5]
    add.l t6, t6, 24
    adds.l t8, t6, t7
    st.b zero, 0[t8]
    ldu.l t6, 0[s5]
    smove t7, t6
    add.l t6, t6, 12
    smove a0, t6
    smove a1, s0
    smove t0, t6
    smove t1, s0
    movei t2, 8
.L321:
    beq t2, zero, .L322
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L321
.L322:
    ldu.l t6, 0[s5]
    smove t7, t6
    add.l t6, t6, 20
    smove a0, t6
    smove a1, a6
    smove t0, t6
    smove t1, a6
    movei t2, 4
.L323:
    beq t2, zero, .L324
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L323
.L324:
    ldu.l t7, 0[s5]
    ldu.l t6, 0[s2]
    smove t8, t7
    add.l t7, t7, 8
    st.l t6, 0[t7]
    ldu.l t6, 0[s7]
    beq t6, zero, .L325
    bra .L316
.L325:
    bra .L308
.L316:
    ldu.q s10, 88[sp]
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s1]
    ldu.q s1, 16[sp]
    # unclipped_rect -> t0
    add.l t0, zero, 0x80010f40
    ldu.l t7, 0[t0]
    # unclipped_rect + 4 -> t0
    add.l t0, zero, 0x80010f44
    ldu.l t8, 0[t0]
    # unclipped_rect + 8 -> t0
    add.l t0, zero, 0x80010f48
    ldu.l r0, 0[t0]
    # unclipped_rect + 12 -> t0
    add.l t0, zero, 0x80010f4c
    ldu.l fp, 0[t0]
    smove a0, t6
    smove a1, t7
    smove a2, t8
    smove a3, r0
    smove a4, fp
    add.l sp, sp, 168
    jump mu_set_clip
.L308:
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
    add.l sp, sp, 168
    jump lr
mu_draw_icon:
    add.l sp, sp, -112
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    add.l s0, sp, 64
    add.l s1, sp, 80
    add.l s2, sp, 84
    add.l s3, sp, 88
    add.l s4, sp, 92
    add.l s5, sp, 96
    st.l a2, 64[sp]
    st.l a3, 68[sp]
    st.l a4, 72[sp]
    st.l a5, 76[sp]
    st.l a0, 80[sp]
    st.l a1, 84[sp]
    smove a1, a2
    smove a2, a3
    smove a3, a4
    add.l t7, s0, 12
    smove a4, a5
    call lr, mu_check_clip
    st.l a0, 0[s4]
    ldu.l t6, 0[s4]
    movei t1, 2
    bne t6, t1, .L335
    bra .L327
.L335:
    bra .L330
    bra .L327
.L330:
    ldu.l t6, 0[s4]
    movei t1, 1
    bne t6, t1, .L336
    bra .L331
.L336:
    bra .L332
.L331:
    ldu.l a1, 0[s1]
    ldu.l s6, 0[s1]
    smove a0, s5
    call lr, mu_get_clip_rect
    ldu.l a4, 12[s5]
    ldu.l a3, 8[s5]
    ldu.l a2, 4[s5]
    ldu.l a1, 0[s5]
    add.l t6, s5, 12
    smove a0, s6
    call lr, mu_set_clip
.L332:
    ldu.l a0, 0[s1]
    movei a1, 5
    movei a2, 32
    call lr, mu_push_command
    st.l a0, 0[s3]
    ldu.l t7, 0[s3]
    ldu.l t6, 0[s2]
    smove t8, t7
    add.l t7, t7, 24
    st.l t6, 0[t7]
    ldu.l t6, 0[s3]
    smove t7, t6
    add.l t6, t6, 8
    smove a0, t6
    smove a1, s0
    smove t0, t6
    smove t1, s0
    movei t2, 16
.L337:
    beq t2, zero, .L338
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L337
.L338:
    ldu.l t6, 0[s3]
    smove t7, t6
    add.l t6, t6, 28
    smove a0, t6
    smove a1, a6
    smove t0, t6
    smove t1, a6
    movei t2, 4
.L339:
    beq t2, zero, .L340
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L339
.L340:
    ldu.l t6, 0[s4]
    beq t6, zero, .L341
    bra .L333
.L341:
    bra .L327
.L333:
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s1]
    ldu.q s1, 16[sp]
    # unclipped_rect -> t0
    add.l t0, zero, 0x80010f40
    ldu.l t7, 0[t0]
    # unclipped_rect + 4 -> t0
    add.l t0, zero, 0x80010f44
    ldu.l t8, 0[t0]
    # unclipped_rect + 8 -> t0
    add.l t0, zero, 0x80010f48
    ldu.l r0, 0[t0]
    # unclipped_rect + 12 -> t0
    add.l t0, zero, 0x80010f4c
    ldu.l fp, 0[t0]
    smove a0, t6
    smove a1, t7
    smove a2, t8
    smove a3, r0
    smove a4, fp
    add.l sp, sp, 112
    jump mu_set_clip
.L327:
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 112
    jump lr
mu_layout_begin_column:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 36
    add.l s1, sp, 52
    smove s2, a0
    smove a1, a0
    st.l a0, 32[sp]
    smove a0, s0
    call lr, mu_layout_next
    smove a0, s1
    movei a1, 0
    movei a2, 0
    call lr, mu_vec2
    ldu.l lr, 0[sp]
    ldu.l fp, 12[s0]
    ldu.l r0, 8[s0]
    ldu.l t8, 4[s0]
    ldu.l t7, 0[s0]
    ldu.l s0, 0[s1]
    ldu.l s1, 4[s1]
    smove a0, s2
    ldu.q s2, 24[sp]
    smove a1, t7
    smove a2, t8
    smove a3, r0
    smove a4, fp
    smove a5, s0
    ldu.q s0, 8[sp]
    smove a6, s1
    ldu.q s1, 16[sp]
    add.l sp, sp, 64
    jump push_layout
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 64
    jump lr
mu_layout_next:
    add.l sp, sp, -96
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove s0, a0
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    add.l s5, sp, 88
    st.l a0, 56[sp]
    smove a0, a1
    st.l a1, 60[sp]
    call lr, get_layout
    st.l a0, 0[s2]
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    st.l t6, 0[s3]
    ldu.l t6, 0[s2]
    add.l t7, t6, 132
    ldu.l t6, 132[t6]
    beq t6, zero, .L376
    bra .L348
.L376:
    bra .L351
.L348:
    ldu.l t6, 0[s2]
    ldu.l t6, 132[t6]
    st.l t6, 0[s5]
    ldu.l t6, 0[s2]
    st.l zero, 132[t6]
    ldu.l t6, 0[s2]
    add.l t7, t6, 16
    smove a0, s4
    smove a1, t7
    smove t0, s4
    smove t1, t7
    movei t2, 16
.L377:
    beq t2, zero, .L378
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L377
.L378:
    ldu.l t6, 0[s5]
    movei t1, 2
    bne t6, t1, .L379
    bra .L349
.L379:
    bra .L365
.L349:
    ldu.l t6, 0[s1]
    add.l s5, t6, 120
    smove a0, s5
    smove a1, s4
    smove t0, s5
    smove t1, s4
    movei t2, 16
.L380:
    beq t2, zero, .L381
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L380
.L381:
    smove t6, s0
    smove t7, s5
    smove t0, s0
    smove t1, s5
    movei t2, 16
.L382:
    beq t2, zero, .L383
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L382
.L383:
    bra .L346
    bra .L365
.L351:
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s2]
    ldu.l t6, 124[t6]
    add.l t8, t7, 120
    ldu.l t7, 120[t7]
    bne t6, t7, .L384
    bra .L352
.L384:
    bra .L353
.L352:
    ldu.l t8, 0[s2]
    ldu.l t7, 0[s2]
    ldu.l a1, 120[t7]
    ldu.l a0, 0[s1]
    add.l r0, t8, 40
    add.l t8, r0, 4
    ldu.l a3, 0[t8]
    movei a2, 0
    call lr, mu_layout_row
.L353:
    ldu.l t6, 0[s2]
    ldu.l t7, 32[t6]
    st.l t7, 0[s4]
    ldu.l t6, 0[s2]
    add.l t7, t6, 32
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    st.l t7, 4[s4]
    ldu.l t6, 0[s2]
    add.l t7, t6, 120
    ldu.l t6, 120[t6]
    bge zero, t6, .L385
    bra .L354
.L385:
    bra .L355
.L354:
    ldu.l t6, 0[s2]
    add.l t7, t6, 56
    ldu.l t6, 0[s2]
    add.l t8, t6, 124
    ldu.l t6, 124[t6]
    lsl t1, t6, 2
    add.l t0, t7, t6<<2
    ldu.l t6, 0[t0]
    bra .L356
.L355:
    ldu.l t7, 0[s2]
    ldu.l t8, 40[t7]
    smove t6, t8
.L356:
    st.l t6, 8[s4]
    ldu.l t6, 0[s2]
    add.l t7, t6, 40
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    st.l t7, 12[s4]
    ldu.l t7, 8[s4]
    add.l t6, s4, 8
    bne t7, zero, .L386
    bra .L357
.L386:
    bra .L358
.L357:
    ldu.l t6, 0[s3]
    ldu.l t7, 4[t6]
    ldu.l t6, 0[s3]
    ldu.l t6, 12[t6]
    movei t1, 2
    mulu t6, t1
    getmd P, t8
    adds.l t6, t7, t8
    st.l t6, 8[s4]
.L358:
    ldu.l t7, 12[s4]
    add.l t6, s4, 12
    bne t7, zero, .L387
    bra .L359
.L387:
    bra .L360
.L359:
    ldu.l t6, 0[s3]
    add.l t7, t6, 4
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s3]
    ldu.l t6, 12[t6]
    movei t1, 2
    mulu t6, t1
    getmd P, t8
    adds.l t6, t7, t8
    st.l t6, 12[s4]
.L360:
    ldu.l t7, 8[s4]
    add.l t6, s4, 8
    bge t7, zero, .L388
    bra .L361
.L388:
    bra .L362
.L361:
    ldu.l t8, 0[s4]
    ldu.l t6, 0[s2]
    add.l t6, t6, 8
    ldu.l t7, 0[t6]
    subs.l t6, t7, t8
    ldu.l t8, 8[s4]
    add.l t7, t6, 1
    adds.l r0, t8, t7
    st.l r0, 8[s4]
.L362:
    ldu.l t7, 12[s4]
    add.l t6, s4, 12
    bge t7, zero, .L389
    bra .L363
.L389:
    bra .L364
.L363:
    ldu.l t8, 4[s4]
    ldu.l t6, 0[s2]
    add.l t6, t6, 12
    ldu.l t7, 0[t6]
    subs.l t6, t7, t8
    ldu.l t8, 12[s4]
    add.l t7, t6, 1
    adds.l r0, t8, t7
    st.l r0, 12[s4]
.L364:
    ldu.l t6, 0[s2]
    add.l t7, t6, 124
    ldu.l t6, 124[t6]
    add.l t8, t6, 1
    st.l t8, 0[t7]
.L365:
    ldu.l t6, 0[s3]
    ldu.l t6, 16[t6]
    ldu.l t7, 8[s4]
    adds.l t8, t7, t6
    ldu.l t6, 0[s2]
    add.l t7, t6, 32
    smove t6, t7
    ldu.l t7, 0[t7]
    adds.l r0, t7, t8
    st.l r0, 0[t6]
    ldu.l r0, 12[s4]
    ldu.l t8, 4[s4]
    ldu.l t6, 0[s2]
    ldu.l t6, 128[t6]
    adds.l t7, t8, r0
    ldu.l t8, 0[s3]
    ldu.l t8, 16[t8]
    adds.l r0, t7, t8
    bge r0, t6, .L390
    bra .L366
.L390:
    bra .L367
.L366:
    ldu.l t6, 0[s2]
    add.l t7, t6, 128
    ldu.l t6, 128[t6]
    bra .L368
.L367:
    ldu.l r0, 12[s4]
    ldu.l t8, 4[s4]
    adds.l t7, t8, r0
    ldu.l t8, 0[s3]
    ldu.l t8, 16[t8]
    adds.l r0, t7, t8
    smove t6, r0
.L368:
    ldu.l t7, 0[s2]
    st.l t6, 128[t7]
    ldu.l t8, 0[s4]
    ldu.l t6, 0[s2]
    ldu.l t7, 0[t6]
    adds.l r0, t8, t7
    st.l r0, 0[s4]
    ldu.l t8, 4[s4]
    ldu.l t6, 0[s2]
    add.l t6, t6, 4
    ldu.l t7, 0[t6]
    adds.l r0, t8, t7
    st.l r0, 4[s4]
    ldu.l r0, 8[s4]
    ldu.l t8, 0[s4]
    ldu.l t6, 0[s2]
    ldu.l t7, 48[t6]
    adds.l t6, t8, r0
    bge t6, t7, .L391
    bra .L369
.L391:
    bra .L370
.L369:
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    smove t6, t7
    ldu.l t7, 0[t7]
    bra .L371
.L370:
    ldu.l r0, 8[s4]
    ldu.l t8, 0[s4]
    adds.l t6, t8, r0
    smove t7, t6
.L371:
    ldu.l t6, 0[s2]
    st.l t7, 48[t6]
    ldu.l r0, 12[s4]
    ldu.l t8, 4[s4]
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    adds.l t6, t8, r0
    bge t6, t7, .L392
    bra .L372
.L392:
    bra .L373
.L372:
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    bra .L374
.L373:
    ldu.l r0, 12[s4]
    ldu.l t8, 4[s4]
    adds.l t6, t8, r0
    smove t7, t6
.L374:
    ldu.l t6, 0[s2]
    add.l t8, t6, 48
    add.l t6, t8, 4
    st.l t7, 0[t6]
    ldu.l t6, 0[s1]
    add.l s1, t6, 120
    smove a0, s1
    smove a1, s4
    smove t0, s1
    smove t1, s4
    movei t2, 16
.L393:
    beq t2, zero, .L394
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L393
.L394:
    smove t6, s0
    smove t7, s1
    smove t0, s0
    smove t1, s1
    movei t2, 16
.L395:
    beq t2, zero, .L346
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L395
.L346:
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 96
    jump lr
push_layout:
    add.l sp, sp, -280
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    add.l s0, sp, 72
    add.l s1, sp, 88
    add.l s2, sp, 96
    add.l s3, sp, 100
    add.l s4, sp, 240
    add.l s5, sp, 244
    add.l s6, sp, 260
    st.l a1, 72[sp]
    st.l a2, 76[sp]
    st.l a3, 80[sp]
    st.l a4, 84[sp]
    st.l a5, 88[sp]
    st.l a6, 92[sp]
    st.l a0, 96[sp]
    smove a0, s3
    movei a1, 0
    movei a2, 140
    st.l zero, 240[sp]
    call lr, memset
    st.l a0, 268[sp]
    ldu.l a4, 12[s0]
    ldu.l a3, 8[s0]
    ldu.l r0, 4[s1]
    ldu.l t8, 0[s1]
    ldu.l t7, 0[s0]
    smove s7, s3
    smove t6, s1
    subs.l a1, t7, t8
    ldu.l t8, 4[s0]
    add.l t7, s1, 4
    subs.l a2, t8, r0
    add.l t8, s0, 12
    smove a0, s5
    call lr, mu_rect
    smove a0, s7
    smove a1, s5
    smove t0, s7
    smove t1, s5
    movei t2, 16
.L406:
    beq t2, zero, .L407
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L406
.L407:
    add.l s0, s3, 48
    smove a0, s6
    movei a1, 65280
    lsl a1, a1, 16
    movei t4, 0
    movei a2, 65280
    lsl a2, a2, 16
    call lr, mu_vec2
    smove a0, s0
    smove a1, s6
    smove t0, s0
    smove t1, s6
    movei t2, 8
.L408:
    beq t2, zero, .L401
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L408
.L401:
    ldu.l t6, 0[s2]
    add.l t7, t6, 5112
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 16
    bge t7, t1, .L402
    bra .L404
.L402:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 283
    # .str.22 -> a4
    add.l a4, zero, 0x8001100b
    call lr, fprintf
    st.l a0, 272[sp]
    call lr, abort
.L404:
    ldu.l t6, 0[s2]
    add.l t7, t6, 5112
    add.l t6, t7, 4
    ldu.l t7, 0[s2]
    ldu.l t8, 5112[t7]
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t7, t6, t1
    smove a0, t7
    smove a1, s3
    smove t0, t7
    smove t1, s3
    movei t2, 140
.L411:
    beq t2, zero, .L412
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L411
.L412:
    ldu.l t6, 0[s2]
    add.l t7, t6, 5112
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l a0, 0[s2]
    movei a1, 1
    smove a2, s4
    movei a3, 0
    call lr, mu_layout_row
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
mu_layout_row:
    add.l sp, sp, -88
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    add.l s0, sp, 52
    add.l s1, sp, 56
    add.l s2, sp, 60
    add.l s3, sp, 64
    add.l s4, sp, 68
    st.l a0, 48[sp]
    st.l a1, 52[sp]
    st.l a2, 56[sp]
    st.l a3, 60[sp]
    call lr, get_layout
    st.l a0, 0[s3]
    ldu.l t6, 0[s1]
    beq t6, zero, .L422
    bra .L417
.L422:
    bra .L421
.L417:
    ldu.l t6, 0[s0]
    movei t0, 16
    blt t0, t6, .L418
    bra .L420
.L418:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 553
    # .str.17 -> a4
    add.l a4, zero, 0x80010f6c
    call lr, fprintf
    st.l a0, 76[sp]
    call lr, abort
.L420:
    ldu.l t6, 0[s3]
    add.l t7, t6, 56
    ldu.l t6, 0[s1]
    smove a0, t7
    smove a1, t6
    ldu.l t6, 0[s0]
    movei t1, 4
    mulu t6, t1
    getmd P, a2
    call lr, memcpy
    st.l a0, 80[sp]
.L421:
    ldu.l t7, 0[s3]
    ldu.l t6, 0[s0]
    st.l t6, 120[t7]
    ldu.l t7, 0[s3]
    ldu.l a2, 128[t7]
    ldu.l t6, 0[s3]
    add.l s0, t6, 32
    ldu.l t6, 0[s3]
    ldu.l a1, 136[t6]
    add.l t8, t7, 128
    smove a0, s4
    call lr, mu_vec2
    smove a0, s0
    smove a1, s4
    smove t0, s0
    smove t1, s4
    movei t2, 8
.L424:
    beq t2, zero, .L425
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L424
.L425:
    ldu.l t7, 0[s3]
    ldu.l t6, 0[s2]
    add.l t8, t7, 40
    add.l t7, t8, 4
    st.l t6, 0[t7]
    ldu.l t6, 0[s3]
    st.l zero, 124[t6]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 88
    jump lr
get_layout:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    ldu.l t7, 0[sp]
    add.l t8, t7, 5112
    add.l a0, t8, 4
    ldu.l t8, 0[sp]
    ldu.l t6, 5112[t8]
    add.l t8, t6, -1
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l a0, a0, t1
    add.l sp, sp, 8
    jump lr
mu_layout_end_column:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 32
    add.l s1, sp, 36
    add.l s2, sp, 40
    st.l a0, 32[sp]
    call lr, get_layout
    st.l a0, 0[s2]
    ldu.l t6, 0[s0]
    add.l t7, t6, 5112
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L434
    bra .L436
.L434:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 540
    # .str.16 -> a4
    add.l a4, zero, 0x80010f50
    call lr, fprintf
    st.l a0, 44[sp]
    call lr, abort
.L436:
    ldu.l t6, 0[s0]
    add.l t7, t6, 5112
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.l a0, 0[s0]
    call lr, get_layout
    st.l a0, 0[s1]
    ldu.l t6, 0[s1]
    ldu.l t7, 32[t6]
    ldu.l t6, 0[s2]
    ldu.l t8, 32[t6]
    ldu.l t6, 0[s2]
    ldu.l r0, 0[t6]
    adds.l t6, t8, r0
    ldu.l t8, 0[s1]
    ldu.l r0, 0[t8]
    subs.l t8, t6, r0
    bge t8, t7, .L451
    bra .L438
.L451:
    bra .L439
.L438:
    ldu.l t6, 0[s1]
    add.l t7, t6, 32
    smove t6, t7
    ldu.l t7, 0[t7]
    bra .L440
.L439:
    ldu.l t6, 0[s2]
    ldu.l t8, 32[t6]
    ldu.l t6, 0[s2]
    ldu.l r0, 0[t6]
    adds.l t6, t8, r0
    ldu.l t8, 0[s1]
    ldu.l r0, 0[t8]
    subs.l t8, t6, r0
    smove t7, t8
.L440:
    ldu.l t6, 0[s1]
    st.l t7, 32[t6]
    ldu.l t8, 0[s2]
    ldu.l t7, 0[s2]
    ldu.l t7, 128[t7]
    ldu.l t6, 0[s1]
    ldu.l t6, 128[t6]
    add.l t8, t8, 4
    ldu.l r0, 0[t8]
    adds.l t8, t7, r0
    ldu.l t7, 0[s1]
    add.l t7, t7, 4
    ldu.l r0, 0[t7]
    subs.l t7, t8, r0
    bge t7, t6, .L452
    bra .L441
.L452:
    bra .L442
.L441:
    ldu.l t6, 0[s1]
    add.l t7, t6, 128
    ldu.l t6, 128[t6]
    bra .L443
.L442:
    ldu.l t8, 0[s2]
    ldu.l t7, 0[s2]
    ldu.l t7, 128[t7]
    add.l t8, t8, 4
    ldu.l r0, 0[t8]
    adds.l t8, t7, r0
    ldu.l t7, 0[s1]
    add.l t7, t7, 4
    ldu.l r0, 0[t7]
    subs.l t7, t8, r0
    smove t6, t7
.L443:
    ldu.l t7, 0[s1]
    st.l t6, 128[t7]
    ldu.l t6, 0[s1]
    ldu.l t7, 48[t6]
    ldu.l t6, 0[s2]
    add.l t8, t6, 48
    smove t6, t8
    ldu.l t8, 0[t8]
    bge t8, t7, .L453
    bra .L444
.L453:
    bra .L445
.L444:
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    smove t6, t7
    ldu.l t7, 0[t7]
    bra .L446
.L445:
    ldu.l t6, 0[s2]
    ldu.l t8, 48[t6]
    smove t7, t8
.L446:
    ldu.l t6, 0[s1]
    st.l t7, 48[t6]
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s2]
    add.l t8, t6, 48
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    bge t8, t7, .L454
    bra .L447
.L454:
    bra .L448
.L447:
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    bra .L449
.L448:
    ldu.l t6, 0[s2]
    add.l t8, t6, 48
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    smove t7, t8
.L449:
    ldu.l t6, 0[s1]
    add.l t8, t6, 48
    add.l t6, t8, 4
    st.l t7, 0[t6]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 48
    jump lr
mu_draw_control_frame:
    add.l sp, sp, -72
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    add.l t6, sp, 32
    add.l t7, sp, 48
    add.l t8, sp, 52
    add.l r0, sp, 56
    smove s0, a7
    and fp, a7, 8
    st.l a2, 32[sp]
    st.l a3, 36[sp]
    st.l a4, 40[sp]
    st.l a5, 44[sp]
    st.l a0, 48[sp]
    st.l a1, 52[sp]
    st.l a6, 56[sp]
    st.l a7, 60[sp]
    beq fp, zero, .L464
    bra .L456
.L464:
    bra .L459
    bra .L456
.L459:
    ldu.l s0, 0[t8]
    ldu.l fp, 0[t7]
    ldu.l fp, 112[fp]
    bne fp, s0, .L465
    bra .L460
.L465:
    bra .L461
.L460:
    movei fp, 2
    bra .L462
.L461:
    ldu.l s0, 0[t8]
    ldu.l fp, 0[t7]
    ldu.l fp, 108[fp]
    se t8, fp, s0
    move t2, t8
    movei t0, 1
    and t2, t2, t0
    movei t1, 1
    smove fp, zero
    cmove.ne fp, t8, t1
    st.q t2, 64[sp]
.L462:
    ldu.l t8, 0[r0]
    adds.l s0, t8, fp
    st.l s0, 0[r0]
    ldu.l s2, 8[t6]
    ldu.l s1, 4[t6]
    ldu.l s0, 0[t6]
    ldu.l t6, 12[t6]
    ldu.l fp, 0[t7]
    ldu.l t8, 0[t7]
    ldu.l t7, 0[r0]
    ldu.l t8, 8[t8]
    smove a0, fp
    smove a1, s0
    ldu.q s0, 0[sp]
    smove a2, s1
    ldu.q s1, 8[sp]
    smove a3, s2
    ldu.q s2, 16[sp]
    smove a4, t6
    smove a5, t7
    add.l sp, sp, 72
    jump t8
.L456:
    ldu.q s2, 16[sp]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 72
    jump lr
mu_draw_control_text:
    add.l sp, sp, -136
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
    add.l s0, sp, 88
    add.l s1, sp, 104
    add.l s2, sp, 108
    add.l s3, sp, 112
    add.l s4, sp, 116
    add.l s5, sp, 120
    add.l s6, sp, 128
    add.l s7, sp, 132
    st.l a2, 88[sp]
    st.l a3, 92[sp]
    st.l a4, 96[sp]
    st.l a5, 100[sp]
    st.l a0, 104[sp]
    st.l a1, 108[sp]
    st.l a6, 112[sp]
    st.l a7, 116[sp]
    ldu.l t6, 104[a0]
    ldu.l t6, 0[t6]
    st.l t6, 128[sp]
    ldu.l t6, 0[a0]
    ldu.l a0, 128[sp]
    movei a2, -1
    callr lr, t6
    st.l a0, 0[s7]
    ldu.l a4, 12[s0]
    ldu.l a3, 8[s0]
    ldu.l a2, 4[s0]
    ldu.l a1, 0[s0]
    ldu.l a0, 0[s1]
    call lr, mu_push_clip_rect
    ldu.l a0, 0[s6]
    ldu.l t6, 0[s1]
    ldu.l t6, 4[t6]
    ldu.l s9, 12[s0]
    ldu.l s8, 4[s0]
    callr lr, t6
    subs.l t6, s9, a0
    movei t1, 2
    div t6, t1
    getmd Q, t7
    adds.l t6, s8, t7
    st.l t6, 4[s5]
    ldu.l t6, 0[s4]
    and t7, t6, 1
    beq t7, zero, .L475
    bra .L469
.L475:
    bra .L470
.L469:
    ldu.l t6, 0[s7]
    ldu.l t8, 8[s0]
    ldu.l t7, 0[s0]
    subs.l r0, t8, t6
    movei t1, 2
    div r0, t1
    getmd Q, t6
    adds.l t8, t7, t6
    smove t6, s5
    st.l t8, 0[s5]
    bra .L474
.L470:
    ldu.l t6, 0[s4]
    and t7, t6, 2
    beq t7, zero, .L476
    bra .L471
.L476:
    bra .L472
.L471:
    ldu.l t8, 8[s0]
    ldu.l t7, 0[s0]
    adds.l t6, t7, t8
    ldu.l t7, 0[s7]
    subs.l t8, t6, t7
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    subs.l t7, t8, t6
    smove t6, s5
    st.l t7, 0[s5]
    bra .L474
.L472:
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    ldu.l t7, 0[s0]
    adds.l t8, t7, t6
    st.l t8, 0[s5]
.L474:
    ldu.l a5, 4[s5]
    ldu.l a4, 0[s5]
    ldu.l r0, 0[s1]
    ldu.l r0, 104[r0]
    ldu.l a2, 0[s2]
    ldu.l a1, 0[s6]
    ldu.l a0, 0[s1]
    add.l fp, r0, 36
    ldu.l r0, 0[s3]
    add.l a6, fp, r0<<2
    movei a3, -1
    call lr, mu_draw_text
    ldu.q s9, 80[sp]
    ldu.q s8, 72[sp]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s1]
    ldu.q s1, 16[sp]
    smove a0, t6
    add.l sp, sp, 136
    jump mu_pop_clip_rect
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
    add.l sp, sp, 136
    jump lr
mu_mouse_over:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l t6, sp, 24
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l t8, a0, 11196
    st.l a1, 24[sp]
    st.l a2, 28[sp]
    st.l a3, 32[sp]
    st.l a4, 36[sp]
    st.l a0, 40[sp]
    ldu.l a5, 4[t8]
    smove a0, a1
    smove a1, a2
    smove a2, a3
    smove a3, a4
    ldu.l a4, 0[t8]
    add.l t7, t8, 4
    call lr, rect_overlaps_vec2
    beq a0, zero, .L483
    bra .L480
.L483:
    movei t6, 0
    bra .L482
.L480:
    ldu.l a1, 0[s0]
    smove a0, s1
    call lr, mu_get_clip_rect
    ldu.l a3, 12[s1]
    ldu.l a2, 8[s1]
    ldu.l a1, 4[s1]
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    add.l t7, t6, 11196
    ldu.l a5, 4[t7]
    ldu.l a4, 0[t7]
    add.l t6, t7, 4
    call lr, rect_overlaps_vec2
    beq a0, zero, .L484
    bra .L481
.L484:
    movei t6, 0
    bra .L482
.L481:
    ldu.l a0, 0[s0]
    call lr, in_hover_root
    sen t6, a0, zero
.L482:
    movei t0, 1
    and a0, t6, t0
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 64
    jump lr
rect_overlaps_vec2:
    add.l sp, sp, -32
    st.q s0, 0[sp]
    add.l t6, sp, 8
    add.l t7, sp, 24
    smove r0, a4
    smove t8, t6
    smove fp, a0
    st.l a0, 8[sp]
    st.l a1, 12[sp]
    st.l a2, 16[sp]
    st.l a3, 20[sp]
    st.l a4, 24[sp]
    st.l a5, 28[sp]
    blt a4, a0, .L492
    bra .L488
.L492:
    movei t6, 0
    bra .L491
.L488:
    ldu.l s0, 8[t6]
    ldu.l fp, 0[t6]
    ldu.l r0, 0[t7]
    adds.l t8, fp, s0
    bge r0, t8, .L493
    bra .L489
.L493:
    movei t6, 0
    bra .L491
.L489:
    ldu.l fp, 4[t6]
    ldu.l r0, 4[t7]
    add.l t8, t6, 4
    blt r0, fp, .L494
    bra .L490
.L494:
    movei t6, 0
    bra .L491
.L490:
    ldu.l r0, 4[t6]
    ldu.l t6, 12[t6]
    ldu.l t7, 4[t7]
    adds.l t8, r0, t6
    slts t6, t7, t8
.L491:
    movei t0, 1
    and a0, t6, t0
    ldu.q s0, 0[sp]
    add.l sp, sp, 32
    jump lr
in_hover_root:
    add.l sp, sp, -24
    st.q s0, 0[sp]
    add.l t6, sp, 8
    add.l t7, sp, 12
    add.l t8, sp, 16
    st.l a0, 12[sp]
    ldu.l fp, 4332[a0]
    st.l fp, 16[sp]
.L498:
    ldu.l r0, 0[t8]
    add.l fp, r0, -1
    st.l fp, 0[t8]
    beq r0, zero, .L506
    bra .L499
.L506:
    bra .L504
.L499:
    ldu.l r0, 0[t7]
    add.l fp, r0, 4332
    add.l r0, fp, 4
    ldu.l fp, 0[t8]
    lsl t1, fp, 2
    add.l t0, r0, fp<<2
    ldu.l fp, 0[t7]
    ldu.l r0, 0[t0]
    add.l s0, fp, 148
    ldu.l fp, 148[fp]
    bne r0, fp, .L507
    bra .L500
.L507:
    bra .L501
.L500:
    movei t0, 1
    st.l t0, 0[t6]
    bra .L505
.L501:
    ldu.l r0, 0[t7]
    add.l fp, r0, 4332
    add.l r0, fp, 4
    ldu.l fp, 0[t8]
    lsl t1, fp, 2
    add.l t0, r0, fp<<2
    ldu.l r0, 0[t0]
    smove fp, r0
    ldu.l r0, 0[r0]
    beq r0, zero, .L508
    bra .L504
.L508:
    bra .L498
    bra .L504
    bra .L498
.L504:
    st.l zero, 0[t6]
.L505:
    ldu.l a0, 0[t6]
    ldu.q s0, 0[sp]
    add.l sp, sp, 24
    jump lr
mu_update_control:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    add.l t6, sp, 40
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    st.l a2, 40[sp]
    st.l a3, 44[sp]
    st.l a4, 48[sp]
    st.l a5, 52[sp]
    st.l a0, 56[sp]
    st.l a1, 60[sp]
    smove a1, a2
    smove a2, a3
    smove a3, a4
    add.l t8, t6, 12
    smove a4, a5
    st.l a6, 64[sp]
    call lr, mu_mouse_over
    st.l a0, 0[s3]
    ldu.l t7, 0[s1]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    bne t6, t7, .L534
    bra .L512
.L534:
    bra .L513
.L512:
    ldu.l t6, 0[s0]
    movei t0, 1
    st.l t0, 140[t6]
.L513:
    ldu.l t6, 0[s2]
    and t7, t6, 4
    beq t7, zero, .L535
    bra .L510
.L535:
    bra .L515
    bra .L510
.L515:
    ldu.l t6, 0[s3]
    beq t6, zero, .L536
    bra .L516
.L536:
    bra .L518
.L516:
    ldu.l t6, 0[s0]
    add.l t7, t6, 11228
    ldu.l t6, 11228[t6]
    beq t6, zero, .L517
    bra .L518
.L517:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s1]
    add.l t8, t7, 108
    st.l t6, 108[t7]
.L518:
    ldu.l t7, 0[s1]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    bne t6, t7, .L538
    bra .L519
.L538:
    bra .L526
.L519:
    ldu.l t6, 0[s0]
    add.l t7, t6, 11232
    ldu.l t6, 11232[t6]
    beq t6, zero, .L539
    bra .L520
.L539:
    bra .L522
.L520:
    ldu.l t6, 0[s3]
    beq t6, zero, .L521
    bra .L522
.L521:
    ldu.l a0, 0[s0]
    movei a1, 0
    call lr, mu_set_focus
.L522:
    ldu.l t6, 0[s0]
    add.l t7, t6, 11228
    ldu.l t6, 11228[t6]
    beq t6, zero, .L523
    bra .L526
.L523:
    ldu.l t6, 0[s2]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 256
    beq t6, zero, .L542
    bra .L524
.L542:
    bra .L526
.L524:
    ldu.l a0, 0[s0]
    movei a1, 0
    call lr, mu_set_focus
.L526:
    ldu.l t7, 0[s1]
    ldu.l t6, 0[s0]
    ldu.l t6, 108[t6]
    bne t6, t7, .L543
    bra .L527
.L543:
    bra .L510
.L527:
    ldu.l t6, 0[s0]
    add.l t7, t6, 11232
    ldu.l t6, 11232[t6]
    beq t6, zero, .L544
    bra .L528
.L544:
    bra .L529
.L528:
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.l lr, 0[sp]
    ldu.l t7, 0[s1]
    ldu.q s1, 16[sp]
    ldu.l t6, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, t6
    smove a1, t7
    add.l sp, sp, 72
    jump mu_set_focus
    bra .L510
.L529:
    ldu.l t6, 0[s3]
    beq t6, zero, .L530
    bra .L510
.L530:
    ldu.l t6, 0[s0]
    st.l zero, 108[t6]
.L510:
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 72
    jump lr
mu_text:
    add.l sp, sp, -176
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
    add.l s0, sp, 96
    add.l s1, sp, 104
    add.l s2, sp, 108
    add.l s3, sp, 112
    add.l s4, sp, 116
    add.l s5, sp, 120
    add.l s6, sp, 124
    add.l s7, sp, 128
    add.l s8, sp, 144
    add.l s9, sp, 148
    add.l s10, sp, 152
    movei t0, -1
    st.l a0, 96[sp]
    st.l a1, 100[sp]
    st.l a1, 112[sp]
    st.l t0, 116[sp]
    ldu.l t6, 104[a0]
    ldu.l t6, 0[t6]
    st.l t6, 120[sp]
    ldu.l t6, 104[a0]
    add.l t7, t6, 36
    smove t6, t7
    smove a0, s6
    smove a1, t7
    smove t0, s6
    smove t1, t7
    movei t2, 4
.L566:
    beq t2, zero, .L567
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L566
.L567:
    ldu.l a0, 0[s0]
    call lr, mu_layout_begin_column
    ldu.l t1, 0[s0]
    st.l t1, 160[sp]
    ldu.l a0, 0[s5]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4
    ldu.l t6, 4[t6]
    smove t1, t6
    callr lr, t6
    smove a3, a0
    ldu.l a0, 160[sp]
    movei a1, 1
    smove a2, s4
    call lr, mu_layout_row
.L549:
    ldu.l a1, 0[s0]
    smove a0, s7
    call lr, mu_layout_next
    st.l zero, 0[s8]
    ldu.l t6, 0[s3]
    st.l t6, 0[s2]
    st.l t6, 0[s1]
.L550:
    ldu.l t6, 0[s3]
    st.l t6, 0[s9]
.L551:
    ldu.l t6, 0[s3]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    beq t7, zero, .L568
    bra .L552
.L568:
    movei t7, 0
    bra .L554
.L552:
    ldu.l t6, 0[s3]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 32
    beq t7, t1, .L569
    bra .L553
.L569:
    movei t7, 0
    bra .L554
.L553:
    ldu.l t6, 0[s3]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 10
    sen t7, t7, t1
.L554:
    beq t7, zero, .L570
    bra .L555
.L570:
    bra .L556
.L555:
    ldu.l t6, 0[s3]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    bra .L551
.L556:
    ldu.l fp, 0[s9]
    ldu.l r0, 0[s3]
    ldu.l a1, 0[s9]
    ldu.l a0, 0[s5]
    ldu.l t6, 0[s0]
    ldu.l t6, 0[t6]
    smove s4, r0
    smove r0, fp
    subs.l a2, s4, fp
    smove t1, t6
    callr lr, t6
    ldu.l t6, 0[s8]
    adds.l t7, t6, a0
    st.l t7, 0[s8]
    ldu.l t8, 8[s7]
    ldu.l t6, 0[s8]
    add.l t7, s7, 8
    bge t8, t6, .L571
    bra .L557
.L571:
    bra .L559
.L557:
    ldu.l t7, 0[s1]
    ldu.l t6, 0[s2]
    beq t6, t7, .L572
    bra .L563
.L572:
    bra .L559
    bra .L563
.L559:
    ldu.l a1, 0[s3]
    ldu.l a0, 0[s5]
    ldu.l t6, 0[s0]
    ldu.l t6, 0[t6]
    smove t1, t6
    movei a2, 1
    callr lr, t6
    ldu.l t6, 0[s8]
    adds.l t7, t6, a0
    st.l t7, 0[s8]
    ldu.l t6, 0[s3]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    st.l t6, 0[s2]
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    beq t7, zero, .L573
    bra .L561
.L573:
    movei t7, 0
    bra .L562
.L561:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 10
    sen t7, t7, t1
.L562:
    beq t7, zero, .L563
    bra .L550
.L563:
    ldu.l t1, 0[s5]
    ldu.l s4, 0[s0]
    st.l t1, 164[sp]
    ldu.l t1, 0[s1]
    st.l t1, 168[sp]
    ldu.l t7, 0[s1]
    ldu.l t6, 0[s2]
    smove t8, t6
    subs.l t2, t8, t7
    st.l t2, 172[sp]
    ldu.l a2, 4[s7]
    ldu.l a1, 0[s7]
    smove a0, s10
    call lr, mu_vec2
    ldu.l a3, 172[sp]
    ldu.l a2, 168[sp]
    ldu.l a1, 164[sp]
    ldu.l a5, 4[s10]
    ldu.l a4, 0[s10]
    smove a0, s4
    smove a6, s6
    call lr, mu_draw_text
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    beq t7, zero, .L565
    bra .L549
.L565:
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
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, t6
    add.l sp, sp, 176
    jump mu_layout_end_column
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
mu_label:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 40
    smove s1, a0
    smove s2, a1
    st.l a0, 32[sp]
    st.l a1, 36[sp]
    smove a1, a0
    smove a0, s0
    call lr, mu_layout_next
    ldu.l lr, 0[sp]
    ldu.l fp, 12[s0]
    ldu.l r0, 8[s0]
    ldu.l t8, 4[s0]
    ldu.l t7, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, s1
    ldu.q s1, 16[sp]
    smove a1, s2
    ldu.q s2, 24[sp]
    smove a2, t7
    smove a3, t8
    smove a4, r0
    smove a5, fp
    movei a6, 0
    movei a7, 0
    add.l sp, sp, 56
    jump mu_draw_control_text
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 56
    jump lr
mu_button_ex:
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
    add.l s0, sp, 88
    add.l s1, sp, 92
    add.l s2, sp, 96
    add.l s3, sp, 100
    add.l s4, sp, 104
    add.l s5, sp, 108
    add.l s6, sp, 112
    smove t6, a1
    st.l a0, 88[sp]
    st.l a1, 92[sp]
    st.l a2, 96[sp]
    st.l a3, 100[sp]
    st.l zero, 104[sp]
    beq a1, zero, .L592
    bra .L582
.L592:
    bra .L583
.L582:
    ldu.l a0, 0[s1]
    ldu.l s8, 0[s1]
    ldu.l s7, 0[s0]
    call lr, strlen
    smove a2, a0
    smove a0, s7
    smove a1, s8
    call lr, mu_get_id
    smove s9, a0
    bra .L584
.L583:
    ldu.l a0, 0[s0]
    smove a1, s2
    movei a2, 4
    call lr, mu_get_id
    smove s9, a0
.L584:
    st.l s9, 0[s5]
    ldu.l a1, 0[s0]
    smove a0, s6
    call lr, mu_layout_next
    ldu.l a5, 12[s6]
    ldu.l a4, 8[s6]
    ldu.l a3, 4[s6]
    ldu.l a2, 0[s6]
    ldu.l a6, 0[s3]
    ldu.l a1, 0[s5]
    ldu.l a0, 0[s0]
    add.l r0, s6, 12
    call lr, mu_update_control
    ldu.l t6, 0[s0]
    add.l t7, t6, 11232
    ldu.l t6, 11232[t6]
    movei t1, 1
    bne t6, t1, .L593
    bra .L585
.L593:
    bra .L587
.L585:
    ldu.l t7, 0[s5]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    bne t6, t7, .L594
    bra .L586
.L594:
    bra .L587
.L586:
    ldu.l t6, 0[s4]
    or t7, t6, 2
    st.l t7, 0[s4]
.L587:
    ldu.l a5, 12[s6]
    ldu.l a4, 8[s6]
    ldu.l a3, 4[s6]
    ldu.l a2, 0[s6]
    ldu.l a7, 0[s3]
    ldu.l a1, 0[s5]
    ldu.l a0, 0[s0]
    add.l r0, s6, 12
    movei a6, 6
    call lr, mu_draw_control_frame
    ldu.l t6, 0[s1]
    beq t6, zero, .L595
    bra .L588
.L595:
    bra .L589
.L588:
    ldu.l a5, 12[s6]
    ldu.l a4, 8[s6]
    ldu.l a3, 4[s6]
    ldu.l a2, 0[s6]
    ldu.l a7, 0[s3]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    add.l r0, s6, 12
    movei a6, 0
    call lr, mu_draw_control_text
.L589:
    ldu.l t6, 0[s2]
    beq t6, zero, .L596
    bra .L590
.L596:
    bra .L591
.L590:
    ldu.l a5, 12[s6]
    ldu.l a4, 8[s6]
    ldu.l a3, 4[s6]
    ldu.l a2, 0[s6]
    ldu.l t8, 0[s0]
    ldu.l t8, 104[t8]
    ldu.l a1, 0[s2]
    ldu.l a0, 0[s0]
    add.l r0, t8, 36
    smove a6, r0
    add.l r0, s6, 12
    call lr, mu_draw_icon
.L591:
    ldu.l a0, 0[s4]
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
mu_checkbox:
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
    add.l s0, sp, 72
    add.l s1, sp, 76
    add.l s2, sp, 80
    add.l s3, sp, 84
    add.l s4, sp, 88
    add.l s5, sp, 92
    add.l s6, sp, 108
    add.l s7, sp, 124
    st.l a0, 72[sp]
    st.l a1, 76[sp]
    smove a1, s2
    st.l a2, 80[sp]
    movei a2, 4
    st.l zero, 84[sp]
    call lr, mu_get_id
    st.l a0, 0[s4]
    ldu.l a1, 0[s0]
    smove a0, s5
    call lr, mu_layout_next
    ldu.l a4, 12[s5]
    ldu.l a3, 12[s5]
    ldu.l a2, 4[s5]
    ldu.l a1, 0[s5]
    smove a0, s6
    call lr, mu_rect
    ldu.l a5, 12[s5]
    ldu.l a4, 8[s5]
    ldu.l a3, 4[s5]
    ldu.l a2, 0[s5]
    ldu.l a1, 0[s4]
    ldu.l a0, 0[s0]
    add.l t8, s5, 12
    movei a6, 0
    call lr, mu_update_control
    ldu.l t6, 0[s0]
    add.l t7, t6, 11232
    ldu.l t6, 11232[t6]
    movei t1, 1
    bne t6, t1, .L605
    bra .L600
.L605:
    bra .L602
.L600:
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    bne t6, t7, .L606
    bra .L601
.L606:
    bra .L602
.L601:
    ldu.l t6, 0[s3]
    or t7, t6, 4
    st.l t7, 0[s3]
    ldu.l t6, 0[s2]
    ldu.l t7, 0[t6]
    sen t6, t7, zero
    movei t1, 1
    xor t7, t6, t1
    movei t0, 1
    and t7, t7, t0
    and t6, t7, t0
    ldu.l t7, 0[s2]
    st.l t6, 0[t7]
.L602:
    ldu.l a5, 12[s6]
    ldu.l a4, 8[s6]
    ldu.l a3, 4[s6]
    ldu.l a2, 0[s6]
    ldu.l a1, 0[s4]
    ldu.l a0, 0[s0]
    add.l t8, s6, 12
    movei a6, 9
    movei a7, 0
    call lr, mu_draw_control_frame
    ldu.l t6, 0[s2]
    ldu.l t7, 0[t6]
    beq t7, zero, .L607
    bra .L603
.L607:
    bra .L604
.L603:
    ldu.l a5, 12[s6]
    ldu.l a4, 8[s6]
    ldu.l a3, 4[s6]
    ldu.l a2, 0[s6]
    ldu.l t7, 0[s0]
    ldu.l t7, 104[t7]
    ldu.l a0, 0[s0]
    add.l t8, t7, 36
    smove a6, t8
    add.l t8, s6, 12
    movei a1, 2
    call lr, mu_draw_icon
.L604:
    ldu.l a4, 12[s5]
    ldu.l fp, 8[s6]
    ldu.l r0, 8[s5]
    ldu.l a2, 4[s5]
    ldu.l t8, 8[s6]
    ldu.l t7, 0[s5]
    add.l t6, s6, 8
    adds.l a1, t7, t8
    add.l t7, s6, 8
    subs.l a3, r0, fp
    add.l r0, s5, 12
    smove a0, s7
    call lr, mu_rect
    smove a0, s5
    smove a1, s7
    smove t0, s5
    smove t1, s7
    movei t2, 16
.L608:
    beq t2, zero, .L609
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L608
.L609:
    ldu.l a5, 12[s5]
    ldu.l a4, 8[s5]
    ldu.l a3, 4[s5]
    ldu.l a2, 0[s5]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_text
    ldu.l a0, 0[s3]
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
mu_textbox_raw:
    add.l sp, sp, -240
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
    add.l s0, sp, 96
    add.l s1, sp, 100
    add.l s2, sp, 104
    add.l s3, sp, 108
    add.l t6, sp, 112
    add.l s4, sp, 116
    add.l s5, sp, 120
    add.l s6, sp, 136
    add.l s7, sp, 140
    add.l s8, sp, 144
    add.l s9, sp, 148
    add.l s10, sp, 152
    add.l t0, sp, 156
    st.l t0, 160[sp]
    add.l t0, sp, 164
    st.l t0, 168[sp]
    add.l t0, sp, 172
    st.l t0, 176[sp]
    add.l t0, sp, 180
    st.l t0, 184[sp]
    add.l t0, sp, 188
    st.l t0, 192[sp]
    add.l t0, sp, 196
    st.l t0, 204[sp]
    add.l t0, sp, 208
    smove t7, a4
    st.l t0, 224[sp]
    st.l a0, 96[sp]
    smove a0, s5
    st.l a1, 100[sp]
    smove a1, a4
    smove t0, s5
    smove t1, a4
    movei t2, 16
    st.l a2, 104[sp]
    st.l a3, 108[sp]
    st.l a4, 112[sp]
    st.l a5, 116[sp]
.L636:
    beq t2, zero, .L637
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L636
.L637:
    st.l zero, 0[s6]
    ldu.l a5, 12[s5]
    ldu.l a4, 8[s5]
    ldu.l a3, 4[s5]
    ldu.l a2, 0[s5]
    ldu.l t8, 0[s4]
    ldu.l a1, 0[s3]
    ldu.l a0, 0[s0]
    or a6, t8, 256
    add.l t8, s5, 12
    call lr, mu_update_control
    ldu.l t7, 0[s3]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    bne t6, t7, .L638
    bra .L613
.L638:
    bra .L629
.L613:
    ldu.l a0, 0[s1]
    call lr, strlen
    st.l a0, 0[s7]
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s2]
    subs.l t8, t6, t7
    add.l t2, t8, -1
    st.l t2, 228[sp]
    ldu.l t6, 0[s0]
    add.l t7, t6, 11244
    smove a0, t7
    call lr, strlen
    ldu.l t0, 228[sp]
    bge t0, a0, .L639
    bra .L614
.L639:
    bra .L615
.L614:
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s2]
    subs.l t8, t6, t7
    add.l s2, t8, -1
    bra .L616
.L615:
    ldu.l t6, 0[s0]
    add.l t7, t6, 11244
    smove a0, t7
    call lr, strlen
    smove s2, a0
.L616:
    st.l s2, 0[s8]
    ldu.l t6, 0[s8]
    bge zero, t6, .L640
    bra .L617
.L640:
    bra .L618
.L617:
    ldu.l a2, 0[s8]
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s1]
    adds.l a0, t6, t7
    ldu.l t6, 0[s0]
    add.l t7, t6, 11244
    smove a1, t7
    call lr, memcpy
    st.l a0, 232[sp]
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s8]
    adds.l t8, t7, t6
    st.l t8, 0[s7]
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s1]
    smove t1, t7
    adds.l t8, t6, t7
    st.b zero, 0[t8]
    ldu.l t6, 0[s6]
    or t7, t6, 4
    st.l t7, 0[s6]
.L618:
    ldu.l t6, 0[s0]
    ldu.l t6, 11240[t6]
    and t7, t6, 8
    beq t7, zero, .L641
    bra .L619
.L641:
    bra .L626
.L619:
    ldu.l t6, 0[s7]
    bge zero, t6, .L642
    bra .L621
.L642:
    bra .L626
.L621:
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s1]
    add.l t8, t7, -1
    adds.l t0, t6, t8
    st.l t8, 0[s7]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    and t6, t6, 192
    movei t1, 128
    bne t6, t1, .L643
    bra .L622
.L643:
    movei t7, 0
    bra .L623
.L622:
    ldu.l t6, 0[s7]
    slts t7, zero, t6
.L623:
    beq t7, zero, .L644
    bra .L621
.L644:
    bra .L625
    bra .L621
.L625:
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s1]
    smove t1, t7
    adds.l t8, t6, t7
    st.b zero, 0[t8]
    ldu.l t6, 0[s6]
    or t7, t6, 4
    st.l t7, 0[s6]
.L626:
    ldu.l t6, 0[s0]
    ldu.l t6, 11240[t6]
    and t7, t6, 16
    beq t7, zero, .L645
    bra .L627
.L645:
    bra .L629
.L627:
    ldu.l a0, 0[s0]
    movei a1, 0
    call lr, mu_set_focus
    ldu.l t6, 0[s6]
    or t7, t6, 2
    st.l t7, 0[s6]
.L629:
    ldu.l a5, 12[s5]
    ldu.l a4, 8[s5]
    ldu.l a3, 4[s5]
    ldu.l a2, 0[s5]
    ldu.l a7, 0[s4]
    ldu.l a1, 0[s3]
    ldu.l a0, 0[s0]
    add.l r0, s5, 12
    movei a6, 9
    call lr, mu_draw_control_frame
    ldu.l t7, 0[s3]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    bne t6, t7, .L646
    bra .L630
.L646:
    bra .L634
.L630:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    add.l t7, t6, 36
    smove t6, t7
    smove a0, s9
    smove a1, t7
    smove t0, s9
    smove t1, t7
    movei t2, 4
.L647:
    beq t2, zero, .L648
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L647
.L648:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 0[t6]
    st.l t6, 0[s10]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s10]
    ldu.l t6, 0[s0]
    ldu.l t6, 0[t6]
    movei a2, -1
    callr lr, t6
    ldu.l t1, 160[sp]
    st.l a0, 0[t1]
    ldu.l a0, 0[s10]
    ldu.l t6, 0[s0]
    ldu.l t6, 4[t6]
    callr lr, t6
    ldu.l t1, 168[sp]
    st.l a0, 0[t1]
    ldu.l t1, 176[sp]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    ldu.l t7, 8[s5]
    subs.l t8, t7, t6
    ldu.l t6, 0[t0]
    subs.l t7, t8, t6
    add.l t6, t7, -1
    st.l t6, 0[t1]
    ldu.l t8, 0[s0]
    ldu.l t8, 104[t8]
    ldu.l t0, 176[sp]
    ldu.l t6, 0[t0]
    ldu.l t7, 0[s5]
    add.l r0, t8, 12
    ldu.l t8, 12[t8]
    bge t6, t8, .L649
    bra .L631
.L649:
    bra .L632
.L631:
    ldu.l t0, 176[sp]
    ldu.l t6, 0[t0]
    bra .L633
.L632:
    ldu.l t8, 0[s0]
    ldu.l t8, 104[t8]
    ldu.l t8, 12[t8]
    smove t6, t8
.L633:
    ldu.l t1, 184[sp]
    adds.l t8, t7, t6
    st.l t8, 0[t1]
    ldu.l t0, 168[sp]
    ldu.l t6, 0[t0]
    ldu.l t8, 12[s5]
    ldu.l t7, 4[s5]
    subs.l r0, t8, t6
    movei t1, 2
    div r0, t1
    getmd Q, t6
    ldu.l t1, 192[sp]
    adds.l t8, t7, t6
    st.l t8, 0[t1]
    ldu.l a4, 12[s5]
    ldu.l a3, 8[s5]
    ldu.l a2, 4[s5]
    ldu.l a1, 0[s5]
    ldu.l a0, 0[s0]
    call lr, mu_push_clip_rect
    ldu.l a0, 204[sp]
    ldu.l t0, 184[sp]
    ldu.l a1, 0[t0]
    ldu.l t0, 192[sp]
    ldu.l a2, 0[t0]
    ldu.l s7, 0[s1]
    ldu.l s3, 0[s10]
    ldu.l s2, 0[s0]
    call lr, mu_vec2
    ldu.l t6, 204[sp]
    ldu.l a4, 0[t6]
    ldu.l t6, 204[sp]
    add.l t6, t6, 4
    ldu.l a5, 0[t6]
    smove a0, s2
    smove a1, s3
    smove a2, s7
    movei a3, -1
    smove a6, s9
    call lr, mu_draw_text
    ldu.l a0, 224[sp]
    ldu.l t0, 184[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 160[sp]
    ldu.l t7, 0[t0]
    ldu.l t0, 192[sp]
    ldu.l a2, 0[t0]
    ldu.l t0, 168[sp]
    ldu.l a4, 0[t0]
    ldu.l s2, 0[s0]
    adds.l a1, t6, t7
    movei a3, 1
    call lr, mu_rect
    ldu.l t6, 224[sp]
    ldu.l a1, 0[t6]
    ldu.l t6, 224[sp]
    add.l t6, t6, 4
    ldu.l a2, 0[t6]
    ldu.l t6, 224[sp]
    add.l t6, t6, 8
    ldu.l a3, 0[t6]
    ldu.l t6, 224[sp]
    add.l t6, t6, 12
    ldu.l a4, 0[t6]
    smove a0, s2
    smove a5, s9
    call lr, mu_draw_rect
    ldu.l a0, 0[s0]
    call lr, mu_pop_clip_rect
    bra .L635
.L634:
    ldu.l a5, 12[s5]
    ldu.l a4, 8[s5]
    ldu.l a3, 4[s5]
    ldu.l a2, 0[s5]
    ldu.l a7, 0[s4]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    add.l r0, s5, 12
    movei a6, 0
    call lr, mu_draw_control_text
.L635:
    ldu.l a0, 0[s6]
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
    add.l sp, sp, 240
    jump lr
mu_textbox_ex:
    add.l sp, sp, -96
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    add.l s5, sp, 76
    st.l a0, 56[sp]
    st.l a1, 60[sp]
    smove a1, s1
    st.l a2, 64[sp]
    movei a2, 4
    st.l a3, 68[sp]
    call lr, mu_get_id
    st.l a0, 0[s4]
    ldu.l a1, 0[s0]
    smove a0, s5
    call lr, mu_layout_next
    ldu.l a5, 0[s3]
    ldu.l a3, 0[s4]
    ldu.l a2, 0[s2]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    smove a4, s5
    call lr, mu_textbox_raw
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 96
    jump lr
mu_slider_ex:
    add.l sp, sp, -368
    fmove vt0, va0
    fmove vt1, va1
    fmove vt2, va2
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
    add.l s2, sp, 112
    add.l s3, sp, 116
    add.l s4, sp, 120
    add.l s5, sp, 124
    add.l s6, sp, 128
    add.l s7, sp, 132
    add.l s8, sp, 136
    add.l s9, sp, 264
    add.l s10, sp, 280
    add.l t0, sp, 284
    st.l t0, 288[sp]
    add.l t0, sp, 292
    st.l t0, 296[sp]
    add.l t0, sp, 300
    st.l t0, 304[sp]
    add.l t0, sp, 308
    st.l t0, 312[sp]
    add.l t0, sp, 316
    st.l t0, 320[sp]
    add.l t0, sp, 324
    st.l t0, 340[sp]
    add.l t0, sp, 344
    fmove va0, vt0
    st.l t0, 360[sp]
    st.l a0, 108[sp]
    st.l a1, 112[sp]
    fst va0, 0[s3]
    fmove va0, vt1
    fst va0, 0[s4]
    fmove va0, vt2
    fst va0, 0[s5]
    st.l a2, 0[s6]
    st.l a3, 0[s7]
    ldu.l t1, 296[sp]
    st.l zero, 0[t1]
    ldu.l t1, 304[sp]
    ldu.l t6, 0[s2]
    fld vt0, 0[t6]
    fmove va0, vt0
    fst va0, 0[t1]
    ldu.l t1, 312[sp]
    ldu.l t0, 304[sp]
    fld vt0, 0[t0]
    fmove va0, vt0
    fst va0, 0[t1]
    ldu.l a0, 0[s1]
    smove a1, s2
    movei a2, 4
    call lr, mu_get_id
    ldu.l t1, 320[sp]
    st.l a0, 0[t1]
    ldu.l a0, 340[sp]
    ldu.l a1, 0[s1]
    call lr, mu_layout_next
    ldu.l a1, 312[sp]
    ldu.l t8, 340[sp]
    ldu.l a2, 0[t8]
    ldu.l t8, 340[sp]
    ldu.l t0, 320[sp]
    ldu.l a6, 0[t0]
    ldu.l a0, 0[s1]
    add.l t8, t8, 4
    ldu.l a3, 0[t8]
    ldu.l t8, 340[sp]
    add.l t8, t8, 8
    ldu.l a4, 0[t8]
    ldu.l t8, 340[sp]
    add.l t8, t8, 12
    ldu.l a5, 0[t8]
    call lr, number_textbox
    beq a0, zero, .L675
    bra .L656
.L675:
    bra .L657
.L656:
    ldu.l t0, 296[sp]
    ldu.l t6, 0[t0]
    st.l t6, 0[s0]
    bra .L674
.L657:
    ldu.l r0, 340[sp]
    ldu.l a2, 0[r0]
    ldu.l r0, 340[sp]
    ldu.l a6, 0[s7]
    ldu.l t0, 320[sp]
    ldu.l a1, 0[t0]
    ldu.l a0, 0[s1]
    add.l r0, r0, 4
    ldu.l a3, 0[r0]
    ldu.l r0, 340[sp]
    add.l r0, r0, 8
    ldu.l a4, 0[r0]
    ldu.l r0, 340[sp]
    add.l r0, r0, 12
    ldu.l a5, 0[r0]
    call lr, mu_update_control
    ldu.l t0, 320[sp]
    ldu.l t7, 0[t0]
    ldu.l t6, 0[s1]
    ldu.l t6, 112[t6]
    bne t6, t7, .L676
    bra .L658
.L676:
    bra .L662
.L658:
    ldu.l t7, 0[s1]
    ldu.l t7, 11232[t7]
    ldu.l t6, 0[s1]
    ldu.l t6, 11228[t6]
    or t8, t6, t7
    movei t1, 1
    bne t8, t1, .L677
    bra .L659
.L677:
    bra .L662
.L659:
    fld vt3, 0[s3]
    fld vt2, 0[s4]
    ldu.l t6, 0[s1]
    ldu.l t7, 11196[t6]
    ldu.l t6, 340[sp]
    ldu.l t8, 0[t6]
    fld vt0, 0[s3]
    subs.l t6, t7, t8
    itof va0, t6
    ldu.l t6, 340[sp]
    fmove vt1, va0
    fmove va0, vt2
    fmove va1, vt3
    fsub va0, va0, va1
    fmove vt4, va0
    fmove va0, vt1
    fmove va1, vt4
    fmul va0, va0, va1
    fmove vt2, va0
    add.l t6, t6, 8
    ldu.l t7, 0[t6]
    itof va0, t7
    fmove vt1, va0
    fmove va0, vt2
    fmove va1, vt1
    fdiv va0, va1
    setef va0
    ldu.l t1, 312[sp]
    fmove vt3, va0
    fmove va0, vt0
    fmove va1, vt3
    fadd va0, va0, va1
    fmove vt1, va0
    fmove va0, vt1
    fst va0, 0[t1]
    fld vt0, 0[s5]
    fmove va0, vt0
    movei t0, 0
    st.l t0, 96[sp]
    fld va1, 96[sp]
    feq t2, va0, va1
    xor t2, t2, 1
    smove t6, t2
    beq t2, zero, .L678
    bra .L660
.L678:
    bra .L662
.L660:
    fld vt1, 0[s5]
    ldu.l t0, 312[sp]
    fld vt0, 0[t0]
    fmove va0, vt1
    movei t0, 16384
    lsl t0, t0, 16
    movei t4, 0
    st.l t0, 96[sp]
    fld va1, 96[sp]
    fdiv va0, va1
    setef va0
    fmove vt2, va0
    fmove va0, vt0
    fld vt0, 0[s5]
    fmove va1, vt2
    fadd va0, va0, va1
    fmove vt1, va0
    fmove va0, vt1
    fmove va1, vt0
    fdiv va0, va1
    setef va0
    ldu.l t1, 312[sp]
    fld vt1, 0[s5]
    fmove vt2, va0
    fmove va0, vt2
    ftoi t6, va0
    itof va0, t6
    fmove vt0, va0
    fmove va0, vt0
    fmove va1, vt1
    fmul va0, va0, va1
    fmove vt2, va0
    fmove va0, vt2
    fst va0, 0[t1]
.L662:
    ldu.l t0, 312[sp]
    fld vt2, 0[t0]
    fld vt1, 0[s3]
    fld vt0, 0[s4]
    fmove va0, vt1
    fmove va1, vt2
    flt t2, va1, va0
    smove t6, t2
    beq t2, zero, .L679
    bra .L663
.L679:
    bra .L664
.L663:
    fld vt1, 0[s3]
    fmove vt3, vt1
    bra .L665
.L664:
    ldu.l t0, 312[sp]
    fld vt2, 0[t0]
    fmove vt3, vt2
.L665:
    fmove va0, vt0
    fmove va1, vt3
    flt t2, va0, va1
    smove t6, t2
    beq t2, zero, .L680
    bra .L666
.L680:
    bra .L667
.L666:
    fld vt0, 0[s4]
    fmove vt1, vt0
    bra .L671
.L667:
    ldu.l t0, 312[sp]
    fld vt2, 0[t0]
    fld vt1, 0[s3]
    fmove va0, vt1
    fmove va1, vt2
    flt t2, va1, va0
    smove t6, t2
    beq t2, zero, .L681
    bra .L668
.L681:
    bra .L669
.L668:
    fld vt1, 0[s3]
    fmove vt3, vt1
    bra .L670
.L669:
    ldu.l t0, 312[sp]
    fld vt2, 0[t0]
    fmove vt3, vt2
.L670:
    fmove vt1, vt3
.L671:
    ldu.l t1, 312[sp]
    fmove va0, vt1
    fst va0, 0[t1]
    ldu.l t6, 0[s2]
    fmove va0, vt1
    fst va0, 0[t6]
    ldu.l t0, 304[sp]
    fld vt0, 0[t0]
    ldu.l t0, 312[sp]
    fld vt1, 0[t0]
    fmove va0, vt0
    fmove va1, vt1
    feq t2, va0, va1
    xor t2, t2, 1
    smove t6, t2
    beq t2, zero, .L682
    bra .L672
.L682:
    bra .L673
.L672:
    ldu.l t1, 296[sp]
    ldu.l t0, 296[sp]
    ldu.l t6, 0[t0]
    or t7, t6, 4
    st.l t7, 0[t1]
.L673:
    ldu.l r0, 340[sp]
    ldu.l a2, 0[r0]
    ldu.l r0, 340[sp]
    ldu.l a7, 0[s7]
    ldu.l t0, 320[sp]
    ldu.l a1, 0[t0]
    ldu.l a0, 0[s1]
    add.l r0, r0, 4
    ldu.l a3, 0[r0]
    ldu.l r0, 340[sp]
    add.l r0, r0, 8
    ldu.l a4, 0[r0]
    ldu.l r0, 340[sp]
    add.l r0, r0, 12
    ldu.l a5, 0[r0]
    movei a6, 9
    call lr, mu_draw_control_frame
    ldu.l t1, 288[sp]
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    add.l t7, t6, 32
    ldu.l t6, 32[t6]
    st.l t6, 0[t1]
    ldu.l t6, 340[sp]
    fld vt1, 0[s3]
    ldu.l t0, 312[sp]
    fld vt0, 0[t0]
    ldu.l t0, 288[sp]
    fmove va0, vt0
    fmove va1, vt1
    fsub va0, va0, va1
    fmove vt2, va0
    add.l t6, t6, 8
    ldu.l t7, 0[t6]
    ldu.l t6, 0[t0]
    subs.l t8, t7, t6
    itof va0, t8
    fmove vt0, va0
    fmove va0, vt2
    fld vt2, 0[s3]
    fmove va1, vt0
    fld vt0, 0[s4]
    fmul va0, va0, va1
    fmove vt1, va0
    fmove va0, vt0
    fmove va1, vt2
    fsub va0, va0, va1
    fmove vt3, va0
    fmove va0, vt1
    fmove va1, vt3
    fdiv va0, va1
    setef va0
    fmove vt0, va0
    fmove va0, vt0
    ftoi t6, va0
    st.l t6, 0[s10]
    ldu.l a0, 360[sp]
    ldu.l r0, 340[sp]
    ldu.l t0, 288[sp]
    ldu.l a3, 0[t0]
    ldu.l t6, 340[sp]
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s10]
    adds.l a1, t7, t6
    ldu.l t6, 340[sp]
    add.l t6, t6, 4
    ldu.l a2, 0[t6]
    add.l r0, r0, 12
    ldu.l a4, 0[r0]
    call lr, mu_rect
    ldu.l t0, 360[sp]
    smove a0, s9
    smove a1, t0
    smove t0, s9
    smove t1, a1
    movei t2, 16
.L683:
    beq t2, zero, .L684
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L683
.L684:
    ldu.l a5, 12[s9]
    ldu.l a4, 8[s9]
    ldu.l a3, 4[s9]
    ldu.l a2, 0[s9]
    ldu.l a7, 0[s7]
    ldu.l t0, 320[sp]
    ldu.l a1, 0[t0]
    ldu.l a0, 0[s1]
    add.l r0, s9, 12
    movei a6, 6
    call lr, mu_draw_control_frame
    ldu.l t0, 312[sp]
    fld vt0, 0[t0]
    ldu.l a1, 0[s6]
    smove a0, s8
    fmove va0, vt0
    ftoi a2, va0
    # sprintf -> t1
    add.l t1, zero, 0x10328
    callr lr, t1
    st.l a0, 364[sp]
    ldu.l r0, 340[sp]
    ldu.l a2, 0[r0]
    ldu.l r0, 340[sp]
    ldu.l a7, 0[s7]
    ldu.l a0, 0[s1]
    smove a1, s8
    add.l r0, r0, 4
    ldu.l a3, 0[r0]
    ldu.l r0, 340[sp]
    add.l r0, r0, 8
    ldu.l a4, 0[r0]
    ldu.l r0, 340[sp]
    add.l r0, r0, 12
    ldu.l a5, 0[r0]
    movei a6, 0
    call lr, mu_draw_control_text
    ldu.l t0, 296[sp]
    ldu.l t6, 0[t0]
    st.l t6, 0[s0]
.L674:
    ldu.l a0, 0[s0]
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
    add.l sp, sp, 368
    jump lr
number_textbox:
    add.l sp, sp, -104
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    add.l s0, sp, 64
    add.l s1, sp, 68
    add.l s2, sp, 84
    add.l s3, sp, 88
    add.l s4, sp, 92
    add.l s5, sp, 96
    st.l a2, 68[sp]
    st.l a3, 72[sp]
    st.l a4, 76[sp]
    st.l a5, 80[sp]
    st.l a0, 84[sp]
    st.l a1, 88[sp]
    st.l a6, 92[sp]
    ldu.l t6, 11232[a0]
    add.l t7, a0, 11232
    movei t1, 1
    bne t6, t1, .L699
    bra .L688
.L699:
    bra .L691
.L688:
    ldu.l t6, 0[s2]
    ldu.l t6, 11236[t6]
    and t7, t6, 1
    beq t7, zero, .L700
    bra .L689
.L700:
    bra .L691
.L689:
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s2]
    ldu.l t6, 108[t6]
    bne t6, t7, .L701
    bra .L690
.L701:
    bra .L691
.L690:
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s4]
    add.l t8, t7, 288
    st.l t6, 288[t7]
    ldu.l t6, 0[s2]
    add.l t7, t6, 160
    smove a0, t7
    ldu.l t7, 0[s3]
    fld vt0, 0[t7]
    fmove va0, vt0
    ftoi a2, va0
    # sprintf -> t1
    add.l t1, zero, 0x10328
    # .str.23 -> a1
    add.l a1, zero, 0x80011074
    callr lr, t1
    st.l a0, 100[sp]
.L691:
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s2]
    ldu.l t6, 288[t6]
    bne t6, t7, .L702
    bra .L692
.L702:
    bra .L697
.L692:
    ldu.l a3, 0[s4]
    ldu.l t7, 0[s2]
    ldu.l a0, 0[s2]
    add.l t8, t7, 160
    smove a1, t8
    movei a2, 127
    smove a4, s1
    movei a5, 0
    call lr, mu_textbox_raw
    st.l a0, 0[s5]
    ldu.l t6, 0[s5]
    and t7, t6, 2
    beq t7, zero, .L693
    bra .L694
.L693:
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s2]
    ldu.l t6, 112[t6]
    beq t6, t7, .L704
    bra .L694
.L704:
    bra .L695
.L694:
    ldu.l t6, 0[s2]
    add.l t7, t6, 160
    smove a0, t7
    call lr, atoi
    ldu.l t6, 0[s3]
    itof va0, a0
    fmove vt0, va0
    fmove va0, vt0
    fst va0, 0[t6]
    ldu.l t6, 0[s2]
    add.l t7, t6, 288
    st.l zero, 288[t6]
    bra .L697
.L695:
    movei t0, 1
    st.l t0, 0[s0]
    bra .L698
.L697:
    st.l zero, 0[s0]
.L698:
    ldu.l a0, 0[s0]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 104
    jump lr
mu_number_ex:
    add.l sp, sp, -288
    fmove vt0, va0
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
    add.l s2, sp, 112
    add.l s3, sp, 116
    add.l s4, sp, 120
    add.l s5, sp, 124
    add.l s6, sp, 128
    add.l s7, sp, 256
    add.l s8, sp, 260
    add.l s9, sp, 264
    add.l s10, sp, 280
    fmove va0, vt0
    st.l a0, 108[sp]
    st.l a1, 112[sp]
    fst va0, 0[s3]
    st.l a2, 0[s4]
    st.l a3, 0[s5]
    st.l zero, 0[s7]
    ldu.l a0, 0[s1]
    smove a1, s2
    movei a2, 4
    call lr, mu_get_id
    st.l a0, 0[s8]
    ldu.l a1, 0[s1]
    smove a0, s9
    call lr, mu_layout_next
    ldu.l t6, 0[s2]
    fld vt0, 0[t6]
    fmove va0, vt0
    fst va0, 0[s10]
    ldu.l a5, 12[s9]
    ldu.l a4, 8[s9]
    ldu.l a3, 4[s9]
    ldu.l a2, 0[s9]
    ldu.l a6, 0[s8]
    ldu.l a1, 0[s2]
    ldu.l a0, 0[s1]
    add.l r0, s9, 12
    call lr, number_textbox
    beq a0, zero, .L716
    bra .L708
.L716:
    bra .L709
.L708:
    ldu.l t6, 0[s7]
    st.l t6, 0[s0]
    bra .L715
.L709:
    ldu.l a5, 12[s9]
    ldu.l a4, 8[s9]
    ldu.l a3, 4[s9]
    ldu.l a2, 0[s9]
    ldu.l a6, 0[s5]
    ldu.l a1, 0[s8]
    ldu.l a0, 0[s1]
    add.l r0, s9, 12
    call lr, mu_update_control
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s1]
    ldu.l t6, 112[t6]
    bne t6, t7, .L717
    bra .L710
.L717:
    bra .L712
.L710:
    ldu.l t6, 0[s1]
    add.l t7, t6, 11228
    ldu.l t6, 11228[t6]
    movei t1, 1
    bne t6, t1, .L718
    bra .L711
.L718:
    bra .L712
.L711:
    fld vt1, 0[s3]
    ldu.l t6, 0[s1]
    add.l t7, t6, 11212
    smove t6, t7
    ldu.l t6, 0[s2]
    ldu.l t7, 0[t7]
    itof va0, t7
    fmove vt0, va0
    fmove va0, vt0
    fld vt0, 0[t6]
    fmove va1, vt1
    fmul va0, va0, va1
    fmove vt2, va0
    fmove va0, vt0
    fmove va1, vt2
    fadd va0, va0, va1
    fmove vt1, va0
    fmove va0, vt1
    fst va0, 0[t6]
.L712:
    fld vt1, 0[s10]
    ldu.l t6, 0[s2]
    fld vt0, 0[t6]
    fmove va0, vt0
    fmove va1, vt1
    feq t2, va0, va1
    xor t2, t2, 1
    smove t6, t2
    beq t2, zero, .L719
    bra .L713
.L719:
    bra .L714
.L713:
    ldu.l t6, 0[s7]
    or t7, t6, 4
    st.l t7, 0[s7]
.L714:
    ldu.l a5, 12[s9]
    ldu.l a4, 8[s9]
    ldu.l a3, 4[s9]
    ldu.l a2, 0[s9]
    ldu.l a7, 0[s5]
    ldu.l a1, 0[s8]
    ldu.l a0, 0[s1]
    add.l r0, s9, 12
    movei a6, 9
    call lr, mu_draw_control_frame
    ldu.l t8, 0[s2]
    fld vt0, 0[t8]
    ldu.l a1, 0[s4]
    smove a0, s6
    fmove va0, vt0
    ftoi a2, va0
    # sprintf -> t1
    add.l t1, zero, 0x10328
    callr lr, t1
    st.l a0, 284[sp]
    ldu.l a5, 12[s9]
    ldu.l a4, 8[s9]
    ldu.l a3, 4[s9]
    ldu.l a2, 0[s9]
    ldu.l a7, 0[s5]
    ldu.l a0, 0[s1]
    smove a1, s6
    movei a6, 0
    call lr, mu_draw_control_text
    ldu.l t6, 0[s7]
    st.l t6, 0[s0]
.L715:
    ldu.l a0, 0[s0]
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
    add.l sp, sp, 288
    jump lr
mu_header_ex:
    add.l sp, sp, -16
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    st.l a2, 8[sp]
    ldu.l r0, 0[sp]
    smove t7, a2
    smove a0, r0
    movei a2, 0
    smove a3, t7
    add.l sp, sp, 16
    jump header
    add.l sp, sp, 16
    jump lr
header:
    add.l sp, sp, -224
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
    add.l s2, sp, 112
    add.l s3, sp, 116
    add.l s4, sp, 120
    add.l s5, sp, 136
    add.l s6, sp, 140
    add.l s7, sp, 144
    add.l s8, sp, 148
    add.l s9, sp, 152
    add.l s10, sp, 156
    add.l t0, sp, 172
    st.l t0, 188[sp]
    st.l a0, 104[sp]
    st.l a1, 108[sp]
    st.l a2, 112[sp]
    st.l a3, 116[sp]
    st.l a0, 192[sp]
    smove a0, a1
    st.l a1, 196[sp]
    call lr, strlen
    ldu.l a1, 196[sp]
    smove a2, a0
    ldu.l a0, 192[sp]
    call lr, mu_get_id
    st.l a0, 0[s7]
    ldu.l a3, 0[s7]
    ldu.l t7, 0[s0]
    ldu.l a0, 0[s0]
    add.l t8, t7, 10812
    smove a1, t8
    movei a2, 48
    call lr, mu_pool_get
    movei t0, -1
    st.l a0, 0[s8]
    st.l t0, 0[s9]
    ldu.l a0, 0[s0]
    movei a1, 1
    smove a2, s9
    movei a3, 0
    call lr, mu_layout_row
    ldu.l t6, 0[s8]
    slts t7, t6, zero
    se t7, t7, zero
    movei t0, 1
    and t6, t7, t0
    st.l t6, 0[s5]
    ldu.l t6, 0[s3]
    movei t1, 4096
    and t7, t6, t1
    beq t7, zero, .L744
    bra .L726
.L744:
    bra .L727
.L726:
    ldu.l t6, 0[s5]
    sen t7, t6, zero
    movei t1, 1
    xor t6, t7, t1
    movei t0, 1
    and t6, t6, t0
    and t7, t6, t0
    bra .L728
.L727:
    ldu.l t6, 0[s5]
    smove t7, t6
.L728:
    st.l t7, 0[s6]
    ldu.l a1, 0[s0]
    smove a0, s10
    call lr, mu_layout_next
    smove a0, s4
    smove a1, s10
    smove t0, s4
    smove t1, s10
    movei t2, 16
.L745:
    beq t2, zero, .L746
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L745
.L746:
    ldu.l a5, 12[s4]
    ldu.l a4, 8[s4]
    ldu.l a3, 4[s4]
    ldu.l a2, 0[s4]
    ldu.l a1, 0[s7]
    ldu.l a0, 0[s0]
    add.l t8, s4, 12
    movei a6, 0
    call lr, mu_update_control
    ldu.l t6, 0[s0]
    add.l t7, t6, 11232
    ldu.l t6, 11232[t6]
    movei t1, 1
    bne t6, t1, .L747
    bra .L729
.L747:
    movei t8, 0
    bra .L730
.L729:
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    se t8, t6, t7
.L730:
    ldu.l t7, 0[s5]
    movei t0, 1
    and t6, t8, t0
    xor t8, t7, t6
    st.l t8, 0[s5]
    ldu.l t6, 0[s8]
    blt t6, zero, .L748
    bra .L731
.L748:
    bra .L735
.L731:
    ldu.l t6, 0[s5]
    beq t6, zero, .L749
    bra .L732
.L749:
    bra .L733
.L732:
    ldu.l a2, 0[s8]
    ldu.l t7, 0[s0]
    ldu.l a0, 0[s0]
    add.l t8, t7, 10812
    smove a1, t8
    call lr, mu_pool_update
    bra .L738
.L733:
    ldu.l t6, 0[s0]
    add.l t7, t6, 10812
    ldu.l t6, 0[s8]
    lsl t1, t6, 3
    add.l t8, t7, t6<<3
    smove a0, t8
    movei a1, 0
    movei a2, 8
    call lr, memset
    st.l a0, 200[sp]
    bra .L738
.L735:
    ldu.l t6, 0[s5]
    beq t6, zero, .L750
    bra .L736
.L750:
    bra .L738
.L736:
    ldu.l a3, 0[s7]
    ldu.l t7, 0[s0]
    ldu.l a0, 0[s0]
    add.l t8, t7, 10812
    smove a1, t8
    movei a2, 48
    call lr, mu_pool_init
    st.l a0, 204[sp]
.L738:
    ldu.l t6, 0[s2]
    beq t6, zero, .L751
    bra .L739
.L751:
    bra .L742
.L739:
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s0]
    ldu.l t6, 108[t6]
    bne t6, t7, .L752
    bra .L740
.L752:
    bra .L743
.L740:
    ldu.l a4, 12[s4]
    ldu.l a3, 8[s4]
    ldu.l a2, 4[s4]
    ldu.l a1, 0[s4]
    ldu.l a0, 0[s0]
    ldu.l t6, 0[s0]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    add.l t8, s4, 12
    smove t1, t6
    movei a5, 7
    callr lr, t6
    bra .L743
.L742:
    ldu.l a5, 12[s4]
    ldu.l a4, 8[s4]
    ldu.l a3, 4[s4]
    ldu.l a2, 0[s4]
    ldu.l a1, 0[s7]
    ldu.l a0, 0[s0]
    add.l t8, s4, 12
    movei a6, 6
    movei a7, 0
    call lr, mu_draw_control_frame
.L743:
    ldu.l t6, 0[s6]
    ldu.l s2, 0[s0]
    sen t7, t6, zero
    move t2, t7
    movei t0, 1
    and t2, t2, t0
    st.q t2, 208[sp]
    ldu.l a0, 188[sp]
    ldu.l a4, 12[s4]
    ldu.l a3, 12[s4]
    ldu.l a2, 4[s4]
    ldu.l a1, 0[s4]
    movei t1, 4
    movei t2, 3
    smove s3, t2
    cmove.ne s3, t7, t1
    call lr, mu_rect
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    add.l t7, t6, 36
    smove a6, t7
    ldu.l t7, 188[sp]
    ldu.l a2, 0[t7]
    ldu.l t7, 188[sp]
    add.l t7, t7, 4
    ldu.l a3, 0[t7]
    ldu.l t7, 188[sp]
    add.l t7, t7, 8
    ldu.l a4, 0[t7]
    ldu.l t7, 188[sp]
    add.l t7, t7, 12
    ldu.l a5, 0[t7]
    smove a0, s2
    smove a1, s3
    call lr, mu_draw_icon
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    ldu.l t7, 12[s4]
    subs.l t8, t7, t6
    ldu.l t7, 0[s4]
    adds.l r0, t7, t8
    st.l r0, 0[s4]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    ldu.l t7, 12[s4]
    subs.l t8, t7, t6
    ldu.l t7, 8[s4]
    subs.l r0, t7, t8
    st.l r0, 8[s4]
    ldu.l a5, 12[s4]
    ldu.l a4, 8[s4]
    ldu.l a3, 4[s4]
    ldu.l a2, 0[s4]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_text
    ldu.l t6, 0[s6]
    sen t7, t6, zero
    move t2, t7
    movei t0, 1
    and t2, t2, t0
    movei t1, 1
    smove a0, zero
    cmove.ne a0, t7, t1
    st.q t2, 216[sp]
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
    add.l sp, sp, 224
    jump lr
mu_begin_treenode_ex:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 32
    add.l s1, sp, 44
    smove a3, a2
    st.l a0, 32[sp]
    st.l a1, 36[sp]
    st.l a2, 40[sp]
    movei a2, 1
    call lr, header
    st.l a0, 0[s1]
    ldu.l t6, 0[s1]
    and t7, t6, 1
    beq t7, zero, .L764
    bra .L756
.L764:
    bra .L763
.L756:
    ldu.l a0, 0[s0]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l s2, 20[t6]
    call lr, get_layout
    ldu.l t7, 136[a0]
    adds.l t8, t7, s2
    st.l t8, 136[a0]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 32
    bge t7, t1, .L759
    bra .L761
.L759:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 979
    # .str.7 -> a4
    add.l a4, zero, 0x80010ddc
    call lr, fprintf
    st.l a0, 48[sp]
    call lr, abort
.L761:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s0]
    ldu.l t6, 116[t6]
    add.l t8, t7, 4980
    add.l t7, t8, 4
    ldu.l t8, 0[s0]
    ldu.l r0, 4980[t8]
    add.l t8, t7, r0<<2
    st.l t6, 0[t8]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
.L763:
    ldu.l a0, 0[s1]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 56
    jump lr
mu_end_treenode:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 24
    st.l a0, 24[sp]
    ldu.l t6, 104[a0]
    ldu.l s1, 20[t6]
    call lr, get_layout
    ldu.l t7, 136[a0]
    subs.l t8, t7, s1
    st.l t8, 136[a0]
    ldu.q s1, 16[sp]
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, t6
    add.l sp, sp, 32
    jump mu_pop_id
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 32
    jump lr
mu_begin_window_ex:
    add.l sp, sp, -264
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
    add.l s0, sp, 96
    add.l s1, sp, 100
    add.l s2, sp, 116
    add.l s3, sp, 120
    add.l s4, sp, 124
    add.l s5, sp, 128
    add.l s6, sp, 144
    add.l s7, sp, 148
    add.l s8, sp, 152
    add.l s9, sp, 168
    add.l s10, sp, 172
    add.l t0, sp, 176
    st.l t0, 192[sp]
    add.l t0, sp, 196
    st.l t0, 200[sp]
    add.l t0, sp, 204
    st.l t0, 208[sp]
    add.l t0, sp, 212
    st.l t0, 228[sp]
    add.l t0, sp, 232
    smove t1, a1
    st.l t0, 248[sp]
    st.l a2, 100[sp]
    st.l a3, 104[sp]
    st.l a4, 108[sp]
    st.l a5, 112[sp]
    st.l a0, 116[sp]
    st.l a1, 120[sp]
    st.l a6, 124[sp]
    st.l a0, 252[sp]
    smove a0, a1
    st.l a1, 256[sp]
    call lr, strlen
    ldu.l a1, 256[sp]
    smove a2, a0
    ldu.l a0, 252[sp]
    call lr, mu_get_id
    st.l a0, 0[s6]
    ldu.l a2, 0[s4]
    ldu.l a1, 0[s6]
    ldu.l a0, 0[s2]
    call lr, get_container
    st.l a0, 0[s7]
    ldu.l t6, 0[s7]
    beq t6, zero, .L815
    bra .L772
.L815:
    bra .L773
.L772:
    ldu.l t6, 0[s7]
    add.l t7, t6, 60
    ldu.l t6, 60[t6]
    beq t6, zero, .L773
    bra .L776
.L773:
    st.l zero, 0[s0]
    bra .L814
.L776:
    ldu.l t6, 0[s2]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 32
    bge t7, t1, .L777
    bra .L779
.L777:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 1091
    # .str.7 -> a4
    add.l a4, zero, 0x80010ddc
    call lr, fprintf
    st.l a0, 260[sp]
    call lr, abort
.L779:
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s6]
    add.l t8, t7, 4980
    add.l t7, t8, 4
    ldu.l t8, 0[s2]
    ldu.l r0, 4980[t8]
    lsl t1, r0, 2
    add.l t8, t7, r0<<2
    st.l t6, 0[t8]
    ldu.l t6, 0[s2]
    add.l t7, t6, 4980
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    add.l t6, t7, 8
    ldu.l t7, 0[t6]
    bne t7, zero, .L818
    bra .L781
.L818:
    bra .L782
.L781:
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    smove a0, t7
    smove a1, s1
    smove t0, t7
    smove t1, s1
    movei t2, 16
.L819:
    beq t2, zero, .L782
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L819
.L782:
    ldu.l a1, 0[s7]
    ldu.l a0, 0[s2]
    call lr, begin_root_container
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    smove a0, s5
    smove a1, t7
    smove t0, s5
    smove t1, t7
    movei t2, 16
.L821:
    beq t2, zero, .L822
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L821
.L822:
    smove a0, s1
    smove a1, s5
    smove t0, s1
    smove t1, s5
    movei t2, 16
.L823:
    beq t2, zero, .L824
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L823
.L824:
    ldu.l t6, 0[s4]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 8
    beq t6, zero, .L825
    bra .L783
.L825:
    bra .L784
.L783:
    ldu.l a4, 12[s1]
    ldu.l a3, 8[s1]
    ldu.l a2, 4[s1]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s2]
    ldu.l t6, 0[s2]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    add.l t8, s1, 12
    smove t1, t6
    movei a5, 2
    callr lr, t6
.L784:
    ldu.l t6, 0[s4]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 128
    beq t6, zero, .L826
    bra .L785
.L826:
    bra .L796
.L785:
    smove a0, s8
    smove a1, s1
    smove t0, s8
    smove t1, s1
    movei t2, 16
.L827:
    beq t2, zero, .L828
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L827
.L828:
    ldu.l t6, 0[s2]
    ldu.l t6, 104[t6]
    ldu.l t6, 24[t6]
    st.l t6, 12[s8]
    ldu.l a4, 12[s8]
    ldu.l a3, 8[s8]
    ldu.l a2, 4[s8]
    ldu.l a1, 0[s8]
    ldu.l a0, 0[s2]
    ldu.l t6, 0[s2]
    ldu.l t6, 8[t6]
    add.l t8, s8, 12
    movei a5, 3
    callr lr, t6
    ldu.l t6, 0[s4]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 128
    beq t6, zero, .L829
    bra .L786
.L829:
    bra .L790
.L786:
    ldu.l a0, 0[s2]
    # .str.18 -> a1
    add.l a1, zero, 0x80010f83
    movei a2, 6
    call lr, mu_get_id
    st.l a0, 0[s9]
    ldu.l a5, 12[s8]
    ldu.l a4, 8[s8]
    ldu.l a3, 4[s8]
    ldu.l a2, 0[s8]
    ldu.l a6, 0[s4]
    ldu.l a1, 0[s9]
    ldu.l a0, 0[s2]
    call lr, mu_update_control
    ldu.l a5, 12[s8]
    ldu.l a4, 8[s8]
    ldu.l a3, 4[s8]
    ldu.l a2, 0[s8]
    ldu.l a7, 0[s4]
    ldu.l a1, 0[s3]
    ldu.l a0, 0[s2]
    add.l r0, s8, 12
    movei a6, 4
    call lr, mu_draw_control_text
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s9]
    add.l t8, t7, 112
    ldu.l t7, 112[t7]
    bne t6, t7, .L830
    bra .L787
.L830:
    bra .L789
.L787:
    ldu.l t6, 0[s2]
    add.l t7, t6, 11228
    ldu.l t6, 11228[t6]
    movei t1, 1
    bne t6, t1, .L831
    bra .L788
.L831:
    bra .L789
.L788:
    ldu.l t6, 0[s2]
    ldu.l t7, 11212[t6]
    ldu.l t6, 0[s7]
    add.l t8, t6, 8
    smove t6, t8
    ldu.l t8, 0[t8]
    adds.l r0, t8, t7
    st.l r0, 0[t6]
    ldu.l t6, 0[s2]
    add.l t7, t6, 11212
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s7]
    add.l t8, t6, 8
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    adds.l r0, t8, t7
    st.l r0, 0[t6]
.L789:
    ldu.l t8, 4[s5]
    ldu.l t7, 12[s8]
    adds.l r0, t8, t7
    st.l r0, 4[s5]
    ldu.l t8, 12[s5]
    ldu.l t7, 12[s8]
    subs.l r0, t8, t7
    st.l r0, 12[s5]
.L790:
    ldu.l t6, 0[s4]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 64
    beq t6, zero, .L832
    bra .L791
.L832:
    bra .L796
.L791:
    ldu.l a0, 0[s2]
    # .str.19 -> a1
    add.l a1, zero, 0x80010f8a
    movei a2, 6
    call lr, mu_get_id
    st.l a0, 0[s10]
    ldu.l a0, 192[sp]
    ldu.l a4, 12[s8]
    ldu.l a3, 12[s8]
    ldu.l a2, 4[s8]
    ldu.l t8, 8[s8]
    ldu.l t7, 0[s8]
    adds.l t6, t7, t8
    ldu.l t8, 12[s8]
    subs.l a1, t6, t8
    call lr, mu_rect
    ldu.l t8, 8[s8]
    ldu.l t6, 192[sp]
    add.l t6, t6, 8
    ldu.l t7, 0[t6]
    subs.l r0, t8, t7
    st.l r0, 8[s8]
    ldu.l t7, 0[s2]
    ldu.l t7, 104[t7]
    ldu.l a0, 0[s2]
    add.l t8, t7, 36
    add.l a6, t8, 16
    ldu.l t8, 192[sp]
    ldu.l a2, 0[t8]
    ldu.l t8, 192[sp]
    add.l t8, t8, 4
    ldu.l a3, 0[t8]
    ldu.l t8, 192[sp]
    add.l t8, t8, 8
    ldu.l a4, 0[t8]
    ldu.l t8, 192[sp]
    add.l t8, t8, 12
    ldu.l a5, 0[t8]
    movei a1, 1
    call lr, mu_draw_icon
    ldu.l r0, 192[sp]
    ldu.l a2, 0[r0]
    ldu.l r0, 192[sp]
    ldu.l a6, 0[s4]
    ldu.l a1, 0[s10]
    ldu.l a0, 0[s2]
    add.l r0, r0, 4
    ldu.l a3, 0[r0]
    ldu.l r0, 192[sp]
    add.l r0, r0, 8
    ldu.l a4, 0[r0]
    ldu.l r0, 192[sp]
    add.l r0, r0, 12
    ldu.l a5, 0[r0]
    call lr, mu_update_control
    ldu.l t6, 0[s2]
    add.l t7, t6, 11232
    ldu.l t6, 11232[t6]
    movei t1, 1
    bne t6, t1, .L833
    bra .L792
.L833:
    bra .L796
.L792:
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s10]
    add.l t8, t7, 112
    ldu.l t7, 112[t7]
    bne t6, t7, .L834
    bra .L793
.L834:
    bra .L796
.L793:
    ldu.l t6, 0[s7]
    st.l zero, 60[t6]
.L796:
    ldu.l a5, 12[s5]
    ldu.l a4, 8[s5]
    ldu.l a3, 4[s5]
    ldu.l a2, 0[s5]
    ldu.l a6, 0[s4]
    ldu.l a1, 0[s7]
    ldu.l a0, 0[s2]
    add.l r0, s5, 12
    call lr, push_container_body
    ldu.l t6, 0[s4]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 16
    beq t6, zero, .L835
    bra .L797
.L835:
    bra .L807
.L797:
    ldu.l t1, 200[sp]
    ldu.l t6, 0[s2]
    ldu.l t6, 104[t6]
    ldu.l t6, 24[t6]
    st.l t6, 0[t1]
    ldu.l a0, 0[s2]
    # .str.20 -> a1
    add.l a1, zero, 0x80010f91
    movei a2, 7
    call lr, mu_get_id
    ldu.l t1, 208[sp]
    st.l a0, 0[t1]
    ldu.l a0, 228[sp]
    ldu.l r0, 12[s1]
    ldu.l t0, 200[sp]
    ldu.l t8, 8[s1]
    ldu.l t7, 0[s1]
    adds.l t6, t7, t8
    ldu.l t7, 0[t0]
    ldu.l t0, 200[sp]
    subs.l a1, t6, t7
    ldu.l t7, 4[s1]
    adds.l t6, t7, r0
    ldu.l t7, 0[t0]
    ldu.l t0, 200[sp]
    ldu.l a3, 0[t0]
    ldu.l t0, 200[sp]
    ldu.l a4, 0[t0]
    subs.l a2, t6, t7
    call lr, mu_rect
    ldu.l r0, 228[sp]
    ldu.l a2, 0[r0]
    ldu.l r0, 228[sp]
    ldu.l a6, 0[s4]
    ldu.l t0, 208[sp]
    ldu.l a1, 0[t0]
    ldu.l a0, 0[s2]
    add.l r0, r0, 4
    ldu.l a3, 0[r0]
    ldu.l r0, 228[sp]
    add.l r0, r0, 8
    ldu.l a4, 0[r0]
    ldu.l r0, 228[sp]
    add.l r0, r0, 12
    ldu.l a5, 0[r0]
    call lr, mu_update_control
    ldu.l t7, 0[s2]
    ldu.l t0, 208[sp]
    ldu.l t6, 0[t0]
    add.l t8, t7, 112
    ldu.l t7, 112[t7]
    bne t6, t7, .L836
    bra .L798
.L836:
    bra .L807
.L798:
    ldu.l t6, 0[s2]
    add.l t7, t6, 11228
    ldu.l t6, 11228[t6]
    movei t1, 1
    bne t6, t1, .L837
    bra .L799
.L837:
    bra .L807
.L799:
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    add.l t6, t7, 8
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s2]
    ldu.l t8, 11212[t6]
    adds.l t6, t7, t8
    movei t1, 96
    bge t6, t1, .L838
    bra .L800
.L838:
    bra .L801
.L800:
    movei t6, 96
    bra .L802
.L801:
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    add.l t6, t7, 8
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s2]
    ldu.l t8, 11212[t6]
    adds.l t6, t7, t8
.L802:
    ldu.l t7, 0[s7]
    add.l t8, t7, 8
    add.l t7, t8, 8
    st.l t6, 0[t7]
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    add.l t6, t7, 12
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s2]
    add.l t8, t6, 11212
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    adds.l t6, t7, t8
    movei t1, 64
    bge t6, t1, .L839
    bra .L803
.L839:
    bra .L804
.L803:
    movei t6, 64
    bra .L805
.L804:
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    add.l t6, t7, 12
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s2]
    add.l t8, t6, 11212
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    adds.l t6, t7, t8
.L805:
    ldu.l t7, 0[s7]
    add.l t8, t7, 8
    add.l t7, t8, 12
    st.l t6, 0[t7]
.L807:
    ldu.l t6, 0[s4]
    movei t1, 512
    and t7, t6, t1
    beq t7, zero, .L840
    bra .L808
.L840:
    bra .L809
.L808:
    ldu.l a0, 0[s2]
    call lr, get_layout
    ldu.l t0, 248[sp]
    smove t6, a0
    smove a0, t0
    smove a1, t6
    smove t1, t6
    movei t2, 16
.L841:
    beq t2, zero, .L842
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L841
.L842:
    ldu.l t6, 0[s7]
    ldu.l t7, 40[t6]
    ldu.l t6, 0[s7]
    add.l t8, t6, 8
    add.l t6, t8, 8
    ldu.l t8, 0[t6]
    ldu.l t6, 248[sp]
    add.l t6, t6, 8
    ldu.l r0, 0[t6]
    subs.l t6, t8, r0
    adds.l t8, t7, t6
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    add.l t6, t7, 8
    st.l t8, 0[t6]
    ldu.l t6, 0[s7]
    add.l t7, t6, 40
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s7]
    add.l t8, t6, 8
    add.l t6, t8, 12
    ldu.l t8, 0[t6]
    ldu.l t6, 248[sp]
    add.l t6, t6, 12
    ldu.l r0, 0[t6]
    subs.l t6, t8, r0
    adds.l t8, t7, t6
    ldu.l t6, 0[s7]
    add.l t7, t6, 8
    add.l t6, t7, 12
    st.l t8, 0[t6]
.L809:
    ldu.l t6, 0[s4]
    movei t1, 1024
    and t7, t6, t1
    beq t7, zero, .L843
    bra .L810
.L843:
    bra .L813
.L810:
    ldu.l t6, 0[s2]
    add.l t7, t6, 11232
    ldu.l t6, 11232[t6]
    beq t6, zero, .L844
    bra .L811
.L844:
    bra .L813
.L811:
    ldu.l t7, 0[s7]
    ldu.l t6, 0[s2]
    ldu.l t6, 148[t6]
    beq t6, t7, .L845
    bra .L812
.L845:
    bra .L813
.L812:
    ldu.l t6, 0[s7]
    st.l zero, 60[t6]
.L813:
    ldu.l t7, 0[s7]
    ldu.l a1, 24[t7]
    ldu.l a0, 0[s2]
    add.l t8, t7, 24
    ldu.l a4, 12[t8]
    ldu.l a3, 8[t8]
    add.l t7, t8, 4
    ldu.l a2, 0[t7]
    call lr, mu_push_clip_rect
    movei t0, 1
    st.l t0, 0[s0]
.L814:
    ldu.l a0, 0[s0]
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
    add.l sp, sp, 264
    jump lr
begin_root_container:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 24
    add.l s1, sp, 28
    st.l a0, 24[sp]
    st.l a1, 28[sp]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 32
    bge t7, t1, .L851
    bra .L853
.L851:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 1056
    # .str.21 -> a4
    add.l a4, zero, 0x80010f99
    call lr, fprintf
    st.l a0, 32[sp]
    call lr, abort
.L853:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s1]
    add.l t8, t7, 4332
    add.l t7, t8, 4
    ldu.l t8, 0[s0]
    ldu.l r0, 4332[t8]
    add.l t8, t7, r0<<2
    st.l t6, 0[t8]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4200
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 32
    bge t7, t1, .L857
    bra .L859
.L857:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 1058
    # .str.24 -> a4
    add.l a4, zero, 0x80011079
    call lr, fprintf
    st.l a0, 36[sp]
    call lr, abort
.L859:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s1]
    add.l t8, t7, 4200
    add.l t7, t8, 4
    ldu.l t8, 0[s0]
    ldu.l r0, 4200[t8]
    lsl t1, r0, 2
    add.l t8, t7, r0<<2
    st.l t6, 0[t8]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4200
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l a0, 0[s0]
    movei a1, 0
    call lr, push_jump
    ldu.l t6, 0[s1]
    st.l a0, 0[t6]
    ldu.l t6, 0[s1]
    add.l t7, t6, 8
    ldu.l a3, 12[t7]
    ldu.l a2, 8[t7]
    ldu.l a1, 4[t7]
    ldu.l a0, 0[t7]
    ldu.l t6, 0[s0]
    add.l t8, t6, 11196
    ldu.l a5, 4[t8]
    ldu.l a4, 0[t8]
    add.l t6, t8, 4
    call lr, rect_overlaps_vec2
    beq a0, zero, .L873
    bra .L861
.L873:
    bra .L866
.L861:
    ldu.l t6, 0[s0]
    add.l t7, t6, 152
    ldu.l t6, 152[t6]
    beq t6, zero, .L874
    bra .L862
.L874:
    bra .L863
.L862:
    ldu.l t7, 0[s0]
    ldu.l t7, 152[t7]
    ldu.l t6, 0[s1]
    ldu.l t6, 56[t6]
    add.l t8, t7, 56
    ldu.l t7, 56[t7]
    bge t7, t6, .L875
    bra .L863
.L875:
    bra .L866
.L863:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s1]
    add.l t8, t7, 152
    st.l t6, 152[t7]
.L866:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4464
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 32
    bge t7, t1, .L867
    bra .L869
.L867:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 1070
    # .str.9 -> a4
    add.l a4, zero, 0x80010e51
    call lr, fprintf
    st.l a0, 40[sp]
    call lr, abort
.L869:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4464
    add.l t6, t7, 4
    ldu.l t7, 0[s0]
    ldu.l t8, 4464[t7]
    add.l t7, t6, t8<<4
    smove a0, t7
    smove t0, t7
    # unclipped_rect -> t1
    add.l t1, zero, 0x80010f40
    movei t2, 16
.L877:
    beq t2, zero, .L878
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L877
.L878:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4464
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 48
    jump lr
push_container_body:
    add.l sp, sp, -96
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    add.l s0, sp, 48
    add.l s1, sp, 64
    add.l s2, sp, 68
    add.l s3, sp, 76
    movei t1, -1
    xor t6, a6, t1
    and t7, t6, 32
    st.l a2, 48[sp]
    st.l a3, 52[sp]
    st.l a4, 56[sp]
    st.l a5, 60[sp]
    st.l a0, 64[sp]
    st.l a1, 68[sp]
    st.l a6, 72[sp]
    beq t7, zero, .L884
    bra .L882
.L884:
    bra .L883
.L882:
    ldu.l a1, 0[s2]
    ldu.l a0, 0[s1]
    smove a2, s0
    call lr, scrollbars
.L883:
    ldu.l a4, 12[s0]
    ldu.l a3, 8[s0]
    ldu.l a2, 4[s0]
    ldu.l a1, 0[s0]
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    ldu.l s4, 0[s1]
    subs.l a5, zero, t6
    smove a0, s3
    call lr, expand_rect
    ldu.l a4, 12[s3]
    ldu.l a3, 8[s3]
    ldu.l a2, 4[s3]
    ldu.l a1, 0[s3]
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    ldu.l a6, 4[t7]
    ldu.l a5, 0[t7]
    smove a0, s4
    call lr, push_layout
    ldu.l t6, 0[s2]
    add.l t7, t6, 24
    smove a0, t7
    smove a1, s0
    smove t0, t7
    smove t1, s0
    movei t2, 16
.L885:
    beq t2, zero, .L880
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L885
.L880:
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 96
    jump lr
scrollbars:
    add.l sp, sp, -208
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
    add.l s0, sp, 96
    add.l s1, sp, 100
    add.l s2, sp, 104
    add.l s3, sp, 108
    add.l s4, sp, 112
    add.l s5, sp, 120
    add.l s6, sp, 124
    add.l s7, sp, 140
    add.l s8, sp, 156
    add.l s9, sp, 160
    add.l s10, sp, 164
    add.l t0, sp, 180
    st.l t0, 196[sp]
    add.l t0, sp, 200
    st.l t0, 204[sp]
    st.l a0, 96[sp]
    st.l a1, 100[sp]
    st.l a2, 104[sp]
    ldu.l t6, 104[a0]
    ldu.l t6, 28[t6]
    st.l t6, 108[sp]
    smove t6, a1
    add.l t7, a1, 40
    smove a0, s4
    smove a1, t7
    smove t0, s4
    smove t1, t7
    movei t2, 8
.L940:
    beq t2, zero, .L941
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L940
.L941:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    movei t1, 2
    mulu t6, t1
    getmd P, t7
    ldu.l t8, 0[s4]
    adds.l r0, t8, t7
    st.l r0, 0[s4]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    mulu t6, t1
    getmd P, t7
    ldu.l t8, 4[s4]
    adds.l r0, t8, t7
    st.l r0, 4[s4]
    ldu.l t7, 0[s2]
    ldu.l a4, 12[t7]
    ldu.l a3, 8[t7]
    ldu.l a2, 4[t7]
    ldu.l a1, 0[t7]
    ldu.l a0, 0[s0]
    call lr, mu_push_clip_rect
    ldu.l t6, 0[s1]
    ldu.l t7, 4[s4]
    add.l t8, t6, 24
    add.l t6, t8, 12
    ldu.l t8, 0[t6]
    bge t8, t7, .L942
    bra .L890
.L942:
    bra .L891
.L890:
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s3]
    add.l t8, t7, 8
    ldu.l t7, 8[t7]
    subs.l r0, t7, t6
    st.l r0, 0[t8]
.L891:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s4]
    add.l t8, t6, 24
    add.l t6, t8, 8
    ldu.l t8, 0[t6]
    bge t8, t7, .L943
    bra .L892
.L943:
    bra .L894
.L892:
    ldu.l t7, 0[s2]
    ldu.l t6, 0[s3]
    add.l t8, t7, 12
    ldu.l t7, 12[t7]
    subs.l r0, t7, t6
    st.l r0, 0[t8]
.L894:
    ldu.l t6, 0[s2]
    ldu.l t6, 12[t6]
    ldu.l t7, 4[s4]
    subs.l t8, t7, t6
    st.l t8, 0[s5]
    ldu.l t6, 0[s5]
    bge zero, t6, .L944
    bra .L895
.L944:
    bra .L914
.L895:
    ldu.l t6, 0[s2]
    add.l t7, t6, 12
    ldu.l t6, 12[t6]
    bge zero, t6, .L945
    bra .L896
.L945:
    bra .L914
.L896:
    ldu.l a0, 0[s0]
    # .str.25 -> a1
    add.l a1, zero, 0x800110d9
    movei a2, 11
    call lr, mu_get_id
    st.l a0, 0[s8]
    ldu.l t6, 0[s2]
    smove a0, s6
    smove a1, t6
    smove t0, s6
    smove t1, t6
    movei t2, 16
.L946:
    beq t2, zero, .L947
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L946
.L947:
    ldu.l t7, 0[s2]
    ldu.l t7, 8[t7]
    ldu.l t6, 0[s2]
    ldu.l t6, 0[t6]
    adds.l t8, t6, t7
    st.l t8, 0[s6]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 28[t6]
    st.l t6, 8[s6]
    ldu.l a5, 12[s6]
    ldu.l a4, 8[s6]
    ldu.l a3, 4[s6]
    ldu.l a2, 0[s6]
    ldu.l a1, 0[s8]
    ldu.l a0, 0[s0]
    add.l t8, s6, 12
    movei a6, 0
    call lr, mu_update_control
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    bne t6, t7, .L948
    bra .L897
.L948:
    bra .L899
.L897:
    ldu.l t6, 0[s0]
    add.l t7, t6, 11228
    ldu.l t6, 11228[t6]
    movei t1, 1
    bne t6, t1, .L949
    bra .L898
.L949:
    bra .L899
.L898:
    ldu.l t8, 4[s4]
    ldu.l t6, 0[s0]
    add.l t7, t6, 11212
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    mulu t7, t8
    getmd P, t6
    ldu.l t8, 12[s6]
    div t6, t8
    getmd Q, t7
    ldu.l t6, 0[s1]
    add.l t8, t6, 48
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    adds.l r0, t8, t7
    st.l r0, 0[t6]
.L899:
    ldu.l t7, 0[s1]
    ldu.l t6, 0[s5]
    add.l t8, t7, 48
    add.l t7, t8, 4
    ldu.l t8, 0[t7]
    bge t8, zero, .L950
    bra .L900
.L950:
    bra .L901
.L900:
    movei t8, 0
    bra .L902
.L901:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    add.l t7, t8, 4
    ldu.l t8, 0[t7]
.L902:
    bge t6, t8, .L951
    bra .L903
.L951:
    bra .L904
.L903:
    ldu.l t6, 0[s5]
    bra .L908
.L904:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    add.l t7, t8, 4
    ldu.l t8, 0[t7]
    bge t8, zero, .L952
    bra .L905
.L952:
    bra .L906
.L905:
    movei t8, 0
    bra .L907
.L906:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    add.l t7, t8, 4
    ldu.l t8, 0[t7]
.L907:
    smove t6, t8
.L908:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    add.l t7, t8, 4
    st.l t6, 0[t7]
    ldu.l a4, 12[s6]
    ldu.l a3, 8[s6]
    ldu.l a2, 4[s6]
    ldu.l a1, 0[s6]
    ldu.l a0, 0[s0]
    ldu.l t6, 0[s0]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    add.l t8, s6, 12
    movei a5, 12
    callr lr, t6
    smove a0, s7
    smove a1, s6
    smove t0, s7
    smove t1, s6
    movei t2, 16
.L953:
    beq t2, zero, .L954
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L953
.L954:
    ldu.l t7, 0[s2]
    ldu.l t7, 12[t7]
    ldu.l t8, 12[s6]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 32[t6]
    mulu t8, t7
    getmd P, r0
    ldu.l t8, 4[s4]
    div r0, t8
    getmd Q, t7
    bge t7, t6, .L955
    bra .L909
.L955:
    bra .L910
.L909:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    add.l t7, t6, 32
    ldu.l t6, 32[t6]
    bra .L911
.L910:
    ldu.l t7, 0[s2]
    ldu.l t7, 12[t7]
    ldu.l t8, 12[s6]
    mulu t8, t7
    getmd P, r0
    ldu.l t8, 4[s4]
    div r0, t8
    getmd Q, t7
    smove t6, t7
.L911:
    st.l t6, 12[s7]
    ldu.l r0, 12[s7]
    ldu.l t8, 12[s6]
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    subs.l t6, t8, r0
    mulu t7, t6
    getmd P, t8
    ldu.l t6, 0[s5]
    div t8, t6
    getmd Q, t7
    ldu.l t8, 4[s7]
    adds.l r0, t8, t7
    st.l r0, 4[s7]
    ldu.l a4, 12[s7]
    ldu.l a3, 8[s7]
    ldu.l a2, 4[s7]
    ldu.l a1, 0[s7]
    ldu.l a0, 0[s0]
    ldu.l t6, 0[s0]
    ldu.l t6, 8[t6]
    smove t1, t6
    movei a5, 13
    callr lr, t6
    ldu.l t7, 0[s2]
    ldu.l a4, 12[t7]
    ldu.l a3, 8[t7]
    ldu.l a2, 4[t7]
    ldu.l a1, 0[t7]
    ldu.l a0, 0[s0]
    add.l t8, t7, 12
    call lr, mu_mouse_over
    beq a0, zero, .L956
    bra .L912
.L956:
    bra .L917
.L912:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s1]
    add.l t8, t7, 156
    st.l t6, 156[t7]
    bra .L917
.L914:
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    add.l t6, t7, 4
    st.l zero, 0[t6]
.L917:
    ldu.l t6, 0[s2]
    ldu.l t6, 8[t6]
    ldu.l t7, 0[s4]
    subs.l t8, t7, t6
    st.l t8, 0[s9]
    ldu.l t6, 0[s9]
    bge zero, t6, .L957
    bra .L918
.L957:
    bra .L937
.L918:
    ldu.l t6, 0[s2]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    bge zero, t6, .L958
    bra .L919
.L958:
    bra .L937
.L919:
    ldu.l a0, 0[s0]
    # .str.26 -> a1
    add.l a1, zero, 0x800110e5
    movei a2, 11
    call lr, mu_get_id
    ldu.l t1, 204[sp]
    st.l a0, 0[t1]
    ldu.l t6, 0[s2]
    smove a0, s10
    smove a1, t6
    smove t0, s10
    smove t1, t6
    movei t2, 16
.L959:
    beq t2, zero, .L960
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L959
.L960:
    ldu.l t7, 0[s2]
    ldu.l t7, 12[t7]
    ldu.l t6, 0[s2]
    ldu.l t6, 4[t6]
    adds.l t8, t6, t7
    st.l t8, 4[s10]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 28[t6]
    st.l t6, 12[s10]
    ldu.l a5, 12[s10]
    ldu.l a4, 8[s10]
    ldu.l a3, 4[s10]
    ldu.l a2, 0[s10]
    ldu.l t0, 204[sp]
    ldu.l a1, 0[t0]
    ldu.l a0, 0[s0]
    add.l t8, s10, 12
    movei a6, 0
    call lr, mu_update_control
    ldu.l t0, 204[sp]
    ldu.l t7, 0[t0]
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    bne t6, t7, .L961
    bra .L920
.L961:
    bra .L922
.L920:
    ldu.l t6, 0[s0]
    add.l t7, t6, 11228
    ldu.l t6, 11228[t6]
    movei t1, 1
    bne t6, t1, .L962
    bra .L921
.L962:
    bra .L922
.L921:
    ldu.l t8, 0[s4]
    ldu.l t6, 0[s0]
    ldu.l t7, 11212[t6]
    mulu t7, t8
    getmd P, t6
    ldu.l t8, 8[s10]
    div t6, t8
    getmd Q, t7
    ldu.l t6, 0[s1]
    add.l t8, t6, 48
    smove t6, t8
    ldu.l t8, 0[t8]
    adds.l r0, t8, t7
    st.l r0, 0[t6]
.L922:
    ldu.l t7, 0[s1]
    ldu.l t6, 0[s9]
    add.l t8, t7, 48
    smove t7, t8
    ldu.l t8, 0[t8]
    bge t8, zero, .L963
    bra .L923
.L963:
    bra .L924
.L923:
    movei t8, 0
    bra .L925
.L924:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    smove t7, t8
    ldu.l t8, 0[t8]
.L925:
    bge t6, t8, .L964
    bra .L926
.L964:
    bra .L927
.L926:
    ldu.l t6, 0[s9]
    bra .L931
.L927:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    smove t7, t8
    ldu.l t8, 0[t8]
    bge t8, zero, .L965
    bra .L928
.L965:
    bra .L929
.L928:
    movei t8, 0
    bra .L930
.L929:
    ldu.l t7, 0[s1]
    ldu.l t8, 48[t7]
.L930:
    smove t6, t8
.L931:
    ldu.l t7, 0[s1]
    st.l t6, 48[t7]
    ldu.l a4, 12[s10]
    ldu.l a3, 8[s10]
    ldu.l a2, 4[s10]
    ldu.l a1, 0[s10]
    ldu.l a0, 0[s0]
    ldu.l t6, 0[s0]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    add.l t8, s10, 12
    movei a5, 12
    callr lr, t6
    ldu.l t0, 196[sp]
    smove a0, t0
    smove a1, s10
    smove t1, s10
    movei t2, 16
.L966:
    beq t2, zero, .L967
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L966
.L967:
    ldu.l t7, 0[s2]
    ldu.l t7, 8[t7]
    ldu.l t8, 8[s10]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 32[t6]
    mulu t8, t7
    getmd P, r0
    ldu.l t8, 0[s4]
    div r0, t8
    getmd Q, t7
    bge t7, t6, .L968
    bra .L932
.L968:
    bra .L933
.L932:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    add.l t7, t6, 32
    ldu.l t6, 32[t6]
    bra .L934
.L933:
    ldu.l t7, 0[s2]
    ldu.l t7, 8[t7]
    ldu.l t8, 8[s10]
    mulu t8, t7
    getmd P, r0
    ldu.l t8, 0[s4]
    div r0, t8
    getmd Q, t7
    smove t6, t7
.L934:
    ldu.l t7, 196[sp]
    add.l t7, t7, 8
    st.l t6, 0[t7]
    ldu.l t8, 8[s10]
    ldu.l t6, 0[s1]
    ldu.l t7, 48[t6]
    ldu.l t6, 196[sp]
    add.l t6, t6, 8
    ldu.l r0, 0[t6]
    subs.l t6, t8, r0
    mulu t7, t6
    getmd P, t8
    ldu.l t6, 0[s9]
    div t8, t6
    getmd Q, t7
    ldu.l t6, 196[sp]
    ldu.l t8, 0[t6]
    adds.l r0, t8, t7
    st.l r0, 0[t6]
    ldu.l t8, 196[sp]
    ldu.l a1, 0[t8]
    ldu.l t8, 196[sp]
    ldu.l a0, 0[s0]
    ldu.l t6, 0[s0]
    ldu.l t6, 8[t6]
    add.l t8, t8, 4
    ldu.l a2, 0[t8]
    ldu.l t8, 196[sp]
    add.l t8, t8, 8
    ldu.l a3, 0[t8]
    ldu.l t8, 196[sp]
    add.l t8, t8, 12
    ldu.l a4, 0[t8]
    smove t1, t6
    movei a5, 13
    callr lr, t6
    ldu.l t7, 0[s2]
    ldu.l a4, 12[t7]
    ldu.l a3, 8[t7]
    ldu.l a2, 4[t7]
    ldu.l a1, 0[t7]
    ldu.l a0, 0[s0]
    add.l t8, t7, 12
    call lr, mu_mouse_over
    beq a0, zero, .L969
    bra .L935
.L969:
    bra .L939
.L935:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s1]
    add.l t8, t7, 156
    st.l t6, 156[t7]
    bra .L939
.L937:
    ldu.l t6, 0[s1]
    st.l zero, 48[t6]
.L939:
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
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, t6
    add.l sp, sp, 208
    jump mu_pop_clip_rect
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
    add.l sp, sp, 208
    jump lr
push_jump:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 28
    add.l s1, sp, 32
    st.l a0, 24[sp]
    st.l a1, 28[sp]
    movei a1, 1
    movei a2, 12
    call lr, mu_push_command
    st.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t7, t6
    ldu.l t6, 0[s1]
    add.l t6, t6, 8
    st.l t7, 0[t6]
    ldu.l a0, 0[s1]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 40
    jump lr
mu_end_window:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 16
    st.l a0, 16[sp]
    call lr, mu_pop_clip_rect
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, t6
    add.l sp, sp, 24
    jump end_root_container
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
end_root_container:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 24
    add.l s1, sp, 28
    st.l a0, 24[sp]
    call lr, mu_get_current_container
    st.l a0, 0[s1]
    ldu.l a0, 0[s0]
    movei a1, 0
    call lr, push_jump
    ldu.l t6, 0[s1]
    st.l a0, 4[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 292
    add.l t6, t7, 4
    smove t7, t6
    ldu.l t6, 0[s0]
    ldu.l t8, 292[t6]
    adds.l t6, t7, t8
    ldu.l t7, 0[s1]
    ldu.l t7, 0[t7]
    add.l t7, t7, 8
    st.l t6, 0[t7]
    ldu.l a0, 0[s0]
    call lr, mu_pop_clip_rect
    ldu.q s1, 16[sp]
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, t6
    add.l sp, sp, 32
    jump pop_container
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 32
    jump lr
pop_container:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 32
    add.l s1, sp, 36
    add.l s2, sp, 40
    st.l a0, 32[sp]
    call lr, mu_get_current_container
    st.l a0, 0[s1]
    ldu.l a0, 0[s0]
    call lr, get_layout
    st.l a0, 0[s2]
    ldu.l t6, 0[s2]
    ldu.l t7, 48[t6]
    ldu.l t6, 0[s2]
    ldu.l t8, 0[t6]
    subs.l t6, t7, t8
    ldu.l t7, 0[s1]
    st.l t6, 40[t7]
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s2]
    add.l t6, t6, 4
    ldu.l t8, 0[t6]
    subs.l t6, t7, t8
    ldu.l t7, 0[s1]
    add.l t8, t7, 40
    add.l t7, t8, 4
    st.l t6, 0[t7]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L984
    bra .L986
.L984:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 299
    # .str.27 -> a4
    add.l a4, zero, 0x800110f1
    call lr, fprintf
    st.l a0, 44[sp]
    call lr, abort
.L986:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 5112
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L990
    bra .L992
.L990:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 300
    # .str.16 -> a4
    add.l a4, zero, 0x80010f50
    call lr, fprintf
    st.l a0, 48[sp]
    call lr, abort
.L992:
    ldu.l t6, 0[s0]
    add.l t7, t6, 5112
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, t6
    add.l sp, sp, 56
    jump mu_pop_id
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 56
    jump lr
mu_begin_panel_ex:
    add.l sp, sp, -96
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    add.l s0, sp, 56
    add.l s1, sp, 64
    add.l s2, sp, 68
    add.l s3, sp, 72
    smove s4, a0
    smove s5, a1
    st.l a0, 56[sp]
    smove a0, a1
    st.l a1, 60[sp]
    st.l a2, 64[sp]
    call lr, strlen
    smove a2, a0
    smove a0, s4
    smove a1, s5
    call lr, mu_push_id
    ldu.l a2, 0[s1]
    ldu.l t7, 0[s0]
    ldu.l a1, 116[t7]
    ldu.l a0, 0[s0]
    add.l t8, t7, 116
    call lr, get_container
    st.l a0, 0[s2]
    ldu.l a1, 0[s0]
    ldu.l t6, 0[s2]
    add.l s4, t6, 8
    smove a0, s3
    call lr, mu_layout_next
    smove a0, s4
    smove a1, s3
    smove t0, s4
    smove t1, s3
    movei t2, 16
.L1007:
    beq t2, zero, .L1008
    ldu.b t3, 0[t1]
    add.l t1, t1, 1
    st.b t3, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L1007
.L1008:
    ldu.l t6, 0[s1]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 8
    beq t6, zero, .L1009
    bra .L999
.L1009:
    bra .L1002
.L999:
    ldu.l t8, 0[s2]
    ldu.l a1, 8[t8]
    ldu.l a0, 0[s0]
    ldu.l t6, 0[s0]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    add.l r0, t8, 8
    ldu.l a4, 12[r0]
    ldu.l a3, 8[r0]
    add.l t8, r0, 4
    ldu.l a2, 0[t8]
    add.l t8, r0, 12
    smove t1, t6
    movei a5, 5
    callr lr, t6
.L1002:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 32
    bge t7, t1, .L1003
    bra .L1005
.L1003:
    # stderr -> t0
    add.l t0, zero, 0x80011110
    ldu.l a0, 0[t0]
    # .str -> a1
    add.l a1, zero, 0x80010d0c
    # .str.1 -> a2
    add.l a2, zero, 0x80010d37
    movei a3, 1202
    # .str.21 -> a4
    add.l a4, zero, 0x80010f99
    call lr, fprintf
    st.l a0, 88[sp]
    call lr, abort
.L1005:
    ldu.l t7, 0[s0]
    ldu.l t6, 0[s2]
    add.l t8, t7, 4332
    add.l t7, t8, 4
    ldu.l t8, 0[s0]
    ldu.l r0, 4332[t8]
    add.l t8, t7, r0<<2
    st.l t6, 0[t8]
    ldu.l t6, 0[s0]
    add.l t7, t6, 4332
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l a6, 0[s1]
    ldu.l t8, 0[s2]
    ldu.l a5, 20[t8]
    ldu.l a4, 16[t8]
    ldu.l a3, 12[t8]
    ldu.l a2, 8[t8]
    ldu.l a1, 0[s2]
    ldu.l a0, 0[s0]
    call lr, push_container_body
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s1, 16[sp]
    ldu.l lr, 0[sp]
    ldu.l t7, 0[s2]
    ldu.q s2, 24[sp]
    ldu.l r0, 24[t7]
    ldu.l t6, 0[s0]
    add.l t8, t7, 24
    ldu.l s0, 8[t8]
    add.l t7, t8, 4
    ldu.l t8, 12[t8]
    ldu.l fp, 0[t7]
    smove a0, t6
    smove a1, r0
    smove a2, fp
    smove a3, s0
    ldu.q s0, 8[sp]
    smove a4, t8
    add.l sp, sp, 96
    jump mu_push_clip_rect
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 96
    jump lr
mu_end_panel:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 16
    st.l a0, 16[sp]
    call lr, mu_pop_clip_rect
    ldu.l lr, 0[sp]
    ldu.l t6, 0[s0]
    ldu.q s0, 8[sp]
    smove a0, t6
    add.l sp, sp, 24
    jump pop_container
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
fprintf:
    add.l sp, sp, -40
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    st.l a2, 8[sp]
    st.l a3, 12[sp]
    st.l a4, 16[sp]
    ldu.l t1, 0[sp]
    movei a0, 0
    st.l t1, 20[sp]
    st.l a1, 24[sp]
    st.l a2, 28[sp]
    st.l a3, 32[sp]
    st.l a4, 36[sp]
    add.l sp, sp, 40
    jump lr
abort:
.L1020:
    bra .L1020
    jump lr
qsort:
    add.l sp, sp, -32
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    st.l a2, 8[sp]
    st.l a3, 12[sp]
    ldu.l t1, 0[sp]
    st.l t1, 16[sp]
    st.l a1, 20[sp]
    st.l a2, 24[sp]
    st.l a3, 28[sp]
    add.l sp, sp, 32
    jump lr
main:
    add.l sp, sp, -280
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
    add.l s1, sp, 120
    add.l s2, sp, 136
    add.l s3, sp, 140
    add.l s4, sp, 156
    add.l s5, sp, 160
    add.l s6, sp, 168
    add.l s7, sp, 172
    add.l s8, sp, 188
    add.l s9, sp, 192
    add.l s10, sp, 208
    add.l t0, sp, 224
    st.l t0, 240[sp]
    # twidth -> t0
    add.l t0, zero, 0xe2b8
    # ctx -> t1
    add.l t1, zero, 0x80011114
    st.l t0, 0[t1]
    # theight -> t0
    add.l t0, zero, 0xe308
    # ctx + 4 -> t1
    add.l t1, zero, 0x80011118
    # ctx -> a0
    add.l a0, zero, 0x80011114
    st.l t0, 0[t1]
    call lr, mu_init
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_begin
    # ctx -> a0
    add.l a0, zero, 0x80011114
    movei a1, 1
    movei a2, 0
    movei a3, 10
    call lr, mu_layout_row
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.28 -> a1
    add.l a1, zero, 0x80013d20
    call lr, mu_label
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.1.29 -> a1
    add.l a1, zero, 0x80013d26
    call lr, mu_text
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.2.30 -> a1
    add.l a1, zero, 0x80013d2b
    movei a2, 0
    movei a3, 0
    call lr, mu_button_ex
    st.l a0, 244[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.3.31 -> a1
    add.l a1, zero, 0x80013d2f
    # state -> a2
    add.l a2, zero, 0x80013d34
    call lr, mu_checkbox
    st.l a0, 248[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # buf -> a1
    add.l a1, zero, 0x80013d38
    movei a2, 64
    movei a3, 0
    call lr, mu_textbox_ex
    st.l a0, 252[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # value -> a1
    add.l a1, zero, 0x80013d78
    # .str.4.32 -> a2
    add.l a2, zero, 0x80013d7c
    movei a3, 0
    movei t0, 0
    st.l t0, 96[sp]
    fld va0, 96[sp]
    movei t0, 16256
    lsl t0, t0, 16
    movei t4, 0
    st.l t0, 96[sp]
    fld va1, 96[sp]
    movei t0, 15820
    lsl t0, t0, 16
    movei t4, 52429
    adds.l t0, t0, t4
    st.l t0, 96[sp]
    fld va2, 96[sp]
    call lr, mu_slider_ex
    st.l a0, 256[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # value -> a1
    add.l a1, zero, 0x80013d78
    # .str.4.32 -> a2
    add.l a2, zero, 0x80013d7c
    movei a3, 0
    movei t0, 15820
    lsl t0, t0, 16
    movei t4, 52429
    adds.l t0, t0, t4
    st.l t0, 96[sp]
    fld va0, 96[sp]
    call lr, mu_number_ex
    st.l a0, 260[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.5.33 -> a1
    add.l a1, zero, 0x80013d81
    movei a2, 0
    call lr, mu_header_ex
    st.l a0, 264[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.6.34 -> a1
    add.l a1, zero, 0x80013d85
    movei a2, 0
    call lr, mu_begin_treenode_ex
    st.l a0, 268[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_end_treenode
    smove a0, s0
    movei a1, 0
    movei a2, 0
    movei a3, 100
    movei a4, 100
    call lr, mu_rect
    ldu.l a5, 12[s0]
    ldu.l a4, 8[s0]
    ldu.l a3, 4[s0]
    ldu.l a2, 0[s0]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.7.35 -> a1
    add.l a1, zero, 0x80013d8a
    movei a6, 0
    call lr, mu_begin_window_ex
    st.l a0, 272[sp]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_end_window
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.8.36 -> a1
    add.l a1, zero, 0x80013d8e
    movei a2, 0
    call lr, mu_begin_panel_ex
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_end_panel
    smove a0, s1
    movei a1, 0
    movei a2, 0
    movei a3, 5
    movei a4, 5
    call lr, mu_rect
    smove a0, s2
    movei a1, 1
    movei a2, 2
    movei a3, 3
    movei a4, 4
    call lr, mu_color
    ldu.l a4, 12[s1]
    ldu.l a3, 8[s1]
    ldu.l a2, 4[s1]
    ldu.l a1, 0[s1]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    smove a5, s2
    call lr, mu_draw_rect
    smove a0, s3
    movei a1, 0
    movei a2, 0
    movei a3, 5
    movei a4, 5
    call lr, mu_rect
    smove a0, s4
    movei a1, 1
    movei a2, 2
    movei a3, 3
    movei a4, 4
    call lr, mu_color
    ldu.l a4, 12[s3]
    ldu.l a3, 8[s3]
    ldu.l a2, 4[s3]
    ldu.l a1, 0[s3]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    smove a5, s4
    call lr, mu_draw_box
    smove a0, s5
    movei a1, 0
    movei a2, 0
    call lr, mu_vec2
    smove a0, s6
    movei a1, 1
    movei a2, 2
    movei a3, 3
    movei a4, 4
    call lr, mu_color
    ldu.l a5, 4[s5]
    ldu.l a4, 0[s5]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    movei a1, 0
    # .str.9.37 -> a2
    add.l a2, zero, 0x80013d94
    movei a3, 3
    smove a6, s6
    call lr, mu_draw_text
    smove a0, s7
    movei a1, 0
    movei a2, 0
    movei a3, 5
    movei a4, 5
    call lr, mu_rect
    smove a0, s8
    movei a1, 1
    movei a2, 2
    movei a3, 3
    movei a4, 4
    call lr, mu_color
    ldu.l a5, 12[s7]
    ldu.l a4, 8[s7]
    ldu.l a3, 4[s7]
    ldu.l a2, 0[s7]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    movei a1, 1
    smove a6, s8
    call lr, mu_draw_icon
    smove a0, s9
    movei a1, 0
    movei a2, 0
    movei a3, 5
    movei a4, 5
    call lr, mu_rect
    ldu.l a5, 12[s9]
    ldu.l a4, 8[s9]
    ldu.l a3, 4[s9]
    ldu.l a2, 0[s9]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    movei a1, 1
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_frame
    smove a0, s10
    movei a1, 0
    movei a2, 0
    movei a3, 5
    movei a4, 5
    call lr, mu_rect
    ldu.l a5, 12[s10]
    ldu.l a4, 8[s10]
    ldu.l a3, 4[s10]
    ldu.l a2, 0[s10]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.9.37 -> a1
    add.l a1, zero, 0x80013d94
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_text
    ldu.l a0, 240[sp]
    movei a1, 0
    movei a2, 0
    movei a3, 10
    movei a4, 10
    call lr, mu_rect
    ldu.l t6, 240[sp]
    ldu.l a1, 0[t6]
    ldu.l t6, 240[sp]
    add.l t6, t6, 4
    ldu.l a2, 0[t6]
    ldu.l t6, 240[sp]
    add.l t6, t6, 8
    ldu.l a3, 0[t6]
    ldu.l t6, 240[sp]
    add.l t6, t6, 12
    ldu.l a4, 0[t6]
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_push_clip_rect
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_pop_clip_rect
    # ctx -> a0
    add.l a0, zero, 0x80011114
    # .str.10.38 -> a1
    add.l a1, zero, 0x80013d98
    movei a2, 2
    call lr, mu_push_id
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_pop_id
    # ctx -> a0
    add.l a0, zero, 0x80011114
    movei a1, 1
    call lr, mu_set_focus
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_get_current_container
    smove a1, a0
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_bring_to_front
    # ctx -> a0
    add.l a0, zero, 0x80011114
    call lr, mu_end
    movei a0, 0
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
twidth:
    add.l sp, sp, -24
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    st.l a2, 8[sp]
    ldu.l t1, 0[sp]
    smove a0, a2
    st.l t1, 12[sp]
    st.l a1, 16[sp]
    add.l sp, sp, 24
    jump lr
theight:
    add.l sp, sp, -8
    st.l a0, 0[sp]
    ldu.l t1, 0[sp]
    movei a0, 10
    st.l t1, 4[sp]
    add.l sp, sp, 8
    jump lr
fmt_core:
    add.l sp, sp, -368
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
    add.l s2, sp, 112
    add.l s3, sp, 116
    add.l s4, sp, 120
    add.l s5, sp, 124
    add.l s6, sp, 128
    add.l s7, sp, 132
    add.l s8, sp, 136
    add.l s9, sp, 140
    add.l s10, sp, 144
    add.l t0, sp, 148
    st.l t0, 152[sp]
    add.l t0, sp, 156
    st.l t0, 160[sp]
    add.l t0, sp, 164
    st.l t0, 168[sp]
    add.l t0, sp, 172
    st.l t0, 176[sp]
    add.l t0, sp, 180
    st.l t0, 184[sp]
    add.l t0, sp, 188
    st.l t0, 192[sp]
    add.l t0, sp, 196
    st.l t0, 200[sp]
    add.l t0, sp, 204
    st.l t0, 208[sp]
    add.l t0, sp, 212
    st.l t0, 216[sp]
    add.l t0, sp, 220
    st.l t0, 224[sp]
    add.l t0, sp, 228
    st.l t0, 232[sp]
    add.l t0, sp, 236
    st.l t0, 240[sp]
    st.l a0, 104[sp]
    st.l a1, 108[sp]
    st.l a2, 112[sp]
    st.l a3, 116[sp]
    st.l a4, 120[sp]
    st.l zero, 124[sp]
    st.l zero, 128[sp]
.L1036:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    beq t7, zero, .L1118
    bra .L1037
.L1118:
    bra .L1117
.L1037:
    st.l zero, 0[s7]
    st.l zero, 0[s8]
    st.l zero, 0[s9]
    st.l zero, 0[s10]
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 37
    beq t7, t1, .L1119
    bra .L1038
.L1119:
    bra .L1039
.L1038:
    ldu.l t8, 0[s2]
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    add.l r0, t8, 1
    st.l r0, 0[s2]
    ldu.b r0, 0[t8]
    movei t0, 255
    and r0, r0, t0
    smove a1, r0
    smove t1, t6
    callr lr, t6
    ldu.l t6, 0[s5]
    add.l t7, t6, 1
    st.l t7, 0[s5]
    bra .L1036
.L1039:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 37
    bne t7, t1, .L1120
    bra .L1040
.L1120:
    bra .L1042
.L1040:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 37
    callr lr, t6
    ldu.l t6, 0[s5]
    add.l t7, t6, 1
    st.l t7, 0[s5]
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    bra .L1036
.L1042:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 45
    bne t7, t1, .L1043
    movei t7, 1
    bra .L1045
.L1043:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 48
    bne t7, t1, .L1044
    movei t7, 1
    bra .L1045
.L1044:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 43
    se t7, t7, t1
.L1045:
    beq t7, zero, .L1123
    bra .L1046
.L1123:
    bra .L1054
.L1046:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 45
    bne t7, t1, .L1124
    bra .L1047
.L1124:
    bra .L1048
.L1047:
    movei t0, 1
    st.l t0, 0[s7]
.L1048:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 48
    bne t7, t1, .L1125
    bra .L1049
.L1125:
    bra .L1050
.L1049:
    movei t0, 1
    st.l t0, 0[s8]
.L1050:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 43
    bne t7, t1, .L1126
    bra .L1051
.L1126:
    bra .L1052
.L1051:
    movei t0, 1
    st.l t0, 0[s9]
.L1052:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    bra .L1042
.L1054:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 48
    blt t7, t1, .L1127
    bra .L1055
.L1127:
    movei t7, 0
    bra .L1056
.L1055:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 57
    slts t7, t1, t7
    se t7, t7, zero
.L1056:
    beq t7, zero, .L1128
    bra .L1057
.L1128:
    bra .L1058
.L1057:
    ldu.l t6, 0[s10]
    movei t1, 10
    mulu t6, t1
    getmd P, t7
    ldu.l t6, 0[s2]
    ldu.b t8, 0[t6]
    movei t0, 255
    and t8, t8, t0
    add.l t8, t8, -48
    adds.l t6, t7, t8
    st.l t6, 0[s10]
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    bra .L1054
.L1058:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 108
    bne t7, t1, .L1059
    bra .L1060
.L1059:
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 104
    bne t7, t1, .L1130
    bra .L1060
.L1130:
    bra .L1061
.L1060:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
.L1061:
    ldu.l t1, 152[sp]
    ldu.l t6, 0[s2]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    st.b t7, 0[t1]
    ldu.l t0, 152[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    bne t6, zero, .L1131
    bra .L1117
.L1131:
    bra .L1063
    bra .L1117
.L1063:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s6]
    bge t6, t7, .L1132
    bra .L1064
.L1132:
    bra .L1065
.L1064:
    ldu.l t7, 0[s6]
    ldu.l t6, 0[s3]
    lsl t1, t7, 2
    add.l t0, t6, t7<<2
    ldu.l t6, 0[t0]
    bra .L1066
.L1065:
    movei t6, 0
.L1066:
    ldu.l t1, 160[sp]
    st.l t6, 0[t1]
    ldu.l t6, 0[s6]
    add.l t7, t6, 1
    st.l t7, 0[s6]
    ldu.l t0, 152[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 99
    beq t6, t1, .L1134
    bra .L1133
.L1134:
    bra .L1067
.L1133:
    movei t1, 115
    beq t7, t1, .L1136
    bra .L1135
.L1136:
    bra .L1083
.L1135:
    movei t1, 100
    beq t7, t1, .L1138
    bra .L1137
.L1138:
    bra .L1104
.L1137:
    movei t1, 105
    beq t7, t1, .L1140
    bra .L1139
.L1140:
    bra .L1104
.L1139:
    movei t1, 117
    beq t7, t1, .L1142
    bra .L1141
.L1142:
    bra .L1110
.L1141:
    movei t1, 120
    beq t7, t1, .L1144
    bra .L1143
.L1144:
    bra .L1111
.L1143:
    movei t1, 88
    beq t7, t1, .L1146
    bra .L1145
.L1146:
    bra .L1112
.L1145:
    movei t1, 111
    beq t7, t1, .L1148
    bra .L1147
.L1148:
    bra .L1113
.L1147:
    movei t1, 112
    beq t7, t1, .L1150
    bra .L1115
.L1150:
    bra .L1114
    bra .L1115
.L1067:
    ldu.l t1, 168[sp]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    and t7, t6, 255
    st.l t7, 0[t1]
    ldu.l t6, 0[s7]
    beq t6, zero, .L1068
    bra .L1073
.L1068:
    ldu.l t6, 0[s10]
    movei t0, 1
    bge t0, t6, .L1152
    bra .L1069
.L1152:
    bra .L1073
.L1069:
    ldu.l t1, 176[sp]
    ldu.l t6, 0[s10]
    add.l t7, t6, -1
    st.l t7, 0[t1]
.L1070:
    ldu.l t1, 176[sp]
    ldu.l t0, 176[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t1]
    bge zero, t6, .L1153
    bra .L1071
.L1153:
    bra .L1073
.L1071:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 32
    callr lr, t6
    bra .L1070
.L1073:
    ldu.l t0, 168[sp]
    ldu.l a1, 0[t0]
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    callr lr, t6
    ldu.l t6, 0[s7]
    beq t6, zero, .L1154
    bra .L1074
.L1154:
    bra .L1079
.L1074:
    ldu.l t6, 0[s10]
    movei t0, 1
    bge t0, t6, .L1155
    bra .L1075
.L1155:
    bra .L1079
.L1075:
    ldu.l t1, 184[sp]
    ldu.l t6, 0[s10]
    add.l t7, t6, -1
    st.l t7, 0[t1]
.L1076:
    ldu.l t1, 184[sp]
    ldu.l t0, 184[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t1]
    bge zero, t6, .L1156
    bra .L1077
.L1156:
    bra .L1079
.L1077:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 32
    callr lr, t6
    bra .L1076
.L1079:
    ldu.l t6, 0[s10]
    movei t0, 1
    bge t0, t6, .L1157
    bra .L1080
.L1157:
    bra .L1081
.L1080:
    ldu.l t6, 0[s10]
    bra .L1082
.L1081:
    movei t6, 1
.L1082:
    ldu.l t7, 0[s5]
    adds.l t8, t7, t6
    st.l t8, 0[s5]
    bra .L1036
.L1083:
    ldu.l t1, 192[sp]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    smove t7, t6
    st.l t6, 0[t1]
    ldu.l t0, 192[sp]
    ldu.l t6, 0[t0]
    bne t6, zero, .L1158
    bra .L1084
.L1158:
    bra .L1085
.L1084:
    ldu.l t1, 192[sp]
    # .str.39 -> t0
    add.l t0, zero, 0x80013d9b
    st.l t0, 0[t1]
.L1085:
    ldu.l t0, 192[sp]
    ldu.l a0, 0[t0]
    call lr, strlen
    ldu.l t1, 200[sp]
    st.l a0, 0[t1]
    ldu.l t6, 0[s7]
    beq t6, zero, .L1086
    bra .L1092
.L1086:
    ldu.l t0, 200[sp]
    ldu.l t7, 0[t0]
    ldu.l t6, 0[s10]
    bge t7, t6, .L1160
    bra .L1087
.L1160:
    bra .L1092
.L1087:
    ldu.l t1, 208[sp]
    ldu.l t0, 200[sp]
    ldu.l t7, 0[t0]
    ldu.l t6, 0[s10]
    subs.l t8, t6, t7
    st.l t8, 0[t1]
.L1088:
    ldu.l t1, 208[sp]
    ldu.l t0, 208[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t1]
    bge zero, t6, .L1161
    bra .L1089
.L1161:
    bra .L1092
.L1089:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 32
    callr lr, t6
    bra .L1088
.L1092:
    ldu.l t0, 192[sp]
    ldu.l t6, 0[t0]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    beq t7, zero, .L1162
    bra .L1093
.L1162:
    bra .L1094
.L1093:
    ldu.l t1, 192[sp]
    ldu.l t0, 192[sp]
    ldu.l t8, 0[t0]
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    add.l r0, t8, 1
    st.l r0, 0[t1]
    ldu.b r0, 0[t8]
    movei t0, 255
    and r0, r0, t0
    smove a1, r0
    smove t1, t6
    callr lr, t6
    bra .L1092
.L1094:
    ldu.l t6, 0[s7]
    beq t6, zero, .L1163
    bra .L1095
.L1163:
    bra .L1100
.L1095:
    ldu.l t0, 200[sp]
    ldu.l t7, 0[t0]
    ldu.l t6, 0[s10]
    bge t7, t6, .L1164
    bra .L1096
.L1164:
    bra .L1100
.L1096:
    ldu.l t1, 216[sp]
    ldu.l t0, 200[sp]
    ldu.l t7, 0[t0]
    ldu.l t6, 0[s10]
    subs.l t8, t6, t7
    st.l t8, 0[t1]
.L1097:
    ldu.l t1, 216[sp]
    ldu.l t0, 216[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t1]
    bge zero, t6, .L1165
    bra .L1098
.L1165:
    bra .L1100
.L1098:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 32
    callr lr, t6
    bra .L1097
.L1100:
    ldu.l t0, 200[sp]
    ldu.l t7, 0[t0]
    ldu.l t6, 0[s10]
    bge t7, t6, .L1166
    bra .L1101
.L1166:
    bra .L1102
.L1101:
    ldu.l t6, 0[s10]
    bra .L1103
.L1102:
    ldu.l t0, 200[sp]
    ldu.l t7, 0[t0]
    smove t6, t7
.L1103:
    ldu.l t7, 0[s5]
    adds.l t8, t7, t6
    st.l t8, 0[s5]
    bra .L1036
.L1104:
    ldu.l t1, 224[sp]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    st.l t6, 0[t1]
    ldu.l t1, 232[sp]
    st.b zero, 0[t1]
    ldu.l t0, 224[sp]
    ldu.l t6, 0[t0]
    bge t6, zero, .L1167
    bra .L1105
.L1167:
    bra .L1106
.L1105:
    ldu.l t1, 232[sp]
    movei t0, 45
    st.b t0, 0[t1]
    ldu.l t1, 240[sp]
    ldu.l t0, 224[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    subs.l t6, zero, t7
    add.l t7, t6, 1
    st.l t7, 0[t1]
    bra .L1109
.L1106:
    ldu.l t6, 0[s9]
    beq t6, zero, .L1168
    bra .L1107
.L1168:
    bra .L1108
.L1107:
    ldu.l t1, 232[sp]
    movei t0, 43
    st.b t0, 0[t1]
.L1108:
    ldu.l t1, 240[sp]
    ldu.l t0, 224[sp]
    ldu.l t6, 0[t0]
    st.l t6, 0[t1]
.L1109:
    ldu.l r0, 0[s8]
    ldu.l t0, 240[sp]
    ldu.l a2, 0[t0]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    sen fp, r0, zero
    move t2, fp
    movei t0, 1
    and t2, t2, t0
    movei t1, 2
    smove r0, zero
    cmove.ne r0, fp, t1
    st.q t2, 248[sp]
    ldu.l fp, 0[s7]
    sen t2, fp, zero
    st.l t2, 256[sp]
    move t2, t2
    movei t0, 1
    and t2, t2, t0
    st.q t2, 264[sp]
    ldu.l a5, 0[s10]
    ldu.l t0, 256[sp]
    movei t1, 4
    smove fp, zero
    cmove.ne fp, t0, t1
    ldu.l t0, 232[sp]
    ldu.b a6, 0[t0]
    or a4, r0, fp
    movei t0, 255
    and a6, a6, t0
    movei a3, 10
    call lr, print_unsigned
    ldu.l t6, 0[s5]
    adds.l t7, t6, a0
    st.l t7, 0[s5]
    bra .L1036
.L1110:
    ldu.l r0, 0[s8]
    ldu.l t0, 160[sp]
    ldu.l a2, 0[t0]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    sen fp, r0, zero
    move t2, fp
    movei t0, 1
    and t2, t2, t0
    movei t1, 2
    smove r0, zero
    cmove.ne r0, fp, t1
    st.q t2, 272[sp]
    ldu.l fp, 0[s7]
    sen t2, fp, zero
    st.l t2, 280[sp]
    move t2, t2
    movei t0, 1
    and t2, t2, t0
    st.q t2, 288[sp]
    ldu.l a5, 0[s10]
    ldu.l t0, 280[sp]
    movei t1, 4
    smove fp, zero
    cmove.ne fp, t0, t1
    or a4, r0, fp
    movei a3, 10
    movei a6, 0
    call lr, print_unsigned
    ldu.l t6, 0[s5]
    adds.l t7, t6, a0
    st.l t7, 0[s5]
    bra .L1036
.L1111:
    ldu.l r0, 0[s8]
    ldu.l t0, 160[sp]
    ldu.l a2, 0[t0]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    sen fp, r0, zero
    move t2, fp
    movei t0, 1
    and t2, t2, t0
    movei t1, 2
    smove r0, zero
    cmove.ne r0, fp, t1
    st.q t2, 296[sp]
    ldu.l fp, 0[s7]
    sen t2, fp, zero
    st.l t2, 304[sp]
    move t2, t2
    movei t0, 1
    and t2, t2, t0
    st.q t2, 312[sp]
    ldu.l a5, 0[s10]
    ldu.l t0, 304[sp]
    movei t1, 4
    smove fp, zero
    cmove.ne fp, t0, t1
    or a4, r0, fp
    movei a3, 16
    movei a6, 0
    call lr, print_unsigned
    ldu.l t6, 0[s5]
    adds.l t7, t6, a0
    st.l t7, 0[s5]
    bra .L1036
.L1112:
    ldu.l r0, 0[s8]
    ldu.l t0, 160[sp]
    ldu.l a2, 0[t0]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    sen fp, r0, zero
    move t2, fp
    movei t0, 1
    and t2, t2, t0
    movei t1, 2
    smove r0, zero
    cmove.ne r0, fp, t1
    or fp, r0, 1
    st.q t2, 320[sp]
    ldu.l r0, 0[s7]
    sen t2, r0, zero
    st.l t2, 328[sp]
    move t2, t2
    movei t0, 1
    and t2, t2, t0
    st.q t2, 336[sp]
    ldu.l a5, 0[s10]
    ldu.l t0, 328[sp]
    movei t1, 4
    smove r0, zero
    cmove.ne r0, t0, t1
    or a4, fp, r0
    movei a3, 16
    movei a6, 0
    call lr, print_unsigned
    ldu.l t6, 0[s5]
    adds.l t7, t6, a0
    st.l t7, 0[s5]
    bra .L1036
.L1113:
    ldu.l r0, 0[s8]
    ldu.l t0, 160[sp]
    ldu.l a2, 0[t0]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    sen fp, r0, zero
    move t2, fp
    movei t0, 1
    and t2, t2, t0
    movei t1, 2
    smove r0, zero
    cmove.ne r0, fp, t1
    st.q t2, 344[sp]
    ldu.l fp, 0[s7]
    sen t2, fp, zero
    st.l t2, 352[sp]
    move t2, t2
    movei t0, 1
    and t2, t2, t0
    st.q t2, 360[sp]
    ldu.l a5, 0[s10]
    ldu.l t0, 352[sp]
    movei t1, 4
    smove fp, zero
    cmove.ne fp, t0, t1
    or a4, r0, fp
    movei a3, 8
    movei a6, 0
    call lr, print_unsigned
    ldu.l t6, 0[s5]
    adds.l t7, t6, a0
    st.l t7, 0[s5]
    bra .L1036
.L1114:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    movei a1, 48
    callr lr, t6
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 120
    callr lr, t6
    ldu.l t6, 0[s5]
    add.l t7, t6, 2
    st.l t7, 0[s5]
    ldu.l t0, 160[sp]
    ldu.l a2, 0[t0]
    ldu.l a1, 0[s1]
    ldu.l a0, 0[s0]
    movei a3, 16
    movei a4, 0
    movei a5, 0
    movei a6, 0
    call lr, print_unsigned
    ldu.l t6, 0[s5]
    adds.l t7, t6, a0
    st.l t7, 0[s5]
    bra .L1036
.L1115:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    movei a1, 37
    callr lr, t6
    ldu.l t0, 152[sp]
    ldu.b t8, 0[t0]
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    movei t0, 255
    and t8, t8, t0
    smove a1, t8
    smove t1, t6
    callr lr, t6
    ldu.l t6, 0[s5]
    add.l t7, t6, 2
    st.l t7, 0[s5]
    bra .L1036
.L1117:
    ldu.l a0, 0[s5]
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
    add.l sp, sp, 368
    jump lr
print_unsigned:
    add.l sp, sp, -256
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
    add.l t6, sp, 112
    add.l t7, sp, 116
    add.l s2, sp, 124
    add.l s3, sp, 128
    add.l r0, sp, 132
    add.l s4, sp, 136
    add.l s5, sp, 140
    add.l s6, sp, 144
    add.l s7, sp, 176
    add.l s8, sp, 180
    add.l s9, sp, 184
    add.l s10, sp, 188
    add.l t0, sp, 192
    and t2, a4, 1
    sen fp, t2, zero
    st.l t0, 196[sp]
    st.l a0, 104[sp]
    st.l a1, 108[sp]
    st.l a2, 112[sp]
    st.l a3, 116[sp]
    st.l a4, 120[sp]
    st.l a5, 124[sp]
    st.b a6, 128[sp]
    st.l t2, 200[sp]
    move t2, fp
    movei t0, 1
    and t2, t2, t0
    # .str.1.40 -> t1
    add.l t1, zero, 0x80013da2
    st.q t2, 208[sp]
    # .str.2.41 -> t2
    add.l t2, zero, 0x80013db3
    smove t3, t2
    cmove.ne t3, fp, t1
    and t2, a4, 2
    sen fp, t2, zero
    movei t0, 1
    st.l t3, 216[sp]
    st.l t3, 132[sp]
    st.l t2, 220[sp]
    and t2, fp, t0
    and t8, a4, 4
    sen fp, t8, zero
    movei t0, 1
    and t8, fp, t0
    st.l t2, 224[sp]
    st.l t2, 136[sp]
    st.l t8, 140[sp]
    smove t8, a2
    st.l zero, 176[sp]
    bne a2, zero, .L1206
    bra .L1172
.L1206:
    bra .L1174
.L1172:
    ldu.l t8, 0[s7]
    add.l fp, t8, 1
    smove t1, t8
    st.l fp, 0[s7]
    adds.l fp, s6, t8
    movei t0, 48
    st.b t0, 0[fp]
    bra .L1177
.L1174:
    ldu.l t8, 0[t6]
    beq t8, zero, .L1207
    bra .L1175
.L1207:
    bra .L1177
.L1175:
    ldu.l t1, 0[t7]
    ldu.l fp, 0[t6]
    ldu.l t8, 0[r0]
    st.l t1, 228[sp]
    divu fp, t1
    getmd Q, t3
    mulu t3, t1
    getmd P, t3
    subs.l t2, fp, t3
    st.l t2, 232[sp]
    ldu.l fp, 0[s7]
    adds.l t0, t8, t2
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    add.l t2, fp, 1
    st.l t2, 236[sp]
    st.l t2, 0[s7]
    adds.l t2, s6, fp
    smove t1, t2
    st.l t2, 240[sp]
    st.b t8, 0[t2]
    ldu.l fp, 0[t6]
    ldu.l t8, 0[t7]
    divu fp, t8
    getmd Q, t2
    smove t0, t2
    st.l t2, 244[sp]
    st.l t2, 0[t6]
    bra .L1174
.L1177:
    ldu.b t7, 0[s3]
    ldu.l t6, 0[s7]
    movei t0, 255
    and t7, t7, t0
    sen t7, t7, zero
    move t2, t7
    movei t0, 1
    and t2, t2, t0
    movei t1, 1
    smove t8, zero
    cmove.ne t8, t7, t1
    adds.l t7, t6, t8
    st.q t2, 248[sp]
    st.l t7, 0[s8]
    ldu.l t6, 0[s5]
    beq t6, zero, .L1178
    bra .L1184
.L1178:
    ldu.l t6, 0[s4]
    beq t6, zero, .L1179
    bra .L1184
.L1179:
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s2]
    bge t7, t6, .L1210
    bra .L1180
.L1210:
    bra .L1184
.L1180:
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s2]
    subs.l t8, t6, t7
    st.l t8, 0[s9]
.L1181:
    ldu.l t6, 0[s9]
    add.l t7, t6, -1
    st.l t7, 0[s9]
    bge zero, t6, .L1211
    bra .L1182
.L1211:
    bra .L1184
.L1182:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 32
    callr lr, t6
    bra .L1181
.L1184:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L1212
    bra .L1185
.L1212:
    bra .L1186
.L1185:
    ldu.b t8, 0[s3]
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    movei t0, 255
    and t8, t8, t0
    smove a1, t8
    smove t1, t6
    callr lr, t6
.L1186:
    ldu.l t6, 0[s5]
    beq t6, zero, .L1187
    bra .L1194
.L1187:
    ldu.l t6, 0[s4]
    beq t6, zero, .L1214
    bra .L1188
.L1214:
    bra .L1194
.L1188:
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s2]
    bge t7, t6, .L1215
    bra .L1189
.L1215:
    bra .L1194
.L1189:
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s2]
    subs.l t8, t6, t7
    st.l t8, 0[s10]
.L1190:
    ldu.l t6, 0[s10]
    add.l t7, t6, -1
    st.l t7, 0[s10]
    bge zero, t6, .L1216
    bra .L1191
.L1216:
    bra .L1194
.L1191:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 48
    callr lr, t6
    bra .L1190
.L1194:
    ldu.l t6, 0[s7]
    bge zero, t6, .L1217
    bra .L1195
.L1217:
    bra .L1196
.L1195:
    ldu.l t8, 0[s7]
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    add.l r0, t8, -1
    adds.l t0, s6, r0
    st.l r0, 0[s7]
    ldu.b r0, 0[t0]
    movei t0, 255
    and r0, r0, t0
    smove a1, r0
    smove t1, t6
    callr lr, t6
    bra .L1194
.L1196:
    ldu.l t6, 0[s5]
    beq t6, zero, .L1218
    bra .L1197
.L1218:
    bra .L1202
.L1197:
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s2]
    bge t7, t6, .L1219
    bra .L1198
.L1219:
    bra .L1202
.L1198:
    ldu.l t1, 196[sp]
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s2]
    subs.l t8, t6, t7
    st.l t8, 0[t1]
.L1199:
    ldu.l t1, 196[sp]
    ldu.l t0, 196[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, -1
    st.l t7, 0[t1]
    bge zero, t6, .L1220
    bra .L1200
.L1220:
    bra .L1202
.L1200:
    ldu.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t1, t6
    movei a1, 32
    callr lr, t6
    bra .L1199
.L1202:
    ldu.l t7, 0[s8]
    ldu.l t6, 0[s2]
    bge t7, t6, .L1221
    bra .L1203
.L1221:
    bra .L1204
.L1203:
    ldu.l a0, 0[s2]
    bra .L1170
.L1204:
    ldu.l a0, 0[s8]
.L1170:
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
    add.l sp, sp, 256
    jump lr
sprintf:
    add.l sp, sp, -136
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 132
    st.l a0, 72[sp]
    st.l a1, 76[sp]
    st.l a2, 80[sp]
    st.l a3, 84[sp]
    st.l a4, 88[sp]
    st.l a5, 92[sp]
    st.l a6, 96[sp]
    st.l a7, 100[sp]
    st.l a2, 108[sp]
    st.l a3, 112[sp]
    st.l a4, 116[sp]
    st.l a5, 120[sp]
    st.l a6, 124[sp]
    st.l a7, 128[sp]
    st.l a0, 104[sp]
    ldu.l a2, 76[sp]
    smove a1, s3
    smove a3, s4
    # sbuf_out -> a0
    add.l a0, zero, 0x104b0
    movei a4, 6
    call lr, fmt_core
    st.l a0, 0[s5]
    ldu.l t7, 0[s3]
    st.b zero, 0[t7]
    ldu.l a0, 0[s5]
    ldu.q s7, 64[sp]
    ldu.q s6, 56[sp]
    ldu.q s5, 48[sp]
    ldu.q s4, 40[sp]
    ldu.q s3, 32[sp]
    ldu.q s2, 24[sp]
    ldu.q s1, 16[sp]
    ldu.q s0, 8[sp]
    ldu.l lr, 0[sp]
    add.l sp, sp, 136
    jump lr
sbuf_out:
    add.l sp, sp, -16
    st.l a0, 0[sp]
    st.l a1, 4[sp]
    ldu.l r0, 0[sp]
    st.l r0, 8[sp]
    ldu.l t6, 0[r0]
    movei t0, 255
    and t7, a1, t0
    smove t8, r0
    add.l r0, t6, 1
    st.l r0, 0[t8]
    st.b t7, 0[t6]
    add.l sp, sp, 16
    jump lr
atoi:
    add.l sp, sp, -32
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    add.l t6, sp, 16
    add.l t7, sp, 20
    add.l t8, sp, 24
    add.l r0, sp, 28
    smove fp, a0
    st.l a0, 20[sp]
    st.l zero, 24[sp]
    st.l zero, 28[sp]
    bne a0, zero, .L1254
    bra .L1231
.L1254:
    bra .L1233
.L1231:
    st.l zero, 0[t6]
    bra .L1253
.L1233:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 32
    bne s0, t1, .L1234
    movei s0, 1
    bra .L1239
.L1234:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 9
    bne s0, t1, .L1235
    movei s0, 1
    bra .L1239
.L1235:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 10
    bne s0, t1, .L1236
    movei s0, 1
    bra .L1239
.L1236:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 13
    bne s0, t1, .L1237
    movei s0, 1
    bra .L1239
.L1237:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 12
    bne s0, t1, .L1238
    movei s0, 1
    bra .L1239
.L1238:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 11
    se s0, s0, t1
.L1239:
    beq s0, zero, .L1260
    bra .L1240
.L1260:
    bra .L1241
.L1240:
    ldu.l fp, 0[t7]
    add.l s0, fp, 1
    st.l s0, 0[t7]
    bra .L1233
.L1241:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 43
    bne s0, t1, .L1242
    bra .L1243
.L1242:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 45
    bne s0, t1, .L1262
    bra .L1243
.L1262:
    bra .L1245
.L1243:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    movei t1, 45
    se s0, s0, t1
    movei t0, 1
    and fp, s0, t0
    st.l fp, 0[r0]
    ldu.l fp, 0[t7]
    add.l s0, fp, 1
    st.l s0, 0[t7]
.L1245:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 48
    blt s0, t1, .L1263
    bra .L1246
.L1263:
    movei s0, 0
    bra .L1247
.L1246:
    ldu.l fp, 0[t7]
    ldu.b s0, 0[fp]
    movei t0, 255
    and s0, s0, t0
    smove fp, s0
    movei t1, 57
    slts s0, t1, s0
    se s0, s0, zero
.L1247:
    beq s0, zero, .L1264
    bra .L1248
.L1264:
    bra .L1249
.L1248:
    ldu.l fp, 0[t8]
    movei t1, 10
    mulu fp, t1
    getmd P, s0
    ldu.l fp, 0[t7]
    ldu.b s1, 0[fp]
    movei t0, 255
    and s1, s1, t0
    add.l s1, s1, -48
    adds.l fp, s0, s1
    st.l fp, 0[t8]
    ldu.l fp, 0[t7]
    add.l s0, fp, 1
    st.l s0, 0[t7]
    bra .L1245
.L1249:
    ldu.l fp, 0[r0]
    beq fp, zero, .L1265
    bra .L1250
.L1265:
    bra .L1251
.L1250:
    ldu.l t7, 0[t8]
    subs.l r0, zero, t7
    bra .L1252
.L1251:
    ldu.l t7, 0[t8]
    smove r0, t7
.L1252:
    st.l r0, 0[t6]
.L1253:
    ldu.l a0, 0[t6]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 32
    jump lr
memset:
    add.l sp, sp, -32
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    add.l t6, sp, 16
    add.l t7, sp, 20
    add.l t8, sp, 24
    add.l r0, sp, 28
    st.l a0, 16[sp]
    st.l a1, 20[sp]
    st.l a2, 24[sp]
    st.l a0, 28[sp]
.L1269:
    ldu.l fp, 0[t8]
    add.l s0, fp, -1
    st.l s0, 0[t8]
    bgeu zero, fp, .L1272
    bra .L1270
.L1272:
    bra .L1271
.L1270:
    ldu.l fp, 0[t7]
    movei t0, 255
    and s0, fp, t0
    ldu.l fp, 0[r0]
    add.l s1, fp, 1
    st.l s1, 0[r0]
    st.b s0, 0[fp]
    bra .L1269
.L1271:
    ldu.l a0, 0[t6]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 32
    jump lr
memcpy:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    add.l t6, sp, 16
    add.l t8, sp, 24
    add.l r0, sp, 28
    add.l fp, sp, 32
    st.l a0, 16[sp]
    st.l a1, 20[sp]
    st.l a2, 24[sp]
    st.l a0, 28[sp]
    st.l a1, 32[sp]
.L1276:
    ldu.l t7, 0[t8]
    add.l s0, t7, -1
    st.l s0, 0[t8]
    bgeu zero, t7, .L1279
    bra .L1277
.L1279:
    bra .L1278
.L1277:
    ldu.l t7, 0[fp]
    add.l s0, t7, 1
    st.l s0, 0[fp]
    ldu.b s0, 0[t7]
    ldu.l t7, 0[r0]
    movei t0, 255
    and s0, s0, t0
    add.l s1, t7, 1
    st.l s1, 0[r0]
    st.b s0, 0[t7]
    bra .L1276
.L1278:
    ldu.l a0, 0[t6]
    ldu.q s1, 8[sp]
    ldu.q s0, 0[sp]
    add.l sp, sp, 40
    jump lr
strlen:
    add.l sp, sp, -8
    add.l t6, sp, 0
    add.l t7, sp, 4
    st.l a0, 0[sp]
    st.l zero, 4[sp]
.L1283:
    ldu.l r0, 0[t7]
    ldu.l t8, 0[t6]
    smove t1, r0
    adds.l t0, t8, r0
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    smove r0, t8
    beq t8, zero, .L1286
    bra .L1284
.L1286:
    bra .L1285
.L1284:
    ldu.l t8, 0[t7]
    add.l r0, t8, 1
    st.l r0, 0[t7]
    bra .L1283
.L1285:
    ldu.l a0, 0[t7]
    add.l sp, sp, 8
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
default_style:    # 0x10cb0
    .data.b 0x00, 0x00, 0x00, 0x00, 0x44, 0x00, 0x00, 0x00, 0x0a, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00
    .data.b 0x04, 0x00, 0x00, 0x00, 0x18, 0x00, 0x00, 0x00, 0x18, 0x00, 0x00, 0x00, 0x0c, 0x00, 0x00, 0x00
    .data.b 0x08, 0x00, 0x00, 0x00, 0xe6, 0xe6, 0xe6, 0xff, 0x19, 0x19, 0x19, 0xff, 0x32, 0x32, 0x32, 0xff
    .data.b 0x19, 0x19, 0x19, 0xff, 0xf0, 0xf0, 0xf0, 0xff, 0x00, 0x00, 0x00, 0x00, 0x4b, 0x4b, 0x4b, 0xff
    .data.b 0x5f, 0x5f, 0x5f, 0xff, 0x73, 0x73, 0x73, 0xff, 0x1e, 0x1e, 0x1e, 0xff, 0x23, 0x23, 0x23, 0xff
    .data.b 0x28, 0x28, 0x28, 0xff, 0x2b, 0x2b, 0x2b, 0xff, 0x1e, 0x1e, 0x1e, 0xff
.str:    # 0x10d0c
    .data.b 0x46, 0x61, 0x74, 0x61, 0x6c, 0x20, 0x65, 0x72, 0x72, 0x6f, 0x72, 0x3a, 0x20, 0x25, 0x73, 0x3a
    .data.b 0x25, 0x64, 0x3a, 0x20, 0x61, 0x73, 0x73, 0x65, 0x72, 0x74, 0x69, 0x6f, 0x6e, 0x20, 0x27, 0x25
    .data.b 0x73, 0x27, 0x20, 0x66, 0x61, 0x69, 0x6c, 0x65, 0x64, 0x0a, 0x00
.str.1:    # 0x10d37
    .data.b 0x2f, 0x74, 0x6d, 0x70, 0x2f, 0x6d, 0x75, 0x5f, 0x70, 0x61, 0x74, 0x63, 0x68, 0x2f, 0x6d, 0x69
    .data.b 0x63, 0x72, 0x6f, 0x75, 0x69, 0x2e, 0x63, 0x00
.str.2:    # 0x10d4f
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x74, 0x65, 0x78, 0x74, 0x5f, 0x77, 0x69, 0x64, 0x74, 0x68, 0x20
    .data.b 0x26, 0x26, 0x20, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x74, 0x65, 0x78, 0x74, 0x5f, 0x68, 0x65, 0x69
    .data.b 0x67, 0x68, 0x74, 0x00
.str.3:    # 0x10d73
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f, 0x73
    .data.b 0x74, 0x61, 0x63, 0x6b, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3d, 0x3d, 0x20, 0x30, 0x00
.str.4:    # 0x10d91
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x2e
    .data.b 0x69, 0x64, 0x78, 0x20, 0x3d, 0x3d, 0x20, 0x30, 0x00
.str.5:    # 0x10daa
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x2e, 0x69, 0x64
    .data.b 0x78, 0x20, 0x3d, 0x3d, 0x20, 0x30, 0x00
.str.6:    # 0x10dc1
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x6c, 0x61, 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61, 0x63
    .data.b 0x6b, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3d, 0x3d, 0x20, 0x30, 0x00
.str.7:    # 0x10ddc
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e
    .data.b 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e, 0x74, 0x29, 0x20, 0x28, 0x73, 0x69, 0x7a
    .data.b 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74, 0x61
    .data.b 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x20, 0x2f, 0x20, 0x73, 0x69, 0x7a
    .data.b 0x65, 0x6f, 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74
    .data.b 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x29, 0x00
.str.8:    # 0x10e39
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e
    .data.b 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.9:    # 0x10e51
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b
    .data.b 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e, 0x74, 0x29, 0x20, 0x28, 0x73
    .data.b 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70
    .data.b 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x20, 0x2f
    .data.b 0x20, 0x73, 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63
    .data.b 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73
    .data.b 0x29, 0x29, 0x00
.str.10:    # 0x10eb4
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b
    .data.b 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.11:    # 0x10ece
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x2e
    .data.b 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.12:    # 0x10ee6
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f, 0x73
    .data.b 0x74, 0x61, 0x63, 0x6b, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.13:    # 0x10f03
    .data.b 0x6e, 0x20, 0x3e, 0x20, 0x2d, 0x31, 0x00
.str.15:    # 0x10f0a
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6d, 0x6d, 0x61, 0x6e, 0x64, 0x5f, 0x6c, 0x69, 0x73
    .data.b 0x74, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x2b, 0x20, 0x73, 0x69, 0x7a, 0x65, 0x20, 0x3c, 0x20, 0x4d
    .data.b 0x55, 0x5f, 0x43, 0x4f, 0x4d, 0x4d, 0x41, 0x4e, 0x44, 0x4c, 0x49, 0x53, 0x54, 0x5f, 0x53, 0x49
    .data.b 0x5a, 0x45, 0x00
unclipped_rect:    # 0x10f40
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01
.str.16:    # 0x10f50
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x6c, 0x61, 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61
    .data.b 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.17:    # 0x10f6c
    .data.b 0x69, 0x74, 0x65, 0x6d, 0x73, 0x20, 0x3c, 0x3d, 0x20, 0x4d, 0x55, 0x5f, 0x4d, 0x41, 0x58, 0x5f
    .data.b 0x57, 0x49, 0x44, 0x54, 0x48, 0x53, 0x00
.str.18:    # 0x10f83
    .data.b 0x21, 0x74, 0x69, 0x74, 0x6c, 0x65, 0x00
.str.19:    # 0x10f8a
    .data.b 0x21, 0x63, 0x6c, 0x6f, 0x73, 0x65, 0x00
.str.20:    # 0x10f91
    .data.b 0x21, 0x72, 0x65, 0x73, 0x69, 0x7a, 0x65, 0x00
.str.21:    # 0x10f99
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f
    .data.b 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e
    .data.b 0x74, 0x29, 0x20, 0x28, 0x73, 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d
    .data.b 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b
    .data.b 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x20, 0x2f, 0x20, 0x73, 0x69, 0x7a, 0x65, 0x6f
    .data.b 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e
    .data.b 0x65, 0x72, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29
    .data.b 0x29, 0x00
.str.22:    # 0x1100b
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x6c, 0x61, 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61
    .data.b 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e, 0x74, 0x29, 0x20
    .data.b 0x28, 0x73, 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x6c, 0x61
    .data.b 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d
    .data.b 0x73, 0x29, 0x20, 0x2f, 0x20, 0x73, 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74
    .data.b 0x78, 0x2d, 0x3e, 0x6c, 0x61, 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29
    .data.b 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x29, 0x00
.str.23:    # 0x11074
    .data.b 0x25, 0x2e, 0x33, 0x67, 0x00
.str.24:    # 0x11079
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x72, 0x6f, 0x6f, 0x74, 0x5f, 0x6c, 0x69, 0x73, 0x74, 0x29
    .data.b 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e, 0x74, 0x29, 0x20, 0x28, 0x73, 0x69
    .data.b 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x72, 0x6f, 0x6f, 0x74, 0x5f
    .data.b 0x6c, 0x69, 0x73, 0x74, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x20, 0x2f, 0x20, 0x73
    .data.b 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x72, 0x6f, 0x6f
    .data.b 0x74, 0x5f, 0x6c, 0x69, 0x73, 0x74, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x29, 0x00
.str.25:    # 0x110d9
    .data.b 0x21, 0x73, 0x63, 0x72, 0x6f, 0x6c, 0x6c, 0x62, 0x61, 0x72, 0x79, 0x00
.str.26:    # 0x110e5
    .data.b 0x21, 0x73, 0x63, 0x72, 0x6f, 0x6c, 0x6c, 0x62, 0x61, 0x72, 0x78, 0x00
.str.27:    # 0x110f1
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f
    .data.b 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
stderr:    # 0x11110
    .data.b 0x00, 0x00, 0x00, 0x00
ctx:    # 0x11114
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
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
.str.28:    # 0x13d20
    .data.b 0x6c, 0x61, 0x62, 0x65, 0x6c, 0x00
.str.1.29:    # 0x13d26
    .data.b 0x74, 0x65, 0x78, 0x74, 0x00
.str.2.30:    # 0x13d2b
    .data.b 0x62, 0x74, 0x6e, 0x00
.str.3.31:    # 0x13d2f
    .data.b 0x63, 0x68, 0x6b, 0x00
state:    # 0x13d34
    .data.b 0x00, 0x00, 0x00, 0x00
buf:    # 0x13d38
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
value:    # 0x13d78
    .data.b 0x00, 0x00, 0x80, 0x3f
.str.4.32:    # 0x13d7c
    .data.b 0x25, 0x2e, 0x33, 0x67, 0x00
.str.5.33:    # 0x13d81
    .data.b 0x68, 0x64, 0x72, 0x00
.str.6.34:    # 0x13d85
    .data.b 0x74, 0x72, 0x65, 0x65, 0x00
.str.7.35:    # 0x13d8a
    .data.b 0x77, 0x69, 0x6e, 0x00
.str.8.36:    # 0x13d8e
    .data.b 0x70, 0x61, 0x6e, 0x65, 0x6c, 0x00
.str.9.37:    # 0x13d94
    .data.b 0x74, 0x78, 0x74, 0x00
.str.10.38:    # 0x13d98
    .data.b 0x69, 0x64, 0x00
.str.39:    # 0x13d9b
    .data.b 0x28, 0x6e, 0x75, 0x6c, 0x6c, 0x29, 0x00
.str.1.40:    # 0x13da2
    .data.b 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46
    .data.b 0x00
.str.2.41:    # 0x13db3
    .data.b 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66
    .data.b 0x00
