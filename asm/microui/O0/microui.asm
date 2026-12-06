# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x10270, fin des donnees 0x1203e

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
mu_vec2:
    add.l sp, sp, -56
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    smove t8, a0
    smove t6, a1
    smove t7, a2
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    smove s3, t8
    st.l t8, 40[sp]
    st.l t6, 44[sp]
    st.l t7, 48[sp]
    st.l t6, 0[t8]
    ldu.l t6, 48[sp]
    add.l t7, t8, 4
    st.l t6, 4[t8]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    add.l sp, sp, 56
    jump lr
mu_rect:
    add.l sp, sp, -96
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    st.q s7, 56[sp]
    smove s1, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    add.l s2, sp, 72
    add.l s3, sp, 76
    add.l s4, sp, 80
    add.l s5, sp, 84
    add.l s6, sp, 88
    smove s7, s1
    st.l s1, 72[sp]
    st.l t6, 76[sp]
    st.l t7, 80[sp]
    st.l t8, 84[sp]
    st.l s0, 88[sp]
    st.l t6, 0[s1]
    ldu.l t6, 80[sp]
    st.l t6, 4[s1]
    ldu.l t6, 84[sp]
    st.l t6, 8[s1]
    ldu.l t6, 88[sp]
    add.l t7, s1, 12
    st.l t6, 12[s1]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    ldu.q s7, 56[sp]
    add.l sp, sp, 96
    jump lr
mu_init:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 24
    st.l t6, 24[sp]
    smove a0, t6
    movei a1, 0
    movei a2, 6476
    call lr, memset
    st.l a0, 28[sp]
    ldu.l t6, 0[s0]
    # draw_frame -> t0
    movei t0, (draw_frame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (draw_frame) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 8[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 12
    smove a0, t7
    smove t0, t7
    # default_style -> t1
    movei t1, (default_style) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (default_style) & 0xFFFF
    adds.l t1, t1, t5
    movei t2, 92
.L12:
    beq t2, zero, .L13
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L12
.L13:
    ldu.l t6, 0[s0]
    add.l t7, t6, 12
    ldu.l t6, 0[s0]
    add.l t8, t6, 104
    st.l t7, 104[t6]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
draw_frame:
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
    smove s1, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    smove s2, a5
    add.l s3, sp, 80
    add.l s4, sp, 96
    add.l s5, sp, 100
    add.l s6, sp, 104
    smove s7, s3
    st.l t6, 80[sp]
    st.l t7, 84[sp]
    st.l t8, 88[sp]
    st.l s0, 92[sp]
    st.l s1, 96[sp]
    st.l s2, 100[sp]
    smove a0, s1
    ldu.l t7, 104[s1]
    add.l t8, t7, 36
    movei t0, 2
    lsl t1, s2, t0
    adds.l a5, t8, t1
    ldu.l a1, 80[sp]
    ldu.l a2, 84[sp]
    ldu.l a3, 88[sp]
    add.l t7, s3, 12
    smove a4, s0
    call lr, mu_draw_rect
    ldu.l t6, 0[s5]
    movei t1, 12
    bne t6, t1, .L17
    bra .L15
.L17:
    ldu.l t6, 0[s5]
    movei t1, 13
    bne t6, t1, .L18
    bra .L15
.L18:
    ldu.l t6, 0[s5]
    movei t1, 3
    bne t6, t1, .L25
    bra .L15
.L25:
    bra .L20
    bra .L15
.L20:
    ldu.l t6, 0[s4]
    ldu.l t6, 104[t6]
    add.l t7, t6, 36
    add.l t6, t7, 4
    add.l t7, t6, 3
    ldu.b t6, 3[t6]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L26
    bra .L21
.L26:
    bra .L15
.L21:
    ldu.l s0, 0[s4]
    ldu.l a1, 0[s3]
    ldu.l a2, 4[s3]
    ldu.l a3, 8[s3]
    ldu.l a4, 12[s3]
    smove a0, s6
    movei a5, 1
    call lr, expand_rect
    ldu.l t6, 0[s4]
    ldu.l t6, 104[t6]
    add.l t7, t6, 36
    add.l a5, t7, 4
    ldu.l a1, 0[s6]
    ldu.l a2, 4[s6]
    ldu.l a3, 8[s6]
    add.l t7, s6, 12
    ldu.l a4, 12[s6]
    smove a0, s0
    call lr, mu_draw_box
.L15:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    add.l sp, sp, 120
    jump lr
mu_draw_rect:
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
    smove s2, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s1, a4
    smove s0, a5
    add.l s3, sp, 80
    add.l s4, sp, 96
    add.l s5, sp, 100
    add.l s6, sp, 104
    smove s7, s3
    st.l t6, 80[sp]
    st.l t7, 84[sp]
    st.l t8, 88[sp]
    st.l s1, 92[sp]
    st.l s2, 96[sp]
    smove a1, s2
    smove a0, s6
    call lr, mu_get_clip_rect
    smove a0, s3
    smove a1, s3
    smove a2, s6
    call lr, intersect_rects
    add.l t6, s3, 8
    ldu.l t7, 8[s3]
    bge zero, t7, .L33
    bra .L30
.L33:
    bra .L28
.L30:
    add.l t6, s3, 12
    ldu.l t7, 12[s3]
    bge zero, t7, .L34
    bra .L31
.L34:
    bra .L28
.L31:
    ldu.l a0, 0[s4]
    movei a1, 3
    movei a2, 28
    call lr, mu_push_command
    st.l a0, 0[s5]
    ldu.l t6, 0[s5]
    smove t7, t6
    add.l t6, t6, 8
    smove a0, t6
    smove a1, s3
    smove t0, t6
    smove t1, s3
    movei t2, 16
.L35:
    beq t2, zero, .L36
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L35
.L36:
    ldu.l t6, 0[s5]
    smove t7, t6
    add.l t6, t6, 24
    smove a0, t6
    smove a1, s0
    smove t0, t6
    smove t1, s0
    movei t2, 4
.L37:
    beq t2, zero, .L28
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L37
.L28:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    add.l sp, sp, 120
    jump lr
expand_rect:
    add.l sp, sp, -88
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    smove s2, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    smove s1, a5
    st.l s2, 64[sp]
    st.l t6, 68[sp]
    st.l t7, 72[sp]
    st.l t8, 76[sp]
    st.l s0, 80[sp]
    st.l s1, 84[sp]
    ldu.l t7, 68[sp]
    subs.l t8, t7, s1
    ldu.l t7, 72[sp]
    subs.l s0, t7, s1
    ldu.l t7, 76[sp]
    movei t1, 2
    mulu s1, t1
    getmd P, s1
    adds.l t6, t7, s1
    ldu.l s1, 80[sp]
    ldu.l t7, 84[sp]
    mulu t7, t1
    getmd P, s3
    adds.l t7, s1, s3
    smove a0, s2
    smove a1, t8
    smove a2, s0
    smove a3, t6
    smove a4, t7
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    add.l sp, sp, 88
    jump mu_rect
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    add.l sp, sp, 88
    jump lr
mu_draw_box:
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
    smove s2, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s1, a4
    smove s0, a5
    add.l s3, sp, 96
    add.l s4, sp, 112
    add.l s5, sp, 116
    add.l s6, sp, 132
    add.l s7, sp, 148
    add.l s8, sp, 164
    st.l t6, 96[sp]
    st.l t7, 100[sp]
    st.l t8, 104[sp]
    st.l s1, 108[sp]
    st.l s2, 112[sp]
    smove s1, s2
    ldu.l t7, 96[sp]
    add.l a1, t7, 1
    ldu.l a2, 100[sp]
    add.l a3, t8, -2
    smove a0, s5
    movei a4, 1
    call lr, mu_rect
    ldu.l a1, 0[s5]
    ldu.l a2, 4[s5]
    ldu.l a3, 8[s5]
    ldu.l a4, 12[s5]
    smove a0, s1
    smove a5, s0
    call lr, mu_draw_rect
    ldu.l s1, 0[s4]
    ldu.l t7, 0[s3]
    add.l a1, t7, 1
    ldu.l t8, 4[s3]
    ldu.l s2, 12[s3]
    adds.l t7, t8, s2
    add.l a2, t7, -1
    ldu.l s2, 8[s3]
    add.l a3, s2, -2
    smove a0, s6
    movei a4, 1
    call lr, mu_rect
    ldu.l a1, 0[s6]
    ldu.l a2, 4[s6]
    ldu.l a3, 8[s6]
    ldu.l a4, 12[s6]
    smove a0, s1
    smove a5, s0
    call lr, mu_draw_rect
    ldu.l s1, 0[s4]
    ldu.l a1, 0[s3]
    ldu.l a2, 4[s3]
    ldu.l a4, 12[s3]
    smove a0, s7
    movei a3, 1
    call lr, mu_rect
    ldu.l a1, 0[s7]
    ldu.l a2, 4[s7]
    ldu.l a3, 8[s7]
    ldu.l a4, 12[s7]
    smove a0, s1
    smove a5, s0
    call lr, mu_draw_rect
    ldu.l s1, 0[s4]
    ldu.l t7, 0[s3]
    ldu.l t8, 8[s3]
    adds.l t6, t7, t8
    add.l a1, t6, -1
    ldu.l a2, 4[s3]
    ldu.l a4, 12[s3]
    smove a0, s8
    movei a3, 1
    call lr, mu_rect
    ldu.l t7, 0[s8]
    ldu.l t8, 4[s8]
    ldu.l s2, 8[s8]
    ldu.l s3, 12[s8]
    smove a0, s1
    smove a1, t7
    smove a2, t8
    smove a3, s2
    smove a4, s3
    smove a5, s0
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
    add.l sp, sp, 184
    jump mu_draw_rect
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
    add.l sp, sp, 184
    jump lr
mu_get_clip_rect:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    smove s0, a0
    smove t6, a1
    add.l t7, sp, 32
    add.l s1, sp, 36
    smove t8, s0
    st.l s0, 32[sp]
    st.l t6, 36[sp]
    ldu.l t6, 0[s1]
    movei t0, 4464
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L49
    bra .L51
.L49:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 265
    # .str.11 -> a4
    movei a4, (.str.11) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.11) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 40[sp]
    call lr, abort
.L51:
    ldu.l t6, 0[s1]
    movei t0, 4464
    adds.l t7, t6, t0
    add.l t6, t7, 4
    ldu.l t7, 0[s1]
    adds.l t8, t7, t0
    ldu.l t8, 0[t8]
    add.l t7, t8, -1
    movei t0, 4
    lsl t1, t7, t0
    adds.l t8, t6, t1
    smove t6, s0
    smove t7, t8
    smove t0, s0
    smove t1, t8
    movei t2, 16
.L53:
    beq t2, zero, .L46
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L53
.L46:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 48
    jump lr
intersect_rects:
    add.l sp, sp, -192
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
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 96
    add.l s1, sp, 100
    add.l s2, sp, 104
    add.l s3, sp, 108
    add.l s4, sp, 124
    add.l s5, sp, 140
    add.l s6, sp, 144
    add.l s7, sp, 148
    add.l s8, sp, 152
    add.l s9, sp, 156
    st.l t6, 96[sp]
    st.l t7, 100[sp]
    st.l t8, 104[sp]
    smove t6, t7
    smove a0, s3
    smove a1, t7
    smove t0, s3
    smove t1, t7
    movei t2, 16
.L74:
    beq t2, zero, .L75
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L74
.L75:
    ldu.l t6, 0[s2]
    smove a0, s4
    smove a1, t6
    smove t0, s4
    smove t1, t6
    movei t2, 16
.L76:
    beq t2, zero, .L77
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L76
.L77:
    ldu.l t7, 0[s3]
    smove t6, s4
    ldu.l t8, 0[s4]
    bge t8, t7, .L78
    bra .L58
.L78:
    bra .L59
.L58:
    ldu.l t7, 0[s3]
    smove t6, t7
    bra .L60
.L59:
    ldu.l t8, 0[s4]
    smove t6, t8
.L60:
    st.l t6, 0[s5]
    ldu.l t7, 4[s3]
    add.l t6, s4, 4
    ldu.l t8, 4[s4]
    bge t8, t7, .L79
    bra .L61
.L79:
    bra .L62
.L61:
    ldu.l t7, 4[s3]
    smove t6, t7
    bra .L63
.L62:
    ldu.l t8, 4[s4]
    smove t6, t8
.L63:
    st.l t6, 0[s6]
    ldu.l t7, 0[s3]
    ldu.l t8, 8[s3]
    adds.l t6, t7, t8
    ldu.l t8, 0[s4]
    ldu.l s1, 8[s4]
    adds.l t7, t8, s1
    bge t6, t7, .L80
    bra .L64
.L80:
    bra .L65
.L64:
    ldu.l t7, 0[s3]
    ldu.l t8, 8[s3]
    adds.l t6, t7, t8
    smove t8, t6
    bra .L66
.L65:
    ldu.l t8, 0[s4]
    ldu.l s1, 8[s4]
    adds.l t7, t8, s1
    smove t8, t7
.L66:
    st.l t8, 0[s7]
    ldu.l t7, 4[s3]
    ldu.l t8, 12[s3]
    adds.l t6, t7, t8
    ldu.l t8, 4[s4]
    ldu.l s1, 12[s4]
    adds.l t7, t8, s1
    bge t6, t7, .L81
    bra .L67
.L81:
    bra .L68
.L67:
    ldu.l t7, 4[s3]
    ldu.l t8, 12[s3]
    adds.l t6, t7, t8
    smove t8, t6
    bra .L69
.L68:
    ldu.l t8, 4[s4]
    ldu.l s1, 12[s4]
    adds.l t7, t8, s1
    smove t8, t7
.L69:
    st.l t8, 0[s8]
    ldu.l t6, 0[s7]
    ldu.l t7, 0[s5]
    bge t6, t7, .L82
    bra .L70
.L82:
    bra .L71
.L70:
    ldu.l t6, 0[s5]
    st.l t6, 0[s7]
.L71:
    ldu.l t6, 0[s8]
    ldu.l t7, 0[s6]
    bge t6, t7, .L83
    bra .L72
.L83:
    bra .L73
.L72:
    ldu.l t6, 0[s6]
    st.l t6, 0[s8]
.L73:
    ldu.l s1, 0[s0]
    ldu.l a1, 0[s5]
    ldu.l a2, 0[s6]
    ldu.l t8, 0[s7]
    ldu.l s0, 0[s5]
    subs.l a3, t8, s0
    ldu.l t8, 0[s8]
    ldu.l s0, 0[s6]
    subs.l a4, t8, s0
    smove a0, s9
    call lr, mu_rect
    smove a0, s1
    smove a1, s9
    smove t0, s1
    smove t1, s9
    movei t2, 16
.L84:
    beq t2, zero, .L56
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L84
.L56:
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
    add.l sp, sp, 192
    jump lr
mu_push_command:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 48
    add.l s1, sp, 52
    add.l s2, sp, 56
    add.l s3, sp, 60
    st.l t6, 48[sp]
    st.l t7, 52[sp]
    st.l t8, 56[sp]
    add.l t7, t6, 292
    add.l t6, t7, 4
    smove t7, t6
    ldu.l t6, 48[sp]
    ldu.l t8, 292[t6]
    smove t1, t8
    adds.l t6, t7, t8
    smove t7, t6
    st.l t6, 60[sp]
    ldu.l t6, 0[s0]
    ldu.l t7, 292[t6]
    ldu.l t6, 0[s2]
    adds.l t8, t7, t6
    movei t1, 4096
    bge t8, t1, .L90
    bra .L92
.L90:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 433
    # .str.15 -> a4
    movei a4, (.str.15) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.15) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 64[sp]
    call lr, abort
.L92:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s3]
    st.l t6, 0[t7]
    ldu.l t6, 0[s2]
    ldu.l t7, 0[s3]
    add.l t7, t7, 4
    st.l t6, 0[t7]
    ldu.l t6, 0[s2]
    ldu.l t7, 0[s0]
    add.l t8, t7, 292
    smove t7, t8
    ldu.l t8, 0[t8]
    adds.l s0, t8, t6
    st.l s0, 0[t7]
    ldu.l a0, 0[s3]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 72
    jump lr
mu_begin:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 24
    st.l t6, 24[sp]
    ldu.l t6, 0[s0]
    smove t7, t6
    ldu.l t6, 0[t6]
    beq t6, zero, .L102
    bra .L98
.L102:
    bra .L99
.L98:
    ldu.l t6, 0[s0]
    add.l t7, t6, 4
    ldu.l t6, 4[t6]
    beq t6, zero, .L99
    bra .L101
.L99:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 141
    # .str.2 -> a4
    movei a4, (.str.2) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.2) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 28[sp]
    call lr, abort
.L101:
    ldu.l t6, 0[s0]
    st.l zero, 292[t6]
    ldu.l t6, 0[s0]
    movei t0, 4392
    adds.l t7, t6, t0
    st.l zero, 0[t7]
    ldu.l t6, 0[s0]
    st.l zero, 156[t6]
    ldu.l t6, 0[s0]
    ldu.l t6, 152[t6]
    ldu.l t7, 0[s0]
    st.l t6, 148[t7]
    ldu.l t6, 0[s0]
    st.l zero, 152[t6]
    ldu.l t6, 0[s0]
    movei t0, 6396
    adds.l t7, t6, t0
    ldu.l t7, 0[t7]
    ldu.l t6, 0[s0]
    movei t0, 6404
    adds.l t8, t6, t0
    ldu.l t8, 0[t8]
    subs.l t6, t7, t8
    ldu.l t7, 0[s0]
    movei t0, 6412
    adds.l t8, t7, t0
    st.l t6, 0[t8]
    ldu.l t6, 0[s0]
    movei t0, 6396
    adds.l t7, t6, t0
    ldu.l t7, 4[t7]
    ldu.l t6, 0[s0]
    movei t0, 6404
    adds.l t8, t6, t0
    ldu.l t8, 4[t8]
    subs.l t6, t7, t8
    ldu.l t7, 0[s0]
    movei t0, 6412
    adds.l t8, t7, t0
    st.l t6, 4[t8]
    ldu.l t6, 0[s0]
    add.l t7, t6, 144
    ldu.l t6, 144[t6]
    add.l t8, t6, 1
    st.l t8, 0[t7]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
mu_end:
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
    smove t6, a0
    add.l s0, sp, 80
    add.l s1, sp, 84
    add.l s2, sp, 88
    add.l s3, sp, 92
    add.l s4, sp, 100
    add.l s5, sp, 104
    add.l s6, sp, 108
    st.l t6, 80[sp]
    ldu.l t6, 0[s0]
    movei t0, 4428
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bne t7, zero, .L108
    bra .L111
.L108:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 161
    # .str.3 -> a4
    movei a4, (.str.3) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.3) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 112[sp]
    call lr, abort
.L111:
    ldu.l t6, 0[s0]
    movei t0, 4464
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bne t7, zero, .L112
    bra .L115
.L112:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 162
    # .str.4 -> a4
    movei a4, (.str.4) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.4) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 116[sp]
    call lr, abort
.L115:
    ldu.l t6, 0[s0]
    movei t0, 4596
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bne t7, zero, .L116
    bra .L119
.L116:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 163
    # .str.5 -> a4
    movei a4, (.str.5) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.5) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 120[sp]
    call lr, abort
.L119:
    ldu.l t6, 0[s0]
    movei t0, 4632
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bne t7, zero, .L120
    bra .L122
.L120:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 164
    # .str.6 -> a4
    movei a4, (.str.6) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.6) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 124[sp]
    call lr, abort
.L122:
    ldu.l t6, 0[s0]
    add.l t7, t6, 156
    ldu.l t6, 156[t6]
    beq t6, zero, .L145
    bra .L123
.L145:
    bra .L124
.L123:
    ldu.l t6, 0[s0]
    movei t0, 6420
    adds.l t7, t6, t0
    ldu.l t7, 0[t7]
    ldu.l t6, 0[s0]
    ldu.l t6, 156[t6]
    add.l t8, t6, 48
    smove t6, t8
    ldu.l t8, 0[t8]
    adds.l s7, t8, t7
    st.l s7, 0[t6]
    ldu.l t6, 0[s0]
    adds.l t7, t6, t0
    ldu.l t7, 4[t7]
    ldu.l t6, 0[s0]
    ldu.l t6, 156[t6]
    add.l t8, t6, 48
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    adds.l s7, t8, t7
    st.l s7, 0[t6]
.L124:
    ldu.l t6, 0[s0]
    add.l t7, t6, 140
    ldu.l t6, 140[t6]
    beq t6, zero, .L125
    bra .L126
.L125:
    ldu.l t6, 0[s0]
    add.l t7, t6, 112
    st.l zero, 112[t6]
.L126:
    ldu.l t6, 0[s0]
    st.l zero, 140[t6]
    ldu.l t6, 0[s0]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    beq t6, zero, .L147
    bra .L127
.L147:
    bra .L131
.L127:
    ldu.l t6, 0[s0]
    add.l t7, t6, 152
    ldu.l t6, 152[t6]
    beq t6, zero, .L148
    bra .L128
.L148:
    bra .L131
.L128:
    ldu.l t6, 0[s0]
    ldu.l t6, 152[t6]
    ldu.l t6, 56[t6]
    ldu.l t7, 0[s0]
    add.l t8, t7, 136
    ldu.l t7, 136[t7]
    bge t6, t7, .L149
    bra .L129
.L149:
    bra .L131
.L129:
    ldu.l t6, 0[s0]
    ldu.l t6, 152[t6]
    add.l t7, t6, 56
    ldu.l t6, 56[t6]
    blt t6, zero, .L150
    bra .L130
.L150:
    bra .L131
.L130:
    ldu.l a0, 0[s0]
    ldu.l t7, 0[s0]
    add.l t8, t7, 152
    ldu.l a1, 152[t7]
    call lr, mu_bring_to_front
.L131:
    ldu.l t6, 0[s0]
    movei t0, 6440
    adds.l t7, t6, t0
    st.l zero, 0[t7]
    ldu.l t6, 0[s0]
    movei t0, 6444
    adds.l t7, t6, t0
    st.b zero, 0[t7]
    ldu.l t6, 0[s0]
    movei t0, 6432
    adds.l t7, t6, t0
    st.l zero, 0[t7]
    ldu.l t6, 0[s0]
    movei t0, 6420
    adds.l s7, t6, t0
    smove a0, s3
    movei a1, 0
    movei a2, 0
    call lr, mu_vec2
    smove a0, s7
    smove a1, s3
    smove t0, s7
    smove t1, s3
    movei t2, 8
.L151:
    beq t2, zero, .L152
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L151
.L152:
    ldu.l t6, 0[s0]
    movei t0, 6404
    adds.l t7, t6, t0
    ldu.l t6, 0[s0]
    movei t0, 6396
    adds.l t8, t6, t0
    smove a0, t7
    smove a1, t8
    smove t0, t7
    smove t1, t8
    movei t2, 8
.L153:
    beq t2, zero, .L154
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L153
.L154:
    ldu.l t6, 0[s0]
    movei t0, 4392
    adds.l t7, t6, t0
    ldu.l t7, 0[t7]
    st.l t7, 0[s2]
    ldu.l t6, 0[s0]
    adds.l t7, t6, t0
    add.l t6, t7, 4
    smove t7, t6
    smove a0, t6
    ldu.l a1, 0[s2]
    movei a2, 4
    # compare_zindex -> a3
    movei a3, (compare_zindex) >> 16
    movei t4, 16
    lsl a3, a3, t4
    movei t5, (compare_zindex) & 0xFFFF
    adds.l a3, a3, t5
    call lr, qsort
    st.l zero, 0[s1]
.L132:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s2]
    bge t6, t7, .L155
    bra .L133
.L155:
    bra .L105
.L133:
    ldu.l t6, 0[s0]
    movei t0, 4392
    adds.l t7, t6, t0
    add.l t6, t7, 4
    ldu.l t7, 0[s1]
    movei t0, 2
    lsl t1, t7, t0
    adds.l t8, t6, t1
    ldu.l t6, 0[t8]
    st.l t6, 0[s4]
    ldu.l t6, 0[s1]
    bne t6, zero, .L156
    bra .L134
.L156:
    bra .L135
.L134:
    ldu.l t6, 0[s0]
    add.l t7, t6, 292
    add.l t6, t7, 4
    st.l t6, 0[s5]
    ldu.l t6, 0[s4]
    ldu.l t6, 0[t6]
    add.l t6, t6, 12
    ldu.l t7, 0[s5]
    smove t8, t7
    add.l t7, t7, 8
    st.l t6, 0[t7]
    bra .L136
.L135:
    ldu.l t6, 0[s0]
    movei t0, 4392
    adds.l t7, t6, t0
    add.l t6, t7, 4
    ldu.l t7, 0[s1]
    add.l t8, t7, -1
    movei t0, 2
    lsl t1, t8, t0
    adds.l t7, t6, t1
    ldu.l t6, 0[t7]
    st.l t6, 0[s6]
    ldu.l t6, 0[s4]
    ldu.l t6, 0[t6]
    add.l t6, t6, 12
    ldu.l t7, 0[s6]
    ldu.l t7, 4[t7]
    smove t8, t7
    add.l t7, t7, 8
    st.l t6, 0[t7]
.L136:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s2]
    add.l t8, t7, -1
    bne t6, t8, .L157
    bra .L137
.L157:
    bra .L139
.L137:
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
.L139:
    ldu.l t6, 0[s1]
    add.l t7, t6, 1
    st.l t7, 0[s1]
    bra .L132
.L105:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    add.l sp, sp, 128
    jump lr
mu_bring_to_front:
    add.l sp, sp, -24
    st.q s0, 0[sp]
    smove t6, a0
    smove t7, a1
    add.l s0, sp, 20
    st.l t6, 16[sp]
    st.l t7, 20[sp]
    add.l t7, t6, 136
    ldu.l t6, 136[t6]
    add.l t8, t6, 1
    st.l t8, 0[t7]
    ldu.l t6, 20[sp]
    add.l t7, t6, 56
    st.l t8, 56[t6]
    ldu.q s0, 0[sp]
    add.l sp, sp, 24
    jump lr
compare_zindex:
    add.l sp, sp, -24
    st.q s0, 0[sp]
    smove t6, a0
    smove t7, a1
    add.l s0, sp, 20
    st.l t6, 16[sp]
    st.l t7, 20[sp]
    ldu.l t6, 0[t6]
    ldu.l a0, 56[t6]
    ldu.l t7, 20[sp]
    ldu.l t7, 0[t7]
    add.l t8, t7, 56
    ldu.l t7, 56[t7]
    subs.l a0, a0, t7
    ldu.q s0, 0[sp]
    add.l sp, sp, 24
    jump lr
mu_set_focus:
    add.l sp, sp, -24
    st.q s0, 0[sp]
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 16
    st.l t6, 16[sp]
    st.l t7, 20[sp]
    smove t6, t7
    ldu.l t7, 16[sp]
    add.l s0, t7, 112
    st.l t6, 112[t7]
    ldu.l t6, 16[sp]
    add.l t7, t6, 140
    movei t0, 1
    st.l t0, 140[t6]
    ldu.q s0, 0[sp]
    add.l sp, sp, 24
    jump lr
mu_get_id:
    add.l sp, sp, -80
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    st.l t6, 56[sp]
    st.l t7, 60[sp]
    st.l t8, 64[sp]
    movei t0, 4596
    adds.l t7, t6, t0
    ldu.l t7, 0[t7]
    st.l t7, 68[sp]
    smove t6, t7
    bge zero, t7, .L173
    bra .L170
.L173:
    bra .L171
.L170:
    ldu.l t6, 0[s0]
    movei t0, 4596
    adds.l t7, t6, t0
    add.l t6, t7, 4
    ldu.l t7, 0[s3]
    add.l t8, t7, -1
    movei t0, 2
    lsl t1, t8, t0
    adds.l t7, t6, t1
    ldu.l t6, 0[t7]
    smove t7, t6
    bra .L172
.L171:
    movei t7, 33052
    movei t4, 16
    lsl t7, t7, t4
    movei t5, 40389
    adds.l t7, t7, t5
.L172:
    st.l t7, 0[s4]
    ldu.l a1, 0[s1]
    ldu.l a2, 0[s2]
    smove a0, s4
    call lr, hash
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s0]
    add.l t8, t7, 116
    st.l t6, 116[t7]
    ldu.l a0, 0[s4]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    add.l sp, sp, 80
    jump lr
hash:
    add.l sp, sp, -56
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    add.l s3, sp, 52
    st.l t6, 40[sp]
    st.l t7, 44[sp]
    st.l t8, 48[sp]
    smove t6, t7
    st.l t7, 52[sp]
.L177:
    ldu.l t6, 0[s2]
    add.l t7, t6, -1
    st.l t7, 0[s2]
    beq t6, zero, .L180
    bra .L178
.L180:
    bra .L175
.L178:
    ldu.l t6, 0[s0]
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s3]
    add.l t8, t6, 1
    st.l t8, 0[s3]
    ldu.b t8, 0[t6]
    movei t0, 255
    and t8, t8, t0
    and t6, t8, t0
    xor t8, t7, t6
    movei t1, 256
    movei t4, 16
    lsl t1, t1, t4
    movei t5, 403
    adds.l t1, t1, t5
    mulu t8, t1
    getmd P, t6
    ldu.l t7, 0[s0]
    st.l t6, 0[t7]
    bra .L177
.L175:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    add.l sp, sp, 56
    jump lr
mu_pop_id:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 24
    st.l t6, 24[sp]
    ldu.l t6, 0[s0]
    movei t0, 4596
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L186
    bra .L188
.L186:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 247
    # .str.8 -> a4
    movei a4, (.str.8) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.8) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 28[sp]
    call lr, abort
.L188:
    ldu.l t6, 0[s0]
    movei t0, 4596
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
mu_push_clip_rect:
    add.l sp, sp, -128
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    smove s1, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    add.l s2, sp, 72
    add.l s3, sp, 88
    add.l s4, sp, 92
    add.l s5, sp, 108
    smove s6, s2
    st.l t6, 72[sp]
    st.l t7, 76[sp]
    st.l t8, 80[sp]
    add.l t6, s2, 12
    st.l s0, 84[sp]
    st.l s1, 88[sp]
    smove a1, s1
    smove a0, s4
    call lr, mu_get_clip_rect
    smove a0, s5
    smove a1, s2
    smove a2, s4
    call lr, intersect_rects
    ldu.l t6, 0[s3]
    movei t0, 4464
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 8
    bge t7, t1, .L196
    bra .L198
.L196:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 255
    # .str.9 -> a4
    movei a4, (.str.9) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.9) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 124[sp]
    call lr, abort
.L198:
    ldu.l t6, 0[s3]
    movei t0, 4464
    adds.l t7, t6, t0
    add.l t6, t7, 4
    ldu.l t7, 0[s3]
    adds.l t8, t7, t0
    ldu.l t8, 0[t8]
    movei t0, 4
    lsl t1, t8, t0
    adds.l t7, t6, t1
    smove a0, t7
    smove a1, s5
    smove t0, t7
    smove t1, s5
    movei t2, 16
.L201:
    beq t2, zero, .L202
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L201
.L202:
    ldu.l t6, 0[s3]
    movei t0, 4464
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    add.l sp, sp, 128
    jump lr
mu_pop_clip_rect:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 24
    st.l t6, 24[sp]
    ldu.l t6, 0[s0]
    movei t0, 4464
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L208
    bra .L210
.L208:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 260
    # .str.10 -> a4
    movei a4, (.str.10) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.10) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 28[sp]
    call lr, abort
.L210:
    ldu.l t6, 0[s0]
    movei t0, 4464
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
mu_check_clip:
    add.l sp, sp, -112
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    smove s1, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    add.l s2, sp, 72
    add.l s3, sp, 76
    add.l s4, sp, 92
    add.l s5, sp, 96
    smove s6, s3
    st.l t6, 76[sp]
    st.l t7, 80[sp]
    st.l t8, 84[sp]
    st.l s0, 88[sp]
    st.l s1, 92[sp]
    smove a1, s1
    smove a0, s5
    call lr, mu_get_clip_rect
    ldu.l t7, 0[s3]
    ldu.l t8, 0[s5]
    ldu.l s0, 8[s5]
    adds.l t6, t8, s0
    bge t6, t7, .L216
    bra .L219
.L216:
    ldu.l t7, 0[s3]
    ldu.l t8, 8[s3]
    adds.l t6, t7, t8
    smove t7, s5
    ldu.l t8, 0[s5]
    bge t6, t8, .L217
    bra .L219
.L217:
    ldu.l t7, 4[s3]
    ldu.l t8, 4[s5]
    ldu.l s0, 12[s5]
    adds.l t6, t8, s0
    bge t6, t7, .L218
    bra .L219
.L218:
    ldu.l t7, 4[s3]
    ldu.l t8, 12[s3]
    adds.l t6, t7, t8
    add.l t7, s5, 4
    ldu.l t8, 4[s5]
    bge t6, t8, .L230
    bra .L219
.L230:
    bra .L220
.L219:
    movei t0, 2
    st.l t0, 0[s2]
    bra .L226
.L220:
    ldu.l t7, 0[s3]
    smove t6, s5
    ldu.l t8, 0[s5]
    blt t7, t8, .L231
    bra .L221
.L231:
    bra .L225
.L221:
    ldu.l t7, 0[s3]
    ldu.l t8, 8[s3]
    adds.l t6, t7, t8
    ldu.l t8, 0[s5]
    ldu.l s0, 8[s5]
    adds.l t7, t8, s0
    blt t7, t6, .L232
    bra .L222
.L232:
    bra .L225
.L222:
    ldu.l t7, 4[s3]
    add.l t6, s5, 4
    ldu.l t8, 4[s5]
    blt t7, t8, .L233
    bra .L223
.L233:
    bra .L225
.L223:
    ldu.l t7, 4[s3]
    ldu.l t8, 12[s3]
    adds.l t6, t7, t8
    ldu.l t8, 4[s5]
    ldu.l s0, 12[s5]
    adds.l t7, t8, s0
    blt t7, t6, .L234
    bra .L224
.L234:
    bra .L225
.L224:
    st.l zero, 0[s2]
    bra .L226
.L225:
    movei t0, 1
    st.l t0, 0[s2]
.L226:
    ldu.l a0, 0[s2]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    add.l sp, sp, 112
    jump lr
mu_get_current_container:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 24
    st.l t6, 24[sp]
    ldu.l t6, 0[s0]
    movei t0, 4428
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L239
    bra .L241
.L239:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 309
    # .str.12 -> a4
    movei a4, (.str.12) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.12) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 28[sp]
    call lr, abort
.L241:
    ldu.l t6, 0[s0]
    movei t0, 4428
    adds.l t7, t6, t0
    add.l t6, t7, 4
    ldu.l t7, 0[s0]
    adds.l t8, t7, t0
    ldu.l t8, 0[t8]
    add.l t7, t8, -1
    movei t0, 2
    lsl t1, t7, t0
    adds.l a0, t6, t1
    ldu.l a0, 0[a0]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
get_container:
    add.l sp, sp, -104
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 72
    add.l s1, sp, 76
    add.l s2, sp, 80
    add.l s3, sp, 84
    add.l s4, sp, 88
    add.l s5, sp, 92
    st.l t6, 76[sp]
    st.l t7, 80[sp]
    st.l t8, 84[sp]
    smove a0, t6
    smove t7, t6
    movei t0, 5756
    adds.l t8, t6, t0
    smove a1, t8
    ldu.l a3, 80[sp]
    movei a2, 8
    call lr, mu_pool_get
    smove s6, a0
    st.l a0, 0[s5]
    ldu.l t6, 0[s5]
    blt t6, zero, .L254
    bra .L246
.L254:
    bra .L250
.L246:
    ldu.l t6, 0[s1]
    movei t0, 5820
    adds.l t7, t6, t0
    ldu.l t6, 0[s5]
    movei t0, 6
    lsl t1, t6, t0
    adds.l t8, t7, t1
    add.l t6, t8, 60
    ldu.l t7, 60[t8]
    beq t7, zero, .L247
    bra .L248
.L247:
    ldu.l t6, 0[s3]
    movei t1, -1
    xor t7, t6, t1
    movei t1, 2048
    and t6, t7, t1
    beq t6, zero, .L256
    bra .L248
.L256:
    bra .L249
.L248:
    ldu.l a0, 0[s1]
    ldu.l t7, 0[s1]
    movei t0, 5756
    adds.l t8, t7, t0
    smove a1, t8
    ldu.l a2, 0[s5]
    call lr, mu_pool_update
.L249:
    ldu.l t6, 0[s1]
    movei t0, 5820
    adds.l t7, t6, t0
    ldu.l t6, 0[s5]
    movei t0, 6
    lsl t1, t6, t0
    adds.l t8, t7, t1
    st.l t8, 0[s0]
    bra .L253
.L250:
    ldu.l t6, 0[s3]
    movei t1, 2048
    and t7, t6, t1
    beq t7, zero, .L257
    bra .L251
.L257:
    bra .L252
.L251:
    st.l zero, 0[s0]
    bra .L253
.L252:
    ldu.l a0, 0[s1]
    ldu.l t7, 0[s1]
    movei t0, 5756
    adds.l t8, t7, t0
    smove a1, t8
    ldu.l a3, 0[s2]
    movei a2, 8
    call lr, mu_pool_init
    smove s2, a0
    st.l a0, 0[s5]
    ldu.l t6, 0[s1]
    movei t0, 5820
    adds.l t7, t6, t0
    ldu.l t6, 0[s5]
    movei t0, 6
    lsl t1, t6, t0
    adds.l t8, t7, t1
    st.l t8, 0[s4]
    ldu.l t6, 0[s4]
    smove a0, t6
    movei a1, 0
    movei a2, 64
    call lr, memset
    st.l a0, 96[sp]
    ldu.l t6, 0[s4]
    add.l t7, t6, 60
    movei t0, 1
    st.l t0, 60[t6]
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s4]
    call lr, mu_bring_to_front
    ldu.l t6, 0[s4]
    st.l t6, 0[s0]
.L253:
    ldu.l a0, 0[s0]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    add.l sp, sp, 104
    jump lr
mu_pool_get:
    add.l sp, sp, -96
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 64
    add.l s2, sp, 68
    add.l s3, sp, 72
    add.l s4, sp, 76
    add.l s5, sp, 80
    add.l s6, sp, 84
    st.l t6, 68[sp]
    st.l t7, 72[sp]
    st.l t8, 76[sp]
    st.l s0, 80[sp]
    smove t1, t6
    st.l t6, 88[sp]
    st.l zero, 84[sp]
.L261:
    ldu.l t6, 0[s6]
    ldu.l t7, 0[s4]
    bge t6, t7, .L268
    bra .L262
.L268:
    bra .L266
.L262:
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s6]
    movei t0, 3
    lsl t1, t7, t0
    adds.l t8, t6, t1
    ldu.l t7, 0[t8]
    ldu.l t6, 0[s5]
    bne t7, t6, .L269
    bra .L263
.L269:
    bra .L265
.L263:
    ldu.l t6, 0[s6]
    st.l t6, 0[s1]
    bra .L267
.L265:
    ldu.l t6, 0[s6]
    add.l t7, t6, 1
    st.l t7, 0[s6]
    bra .L261
.L266:
    movei t0, -1
    st.l t0, 0[s1]
.L267:
    ldu.l a0, 0[s1]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    add.l sp, sp, 96
    jump lr
mu_pool_update:
    add.l sp, sp, -48
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s1, sp, 36
    add.l s2, sp, 40
    st.l t6, 32[sp]
    st.l t7, 36[sp]
    st.l t8, 40[sp]
    ldu.l t6, 144[t6]
    ldu.l t7, 36[sp]
    movei t0, 3
    lsl t1, t8, t0
    adds.l s0, t7, t1
    add.l t7, s0, 4
    st.l t6, 4[s0]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    add.l sp, sp, 48
    jump lr
mu_pool_init:
    add.l sp, sp, -112
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 80
    add.l s2, sp, 84
    add.l s3, sp, 88
    add.l s4, sp, 92
    add.l s5, sp, 96
    add.l s6, sp, 100
    add.l s7, sp, 104
    st.l t6, 80[sp]
    st.l t7, 84[sp]
    st.l t8, 88[sp]
    st.l s0, 92[sp]
    movei t0, -1
    st.l t0, 100[sp]
    add.l t7, t6, 144
    ldu.l t6, 144[t6]
    st.l t6, 104[sp]
    st.l zero, 96[sp]
.L276:
    ldu.l t6, 0[s5]
    ldu.l t7, 0[s3]
    bge t6, t7, .L286
    bra .L277
.L286:
    bra .L282
.L277:
    ldu.l t6, 0[s2]
    ldu.l t7, 0[s5]
    movei t0, 3
    lsl t1, t7, t0
    adds.l t8, t6, t1
    ldu.l t7, 4[t8]
    ldu.l t6, 0[s7]
    bge t7, t6, .L287
    bra .L278
.L287:
    bra .L280
.L278:
    ldu.l t6, 0[s2]
    ldu.l t7, 0[s5]
    movei t0, 3
    lsl t1, t7, t0
    adds.l t8, t6, t1
    ldu.l t7, 4[t8]
    st.l t7, 0[s7]
    ldu.l t6, 0[s5]
    st.l t6, 0[s6]
.L280:
    ldu.l t6, 0[s5]
    add.l t7, t6, 1
    st.l t7, 0[s5]
    bra .L276
.L282:
    ldu.l t6, 0[s6]
    movei t0, -1
    bge t0, t6, .L283
    bra .L285
.L283:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 358
    # .str.13 -> a4
    movei a4, (.str.13) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.13) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 108[sp]
    call lr, abort
.L285:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s2]
    ldu.l t8, 0[s6]
    movei t0, 3
    lsl t1, t8, t0
    adds.l s0, t7, t1
    smove t7, s0
    st.l t6, 0[s0]
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s2]
    ldu.l a2, 0[s6]
    call lr, mu_pool_update
    ldu.l a0, 0[s6]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    add.l sp, sp, 112
    jump lr
mu_set_clip:
    add.l sp, sp, -88
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    smove s1, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    add.l s2, sp, 64
    add.l s3, sp, 80
    add.l s4, sp, 84
    smove s5, s2
    st.l t6, 64[sp]
    st.l t7, 68[sp]
    st.l t8, 72[sp]
    st.l s0, 76[sp]
    st.l s1, 80[sp]
    smove a0, s1
    movei a1, 2
    movei a2, 24
    call lr, mu_push_command
    st.l a0, 0[s4]
    ldu.l t6, 0[s4]
    smove t7, t6
    add.l t6, t6, 8
    smove a0, t6
    smove a1, s2
    smove t0, t6
    smove t1, s2
    movei t2, 16
.L292:
    beq t2, zero, .L290
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L292
.L290:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    add.l sp, sp, 88
    jump lr
mu_draw_text:
    add.l sp, sp, -192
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
    smove t8, a0
    smove s1, a1
    smove s2, a2
    smove s3, a3
    smove t6, a4
    smove t7, a5
    smove s0, a6
    add.l s4, sp, 104
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    add.l s9, sp, 128
    add.l s10, sp, 132
    add.l t0, sp, 148
    st.l t0, 152[sp]
    add.l t0, sp, 156
    st.l t0, 172[sp]
    smove t2, s4
    st.l s4, 176[sp]
    st.l t6, 104[sp]
    st.l t7, 108[sp]
    st.l t8, 112[sp]
    st.l s1, 116[sp]
    st.l s2, 120[sp]
    st.l s3, 124[sp]
    ldu.l s1, 104[sp]
    smove s2, t7
    ldu.l t6, 0[t8]
    ldu.l a0, 116[sp]
    ldu.l a1, 120[sp]
    smove a2, s3
    callr lr, t6
    st.l a0, 180[sp]
    ldu.l t6, 0[s5]
    ldu.l t6, 4[t6]
    ldu.l a0, 0[s6]
    callr lr, t6
    smove a4, a0
    smove a0, s10
    smove a1, s1
    smove a2, s2
    ldu.l a3, 180[sp]
    call lr, mu_rect
    ldu.l a0, 0[s5]
    ldu.l a1, 0[s10]
    ldu.l a2, 4[s10]
    ldu.l a3, 8[s10]
    ldu.l a4, 12[s10]
    call lr, mu_check_clip
    smove t7, a0
    ldu.l t1, 152[sp]
    st.l a0, 0[t1]
    ldu.l t0, 152[sp]
    ldu.l t6, 0[t0]
    movei t1, 2
    bne t6, t1, .L305
    bra .L295
.L305:
    bra .L298
    bra .L295
.L298:
    ldu.l t0, 152[sp]
    ldu.l t6, 0[t0]
    movei t1, 1
    bne t6, t1, .L306
    bra .L299
.L306:
    bra .L300
.L299:
    ldu.l s1, 0[s5]
    ldu.l a1, 0[s5]
    ldu.l a0, 172[sp]
    call lr, mu_get_clip_rect
    ldu.l t6, 172[sp]
    ldu.l a1, 0[t6]
    ldu.l t6, 172[sp]
    add.l t6, t6, 4
    ldu.l a2, 0[t6]
    ldu.l t6, 172[sp]
    add.l t6, t6, 8
    ldu.l a3, 0[t6]
    ldu.l t6, 172[sp]
    add.l t6, t6, 12
    ldu.l a4, 0[t6]
    smove a0, s1
    call lr, mu_set_clip
.L300:
    ldu.l t6, 0[s8]
    bge t6, zero, .L307
    bra .L301
.L307:
    bra .L302
.L301:
    ldu.l a0, 0[s7]
    call lr, strlen
    smove t7, a0
    st.l a0, 0[s8]
.L302:
    ldu.l a0, 0[s5]
    ldu.l t7, 0[s8]
    add.l a2, t7, 28
    movei a1, 4
    call lr, mu_push_command
    st.l a0, 0[s9]
    ldu.l t6, 0[s9]
    add.l t6, t6, 24
    smove a0, t6
    ldu.l a1, 0[s7]
    ldu.l a2, 0[s8]
    call lr, memcpy
    st.l a0, 184[sp]
    ldu.l t6, 0[s9]
    add.l t6, t6, 24
    ldu.l t7, 0[s8]
    adds.l t8, t6, t7
    st.b zero, 0[t8]
    ldu.l t6, 0[s9]
    smove t7, t6
    add.l t6, t6, 12
    smove a0, t6
    smove a1, s4
    smove t0, t6
    smove t1, s4
    movei t2, 8
.L308:
    beq t2, zero, .L309
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L308
.L309:
    ldu.l t6, 0[s9]
    smove t7, t6
    add.l t6, t6, 20
    smove a0, t6
    smove a1, s0
    smove t0, t6
    smove t1, s0
    movei t2, 4
.L310:
    beq t2, zero, .L311
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L310
.L311:
    ldu.l t6, 0[s6]
    ldu.l t7, 0[s9]
    smove t8, t7
    add.l t7, t7, 8
    st.l t6, 0[t7]
    ldu.l t0, 152[sp]
    ldu.l t6, 0[t0]
    beq t6, zero, .L312
    bra .L303
.L312:
    bra .L295
.L303:
    ldu.l t6, 0[s5]
    # unclipped_rect -> t0
    movei t0, (unclipped_rect) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (unclipped_rect) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    # unclipped_rect + 4 -> t0
    movei t0, (unclipped_rect + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (unclipped_rect + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    # unclipped_rect + 8 -> t0
    movei t0, (unclipped_rect + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (unclipped_rect + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s0, 0[t0]
    # unclipped_rect + 12 -> t0
    movei t0, (unclipped_rect + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (unclipped_rect + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    smove a0, t6
    smove a1, t7
    smove a2, t8
    smove a3, s0
    smove a4, s1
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
    add.l sp, sp, 192
    jump mu_set_clip
.L295:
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
    add.l sp, sp, 192
    jump lr
mu_draw_icon:
    add.l sp, sp, -152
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
    smove s3, a1
    smove t6, a2
    smove t7, a3
    smove t8, a4
    smove s1, a5
    smove s0, a6
    add.l s4, sp, 104
    add.l s5, sp, 120
    add.l s6, sp, 124
    add.l s7, sp, 128
    add.l s8, sp, 132
    add.l s9, sp, 136
    smove s10, s4
    st.l t6, 104[sp]
    st.l t7, 108[sp]
    st.l t8, 112[sp]
    st.l s1, 116[sp]
    st.l s2, 120[sp]
    st.l s3, 124[sp]
    smove a0, s2
    ldu.l a1, 104[sp]
    ldu.l a2, 108[sp]
    smove a3, t8
    smove a4, s1
    call lr, mu_check_clip
    smove t7, a0
    st.l a0, 0[s8]
    ldu.l t6, 0[s8]
    movei t1, 2
    bne t6, t1, .L322
    bra .L314
.L322:
    bra .L317
    bra .L314
.L317:
    ldu.l t6, 0[s8]
    movei t1, 1
    bne t6, t1, .L323
    bra .L318
.L323:
    bra .L319
.L318:
    ldu.l s1, 0[s5]
    ldu.l a1, 0[s5]
    smove a0, s9
    call lr, mu_get_clip_rect
    ldu.l a1, 0[s9]
    ldu.l a2, 4[s9]
    ldu.l a3, 8[s9]
    add.l t6, s9, 12
    ldu.l a4, 12[s9]
    smove a0, s1
    call lr, mu_set_clip
.L319:
    ldu.l a0, 0[s5]
    movei a1, 5
    movei a2, 32
    call lr, mu_push_command
    st.l a0, 0[s7]
    ldu.l t6, 0[s6]
    ldu.l t7, 0[s7]
    smove t8, t7
    add.l t7, t7, 24
    st.l t6, 0[t7]
    ldu.l t6, 0[s7]
    smove t7, t6
    add.l t6, t6, 8
    smove a0, t6
    smove a1, s4
    smove t0, t6
    smove t1, s4
    movei t2, 16
.L324:
    beq t2, zero, .L325
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L324
.L325:
    ldu.l t6, 0[s7]
    smove t7, t6
    add.l t6, t6, 28
    smove a0, t6
    smove a1, s0
    smove t0, t6
    smove t1, s0
    movei t2, 4
.L326:
    beq t2, zero, .L327
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L326
.L327:
    ldu.l t6, 0[s8]
    beq t6, zero, .L328
    bra .L320
.L328:
    bra .L314
.L320:
    ldu.l t6, 0[s5]
    # unclipped_rect -> t0
    movei t0, (unclipped_rect) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (unclipped_rect) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    # unclipped_rect + 4 -> t0
    movei t0, (unclipped_rect + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (unclipped_rect + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    # unclipped_rect + 8 -> t0
    movei t0, (unclipped_rect + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (unclipped_rect + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s0, 0[t0]
    # unclipped_rect + 12 -> t0
    movei t0, (unclipped_rect + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (unclipped_rect + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    smove a0, t6
    smove a1, t7
    smove a2, t8
    smove a3, s0
    smove a4, s1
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
    add.l sp, sp, 152
    jump mu_set_clip
.L314:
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
    add.l sp, sp, 152
    jump lr
mu_layout_next:
    add.l sp, sp, -120
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    smove s0, a0
    smove t6, a1
    add.l s1, sp, 68
    add.l s2, sp, 72
    add.l s3, sp, 76
    add.l s4, sp, 80
    add.l s5, sp, 96
    smove t8, s0
    st.l s0, 64[sp]
    st.l t6, 68[sp]
    smove a0, t6
    call lr, get_layout
    st.l a0, 0[s2]
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    st.l t6, 0[s3]
    ldu.l t6, 0[s2]
    add.l t7, t6, 132
    ldu.l t6, 132[t6]
    beq t6, zero, .L360
    bra .L332
.L360:
    bra .L335
.L332:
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
.L361:
    beq t2, zero, .L362
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L361
.L362:
    ldu.l t6, 0[s5]
    movei t1, 2
    bne t6, t1, .L363
    bra .L333
.L363:
    bra .L349
.L333:
    ldu.l t6, 0[s1]
    add.l s5, t6, 120
    smove a0, s5
    smove a1, s4
    smove t0, s5
    smove t1, s4
    movei t2, 16
.L364:
    beq t2, zero, .L365
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L364
.L365:
    smove t6, s0
    smove t7, s5
    smove t0, s0
    smove t1, s5
    movei t2, 16
.L366:
    beq t2, zero, .L367
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L366
.L367:
    bra .L330
    bra .L349
.L335:
    ldu.l t6, 0[s2]
    ldu.l t6, 124[t6]
    ldu.l t7, 0[s2]
    add.l t8, t7, 120
    ldu.l t7, 120[t7]
    bne t6, t7, .L368
    bra .L336
.L368:
    bra .L337
.L336:
    ldu.l a0, 0[s1]
    ldu.l t7, 0[s2]
    ldu.l a1, 120[t7]
    ldu.l t8, 0[s2]
    add.l s5, t8, 40
    add.l t8, s5, 4
    ldu.l a3, 0[t8]
    movei a2, 0
    call lr, mu_layout_row
.L337:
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
    bge zero, t6, .L369
    bra .L338
.L369:
    bra .L339
.L338:
    ldu.l t6, 0[s2]
    add.l t7, t6, 56
    ldu.l t6, 0[s2]
    ldu.l t6, 124[t6]
    movei t0, 2
    lsl t1, t6, t0
    adds.l t8, t7, t1
    ldu.l t6, 0[t8]
    smove t7, t6
    bra .L340
.L339:
    ldu.l t7, 0[s2]
    ldu.l t8, 40[t7]
    smove t7, t8
.L340:
    st.l t7, 8[s4]
    ldu.l t6, 0[s2]
    add.l t7, t6, 40
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    st.l t7, 12[s4]
    add.l t6, s4, 8
    ldu.l t7, 8[s4]
    bne t7, zero, .L370
    bra .L341
.L370:
    bra .L342
.L341:
    ldu.l t6, 0[s3]
    ldu.l t7, 4[t6]
    ldu.l t6, 0[s3]
    ldu.l t6, 12[t6]
    movei t1, 2
    mulu t6, t1
    getmd P, t8
    adds.l t6, t7, t8
    add.l t7, s4, 8
    st.l t6, 8[s4]
.L342:
    add.l t6, s4, 12
    ldu.l t7, 12[s4]
    bne t7, zero, .L371
    bra .L343
.L371:
    bra .L344
.L343:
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
    add.l t7, s4, 12
    st.l t6, 12[s4]
.L344:
    add.l t6, s4, 8
    ldu.l t7, 8[s4]
    bge t7, zero, .L372
    bra .L345
.L372:
    bra .L346
.L345:
    ldu.l t6, 0[s2]
    add.l t6, t6, 8
    ldu.l t7, 0[t6]
    ldu.l t8, 0[s4]
    subs.l t6, t7, t8
    add.l t7, t6, 1
    add.l t6, s4, 8
    ldu.l t8, 8[s4]
    adds.l s5, t8, t7
    st.l s5, 8[s4]
.L346:
    add.l t6, s4, 12
    ldu.l t7, 12[s4]
    bge t7, zero, .L373
    bra .L347
.L373:
    bra .L348
.L347:
    ldu.l t6, 0[s2]
    add.l t6, t6, 12
    ldu.l t7, 0[t6]
    ldu.l t8, 4[s4]
    subs.l t6, t7, t8
    add.l t7, t6, 1
    add.l t6, s4, 12
    ldu.l t8, 12[s4]
    adds.l s5, t8, t7
    st.l s5, 12[s4]
.L348:
    ldu.l t6, 0[s2]
    add.l t7, t6, 124
    ldu.l t6, 124[t6]
    add.l t8, t6, 1
    st.l t8, 0[t7]
.L349:
    ldu.l t7, 8[s4]
    ldu.l t6, 0[s3]
    ldu.l t6, 16[t6]
    adds.l t8, t7, t6
    ldu.l t6, 0[s2]
    add.l t7, t6, 32
    smove t6, t7
    ldu.l t7, 0[t7]
    adds.l s5, t7, t8
    st.l s5, 0[t6]
    ldu.l t6, 0[s2]
    ldu.l t6, 128[t6]
    ldu.l t8, 4[s4]
    ldu.l s5, 12[s4]
    adds.l t7, t8, s5
    ldu.l t8, 0[s3]
    ldu.l t8, 16[t8]
    adds.l s5, t7, t8
    bge s5, t6, .L374
    bra .L350
.L374:
    bra .L351
.L350:
    ldu.l t6, 0[s2]
    ldu.l t6, 128[t6]
    smove t7, t6
    bra .L352
.L351:
    ldu.l t8, 4[s4]
    ldu.l s5, 12[s4]
    adds.l t7, t8, s5
    ldu.l t8, 0[s3]
    ldu.l t8, 16[t8]
    adds.l s3, t7, t8
    smove t7, s3
.L352:
    ldu.l t6, 0[s2]
    st.l t7, 128[t6]
    ldu.l t6, 0[s2]
    ldu.l t7, 0[t6]
    ldu.l t8, 0[s4]
    adds.l s3, t8, t7
    st.l s3, 0[s4]
    ldu.l t6, 0[s2]
    add.l t6, t6, 4
    ldu.l t7, 0[t6]
    ldu.l t8, 4[s4]
    adds.l s3, t8, t7
    st.l s3, 4[s4]
    ldu.l t6, 0[s2]
    ldu.l t7, 48[t6]
    ldu.l t8, 0[s4]
    ldu.l s3, 8[s4]
    adds.l t6, t8, s3
    bge t6, t7, .L375
    bra .L353
.L375:
    bra .L354
.L353:
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    smove t6, t7
    ldu.l t7, 0[t7]
    smove t8, t7
    bra .L355
.L354:
    ldu.l t8, 0[s4]
    ldu.l s3, 8[s4]
    adds.l t6, t8, s3
    smove t8, t6
.L355:
    ldu.l t6, 0[s2]
    st.l t8, 48[t6]
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t8, 4[s4]
    ldu.l s3, 12[s4]
    adds.l t6, t8, s3
    bge t6, t7, .L376
    bra .L356
.L376:
    bra .L357
.L356:
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    smove t8, t7
    bra .L358
.L357:
    ldu.l t8, 4[s4]
    ldu.l s3, 12[s4]
    adds.l t6, t8, s3
    smove t8, t6
.L358:
    ldu.l t6, 0[s2]
    add.l t7, t6, 48
    add.l t6, t7, 4
    st.l t8, 0[t6]
    ldu.l t6, 0[s1]
    add.l s1, t6, 120
    smove a0, s1
    smove a1, s4
    smove t0, s1
    smove t1, s4
    movei t2, 16
.L377:
    beq t2, zero, .L378
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L377
.L378:
    smove t6, s0
    smove t7, s1
    smove t0, s0
    smove t1, s1
    movei t2, 16
.L379:
    beq t2, zero, .L330
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L379
.L330:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    add.l sp, sp, 120
    jump lr
push_layout:
    add.l sp, sp, -312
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
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    smove s1, a5
    smove s2, a6
    add.l s4, sp, 104
    add.l s5, sp, 120
    add.l s6, sp, 128
    add.l s7, sp, 132
    add.l s8, sp, 272
    add.l s9, sp, 276
    add.l s10, sp, 292
    st.l s4, 300[sp]
    st.l t6, 104[sp]
    st.l t7, 108[sp]
    st.l t8, 112[sp]
    st.l s0, 116[sp]
    st.l s1, 120[sp]
    st.l s2, 124[sp]
    st.l s3, 128[sp]
    st.l zero, 272[sp]
    smove a0, s7
    movei a1, 0
    movei a2, 140
    call lr, memset
    st.l a0, 304[sp]
    smove s0, s7
    ldu.l t7, 0[s4]
    smove t6, s5
    ldu.l t8, 0[s5]
    subs.l a1, t7, t8
    ldu.l t8, 4[s4]
    add.l t7, s5, 4
    ldu.l s1, 4[s5]
    subs.l a2, t8, s1
    ldu.l a3, 8[s4]
    add.l t8, s4, 12
    ldu.l a4, 12[s4]
    smove a0, s9
    call lr, mu_rect
    smove a0, s0
    smove a1, s9
    smove t0, s0
    smove t1, s9
    movei t2, 16
.L390:
    beq t2, zero, .L391
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L390
.L391:
    add.l s0, s7, 48
    smove a0, s10
    movei a1, 65280
    movei t4, 16
    lsl a1, a1, t4
    movei t5, 0
    movei a2, 65280
    lsl a2, a2, t4
    call lr, mu_vec2
    smove a0, s0
    smove a1, s10
    smove t0, s0
    smove t1, s10
    movei t2, 8
.L392:
    beq t2, zero, .L385
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L392
.L385:
    ldu.l t6, 0[s6]
    movei t0, 4632
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 8
    bge t7, t1, .L386
    bra .L388
.L386:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 286
    # .str.22 -> a4
    movei a4, (.str.22) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.22) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 308[sp]
    call lr, abort
.L388:
    ldu.l t6, 0[s6]
    movei t0, 4632
    adds.l t7, t6, t0
    add.l t6, t7, 4
    ldu.l t7, 0[s6]
    adds.l t8, t7, t0
    ldu.l t8, 0[t8]
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l t7, t6, t1
    smove a0, t7
    smove a1, s7
    smove t0, t7
    smove t1, s7
    movei t2, 140
.L395:
    beq t2, zero, .L396
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L395
.L396:
    ldu.l t6, 0[s6]
    movei t0, 4632
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l a0, 0[s6]
    movei a1, 1
    smove a2, s8
    movei a3, 0
    call lr, mu_layout_row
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
    add.l sp, sp, 312
    jump lr
mu_layout_row:
    add.l sp, sp, -112
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 72
    add.l s2, sp, 76
    add.l s3, sp, 80
    add.l s4, sp, 84
    add.l s5, sp, 88
    add.l s6, sp, 92
    st.l t6, 72[sp]
    st.l t7, 76[sp]
    st.l t8, 80[sp]
    st.l s0, 84[sp]
    smove a0, t6
    call lr, get_layout
    smove t7, a0
    st.l a0, 0[s5]
    ldu.l t6, 0[s3]
    beq t6, zero, .L406
    bra .L401
.L406:
    bra .L405
.L401:
    ldu.l t6, 0[s2]
    movei t0, 16
    blt t0, t6, .L402
    bra .L404
.L402:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 556
    # .str.17 -> a4
    movei a4, (.str.17) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.17) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 100[sp]
    call lr, abort
.L404:
    ldu.l t6, 0[s5]
    add.l t7, t6, 56
    smove a0, t7
    ldu.l t6, 0[s3]
    smove a1, t6
    ldu.l t6, 0[s2]
    movei t1, 4
    mulu t6, t1
    getmd P, a2
    call lr, memcpy
    st.l a0, 104[sp]
.L405:
    ldu.l t6, 0[s2]
    ldu.l t7, 0[s5]
    st.l t6, 120[t7]
    ldu.l t6, 0[s5]
    add.l s0, t6, 32
    ldu.l t6, 0[s5]
    ldu.l a1, 136[t6]
    ldu.l t7, 0[s5]
    add.l t8, t7, 128
    ldu.l a2, 128[t7]
    smove a0, s6
    call lr, mu_vec2
    smove a0, s0
    smove a1, s6
    smove t0, s0
    smove t1, s6
    movei t2, 8
.L408:
    beq t2, zero, .L409
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L408
.L409:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s5]
    add.l t8, t7, 40
    add.l t7, t8, 4
    st.l t6, 0[t7]
    ldu.l t6, 0[s5]
    add.l t7, t6, 124
    st.l zero, 124[t6]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    add.l sp, sp, 112
    jump lr
get_layout:
    add.l sp, sp, -16
    smove t6, a0
    st.l t6, 8[sp]
    movei t0, 4632
    adds.l t8, t6, t0
    add.l a0, t8, 4
    ldu.l t8, 8[sp]
    adds.l t7, t8, t0
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    movei t0, 140
    mulu t8, t0
    getmd P, t1
    adds.l a0, a0, t1
    add.l sp, sp, 16
    jump lr
mu_draw_control_frame:
    add.l sp, sp, -144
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
    smove s1, a0
    smove s2, a1
    smove t6, a2
    smove t7, a3
    smove t8, a4
    smove s0, a5
    smove s3, a6
    smove s4, a7
    add.l s5, sp, 96
    add.l s6, sp, 112
    add.l s7, sp, 116
    add.l s8, sp, 120
    add.l s9, sp, 124
    smove s10, s5
    st.l t6, 96[sp]
    st.l t7, 100[sp]
    st.l t8, 104[sp]
    st.l s0, 108[sp]
    st.l s1, 112[sp]
    st.l s2, 116[sp]
    st.l s3, 120[sp]
    st.l s4, 124[sp]
    smove t6, s4
    and t7, s4, 8
    beq t7, zero, .L422
    bra .L414
.L422:
    bra .L417
    bra .L414
.L417:
    ldu.l t6, 0[s6]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s7]
    bne t6, t7, .L423
    bra .L418
.L423:
    bra .L419
.L418:
    movei t7, 2
    bra .L420
.L419:
    ldu.l t6, 0[s6]
    ldu.l t6, 108[t6]
    ldu.l t7, 0[s7]
    se t8, t6, t7
    move t2, t8
    movei t0, 1
    and t2, t2, t0
    st.q t2, 128[sp]
    movei t1, 1
    smove t6, zero
    cmove.ne t6, t8, t1
    smove t7, t6
.L420:
    ldu.l t6, 0[s8]
    adds.l t8, t6, t7
    st.l t8, 0[s8]
    ldu.l t6, 0[s6]
    ldu.l t6, 8[t6]
    ldu.l t7, 0[s6]
    ldu.l t8, 0[s8]
    ldu.l s1, 0[s5]
    ldu.l s2, 4[s5]
    ldu.l s3, 8[s5]
    ldu.l s4, 12[s5]
    smove a0, t7
    smove a1, s1
    smove a2, s2
    smove a3, s3
    smove a4, s4
    smove a5, t8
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
    add.l sp, sp, 144
    jump t6
.L414:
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
    add.l sp, sp, 144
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
    smove s1, a0
    smove s2, a1
    smove t6, a2
    smove t7, a3
    smove t8, a4
    smove s0, a5
    smove s3, a6
    smove s4, a7
    add.l s5, sp, 104
    add.l s6, sp, 120
    add.l s7, sp, 124
    add.l s8, sp, 128
    add.l s9, sp, 132
    add.l s10, sp, 136
    add.l t0, sp, 144
    st.l t0, 148[sp]
    add.l t0, sp, 152
    st.l t0, 156[sp]
    smove t2, s5
    st.l s5, 160[sp]
    st.l t6, 104[sp]
    st.l t7, 108[sp]
    st.l t8, 112[sp]
    st.l s0, 116[sp]
    st.l s1, 120[sp]
    st.l s2, 124[sp]
    st.l s3, 128[sp]
    st.l s4, 132[sp]
    ldu.l t6, 104[s1]
    ldu.l t6, 0[t6]
    ldu.l t1, 148[sp]
    st.l t6, 0[t1]
    ldu.l t6, 120[sp]
    ldu.l t6, 0[t6]
    ldu.l t0, 148[sp]
    ldu.l a0, 0[t0]
    ldu.l a1, 124[sp]
    movei a2, -1
    callr lr, t6
    ldu.l t1, 156[sp]
    st.l a0, 0[t1]
    ldu.l a0, 0[s6]
    ldu.l a1, 0[s5]
    ldu.l a2, 4[s5]
    ldu.l a3, 8[s5]
    ldu.l a4, 12[s5]
    call lr, mu_push_clip_rect
    ldu.l s0, 4[s5]
    ldu.l s1, 12[s5]
    ldu.l t6, 0[s6]
    ldu.l t6, 4[t6]
    ldu.l t0, 148[sp]
    ldu.l a0, 0[t0]
    smove t0, t6
    callr lr, t6
    smove t8, a0
    subs.l t6, s1, a0
    movei t1, 2
    div t6, t1
    getmd Q, t7
    adds.l t6, s0, t7
    st.l t6, 4[s10]
    ldu.l t6, 0[s9]
    and t7, t6, 1
    beq t7, zero, .L433
    bra .L427
.L433:
    bra .L428
.L427:
    ldu.l t7, 0[s5]
    ldu.l t8, 8[s5]
    ldu.l t0, 156[sp]
    ldu.l t6, 0[t0]
    subs.l s0, t8, t6
    movei t1, 2
    div s0, t1
    getmd Q, t6
    adds.l t8, t7, t6
    smove t6, s10
    st.l t8, 0[s10]
    bra .L432
.L428:
    ldu.l t6, 0[s9]
    and t7, t6, 2
    beq t7, zero, .L434
    bra .L429
.L434:
    bra .L430
.L429:
    ldu.l t7, 0[s5]
    ldu.l t8, 8[s5]
    adds.l t6, t7, t8
    ldu.l t0, 156[sp]
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    ldu.l t6, 0[s6]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    subs.l t7, t8, t6
    smove t6, s10
    st.l t7, 0[s10]
    bra .L432
.L430:
    ldu.l t7, 0[s5]
    ldu.l t6, 0[s6]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    adds.l t8, t7, t6
    smove t6, s10
    st.l t8, 0[s10]
.L432:
    ldu.l a0, 0[s6]
    ldu.l t0, 148[sp]
    ldu.l a1, 0[t0]
    ldu.l a2, 0[s7]
    ldu.l s0, 0[s6]
    ldu.l s0, 104[s0]
    add.l s1, s0, 36
    ldu.l s0, 0[s8]
    movei t0, 2
    lsl t1, s0, t0
    adds.l a6, s1, t1
    ldu.l a4, 0[s10]
    ldu.l a5, 4[s10]
    movei a3, -1
    call lr, mu_draw_text
    ldu.l t6, 0[s6]
    smove a0, t6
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
    jump mu_pop_clip_rect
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
mu_mouse_over:
    add.l sp, sp, -104
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    smove s1, a0
    smove t6, a1
    smove t7, a2
    smove t8, a3
    smove s0, a4
    add.l s2, sp, 64
    add.l s3, sp, 80
    add.l s4, sp, 84
    smove s5, s2
    st.l t6, 64[sp]
    st.l t7, 68[sp]
    st.l t8, 72[sp]
    st.l s0, 76[sp]
    st.l s1, 80[sp]
    movei t0, 6396
    adds.l t7, s1, t0
    ldu.l a0, 64[sp]
    ldu.l a1, 68[sp]
    smove a2, t8
    smove a3, s0
    ldu.l a4, 0[t7]
    ldu.l a5, 4[t7]
    call lr, rect_overlaps_vec2
    smove t6, a0
    beq a0, zero, .L441
    bra .L438
.L441:
    movei t7, 0
    bra .L440
.L438:
    ldu.l a1, 0[s3]
    smove a0, s4
    call lr, mu_get_clip_rect
    ldu.l t6, 0[s3]
    movei t0, 6396
    adds.l t7, t6, t0
    ldu.l a0, 0[s4]
    ldu.l a1, 4[s4]
    ldu.l a2, 8[s4]
    ldu.l a3, 12[s4]
    ldu.l a4, 0[t7]
    ldu.l a5, 4[t7]
    call lr, rect_overlaps_vec2
    smove t6, a0
    beq a0, zero, .L442
    bra .L439
.L442:
    movei t7, 0
    bra .L440
.L439:
    ldu.l a0, 0[s3]
    call lr, in_hover_root
    sen t6, a0, zero
    smove t7, t6
.L440:
    movei t0, 1
    and a0, t7, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    add.l sp, sp, 104
    jump lr
rect_overlaps_vec2:
    add.l sp, sp, -88
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    smove s1, a4
    smove s2, a5
    add.l s3, sp, 56
    add.l s4, sp, 72
    smove s5, s3
    st.l t6, 56[sp]
    st.l t7, 60[sp]
    st.l t8, 64[sp]
    st.l s0, 68[sp]
    st.l s1, 72[sp]
    st.l s2, 76[sp]
    smove t7, s1
    smove t6, s3
    ldu.l t8, 56[sp]
    blt s1, t8, .L450
    bra .L446
.L450:
    movei t6, 0
    bra .L449
.L446:
    ldu.l t7, 0[s4]
    ldu.l t8, 0[s3]
    ldu.l s0, 8[s3]
    adds.l t6, t8, s0
    bge t7, t6, .L451
    bra .L447
.L451:
    movei t6, 0
    bra .L449
.L447:
    ldu.l t7, 4[s4]
    add.l t6, s3, 4
    ldu.l t8, 4[s3]
    blt t7, t8, .L452
    bra .L448
.L452:
    movei t6, 0
    bra .L449
.L448:
    ldu.l t7, 4[s4]
    ldu.l t8, 4[s3]
    ldu.l s0, 12[s3]
    adds.l t6, t8, s0
    slts t8, t7, t6
    smove t6, t8
.L449:
    movei t0, 1
    and a0, t6, t0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    add.l sp, sp, 88
    jump lr
in_hover_root:
    add.l sp, sp, -48
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    smove t6, a0
    add.l t7, sp, 32
    add.l t8, sp, 36
    add.l s0, sp, 40
    st.l t6, 36[sp]
    movei t0, 4428
    adds.l s1, t6, t0
    smove t6, s1
    ldu.l s1, 0[s1]
    st.l s1, 40[sp]
.L456:
    ldu.l t6, 0[s0]
    add.l s1, t6, -1
    st.l s1, 0[s0]
    beq t6, zero, .L464
    bra .L457
.L464:
    bra .L462
.L457:
    ldu.l t6, 0[t8]
    movei t0, 4428
    adds.l s1, t6, t0
    add.l t6, s1, 4
    ldu.l s1, 0[s0]
    movei t0, 2
    lsl t1, s1, t0
    adds.l s2, t6, t1
    ldu.l t6, 0[s2]
    ldu.l s1, 0[t8]
    add.l s2, s1, 148
    ldu.l s1, 148[s1]
    bne t6, s1, .L465
    bra .L458
.L465:
    bra .L459
.L458:
    movei t0, 1
    st.l t0, 0[t7]
    bra .L463
.L459:
    ldu.l t6, 0[t8]
    movei t0, 4428
    adds.l s1, t6, t0
    add.l t6, s1, 4
    ldu.l s1, 0[s0]
    movei t0, 2
    lsl t1, s1, t0
    adds.l s2, t6, t1
    ldu.l t6, 0[s2]
    smove s1, t6
    ldu.l t6, 0[t6]
    beq t6, zero, .L466
    bra .L462
.L466:
    bra .L456
    bra .L462
    bra .L456
.L462:
    st.l zero, 0[t7]
.L463:
    ldu.l a0, 0[t7]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    add.l sp, sp, 48
    jump lr
mu_update_control:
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
    smove s1, a0
    smove s2, a1
    smove t6, a2
    smove t7, a3
    smove t8, a4
    smove s0, a5
    smove s3, a6
    add.l s4, sp, 96
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    smove s9, s4
    st.l t6, 96[sp]
    st.l t7, 100[sp]
    st.l t8, 104[sp]
    st.l s0, 108[sp]
    st.l s1, 112[sp]
    st.l s2, 116[sp]
    st.l s3, 120[sp]
    smove a0, s1
    ldu.l a1, 96[sp]
    ldu.l a2, 100[sp]
    smove a3, t8
    smove a4, s0
    call lr, mu_mouse_over
    st.l a0, 0[s8]
    ldu.l t6, 0[s5]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s6]
    bne t6, t7, .L492
    bra .L470
.L492:
    bra .L471
.L470:
    ldu.l t6, 0[s5]
    add.l t7, t6, 140
    movei t0, 1
    st.l t0, 140[t6]
.L471:
    ldu.l t6, 0[s7]
    and t7, t6, 4
    beq t7, zero, .L493
    bra .L468
.L493:
    bra .L473
    bra .L468
.L473:
    ldu.l t6, 0[s8]
    beq t6, zero, .L494
    bra .L474
.L494:
    bra .L476
.L474:
    ldu.l t6, 0[s5]
    movei t0, 6428
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    beq t6, zero, .L475
    bra .L476
.L475:
    ldu.l t6, 0[s6]
    ldu.l t7, 0[s5]
    add.l t8, t7, 108
    st.l t6, 108[t7]
.L476:
    ldu.l t6, 0[s5]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s6]
    bne t6, t7, .L496
    bra .L477
.L496:
    bra .L484
.L477:
    ldu.l t6, 0[s5]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    beq t6, zero, .L497
    bra .L478
.L497:
    bra .L480
.L478:
    ldu.l t6, 0[s8]
    beq t6, zero, .L479
    bra .L480
.L479:
    ldu.l a0, 0[s5]
    movei a1, 0
    call lr, mu_set_focus
.L480:
    ldu.l t6, 0[s5]
    movei t0, 6428
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    beq t6, zero, .L481
    bra .L484
.L481:
    ldu.l t6, 0[s7]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 256
    beq t6, zero, .L500
    bra .L482
.L500:
    bra .L484
.L482:
    ldu.l a0, 0[s5]
    movei a1, 0
    call lr, mu_set_focus
.L484:
    ldu.l t6, 0[s5]
    ldu.l t6, 108[t6]
    ldu.l t7, 0[s6]
    bne t6, t7, .L501
    bra .L485
.L501:
    bra .L468
.L485:
    ldu.l t6, 0[s5]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    beq t6, zero, .L502
    bra .L486
.L502:
    bra .L487
.L486:
    ldu.l t6, 0[s5]
    ldu.l t7, 0[s6]
    smove a0, t6
    smove a1, t7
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
    add.l sp, sp, 128
    jump mu_set_focus
    bra .L468
.L487:
    ldu.l t6, 0[s8]
    beq t6, zero, .L488
    bra .L468
.L488:
    ldu.l t6, 0[s5]
    add.l t7, t6, 108
    st.l zero, 108[t6]
.L468:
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
    add.l sp, sp, 128
    jump lr
mu_label:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    smove t6, a0
    smove t7, a1
    add.l s1, sp, 56
    st.l t6, 48[sp]
    st.l t7, 52[sp]
    smove s2, t6
    smove s3, t7
    smove a1, t6
    smove a0, s1
    call lr, mu_layout_next
    ldu.l t7, 0[s1]
    ldu.l t8, 4[s1]
    ldu.l s0, 8[s1]
    ldu.l s1, 12[s1]
    smove a0, s2
    smove a1, s3
    smove a2, t7
    smove a3, t8
    smove a4, s0
    smove a5, s1
    movei a6, 0
    movei a7, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 72
    jump mu_draw_control_text
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 72
    jump lr
mu_button_ex:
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
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 96
    add.l s2, sp, 100
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    st.l t6, 96[sp]
    st.l t7, 100[sp]
    st.l t8, 104[sp]
    st.l s0, 108[sp]
    st.l zero, 112[sp]
    smove t6, t7
    beq t7, zero, .L520
    bra .L510
.L520:
    bra .L511
.L510:
    ldu.l s0, 0[s1]
    ldu.l s8, 0[s2]
    ldu.l a0, 0[s2]
    call lr, strlen
    smove a2, a0
    smove a0, s0
    smove a1, s8
    call lr, mu_get_id
    smove s9, a0
    smove t6, a0
    bra .L512
.L511:
    ldu.l a0, 0[s1]
    smove a1, s3
    movei a2, 4
    call lr, mu_get_id
    smove t8, a0
    smove t6, a0
.L512:
    st.l t6, 0[s6]
    ldu.l a1, 0[s1]
    smove a0, s7
    call lr, mu_layout_next
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s6]
    ldu.l a6, 0[s4]
    ldu.l a2, 0[s7]
    ldu.l a3, 4[s7]
    ldu.l a4, 8[s7]
    add.l s0, s7, 12
    ldu.l a5, 12[s7]
    call lr, mu_update_control
    ldu.l t6, 0[s1]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L521
    bra .L513
.L521:
    bra .L515
.L513:
    ldu.l t6, 0[s1]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s6]
    bne t6, t7, .L522
    bra .L514
.L522:
    bra .L515
.L514:
    ldu.l t6, 0[s5]
    or t7, t6, 2
    st.l t7, 0[s5]
.L515:
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s6]
    ldu.l a7, 0[s4]
    ldu.l a2, 0[s7]
    ldu.l a3, 4[s7]
    ldu.l a4, 8[s7]
    add.l s0, s7, 12
    ldu.l a5, 12[s7]
    movei a6, 6
    call lr, mu_draw_control_frame
    ldu.l t6, 0[s2]
    beq t6, zero, .L523
    bra .L516
.L523:
    bra .L517
.L516:
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s2]
    ldu.l a7, 0[s4]
    ldu.l a2, 0[s7]
    ldu.l a3, 4[s7]
    ldu.l a4, 8[s7]
    add.l s0, s7, 12
    ldu.l a5, 12[s7]
    movei a6, 0
    call lr, mu_draw_control_text
.L517:
    ldu.l t6, 0[s3]
    beq t6, zero, .L524
    bra .L518
.L524:
    bra .L519
.L518:
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s3]
    ldu.l t8, 0[s1]
    ldu.l t8, 104[t8]
    add.l s0, t8, 36
    smove a6, s0
    ldu.l a2, 0[s7]
    ldu.l a3, 4[s7]
    ldu.l a4, 8[s7]
    add.l s0, s7, 12
    ldu.l a5, 12[s7]
    call lr, mu_draw_icon
.L519:
    ldu.l a0, 0[s5]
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
    add.l sp, sp, 144
    jump lr
mu_checkbox:
    add.l sp, sp, -152
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 80
    add.l s1, sp, 84
    add.l s2, sp, 88
    add.l s3, sp, 92
    add.l s4, sp, 96
    add.l s5, sp, 100
    add.l s6, sp, 116
    add.l s7, sp, 132
    st.l t6, 80[sp]
    st.l t7, 84[sp]
    st.l t8, 88[sp]
    st.l zero, 92[sp]
    smove a0, t6
    smove a1, s2
    movei a2, 4
    call lr, mu_get_id
    st.l a0, 0[s4]
    ldu.l a1, 0[s0]
    smove a0, s5
    call lr, mu_layout_next
    ldu.l a1, 0[s5]
    ldu.l a2, 4[s5]
    ldu.l a3, 12[s5]
    ldu.l a4, 12[s5]
    smove a0, s6
    call lr, mu_rect
    ldu.l a0, 0[s0]
    ldu.l a1, 0[s4]
    ldu.l a2, 0[s5]
    ldu.l a3, 4[s5]
    ldu.l a4, 8[s5]
    add.l t8, s5, 12
    ldu.l a5, 12[s5]
    movei a6, 0
    call lr, mu_update_control
    ldu.l t6, 0[s0]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L533
    bra .L528
.L533:
    bra .L530
.L528:
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s4]
    bne t6, t7, .L534
    bra .L529
.L534:
    bra .L530
.L529:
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
.L530:
    ldu.l a0, 0[s0]
    ldu.l a1, 0[s4]
    ldu.l a2, 0[s6]
    ldu.l a3, 4[s6]
    ldu.l a4, 8[s6]
    add.l t8, s6, 12
    ldu.l a5, 12[s6]
    movei a6, 9
    movei a7, 0
    call lr, mu_draw_control_frame
    ldu.l t6, 0[s2]
    ldu.l t7, 0[t6]
    beq t7, zero, .L535
    bra .L531
.L535:
    bra .L532
.L531:
    ldu.l a0, 0[s0]
    ldu.l t7, 0[s0]
    ldu.l t7, 104[t7]
    add.l t8, t7, 36
    smove a6, t8
    ldu.l a2, 0[s6]
    ldu.l a3, 4[s6]
    ldu.l a4, 8[s6]
    add.l t8, s6, 12
    ldu.l a5, 12[s6]
    movei a1, 2
    call lr, mu_draw_icon
.L532:
    ldu.l t7, 0[s5]
    add.l t6, s6, 8
    ldu.l t8, 8[s6]
    adds.l a1, t7, t8
    ldu.l a2, 4[s5]
    ldu.l s2, 8[s5]
    add.l t7, s6, 8
    ldu.l s4, 8[s6]
    subs.l a3, s2, s4
    add.l s2, s5, 12
    ldu.l a4, 12[s5]
    smove a0, s7
    call lr, mu_rect
    smove a0, s5
    smove a1, s7
    smove t0, s5
    smove t1, s7
    movei t2, 16
.L536:
    beq t2, zero, .L537
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L536
.L537:
    ldu.l a0, 0[s0]
    ldu.l a1, 0[s1]
    ldu.l a2, 0[s5]
    ldu.l a3, 4[s5]
    ldu.l a4, 8[s5]
    add.l t8, s5, 12
    ldu.l a5, 12[s5]
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_text
    ldu.l a0, 0[s3]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    add.l sp, sp, 152
    jump lr
mu_textbox_raw:
    add.l sp, sp, -272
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
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    smove s1, a4
    smove s2, a5
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    add.l s9, sp, 128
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
    st.l t0, 228[sp]
    add.l t0, sp, 232
    st.l t0, 248[sp]
    st.l t6, 104[sp]
    st.l t7, 108[sp]
    st.l t8, 112[sp]
    st.l s0, 116[sp]
    st.l s1, 120[sp]
    st.l s2, 124[sp]
    smove t6, s1
    smove a0, s9
    smove a1, s1
    smove t0, s9
    smove t1, s1
    movei t2, 16
.L564:
    beq t2, zero, .L565
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L564
.L565:
    st.l zero, 0[s10]
    ldu.l a0, 0[s3]
    ldu.l a1, 0[s6]
    ldu.l t8, 0[s8]
    or a6, t8, 256
    ldu.l a2, 0[s9]
    ldu.l a3, 4[s9]
    ldu.l a4, 8[s9]
    add.l t8, s9, 12
    ldu.l a5, 12[s9]
    call lr, mu_update_control
    ldu.l t6, 0[s3]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s6]
    bne t6, t7, .L566
    bra .L541
.L566:
    bra .L557
.L541:
    ldu.l a0, 0[s4]
    call lr, strlen
    ldu.l t1, 152[sp]
    st.l a0, 0[t1]
    ldu.l t6, 0[s5]
    ldu.l t0, 152[sp]
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    add.l s0, t8, -1
    ldu.l t6, 0[s3]
    movei t0, 6444
    adds.l t7, t6, t0
    smove a0, t7
    call lr, strlen
    smove t7, a0
    bge s0, a0, .L567
    bra .L542
.L567:
    bra .L543
.L542:
    ldu.l t6, 0[s5]
    ldu.l t0, 152[sp]
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    add.l s0, t8, -1
    smove t6, s0
    bra .L544
.L543:
    ldu.l t6, 0[s3]
    movei t0, 6444
    adds.l t7, t6, t0
    smove a0, t7
    call lr, strlen
    smove t7, a0
    smove t6, a0
.L544:
    ldu.l t1, 160[sp]
    st.l t6, 0[t1]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    bge zero, t6, .L568
    bra .L545
.L568:
    bra .L546
.L545:
    ldu.l t6, 0[s4]
    ldu.l t0, 152[sp]
    ldu.l t7, 0[t0]
    adds.l a0, t6, t7
    ldu.l t6, 0[s3]
    movei t0, 6444
    adds.l t7, t6, t0
    smove a1, t7
    ldu.l t0, 160[sp]
    ldu.l a2, 0[t0]
    call lr, memcpy
    st.l a0, 256[sp]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 152[sp]
    ldu.l t7, 0[t0]
    adds.l t8, t7, t6
    ldu.l t1, 152[sp]
    st.l t8, 0[t1]
    ldu.l t6, 0[s4]
    ldu.l t0, 152[sp]
    ldu.l t7, 0[t0]
    smove t1, t7
    adds.l t8, t6, t7
    st.b zero, 0[t8]
    ldu.l t6, 0[s10]
    or t7, t6, 4
    st.l t7, 0[s10]
.L546:
    ldu.l t6, 0[s3]
    movei t0, 6440
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    and t7, t6, 8
    beq t7, zero, .L569
    bra .L547
.L569:
    bra .L554
.L547:
    ldu.l t0, 152[sp]
    ldu.l t6, 0[t0]
    bge zero, t6, .L570
    bra .L549
.L570:
    bra .L554
.L549:
    ldu.l t6, 0[s4]
    ldu.l t0, 152[sp]
    ldu.l t7, 0[t0]
    add.l t8, t7, -1
    ldu.l t1, 152[sp]
    st.l t8, 0[t1]
    adds.l t7, t6, t8
    ldu.b t6, 0[t7]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    and t6, t6, 192
    movei t1, 128
    bne t6, t1, .L571
    bra .L550
.L571:
    movei t6, 0
    bra .L551
.L550:
    ldu.l t0, 152[sp]
    ldu.l t6, 0[t0]
    slts t7, zero, t6
    smove t6, t7
.L551:
    beq t6, zero, .L572
    bra .L549
.L572:
    bra .L553
    bra .L549
.L553:
    ldu.l t6, 0[s4]
    ldu.l t0, 152[sp]
    ldu.l t7, 0[t0]
    smove t1, t7
    adds.l t8, t6, t7
    st.b zero, 0[t8]
    ldu.l t6, 0[s10]
    or t7, t6, 4
    st.l t7, 0[s10]
.L554:
    ldu.l t6, 0[s3]
    movei t0, 6440
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    and t7, t6, 16
    beq t7, zero, .L573
    bra .L555
.L573:
    bra .L557
.L555:
    ldu.l a0, 0[s3]
    movei a1, 0
    call lr, mu_set_focus
    ldu.l t6, 0[s10]
    or t7, t6, 2
    st.l t7, 0[s10]
.L557:
    ldu.l a0, 0[s3]
    ldu.l a1, 0[s6]
    ldu.l a7, 0[s8]
    ldu.l a2, 0[s9]
    ldu.l a3, 4[s9]
    ldu.l a4, 8[s9]
    add.l s0, s9, 12
    ldu.l a5, 12[s9]
    movei a6, 9
    call lr, mu_draw_control_frame
    ldu.l t6, 0[s3]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s6]
    bne t6, t7, .L574
    bra .L558
.L574:
    bra .L562
.L558:
    ldu.l t6, 0[s3]
    ldu.l t6, 104[t6]
    add.l t7, t6, 36
    smove t6, t7
    ldu.l t0, 168[sp]
    smove a0, t0
    smove a1, t7
    smove t1, t7
    movei t2, 4
.L575:
    beq t2, zero, .L576
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L575
.L576:
    ldu.l t6, 0[s3]
    ldu.l t6, 104[t6]
    ldu.l t6, 0[t6]
    ldu.l t1, 176[sp]
    st.l t6, 0[t1]
    ldu.l t6, 0[s3]
    ldu.l t6, 0[t6]
    ldu.l t0, 176[sp]
    ldu.l a0, 0[t0]
    ldu.l a1, 0[s4]
    movei a2, -1
    callr lr, t6
    ldu.l t1, 184[sp]
    st.l a0, 0[t1]
    ldu.l t6, 0[s3]
    ldu.l t6, 4[t6]
    ldu.l t0, 176[sp]
    ldu.l a0, 0[t0]
    callr lr, t6
    ldu.l t1, 192[sp]
    st.l a0, 0[t1]
    ldu.l t7, 8[s9]
    ldu.l t6, 0[s3]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    subs.l t8, t7, t6
    ldu.l t0, 184[sp]
    ldu.l t6, 0[t0]
    subs.l t7, t8, t6
    add.l t6, t7, -1
    ldu.l t1, 200[sp]
    st.l t6, 0[t1]
    ldu.l t7, 0[s9]
    ldu.l t0, 200[sp]
    ldu.l t6, 0[t0]
    ldu.l t8, 0[s3]
    ldu.l t8, 104[t8]
    add.l s0, t8, 12
    ldu.l t8, 12[t8]
    bge t6, t8, .L577
    bra .L559
.L577:
    bra .L560
.L559:
    ldu.l t0, 200[sp]
    ldu.l t6, 0[t0]
    smove s0, t6
    bra .L561
.L560:
    ldu.l t8, 0[s3]
    ldu.l t8, 104[t8]
    ldu.l t8, 12[t8]
    smove s0, t8
.L561:
    adds.l t6, t7, s0
    ldu.l t1, 208[sp]
    st.l t6, 0[t1]
    ldu.l t7, 4[s9]
    ldu.l t8, 12[s9]
    ldu.l t0, 192[sp]
    ldu.l t6, 0[t0]
    subs.l s0, t8, t6
    movei t1, 2
    div s0, t1
    getmd Q, t6
    adds.l t8, t7, t6
    ldu.l t1, 216[sp]
    st.l t8, 0[t1]
    ldu.l a0, 0[s3]
    ldu.l a1, 0[s9]
    ldu.l a2, 4[s9]
    ldu.l a3, 8[s9]
    ldu.l a4, 12[s9]
    call lr, mu_push_clip_rect
    ldu.l s0, 0[s3]
    ldu.l t0, 176[sp]
    ldu.l s1, 0[t0]
    ldu.l s2, 0[s4]
    ldu.l t0, 208[sp]
    ldu.l a1, 0[t0]
    ldu.l t0, 216[sp]
    ldu.l a2, 0[t0]
    ldu.l a0, 228[sp]
    call lr, mu_vec2
    ldu.l t6, 228[sp]
    ldu.l a4, 0[t6]
    ldu.l t6, 228[sp]
    add.l t6, t6, 4
    ldu.l a5, 0[t6]
    smove a0, s0
    smove a1, s1
    smove a2, s2
    movei a3, -1
    ldu.l a6, 168[sp]
    call lr, mu_draw_text
    ldu.l s0, 0[s3]
    ldu.l t0, 208[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 184[sp]
    ldu.l t7, 0[t0]
    adds.l a1, t6, t7
    ldu.l t0, 216[sp]
    ldu.l a2, 0[t0]
    ldu.l t0, 192[sp]
    ldu.l a4, 0[t0]
    ldu.l a0, 248[sp]
    movei a3, 1
    call lr, mu_rect
    ldu.l t6, 248[sp]
    ldu.l a1, 0[t6]
    ldu.l t6, 248[sp]
    add.l t6, t6, 4
    ldu.l a2, 0[t6]
    ldu.l t6, 248[sp]
    add.l t6, t6, 8
    ldu.l a3, 0[t6]
    ldu.l t6, 248[sp]
    add.l t6, t6, 12
    ldu.l a4, 0[t6]
    smove a0, s0
    ldu.l a5, 168[sp]
    call lr, mu_draw_rect
    ldu.l a0, 0[s3]
    call lr, mu_pop_clip_rect
    bra .L563
.L562:
    ldu.l a0, 0[s3]
    ldu.l a1, 0[s4]
    ldu.l a7, 0[s8]
    ldu.l a2, 0[s9]
    ldu.l a3, 4[s9]
    ldu.l a4, 8[s9]
    add.l s0, s9, 12
    ldu.l a5, 12[s9]
    movei a6, 0
    call lr, mu_draw_control_text
.L563:
    ldu.l a0, 0[s10]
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
    add.l sp, sp, 272
    jump lr
mu_textbox_ex:
    add.l sp, sp, -112
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 72
    add.l s2, sp, 76
    add.l s3, sp, 80
    add.l s4, sp, 84
    add.l s5, sp, 88
    add.l s6, sp, 92
    st.l t6, 72[sp]
    st.l t7, 76[sp]
    st.l t8, 80[sp]
    st.l s0, 84[sp]
    smove a0, t6
    smove a1, s2
    movei a2, 4
    call lr, mu_get_id
    smove t8, a0
    st.l a0, 0[s5]
    ldu.l a1, 0[s1]
    smove a0, s6
    call lr, mu_layout_next
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s2]
    ldu.l a2, 0[s3]
    ldu.l a3, 0[s5]
    ldu.l a5, 0[s4]
    smove a4, s6
    call lr, mu_textbox_raw
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    add.l sp, sp, 112
    jump lr
mu_slider_ex:
    add.l sp, sp, -400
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
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    smove s1, a4
    smove s2, a5
    smove s3, a6
    add.l s4, sp, 104
    add.l s5, sp, 108
    add.l s6, sp, 112
    add.l s7, sp, 116
    add.l s8, sp, 120
    add.l s9, sp, 124
    add.l s10, sp, 128
    add.l t0, sp, 132
    st.l t0, 136[sp]
    add.l t0, sp, 140
    st.l t0, 268[sp]
    add.l t0, sp, 272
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
    st.l t0, 328[sp]
    add.l t0, sp, 332
    st.l t0, 336[sp]
    add.l t0, sp, 340
    st.l t0, 356[sp]
    add.l t0, sp, 360
    st.l t0, 376[sp]
    st.l t6, 108[sp]
    st.l t7, 112[sp]
    st.l t8, 116[sp]
    st.l s0, 120[sp]
    st.l s1, 124[sp]
    st.l s2, 128[sp]
    ldu.l t1, 136[sp]
    st.l s3, 0[t1]
    ldu.l t1, 312[sp]
    st.l zero, 0[t1]
    ldu.l t6, 112[sp]
    ldu.l t7, 0[t6]
    ldu.l t1, 320[sp]
    st.l t7, 0[t1]
    ldu.l t0, 320[sp]
    ldu.l t6, 0[t0]
    ldu.l t1, 328[sp]
    st.l t6, 0[t1]
    ldu.l a0, 108[sp]
    smove a1, s6
    movei a2, 4
    call lr, mu_get_id
    ldu.l t1, 336[sp]
    st.l a0, 0[t1]
    ldu.l a1, 0[s5]
    ldu.l a0, 356[sp]
    call lr, mu_layout_next
    ldu.l a0, 0[s5]
    ldu.l t0, 336[sp]
    ldu.l a6, 0[t0]
    ldu.l t8, 356[sp]
    ldu.l a2, 0[t8]
    ldu.l t8, 356[sp]
    add.l t8, t8, 4
    ldu.l a3, 0[t8]
    ldu.l t8, 356[sp]
    add.l t8, t8, 8
    ldu.l a4, 0[t8]
    ldu.l t8, 356[sp]
    add.l t8, t8, 12
    ldu.l a5, 0[t8]
    ldu.l a1, 328[sp]
    call lr, number_textbox
    smove t8, a0
    beq a0, zero, .L603
    bra .L584
.L603:
    bra .L585
.L584:
    ldu.l t0, 312[sp]
    ldu.l t6, 0[t0]
    st.l t6, 0[s4]
    bra .L602
.L585:
    ldu.l a0, 0[s5]
    ldu.l t0, 336[sp]
    ldu.l a1, 0[t0]
    ldu.l t0, 136[sp]
    ldu.l a6, 0[t0]
    ldu.l s0, 356[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    call lr, mu_update_control
    ldu.l t6, 0[s5]
    ldu.l t6, 112[t6]
    ldu.l t0, 336[sp]
    ldu.l t7, 0[t0]
    bne t6, t7, .L604
    bra .L586
.L604:
    bra .L590
.L586:
    ldu.l t6, 0[s5]
    movei t0, 6428
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    ldu.l t7, 0[s5]
    movei t0, 6432
    adds.l t8, t7, t0
    ldu.l t7, 0[t8]
    or t8, t6, t7
    movei t1, 1
    bne t8, t1, .L605
    bra .L587
.L605:
    bra .L590
.L587:
    ldu.l t6, 0[s7]
    ldu.l t7, 0[s5]
    movei t0, 6396
    adds.l t8, t7, t0
    ldu.l t8, 0[t8]
    ldu.l t7, 356[sp]
    ldu.l s0, 0[t7]
    subs.l t7, t8, s0
    ldu.l t8, 0[s8]
    ldu.l s0, 0[s7]
    subs.l s1, t8, s0
    mulu t7, s1
    getmd P, t8
    ldu.l t7, 356[sp]
    add.l t7, t7, 8
    ldu.l s0, 0[t7]
    div t8, s0
    getmd Q, t7
    adds.l t8, t6, t7
    ldu.l t1, 328[sp]
    st.l t8, 0[t1]
    ldu.l t6, 0[s9]
    beq t6, zero, .L606
    bra .L588
.L606:
    bra .L590
.L588:
    ldu.l t0, 328[sp]
    ldu.l t6, 0[t0]
    ldu.l t7, 0[s9]
    movei t1, 2
    div t7, t1
    getmd Q, t8
    adds.l t7, t6, t8
    ldu.l t6, 0[s9]
    div t7, t6
    getmd Q, t8
    ldu.l t6, 0[s9]
    mulu t8, t6
    getmd P, t7
    ldu.l t1, 328[sp]
    st.l t7, 0[t1]
.L590:
    ldu.l t6, 0[s8]
    ldu.l t7, 0[s7]
    ldu.l t0, 328[sp]
    ldu.l t8, 0[t0]
    bge t8, t7, .L607
    bra .L591
.L607:
    bra .L592
.L591:
    ldu.l t7, 0[s7]
    smove s0, t7
    bra .L593
.L592:
    ldu.l t0, 328[sp]
    ldu.l t8, 0[t0]
    smove s0, t8
.L593:
    bge t6, s0, .L608
    bra .L594
.L608:
    bra .L595
.L594:
    ldu.l t6, 0[s8]
    smove t7, t6
    bra .L599
.L595:
    ldu.l t7, 0[s7]
    ldu.l t0, 328[sp]
    ldu.l t8, 0[t0]
    bge t8, t7, .L609
    bra .L596
.L609:
    bra .L597
.L596:
    ldu.l t7, 0[s7]
    smove s0, t7
    bra .L598
.L597:
    ldu.l t0, 328[sp]
    ldu.l t8, 0[t0]
    smove s0, t8
.L598:
    smove t7, s0
.L599:
    ldu.l t1, 328[sp]
    st.l t7, 0[t1]
    ldu.l t6, 0[s6]
    st.l t7, 0[t6]
    ldu.l t0, 320[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 328[sp]
    ldu.l t7, 0[t0]
    beq t6, t7, .L610
    bra .L600
.L610:
    bra .L601
.L600:
    ldu.l t0, 312[sp]
    ldu.l t6, 0[t0]
    or t7, t6, 4
    ldu.l t1, 312[sp]
    st.l t7, 0[t1]
.L601:
    ldu.l a0, 0[s5]
    ldu.l t0, 336[sp]
    ldu.l a1, 0[t0]
    ldu.l t0, 136[sp]
    ldu.l a7, 0[t0]
    ldu.l s0, 356[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    movei a6, 9
    call lr, mu_draw_control_frame
    ldu.l t6, 0[s5]
    ldu.l t6, 104[t6]
    ldu.l t6, 32[t6]
    ldu.l t1, 304[sp]
    st.l t6, 0[t1]
    ldu.l t0, 328[sp]
    ldu.l t6, 0[t0]
    ldu.l t7, 0[s7]
    subs.l t8, t6, t7
    ldu.l t6, 356[sp]
    add.l t6, t6, 8
    ldu.l t7, 0[t6]
    ldu.l t0, 304[sp]
    ldu.l t6, 0[t0]
    subs.l s0, t7, t6
    mulu t8, s0
    getmd P, t6
    ldu.l t7, 0[s8]
    ldu.l t8, 0[s7]
    subs.l s0, t7, t8
    div t6, s0
    getmd Q, t7
    ldu.l t1, 296[sp]
    st.l t7, 0[t1]
    ldu.l t6, 356[sp]
    ldu.l t7, 0[t6]
    ldu.l t0, 296[sp]
    ldu.l t6, 0[t0]
    adds.l a1, t7, t6
    ldu.l t6, 356[sp]
    add.l t6, t6, 4
    ldu.l a2, 0[t6]
    ldu.l t0, 304[sp]
    ldu.l a3, 0[t0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 12
    ldu.l a4, 0[s0]
    ldu.l a0, 376[sp]
    call lr, mu_rect
    ldu.l t0, 288[sp]
    smove a0, t0
    ldu.l t0, 376[sp]
    smove a1, t0
    smove t0, a0
    smove t1, a1
    movei t2, 16
.L611:
    beq t2, zero, .L612
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L611
.L612:
    ldu.l a0, 0[s5]
    ldu.l t0, 336[sp]
    ldu.l a1, 0[t0]
    ldu.l t0, 136[sp]
    ldu.l a7, 0[t0]
    ldu.l s0, 288[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 288[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 288[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 288[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    movei a6, 6
    call lr, mu_draw_control_frame
    ldu.l a0, 268[sp]
    ldu.l a1, 0[s10]
    ldu.l t0, 328[sp]
    ldu.l a2, 0[t0]
    call lr, sprintf
    st.l a0, 392[sp]
    ldu.l a0, 0[s5]
    ldu.l a1, 268[sp]
    ldu.l t0, 136[sp]
    ldu.l a7, 0[t0]
    ldu.l s0, 356[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 356[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    movei a6, 0
    call lr, mu_draw_control_text
    ldu.l t0, 312[sp]
    ldu.l t6, 0[t0]
    st.l t6, 0[s4]
.L602:
    ldu.l a0, 0[s4]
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
    add.l sp, sp, 400
    jump lr
number_textbox:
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
    smove s2, a1
    smove t6, a2
    smove t7, a3
    smove t8, a4
    smove s0, a5
    smove s3, a6
    add.l s4, sp, 104
    add.l s5, sp, 108
    add.l s6, sp, 124
    add.l s7, sp, 128
    add.l s8, sp, 132
    add.l s9, sp, 136
    smove s10, s5
    st.l t6, 108[sp]
    st.l t7, 112[sp]
    st.l t8, 116[sp]
    st.l s0, 120[sp]
    st.l s1, 124[sp]
    st.l s2, 128[sp]
    st.l s3, 132[sp]
    movei t0, 6432
    adds.l t7, s1, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L627
    bra .L616
.L627:
    bra .L619
.L616:
    ldu.l t6, 0[s6]
    movei t0, 6436
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    and t7, t6, 1
    beq t7, zero, .L628
    bra .L617
.L628:
    bra .L619
.L617:
    ldu.l t6, 0[s6]
    ldu.l t6, 108[t6]
    ldu.l t7, 0[s8]
    bne t6, t7, .L629
    bra .L618
.L629:
    bra .L619
.L618:
    ldu.l t6, 0[s8]
    ldu.l t7, 0[s6]
    add.l t8, t7, 288
    st.l t6, 288[t7]
    ldu.l t6, 0[s6]
    add.l t7, t6, 160
    smove a0, t7
    ldu.l t7, 0[s7]
    ldu.l a2, 0[t7]
    # .str.23 -> a1
    movei a1, (.str.23) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.23) & 0xFFFF
    adds.l a1, a1, t5
    call lr, sprintf
    st.l a0, 140[sp]
.L619:
    ldu.l t6, 0[s6]
    ldu.l t6, 288[t6]
    ldu.l t7, 0[s8]
    bne t6, t7, .L630
    bra .L620
.L630:
    bra .L625
.L620:
    ldu.l a0, 0[s6]
    ldu.l t7, 0[s6]
    add.l t8, t7, 160
    smove a1, t8
    ldu.l a3, 0[s8]
    movei a2, 127
    smove a4, s5
    movei a5, 0
    call lr, mu_textbox_raw
    smove s0, a0
    st.l a0, 0[s9]
    ldu.l t6, 0[s9]
    and t7, t6, 2
    beq t7, zero, .L621
    bra .L622
.L621:
    ldu.l t6, 0[s6]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s8]
    beq t6, t7, .L632
    bra .L622
.L632:
    bra .L623
.L622:
    ldu.l t6, 0[s6]
    add.l t7, t6, 160
    smove a0, t7
    movei a1, 0
    movei a2, 10
    call lr, strtol
    ldu.l t6, 0[s7]
    st.l a0, 0[t6]
    ldu.l t6, 0[s6]
    add.l t7, t6, 288
    st.l zero, 288[t6]
    bra .L625
.L623:
    movei t0, 1
    st.l t0, 0[s4]
    bra .L626
.L625:
    st.l zero, 0[s4]
.L626:
    ldu.l a0, 0[s4]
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
mu_number_ex:
    add.l sp, sp, -296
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
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    smove s1, a4
    add.l s2, sp, 104
    add.l s3, sp, 108
    add.l s4, sp, 112
    add.l s5, sp, 116
    add.l s6, sp, 120
    add.l s7, sp, 124
    add.l s8, sp, 128
    add.l s9, sp, 256
    add.l s10, sp, 260
    add.l t0, sp, 264
    st.l t0, 280[sp]
    add.l t0, sp, 284
    st.l t0, 288[sp]
    st.l t6, 108[sp]
    st.l t7, 112[sp]
    st.l t8, 116[sp]
    st.l s0, 120[sp]
    st.l s1, 124[sp]
    st.l zero, 256[sp]
    smove a0, t6
    smove a1, s4
    movei a2, 4
    call lr, mu_get_id
    smove t8, a0
    st.l a0, 0[s10]
    ldu.l a1, 0[s3]
    ldu.l a0, 280[sp]
    call lr, mu_layout_next
    ldu.l t6, 0[s4]
    ldu.l t7, 0[t6]
    ldu.l t1, 288[sp]
    st.l t7, 0[t1]
    ldu.l a0, 0[s3]
    ldu.l a1, 0[s4]
    ldu.l a6, 0[s10]
    ldu.l s0, 280[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    call lr, number_textbox
    smove s0, a0
    beq a0, zero, .L644
    bra .L636
.L644:
    bra .L637
.L636:
    ldu.l t6, 0[s9]
    st.l t6, 0[s2]
    bra .L643
.L637:
    ldu.l a0, 0[s3]
    ldu.l a1, 0[s10]
    ldu.l a6, 0[s7]
    ldu.l s0, 280[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    call lr, mu_update_control
    ldu.l t6, 0[s3]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s10]
    bne t6, t7, .L645
    bra .L638
.L645:
    bra .L640
.L638:
    ldu.l t6, 0[s3]
    movei t0, 6428
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L646
    bra .L639
.L646:
    bra .L640
.L639:
    ldu.l t6, 0[s3]
    movei t0, 6412
    adds.l t7, t6, t0
    ldu.l t7, 0[t7]
    ldu.l t6, 0[s5]
    mulu t7, t6
    getmd P, t8
    ldu.l t6, 0[s4]
    ldu.l t7, 0[t6]
    adds.l s0, t7, t8
    st.l s0, 0[t6]
.L640:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[t6]
    ldu.l t0, 288[sp]
    ldu.l t6, 0[t0]
    beq t7, t6, .L647
    bra .L641
.L647:
    bra .L642
.L641:
    ldu.l t6, 0[s9]
    or t7, t6, 4
    st.l t7, 0[s9]
.L642:
    ldu.l a0, 0[s3]
    ldu.l a1, 0[s10]
    ldu.l a7, 0[s7]
    ldu.l s0, 280[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    movei a6, 9
    call lr, mu_draw_control_frame
    smove a0, s8
    ldu.l a1, 0[s6]
    ldu.l t8, 0[s4]
    ldu.l a2, 0[t8]
    call lr, sprintf
    st.l a0, 292[sp]
    ldu.l a0, 0[s3]
    smove a1, s8
    ldu.l a7, 0[s7]
    ldu.l s0, 280[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 280[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    movei a6, 0
    call lr, mu_draw_control_text
    ldu.l t6, 0[s9]
    st.l t6, 0[s2]
.L643:
    ldu.l a0, 0[s2]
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
    add.l sp, sp, 296
    jump lr
header:
    add.l sp, sp, -232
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
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 104
    add.l s2, sp, 108
    add.l s3, sp, 112
    add.l s4, sp, 116
    add.l s5, sp, 120
    add.l s6, sp, 136
    add.l s7, sp, 140
    add.l s8, sp, 144
    add.l s9, sp, 148
    add.l s10, sp, 152
    add.l t0, sp, 156
    st.l t0, 172[sp]
    add.l t0, sp, 176
    st.l t0, 192[sp]
    st.l t6, 104[sp]
    st.l t7, 108[sp]
    st.l t8, 112[sp]
    st.l s0, 116[sp]
    smove s0, t6
    st.l t7, 196[sp]
    smove a0, t7
    call lr, strlen
    smove a2, a0
    smove a0, s0
    ldu.l a1, 196[sp]
    call lr, mu_get_id
    st.l a0, 0[s8]
    ldu.l a0, 0[s1]
    ldu.l t7, 0[s1]
    movei t0, 6332
    adds.l t8, t7, t0
    smove a1, t8
    ldu.l a3, 0[s8]
    movei a2, 8
    call lr, mu_pool_get
    smove s0, a0
    st.l a0, 0[s9]
    movei t0, -1
    st.l t0, 0[s10]
    ldu.l a0, 0[s1]
    movei a1, 1
    smove a2, s10
    movei a3, 0
    call lr, mu_layout_row
    ldu.l t6, 0[s9]
    slts t7, t6, zero
    se t7, t7, zero
    movei t0, 1
    and t6, t7, t0
    st.l t6, 0[s6]
    ldu.l t6, 0[s4]
    movei t1, 4096
    and t7, t6, t1
    beq t7, zero, .L669
    bra .L651
.L669:
    bra .L652
.L651:
    ldu.l t6, 0[s6]
    sen t7, t6, zero
    movei t1, 1
    xor t6, t7, t1
    movei t0, 1
    and t6, t6, t0
    and t7, t6, t0
    smove t8, t7
    bra .L653
.L652:
    ldu.l t6, 0[s6]
    smove t8, t6
.L653:
    st.l t8, 0[s7]
    ldu.l a1, 0[s1]
    ldu.l a0, 172[sp]
    call lr, mu_layout_next
    smove a0, s5
    ldu.l t0, 172[sp]
    smove a1, t0
    smove t0, s5
    smove t1, a1
    movei t2, 16
.L670:
    beq t2, zero, .L671
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L670
.L671:
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s8]
    ldu.l a2, 0[s5]
    ldu.l a3, 4[s5]
    ldu.l a4, 8[s5]
    add.l t8, s5, 12
    ldu.l a5, 12[s5]
    movei a6, 0
    call lr, mu_update_control
    ldu.l t6, 0[s1]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L672
    bra .L654
.L672:
    movei t6, 0
    bra .L655
.L654:
    ldu.l t6, 0[s1]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s8]
    se t8, t6, t7
    smove t6, t8
.L655:
    movei t0, 1
    and t7, t6, t0
    ldu.l t6, 0[s6]
    xor t8, t6, t7
    st.l t8, 0[s6]
    ldu.l t6, 0[s9]
    blt t6, zero, .L673
    bra .L656
.L673:
    bra .L660
.L656:
    ldu.l t6, 0[s6]
    beq t6, zero, .L674
    bra .L657
.L674:
    bra .L658
.L657:
    ldu.l a0, 0[s1]
    ldu.l t7, 0[s1]
    movei t0, 6332
    adds.l t8, t7, t0
    smove a1, t8
    ldu.l a2, 0[s9]
    call lr, mu_pool_update
    bra .L663
.L658:
    ldu.l t6, 0[s1]
    movei t0, 6332
    adds.l t7, t6, t0
    ldu.l t6, 0[s9]
    movei t0, 3
    lsl t1, t6, t0
    adds.l t8, t7, t1
    smove a0, t8
    movei a1, 0
    movei a2, 8
    call lr, memset
    st.l a0, 208[sp]
    bra .L663
.L660:
    ldu.l t6, 0[s6]
    beq t6, zero, .L675
    bra .L661
.L675:
    bra .L663
.L661:
    ldu.l a0, 0[s1]
    ldu.l t7, 0[s1]
    movei t0, 6332
    adds.l t8, t7, t0
    smove a1, t8
    ldu.l a3, 0[s8]
    movei a2, 8
    call lr, mu_pool_init
    st.l a0, 212[sp]
.L663:
    ldu.l t6, 0[s3]
    beq t6, zero, .L676
    bra .L664
.L676:
    bra .L667
.L664:
    ldu.l t6, 0[s1]
    ldu.l t6, 108[t6]
    ldu.l t7, 0[s8]
    bne t6, t7, .L677
    bra .L665
.L677:
    bra .L668
.L665:
    ldu.l t6, 0[s1]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s5]
    ldu.l a2, 4[s5]
    ldu.l a3, 8[s5]
    add.l t8, s5, 12
    ldu.l a4, 12[s5]
    movei a5, 7
    smove t0, t6
    callr lr, t6
    bra .L668
.L667:
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s8]
    ldu.l a2, 0[s5]
    ldu.l a3, 4[s5]
    ldu.l a4, 8[s5]
    add.l t8, s5, 12
    ldu.l a5, 12[s5]
    movei a6, 6
    movei a7, 0
    call lr, mu_draw_control_frame
.L668:
    ldu.l s0, 0[s1]
    ldu.l t6, 0[s7]
    sen t7, t6, zero
    move t2, t7
    movei t0, 1
    and t2, t2, t0
    st.q t2, 216[sp]
    movei t1, 4
    movei t2, 3
    smove s3, t2
    cmove.ne s3, t7, t1
    ldu.l a1, 0[s5]
    ldu.l a2, 4[s5]
    ldu.l a3, 12[s5]
    ldu.l a4, 12[s5]
    ldu.l a0, 192[sp]
    call lr, mu_rect
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    add.l t7, t6, 36
    smove a6, t7
    ldu.l t7, 192[sp]
    ldu.l a2, 0[t7]
    ldu.l t7, 192[sp]
    add.l t7, t7, 4
    ldu.l a3, 0[t7]
    ldu.l t7, 192[sp]
    add.l t7, t7, 8
    ldu.l a4, 0[t7]
    ldu.l t7, 192[sp]
    add.l t7, t7, 12
    ldu.l a5, 0[t7]
    smove a0, s0
    smove a1, s3
    call lr, mu_draw_icon
    ldu.l t7, 12[s5]
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    subs.l t8, t7, t6
    ldu.l t7, 0[s5]
    adds.l s0, t7, t8
    st.l s0, 0[s5]
    ldu.l t7, 12[s5]
    ldu.l t6, 0[s1]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    subs.l t8, t7, t6
    ldu.l t7, 8[s5]
    subs.l s0, t7, t8
    st.l s0, 8[s5]
    ldu.l a0, 0[s1]
    ldu.l a1, 0[s2]
    ldu.l a2, 0[s5]
    ldu.l a3, 4[s5]
    ldu.l a4, 8[s5]
    add.l t8, s5, 12
    ldu.l a5, 12[s5]
    movei a6, 0
    movei a7, 0
    call lr, mu_draw_control_text
    ldu.l t6, 0[s7]
    sen t7, t6, zero
    move t2, t7
    movei t0, 1
    and t2, t2, t0
    st.q t2, 224[sp]
    movei t1, 1
    smove a0, zero
    cmove.ne a0, t7, t1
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
    add.l sp, sp, 232
    jump lr
mu_begin_treenode_ex:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 48
    add.l s2, sp, 56
    add.l s3, sp, 60
    st.l t6, 48[sp]
    st.l t7, 52[sp]
    st.l t8, 56[sp]
    smove a0, t6
    smove a1, t7
    smove a3, t8
    movei a2, 1
    call lr, header
    smove s1, a0
    st.l a0, 0[s3]
    ldu.l t6, 0[s3]
    and t7, t6, 1
    beq t7, zero, .L689
    bra .L681
.L689:
    bra .L688
.L681:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l s1, 20[t6]
    ldu.l a0, 0[s0]
    call lr, get_layout
    add.l t6, a0, 136
    ldu.l t7, 136[a0]
    adds.l t8, t7, s1
    st.l t8, 136[a0]
    ldu.l t6, 0[s0]
    movei t0, 4596
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 8
    bge t7, t1, .L684
    bra .L686
.L684:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 982
    # .str.7 -> a4
    movei a4, (.str.7) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.7) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 64[sp]
    call lr, abort
.L686:
    ldu.l t6, 0[s0]
    ldu.l t6, 116[t6]
    ldu.l t7, 0[s0]
    movei t0, 4596
    adds.l t8, t7, t0
    add.l t7, t8, 4
    ldu.l t8, 0[s0]
    adds.l s1, t8, t0
    ldu.l s1, 0[s1]
    movei t0, 2
    lsl t1, s1, t0
    adds.l t8, t7, t1
    st.l t6, 0[t8]
    ldu.l t6, 0[s0]
    movei t0, 4596
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
.L688:
    ldu.l a0, 0[s3]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 72
    jump lr
mu_end_treenode:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    smove t6, a0
    add.l s0, sp, 32
    st.l t6, 32[sp]
    ldu.l t6, 104[t6]
    ldu.l s1, 20[t6]
    ldu.l a0, 32[sp]
    call lr, get_layout
    ldu.l t7, 136[a0]
    subs.l t8, t7, s1
    st.l t8, 136[a0]
    ldu.l t6, 0[s0]
    smove a0, t6
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 40
    jump mu_pop_id
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 40
    jump lr
mu_begin_window_ex:
    add.l sp, sp, -296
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
    smove s2, a1
    smove t6, a2
    smove t7, a3
    smove t8, a4
    smove s0, a5
    smove s3, a6
    add.l s4, sp, 104
    add.l s5, sp, 108
    add.l s6, sp, 124
    add.l s7, sp, 128
    add.l s8, sp, 132
    add.l s9, sp, 136
    add.l s10, sp, 152
    add.l t0, sp, 156
    st.l t0, 160[sp]
    add.l t0, sp, 164
    st.l t0, 180[sp]
    add.l t0, sp, 184
    st.l t0, 188[sp]
    add.l t0, sp, 192
    st.l t0, 196[sp]
    add.l t0, sp, 200
    st.l t0, 216[sp]
    add.l t0, sp, 220
    st.l t0, 224[sp]
    add.l t0, sp, 228
    st.l t0, 232[sp]
    add.l t0, sp, 236
    st.l t0, 252[sp]
    add.l t0, sp, 256
    st.l t0, 272[sp]
    smove t2, s5
    st.l s5, 276[sp]
    st.l t6, 108[sp]
    st.l t7, 112[sp]
    st.l t8, 116[sp]
    st.l s0, 120[sp]
    st.l s1, 124[sp]
    st.l s2, 128[sp]
    st.l s3, 132[sp]
    smove s0, s1
    smove s1, s2
    smove a0, s2
    call lr, strlen
    smove a2, a0
    smove a0, s0
    smove a1, s1
    call lr, mu_get_id
    st.l a0, 0[s10]
    ldu.l a0, 0[s6]
    ldu.l a1, 0[s10]
    ldu.l a2, 0[s8]
    call lr, get_container
    smove s0, a0
    ldu.l t1, 160[sp]
    st.l a0, 0[t1]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    beq t6, zero, .L740
    bra .L697
.L740:
    bra .L698
.L697:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 60
    ldu.l t6, 60[t6]
    beq t6, zero, .L698
    bra .L701
.L698:
    st.l zero, 0[s4]
    bra .L739
.L701:
    ldu.l t6, 0[s6]
    movei t0, 4596
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 8
    bge t7, t1, .L702
    bra .L704
.L702:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 1094
    # .str.7 -> a4
    movei a4, (.str.7) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.7) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 280[sp]
    call lr, abort
.L704:
    ldu.l t6, 0[s10]
    ldu.l t7, 0[s6]
    movei t0, 4596
    adds.l t8, t7, t0
    add.l t7, t8, 4
    ldu.l t8, 0[s6]
    adds.l s0, t8, t0
    ldu.l s0, 0[s0]
    movei t0, 2
    lsl t1, s0, t0
    adds.l t8, t7, t1
    st.l t6, 0[t8]
    ldu.l t6, 0[s6]
    movei t0, 4596
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    add.l t6, t7, 8
    ldu.l t7, 0[t6]
    bne t7, zero, .L743
    bra .L706
.L743:
    bra .L707
.L706:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    smove a0, t7
    smove a1, s5
    smove t0, t7
    smove t1, s5
    movei t2, 16
.L744:
    beq t2, zero, .L707
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L744
.L707:
    ldu.l a0, 0[s6]
    ldu.l t0, 160[sp]
    ldu.l a1, 0[t0]
    call lr, begin_root_container
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    smove a0, s9
    smove a1, t7
    smove t0, s9
    smove t1, t7
    movei t2, 16
.L746:
    beq t2, zero, .L747
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L746
.L747:
    smove a0, s5
    smove a1, s9
    smove t0, s5
    smove t1, s9
    movei t2, 16
.L748:
    beq t2, zero, .L749
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L748
.L749:
    ldu.l t6, 0[s8]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 8
    beq t6, zero, .L750
    bra .L708
.L750:
    bra .L709
.L708:
    ldu.l t6, 0[s6]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    ldu.l a0, 0[s6]
    ldu.l a1, 0[s5]
    ldu.l a2, 4[s5]
    ldu.l a3, 8[s5]
    add.l t8, s5, 12
    ldu.l a4, 12[s5]
    movei a5, 2
    smove t0, t6
    callr lr, t6
.L709:
    ldu.l t6, 0[s8]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 128
    beq t6, zero, .L751
    bra .L710
.L751:
    bra .L721
.L710:
    ldu.l t0, 180[sp]
    smove a0, t0
    smove a1, s5
    smove t1, s5
    movei t2, 16
.L752:
    beq t2, zero, .L753
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L752
.L753:
    ldu.l t6, 0[s6]
    ldu.l t6, 104[t6]
    ldu.l t6, 24[t6]
    ldu.l t7, 180[sp]
    add.l t7, t7, 12
    st.l t6, 0[t7]
    ldu.l t6, 0[s6]
    ldu.l t6, 8[t6]
    ldu.l a0, 0[s6]
    ldu.l t8, 180[sp]
    ldu.l a1, 0[t8]
    ldu.l t8, 180[sp]
    add.l t8, t8, 4
    ldu.l a2, 0[t8]
    ldu.l t8, 180[sp]
    add.l t8, t8, 8
    ldu.l a3, 0[t8]
    ldu.l t8, 180[sp]
    add.l t8, t8, 12
    ldu.l a4, 0[t8]
    movei a5, 3
    smove t0, t6
    callr lr, t6
    ldu.l t6, 0[s8]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 128
    beq t6, zero, .L754
    bra .L711
.L754:
    bra .L715
.L711:
    ldu.l a0, 0[s6]
    # .str.18 -> a1
    movei a1, (.str.18) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.18) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 6
    call lr, mu_get_id
    ldu.l t1, 188[sp]
    st.l a0, 0[t1]
    ldu.l a0, 0[s6]
    ldu.l t0, 188[sp]
    ldu.l a1, 0[t0]
    ldu.l a6, 0[s8]
    ldu.l s0, 180[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 180[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 180[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 180[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    call lr, mu_update_control
    ldu.l a0, 0[s6]
    ldu.l a1, 0[s7]
    ldu.l a7, 0[s8]
    ldu.l s0, 180[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 180[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 180[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 180[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    movei a6, 4
    call lr, mu_draw_control_text
    ldu.l t0, 188[sp]
    ldu.l t6, 0[t0]
    ldu.l t7, 0[s6]
    add.l t8, t7, 112
    ldu.l t7, 112[t7]
    bne t6, t7, .L755
    bra .L712
.L755:
    bra .L714
.L712:
    ldu.l t6, 0[s6]
    movei t0, 6428
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L756
    bra .L713
.L756:
    bra .L714
.L713:
    ldu.l t6, 0[s6]
    movei t0, 6412
    adds.l t7, t6, t0
    ldu.l t7, 0[t7]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t8, t6, 8
    smove t6, t8
    ldu.l t8, 0[t8]
    adds.l s0, t8, t7
    st.l s0, 0[t6]
    ldu.l t6, 0[s6]
    movei t0, 6412
    adds.l t7, t6, t0
    ldu.l t7, 4[t7]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t8, t6, 8
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    adds.l s0, t8, t7
    st.l s0, 0[t6]
.L714:
    ldu.l t6, 180[sp]
    add.l t6, t6, 12
    ldu.l t7, 0[t6]
    ldu.l t8, 4[s9]
    adds.l s0, t8, t7
    st.l s0, 4[s9]
    ldu.l t6, 180[sp]
    add.l t6, t6, 12
    ldu.l t7, 0[t6]
    add.l t6, s9, 12
    ldu.l t8, 12[s9]
    subs.l s0, t8, t7
    st.l s0, 12[s9]
.L715:
    ldu.l t6, 0[s8]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 64
    beq t6, zero, .L757
    bra .L716
.L757:
    bra .L721
.L716:
    ldu.l a0, 0[s6]
    # .str.19 -> a1
    movei a1, (.str.19) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.19) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 6
    call lr, mu_get_id
    ldu.l t1, 196[sp]
    st.l a0, 0[t1]
    ldu.l t6, 180[sp]
    ldu.l t7, 0[t6]
    ldu.l t6, 180[sp]
    add.l t6, t6, 8
    ldu.l t8, 0[t6]
    adds.l t6, t7, t8
    ldu.l t7, 180[sp]
    add.l t7, t7, 12
    ldu.l t8, 0[t7]
    subs.l a1, t6, t8
    ldu.l t6, 180[sp]
    add.l t6, t6, 4
    ldu.l a2, 0[t6]
    ldu.l t6, 180[sp]
    add.l t6, t6, 12
    ldu.l a3, 0[t6]
    ldu.l t6, 180[sp]
    add.l t6, t6, 12
    ldu.l a4, 0[t6]
    ldu.l a0, 216[sp]
    call lr, mu_rect
    ldu.l t6, 216[sp]
    add.l t6, t6, 8
    ldu.l t7, 0[t6]
    ldu.l t6, 180[sp]
    add.l t6, t6, 8
    ldu.l t8, 0[t6]
    subs.l s0, t8, t7
    st.l s0, 0[t6]
    ldu.l a0, 0[s6]
    ldu.l t7, 0[s6]
    ldu.l t7, 104[t7]
    add.l t8, t7, 36
    add.l a6, t8, 16
    ldu.l t8, 216[sp]
    ldu.l a2, 0[t8]
    ldu.l t8, 216[sp]
    add.l t8, t8, 4
    ldu.l a3, 0[t8]
    ldu.l t8, 216[sp]
    add.l t8, t8, 8
    ldu.l a4, 0[t8]
    ldu.l t8, 216[sp]
    add.l t8, t8, 12
    ldu.l a5, 0[t8]
    movei a1, 1
    call lr, mu_draw_icon
    ldu.l a0, 0[s6]
    ldu.l t0, 196[sp]
    ldu.l a1, 0[t0]
    ldu.l a6, 0[s8]
    ldu.l s0, 216[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 216[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 216[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 216[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    call lr, mu_update_control
    ldu.l t6, 0[s6]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L758
    bra .L717
.L758:
    bra .L721
.L717:
    ldu.l t0, 196[sp]
    ldu.l t6, 0[t0]
    ldu.l t7, 0[s6]
    add.l t8, t7, 112
    ldu.l t7, 112[t7]
    bne t6, t7, .L759
    bra .L718
.L759:
    bra .L721
.L718:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 60
    st.l zero, 60[t6]
.L721:
    ldu.l a0, 0[s6]
    ldu.l t0, 160[sp]
    ldu.l a1, 0[t0]
    ldu.l a6, 0[s8]
    ldu.l a2, 0[s9]
    ldu.l a3, 4[s9]
    ldu.l a4, 8[s9]
    add.l s0, s9, 12
    ldu.l a5, 12[s9]
    call lr, push_container_body
    ldu.l t6, 0[s8]
    movei t1, -1
    xor t7, t6, t1
    and t6, t7, 16
    beq t6, zero, .L760
    bra .L722
.L760:
    bra .L732
.L722:
    ldu.l t6, 0[s6]
    ldu.l t6, 104[t6]
    ldu.l t6, 24[t6]
    ldu.l t1, 224[sp]
    st.l t6, 0[t1]
    ldu.l a0, 0[s6]
    # .str.20 -> a1
    movei a1, (.str.20) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.20) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 7
    call lr, mu_get_id
    ldu.l t1, 232[sp]
    st.l a0, 0[t1]
    ldu.l t7, 0[s5]
    ldu.l t8, 8[s5]
    adds.l t6, t7, t8
    ldu.l t0, 224[sp]
    ldu.l t7, 0[t0]
    subs.l a1, t6, t7
    ldu.l t7, 4[s5]
    ldu.l s0, 12[s5]
    adds.l t6, t7, s0
    ldu.l t0, 224[sp]
    ldu.l t7, 0[t0]
    subs.l a2, t6, t7
    ldu.l t0, 224[sp]
    ldu.l a3, 0[t0]
    ldu.l t0, 224[sp]
    ldu.l a4, 0[t0]
    ldu.l a0, 252[sp]
    call lr, mu_rect
    ldu.l a0, 0[s6]
    ldu.l t0, 232[sp]
    ldu.l a1, 0[t0]
    ldu.l a6, 0[s8]
    ldu.l s0, 252[sp]
    ldu.l a2, 0[s0]
    ldu.l s0, 252[sp]
    add.l s0, s0, 4
    ldu.l a3, 0[s0]
    ldu.l s0, 252[sp]
    add.l s0, s0, 8
    ldu.l a4, 0[s0]
    ldu.l s0, 252[sp]
    add.l s0, s0, 12
    ldu.l a5, 0[s0]
    call lr, mu_update_control
    ldu.l t0, 232[sp]
    ldu.l t6, 0[t0]
    ldu.l t7, 0[s6]
    add.l t8, t7, 112
    ldu.l t7, 112[t7]
    bne t6, t7, .L761
    bra .L723
.L761:
    bra .L732
.L723:
    ldu.l t6, 0[s6]
    movei t0, 6428
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L762
    bra .L724
.L762:
    bra .L732
.L724:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    add.l t6, t7, 8
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s6]
    movei t0, 6412
    adds.l t8, t6, t0
    ldu.l t8, 0[t8]
    adds.l t6, t7, t8
    movei t1, 96
    bge t6, t1, .L763
    bra .L725
.L763:
    bra .L726
.L725:
    movei t7, 96
    bra .L727
.L726:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    add.l t6, t7, 8
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s6]
    movei t0, 6412
    adds.l t8, t6, t0
    ldu.l t8, 0[t8]
    adds.l t6, t7, t8
    smove t7, t6
.L727:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t8, t6, 8
    add.l t6, t8, 8
    st.l t7, 0[t6]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    add.l t6, t7, 12
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s6]
    movei t0, 6412
    adds.l t8, t6, t0
    ldu.l t8, 4[t8]
    adds.l t6, t7, t8
    movei t1, 64
    bge t6, t1, .L764
    bra .L728
.L764:
    bra .L729
.L728:
    movei t7, 64
    bra .L730
.L729:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    add.l t6, t7, 12
    ldu.l t7, 0[t6]
    ldu.l t6, 0[s6]
    movei t0, 6412
    adds.l t8, t6, t0
    ldu.l t8, 4[t8]
    adds.l t6, t7, t8
    smove t7, t6
.L730:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t8, t6, 8
    add.l t6, t8, 12
    st.l t7, 0[t6]
.L732:
    ldu.l t6, 0[s8]
    movei t1, 512
    and t7, t6, t1
    beq t7, zero, .L765
    bra .L733
.L765:
    bra .L734
.L733:
    ldu.l a0, 0[s6]
    call lr, get_layout
    smove t7, a0
    smove t6, a0
    ldu.l t0, 272[sp]
    smove a0, t0
    smove a1, t6
    smove t1, t6
    movei t2, 16
.L766:
    beq t2, zero, .L767
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L766
.L767:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    ldu.l t7, 40[t6]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t8, t6, 8
    add.l t6, t8, 8
    ldu.l t8, 0[t6]
    ldu.l t6, 272[sp]
    add.l t6, t6, 8
    ldu.l s0, 0[t6]
    subs.l t6, t8, s0
    adds.l t8, t7, t6
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    add.l t6, t7, 8
    st.l t8, 0[t6]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 40
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t8, t6, 8
    add.l t6, t8, 12
    ldu.l t8, 0[t6]
    ldu.l t6, 272[sp]
    add.l t6, t6, 12
    ldu.l s0, 0[t6]
    subs.l t6, t8, s0
    adds.l t8, t7, t6
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 8
    add.l t6, t7, 12
    st.l t8, 0[t6]
.L734:
    ldu.l t6, 0[s8]
    movei t1, 1024
    and t7, t6, t1
    beq t7, zero, .L768
    bra .L735
.L768:
    bra .L738
.L735:
    ldu.l t6, 0[s6]
    movei t0, 6432
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    beq t6, zero, .L769
    bra .L736
.L769:
    bra .L738
.L736:
    ldu.l t6, 0[s6]
    ldu.l t6, 148[t6]
    ldu.l t0, 160[sp]
    ldu.l t7, 0[t0]
    beq t6, t7, .L770
    bra .L737
.L770:
    bra .L738
.L737:
    ldu.l t0, 160[sp]
    ldu.l t6, 0[t0]
    add.l t7, t6, 60
    st.l zero, 60[t6]
.L738:
    ldu.l a0, 0[s6]
    ldu.l t0, 160[sp]
    ldu.l t7, 0[t0]
    add.l t8, t7, 24
    ldu.l a1, 24[t7]
    add.l t7, t8, 4
    ldu.l a2, 0[t7]
    ldu.l a3, 8[t8]
    add.l t7, t8, 12
    ldu.l a4, 12[t8]
    call lr, mu_push_clip_rect
    movei t0, 1
    st.l t0, 0[s4]
.L739:
    ldu.l a0, 0[s4]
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
    add.l sp, sp, 296
    jump lr
begin_root_container:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    smove t6, a0
    smove t7, a1
    add.l s0, sp, 40
    add.l s1, sp, 44
    st.l t6, 40[sp]
    st.l t7, 44[sp]
    ldu.l t6, 0[s0]
    movei t0, 4428
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 8
    bge t7, t1, .L776
    bra .L778
.L776:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 1059
    # .str.21 -> a4
    movei a4, (.str.21) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.21) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 48[sp]
    call lr, abort
.L778:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s0]
    movei t0, 4428
    adds.l t8, t7, t0
    add.l t7, t8, 4
    ldu.l t8, 0[s0]
    adds.l s2, t8, t0
    ldu.l s2, 0[s2]
    movei t0, 2
    lsl t1, s2, t0
    adds.l t8, t7, t1
    st.l t6, 0[t8]
    ldu.l t6, 0[s0]
    movei t0, 4428
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l t6, 0[s0]
    movei t0, 4392
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 8
    bge t7, t1, .L782
    bra .L784
.L782:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 1061
    # .str.24 -> a4
    movei a4, (.str.24) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.24) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 52[sp]
    call lr, abort
.L784:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s0]
    movei t0, 4392
    adds.l t8, t7, t0
    add.l t7, t8, 4
    ldu.l t8, 0[s0]
    adds.l s2, t8, t0
    ldu.l s2, 0[s2]
    movei t0, 2
    lsl t1, s2, t0
    adds.l t8, t7, t1
    st.l t6, 0[t8]
    ldu.l t6, 0[s0]
    movei t0, 4392
    adds.l t7, t6, t0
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
    ldu.l t6, 0[s0]
    movei t0, 6396
    adds.l t8, t6, t0
    ldu.l a0, 0[t7]
    ldu.l a1, 4[t7]
    ldu.l a2, 8[t7]
    ldu.l a3, 12[t7]
    ldu.l a4, 0[t8]
    ldu.l a5, 4[t8]
    call lr, rect_overlaps_vec2
    smove t6, a0
    beq a0, zero, .L798
    bra .L786
.L798:
    bra .L791
.L786:
    ldu.l t6, 0[s0]
    add.l t7, t6, 152
    ldu.l t6, 152[t6]
    beq t6, zero, .L799
    bra .L787
.L799:
    bra .L788
.L787:
    ldu.l t6, 0[s1]
    ldu.l t6, 56[t6]
    ldu.l t7, 0[s0]
    ldu.l t7, 152[t7]
    add.l t8, t7, 56
    ldu.l t7, 56[t7]
    bge t7, t6, .L800
    bra .L788
.L800:
    bra .L791
.L788:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s0]
    add.l t8, t7, 152
    st.l t6, 152[t7]
.L791:
    ldu.l t6, 0[s0]
    movei t0, 4464
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    movei t1, 8
    bge t7, t1, .L792
    bra .L794
.L792:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 1073
    # .str.9 -> a4
    movei a4, (.str.9) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.9) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 56[sp]
    call lr, abort
.L794:
    ldu.l t6, 0[s0]
    movei t0, 4464
    adds.l t7, t6, t0
    add.l t6, t7, 4
    ldu.l t7, 0[s0]
    adds.l t8, t7, t0
    ldu.l t8, 0[t8]
    movei t0, 4
    lsl t1, t8, t0
    adds.l t7, t6, t1
    smove a0, t7
    smove t0, t7
    # unclipped_rect -> t1
    movei t1, (unclipped_rect) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (unclipped_rect) & 0xFFFF
    adds.l t1, t1, t5
    movei t2, 16
.L802:
    beq t2, zero, .L803
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L802
.L803:
    ldu.l t6, 0[s0]
    movei t0, 4464
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, 1
    st.l t8, 0[t6]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 64
    jump lr
push_container_body:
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
    smove s1, a0
    smove s2, a1
    smove t6, a2
    smove t7, a3
    smove t8, a4
    smove s0, a5
    smove s3, a6
    add.l s4, sp, 96
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    smove s9, s4
    st.l t6, 96[sp]
    st.l t7, 100[sp]
    st.l t8, 104[sp]
    st.l s0, 108[sp]
    st.l s1, 112[sp]
    st.l s2, 116[sp]
    st.l s3, 120[sp]
    movei t1, -1
    xor t7, s3, t1
    and t6, t7, 32
    beq t6, zero, .L809
    bra .L807
.L809:
    bra .L808
.L807:
    ldu.l a0, 0[s5]
    ldu.l a1, 0[s6]
    smove a2, s4
    call lr, scrollbars
.L808:
    ldu.l s0, 0[s5]
    ldu.l t6, 0[s5]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    subs.l a5, zero, t6
    ldu.l a1, 0[s4]
    ldu.l a2, 4[s4]
    ldu.l a3, 8[s4]
    ldu.l a4, 12[s4]
    smove a0, s8
    call lr, expand_rect
    ldu.l t6, 0[s6]
    add.l t7, t6, 48
    ldu.l a1, 0[s8]
    ldu.l a2, 4[s8]
    ldu.l a3, 8[s8]
    ldu.l a4, 12[s8]
    ldu.l a5, 0[t7]
    ldu.l a6, 4[t7]
    smove a0, s0
    call lr, push_layout
    ldu.l t6, 0[s6]
    add.l t7, t6, 24
    smove a0, t7
    smove a1, s4
    smove t0, t7
    smove t1, s4
    movei t2, 16
.L810:
    beq t2, zero, .L805
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L810
.L805:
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
    add.l sp, sp, 144
    jump lr
scrollbars:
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
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 104
    add.l s1, sp, 108
    add.l s2, sp, 112
    add.l s3, sp, 116
    add.l s4, sp, 120
    add.l s5, sp, 128
    add.l s6, sp, 132
    add.l s7, sp, 148
    add.l s8, sp, 164
    add.l s9, sp, 168
    add.l s10, sp, 172
    add.l t0, sp, 188
    st.l t0, 204[sp]
    add.l t0, sp, 208
    st.l t0, 212[sp]
    st.l t6, 104[sp]
    st.l t7, 108[sp]
    st.l t8, 112[sp]
    ldu.l t6, 104[t6]
    ldu.l t6, 28[t6]
    st.l t6, 116[sp]
    ldu.l t6, 108[sp]
    add.l t7, t6, 40
    smove a0, s4
    smove a1, t7
    smove t0, s4
    smove t1, t7
    movei t2, 8
.L865:
    beq t2, zero, .L866
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L865
.L866:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    movei t1, 2
    mulu t6, t1
    getmd P, t7
    ldu.l t8, 0[s4]
    adds.l t2, t8, t7
    st.l t2, 216[sp]
    st.l t2, 0[s4]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 12[t6]
    mulu t6, t1
    getmd P, t7
    ldu.l t8, 4[s4]
    adds.l t2, t8, t7
    st.l t2, 220[sp]
    smove t0, t2
    st.l t2, 4[s4]
    ldu.l a0, 0[s0]
    ldu.l t7, 0[s2]
    ldu.l a1, 0[t7]
    ldu.l a2, 4[t7]
    ldu.l a3, 8[t7]
    ldu.l a4, 12[t7]
    call lr, mu_push_clip_rect
    ldu.l t7, 4[s4]
    ldu.l t6, 0[s1]
    add.l t8, t6, 24
    add.l t6, t8, 12
    ldu.l t8, 0[t6]
    bge t8, t7, .L867
    bra .L815
.L867:
    bra .L816
.L815:
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s2]
    add.l t8, t7, 8
    ldu.l t7, 8[t7]
    subs.l t2, t7, t6
    st.l t2, 224[sp]
    smove t0, t2
    st.l t2, 0[t8]
.L816:
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s1]
    add.l t8, t6, 24
    add.l t6, t8, 8
    ldu.l t8, 0[t6]
    bge t8, t7, .L868
    bra .L817
.L868:
    bra .L819
.L817:
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s2]
    add.l t8, t7, 12
    ldu.l t7, 12[t7]
    subs.l s3, t7, t6
    st.l s3, 0[t8]
.L819:
    ldu.l t7, 4[s4]
    ldu.l t6, 0[s2]
    ldu.l t6, 12[t6]
    subs.l t8, t7, t6
    st.l t8, 0[s5]
    ldu.l t6, 0[s5]
    bge zero, t6, .L869
    bra .L820
.L869:
    bra .L839
.L820:
    ldu.l t6, 0[s2]
    add.l t7, t6, 12
    ldu.l t6, 12[t6]
    bge zero, t6, .L870
    bra .L821
.L870:
    bra .L839
.L821:
    ldu.l a0, 0[s0]
    # .str.25 -> a1
    movei a1, (.str.25) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.25) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 11
    call lr, mu_get_id
    smove t7, a0
    st.l a0, 0[s8]
    ldu.l t6, 0[s2]
    smove a0, s6
    smove a1, t6
    smove t0, s6
    smove t1, t6
    movei t2, 16
.L871:
    beq t2, zero, .L872
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L871
.L872:
    ldu.l t6, 0[s2]
    ldu.l t6, 0[t6]
    ldu.l t7, 0[s2]
    ldu.l t7, 8[t7]
    adds.l t8, t6, t7
    st.l t8, 0[s6]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 28[t6]
    st.l t6, 8[s6]
    ldu.l a0, 0[s0]
    ldu.l a1, 0[s8]
    ldu.l a2, 0[s6]
    ldu.l a3, 4[s6]
    ldu.l a4, 8[s6]
    add.l t8, s6, 12
    ldu.l a5, 12[s6]
    movei a6, 0
    call lr, mu_update_control
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    ldu.l t7, 0[s8]
    bne t6, t7, .L873
    bra .L822
.L873:
    bra .L824
.L822:
    ldu.l t6, 0[s0]
    movei t0, 6428
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L874
    bra .L823
.L874:
    bra .L824
.L823:
    ldu.l t6, 0[s0]
    movei t0, 6412
    adds.l t7, t6, t0
    ldu.l t7, 4[t7]
    ldu.l t8, 4[s4]
    mulu t7, t8
    getmd P, t6
    ldu.l t8, 12[s6]
    div t6, t8
    getmd Q, t7
    ldu.l t6, 0[s1]
    add.l t8, t6, 48
    add.l t6, t8, 4
    ldu.l t8, 0[t6]
    adds.l s3, t8, t7
    st.l s3, 0[t6]
.L824:
    ldu.l t6, 0[s5]
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    add.l t7, t8, 4
    ldu.l t8, 0[t7]
    bge t8, zero, .L875
    bra .L825
.L875:
    bra .L826
.L825:
    movei t7, 0
    bra .L827
.L826:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    add.l t7, t8, 4
    ldu.l t8, 0[t7]
    smove t7, t8
.L827:
    bge t6, t7, .L876
    bra .L828
.L876:
    bra .L829
.L828:
    ldu.l t6, 0[s5]
    smove t8, t6
    bra .L833
.L829:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    add.l t7, t8, 4
    ldu.l t8, 0[t7]
    bge t8, zero, .L877
    bra .L830
.L877:
    bra .L831
.L830:
    movei t7, 0
    bra .L832
.L831:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    add.l t7, t8, 4
    ldu.l t8, 0[t7]
    smove t7, t8
.L832:
    smove t8, t7
.L833:
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    add.l t6, t7, 4
    st.l t8, 0[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    ldu.l a0, 0[s0]
    ldu.l a1, 0[s6]
    ldu.l a2, 4[s6]
    ldu.l a3, 8[s6]
    add.l t8, s6, 12
    ldu.l a4, 12[s6]
    movei a5, 12
    callr lr, t6
    smove a0, s7
    smove a1, s6
    smove t0, s7
    smove t1, s6
    movei t2, 16
.L878:
    beq t2, zero, .L879
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L878
.L879:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 32[t6]
    ldu.l t8, 12[s6]
    ldu.l t7, 0[s2]
    ldu.l t7, 12[t7]
    mulu t8, t7
    getmd P, s3
    ldu.l t8, 4[s4]
    div s3, t8
    getmd Q, t7
    bge t7, t6, .L880
    bra .L834
.L880:
    bra .L835
.L834:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    add.l t7, t6, 32
    ldu.l t6, 32[t6]
    smove t8, t6
    bra .L836
.L835:
    ldu.l t8, 12[s6]
    ldu.l t7, 0[s2]
    ldu.l t7, 12[t7]
    mulu t8, t7
    getmd P, s3
    ldu.l t8, 4[s4]
    div s3, t8
    getmd Q, t7
    smove t8, t7
.L836:
    st.l t8, 12[s7]
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    add.l t6, t7, 4
    ldu.l t7, 0[t6]
    ldu.l t8, 12[s6]
    ldu.l s3, 12[s7]
    subs.l t6, t8, s3
    mulu t7, t6
    getmd P, t8
    ldu.l t6, 0[s5]
    div t8, t6
    getmd Q, t7
    ldu.l t8, 4[s7]
    adds.l s3, t8, t7
    st.l s3, 4[s7]
    ldu.l t6, 0[s0]
    ldu.l t6, 8[t6]
    ldu.l a0, 0[s0]
    ldu.l a1, 0[s7]
    ldu.l a2, 4[s7]
    ldu.l a3, 8[s7]
    ldu.l a4, 12[s7]
    movei a5, 13
    smove t0, t6
    callr lr, t6
    ldu.l a0, 0[s0]
    ldu.l t7, 0[s2]
    ldu.l a1, 0[t7]
    ldu.l a2, 4[t7]
    ldu.l a3, 8[t7]
    ldu.l a4, 12[t7]
    call lr, mu_mouse_over
    smove t8, a0
    beq a0, zero, .L881
    bra .L837
.L881:
    bra .L842
.L837:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s0]
    add.l t8, t7, 156
    st.l t6, 156[t7]
    bra .L842
.L839:
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    add.l t6, t7, 4
    st.l zero, 0[t6]
.L842:
    ldu.l t7, 0[s4]
    ldu.l t6, 0[s2]
    ldu.l t6, 8[t6]
    subs.l t8, t7, t6
    st.l t8, 0[s9]
    ldu.l t6, 0[s9]
    bge zero, t6, .L882
    bra .L843
.L882:
    bra .L862
.L843:
    ldu.l t6, 0[s2]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    bge zero, t6, .L883
    bra .L844
.L883:
    bra .L862
.L844:
    ldu.l a0, 0[s0]
    # .str.26 -> a1
    movei a1, (.str.26) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str.26) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 11
    call lr, mu_get_id
    smove t7, a0
    ldu.l t1, 212[sp]
    st.l a0, 0[t1]
    ldu.l t6, 0[s2]
    smove a0, s10
    smove a1, t6
    smove t0, s10
    smove t1, t6
    movei t2, 16
.L884:
    beq t2, zero, .L885
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L884
.L885:
    ldu.l t6, 0[s2]
    ldu.l t6, 4[t6]
    ldu.l t7, 0[s2]
    ldu.l t7, 12[t7]
    adds.l t8, t6, t7
    st.l t8, 4[s10]
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 28[t6]
    st.l t6, 12[s10]
    ldu.l a0, 0[s0]
    ldu.l t0, 212[sp]
    ldu.l a1, 0[t0]
    ldu.l a2, 0[s10]
    ldu.l a3, 4[s10]
    ldu.l a4, 8[s10]
    add.l t8, s10, 12
    ldu.l a5, 12[s10]
    movei a6, 0
    call lr, mu_update_control
    ldu.l t6, 0[s0]
    ldu.l t6, 112[t6]
    ldu.l t0, 212[sp]
    ldu.l t7, 0[t0]
    bne t6, t7, .L886
    bra .L845
.L886:
    bra .L847
.L845:
    ldu.l t6, 0[s0]
    movei t0, 6428
    adds.l t7, t6, t0
    ldu.l t6, 0[t7]
    movei t1, 1
    bne t6, t1, .L887
    bra .L846
.L887:
    bra .L847
.L846:
    ldu.l t6, 0[s0]
    movei t0, 6412
    adds.l t7, t6, t0
    ldu.l t7, 0[t7]
    ldu.l t8, 0[s4]
    mulu t7, t8
    getmd P, t6
    ldu.l t8, 8[s10]
    div t6, t8
    getmd Q, t7
    ldu.l t6, 0[s1]
    add.l t8, t6, 48
    smove t6, t8
    ldu.l t8, 0[t8]
    adds.l s3, t8, t7
    st.l s3, 0[t6]
.L847:
    ldu.l t6, 0[s9]
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    smove t7, t8
    ldu.l t8, 0[t8]
    bge t8, zero, .L888
    bra .L848
.L888:
    bra .L849
.L848:
    movei t7, 0
    bra .L850
.L849:
    ldu.l t7, 0[s1]
    ldu.l t8, 48[t7]
    smove t7, t8
.L850:
    bge t6, t7, .L889
    bra .L851
.L889:
    bra .L852
.L851:
    ldu.l t6, 0[s9]
    smove t8, t6
    bra .L856
.L852:
    ldu.l t7, 0[s1]
    add.l t8, t7, 48
    smove t7, t8
    ldu.l t8, 0[t8]
    bge t8, zero, .L890
    bra .L853
.L890:
    bra .L854
.L853:
    movei t7, 0
    bra .L855
.L854:
    ldu.l t7, 0[s1]
    ldu.l t8, 48[t7]
    smove t7, t8
.L855:
    smove t8, t7
.L856:
    ldu.l t6, 0[s1]
    st.l t8, 48[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    ldu.l a0, 0[s0]
    ldu.l a1, 0[s10]
    ldu.l a2, 4[s10]
    ldu.l a3, 8[s10]
    add.l t8, s10, 12
    ldu.l a4, 12[s10]
    movei a5, 12
    callr lr, t6
    ldu.l t0, 204[sp]
    smove a0, t0
    smove a1, s10
    smove t1, s10
    movei t2, 16
.L891:
    beq t2, zero, .L892
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L891
.L892:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    ldu.l t6, 32[t6]
    ldu.l t8, 8[s10]
    ldu.l t7, 0[s2]
    ldu.l t7, 8[t7]
    mulu t8, t7
    getmd P, s3
    ldu.l t8, 0[s4]
    div s3, t8
    getmd Q, t7
    bge t7, t6, .L893
    bra .L857
.L893:
    bra .L858
.L857:
    ldu.l t6, 0[s0]
    ldu.l t6, 104[t6]
    add.l t7, t6, 32
    ldu.l t6, 32[t6]
    smove t8, t6
    bra .L859
.L858:
    ldu.l t8, 8[s10]
    ldu.l t7, 0[s2]
    ldu.l t7, 8[t7]
    mulu t8, t7
    getmd P, s3
    ldu.l t8, 0[s4]
    div s3, t8
    getmd Q, t7
    smove t8, t7
.L859:
    ldu.l t6, 204[sp]
    add.l t6, t6, 8
    st.l t8, 0[t6]
    ldu.l t6, 0[s1]
    ldu.l t7, 48[t6]
    ldu.l t8, 8[s10]
    ldu.l t6, 204[sp]
    add.l t6, t6, 8
    ldu.l s3, 0[t6]
    subs.l t6, t8, s3
    mulu t7, t6
    getmd P, t8
    ldu.l t6, 0[s9]
    div t8, t6
    getmd Q, t7
    ldu.l t6, 204[sp]
    ldu.l t8, 0[t6]
    adds.l s3, t8, t7
    st.l s3, 0[t6]
    ldu.l t6, 0[s0]
    ldu.l t6, 8[t6]
    ldu.l a0, 0[s0]
    ldu.l t8, 204[sp]
    ldu.l a1, 0[t8]
    ldu.l t8, 204[sp]
    add.l t8, t8, 4
    ldu.l a2, 0[t8]
    ldu.l t8, 204[sp]
    add.l t8, t8, 8
    ldu.l a3, 0[t8]
    ldu.l t8, 204[sp]
    add.l t8, t8, 12
    ldu.l a4, 0[t8]
    movei a5, 13
    smove t0, t6
    callr lr, t6
    ldu.l a0, 0[s0]
    ldu.l t7, 0[s2]
    ldu.l a1, 0[t7]
    ldu.l a2, 4[t7]
    ldu.l a3, 8[t7]
    ldu.l a4, 12[t7]
    call lr, mu_mouse_over
    smove t8, a0
    beq a0, zero, .L894
    bra .L860
.L894:
    bra .L864
.L860:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s0]
    add.l t8, t7, 156
    st.l t6, 156[t7]
    bra .L864
.L862:
    ldu.l t6, 0[s1]
    add.l t7, t6, 48
    smove t6, t7
    st.l zero, 0[t7]
.L864:
    ldu.l t6, 0[s0]
    smove a0, t6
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
    add.l sp, sp, 264
    jump mu_pop_clip_rect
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
    add.l sp, sp, 264
    jump lr
push_jump:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    smove t6, a0
    smove t7, a1
    add.l s0, sp, 36
    add.l s1, sp, 40
    st.l t6, 32[sp]
    st.l t7, 36[sp]
    smove a0, t6
    movei a1, 1
    movei a2, 12
    call lr, mu_push_command
    st.l a0, 0[s1]
    ldu.l t6, 0[s0]
    smove t7, t6
    ldu.l t6, 0[s1]
    smove t8, t6
    add.l t6, t6, 8
    st.l t7, 0[t6]
    ldu.l a0, 0[s1]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 48
    jump lr
mu_end_window:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 24
    st.l t6, 24[sp]
    smove a0, t6
    call lr, mu_pop_clip_rect
    ldu.l t6, 0[s0]
    smove a0, t6
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump end_root_container
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
end_root_container:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    smove t6, a0
    add.l s0, sp, 32
    add.l s1, sp, 36
    st.l t6, 32[sp]
    smove a0, t6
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
    ldu.l t6, 0[s0]
    smove a0, t6
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 40
    jump pop_container
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 40
    jump lr
pop_container:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    smove t6, a0
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    st.l t6, 40[sp]
    smove a0, t6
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
    movei t0, 4428
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L909
    bra .L911
.L909:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 302
    # .str.27 -> a4
    movei a4, (.str.27) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.27) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 52[sp]
    call lr, abort
.L911:
    ldu.l t6, 0[s0]
    movei t0, 4428
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.l t6, 0[s0]
    movei t0, 4632
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    bge zero, t7, .L915
    bra .L917
.L915:
    # stderr -> t0
    movei t0, (stderr) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stderr) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # .str -> a1
    movei a1, (.str) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (.str) & 0xFFFF
    adds.l a1, a1, t5
    # .str.1 -> a2
    movei a2, (.str.1) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (.str.1) & 0xFFFF
    adds.l a2, a2, t5
    movei a3, 303
    # .str.16 -> a4
    movei a4, (.str.16) >> 16
    movei t4, 16
    lsl a4, a4, t4
    movei t5, (.str.16) & 0xFFFF
    adds.l a4, a4, t5
    call lr, fprintf
    st.l a0, 56[sp]
    call lr, abort
.L917:
    ldu.l t6, 0[s0]
    movei t0, 4632
    adds.l t7, t6, t0
    smove t6, t7
    ldu.l t7, 0[t7]
    add.l t8, t7, -1
    st.l t8, 0[t6]
    ldu.l t6, 0[s0]
    smove a0, t6
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 64
    jump mu_pop_id
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 64
    jump lr
memset:
    add.l sp, sp, -80
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    st.l t6, 56[sp]
    st.l t7, 60[sp]
    st.l t8, 64[sp]
    st.l t6, 68[sp]
    st.l zero, 72[sp]
.L924:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s2]
    bgeu t6, t7, .L928
    bra .L925
.L928:
    bra .L927
.L925:
    ldu.l t6, 0[s1]
    movei t0, 255
    and t7, t6, t0
    ldu.l t6, 0[s3]
    ldu.l t8, 0[s4]
    smove t1, t8
    adds.l s5, t6, t8
    st.b t7, 0[s5]
    ldu.l t6, 0[s4]
    add.l t7, t6, 1
    st.l t7, 0[s4]
    bra .L924
.L927:
    ldu.l a0, 0[s0]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    add.l sp, sp, 80
    jump lr
memcpy:
    add.l sp, sp, -80
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    add.l s5, sp, 76
    st.l t6, 56[sp]
    st.l t7, 60[sp]
    st.l t8, 64[sp]
    st.l t6, 68[sp]
    smove t6, t7
    st.l t7, 72[sp]
    st.l zero, 76[sp]
.L932:
    ldu.l t6, 0[s5]
    ldu.l t7, 0[s2]
    bgeu t6, t7, .L936
    bra .L933
.L936:
    bra .L935
.L933:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s5]
    adds.l t8, t6, t7
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    ldu.l t7, 0[s3]
    ldu.l t8, 0[s5]
    smove t1, t8
    adds.l s1, t7, t8
    st.b t6, 0[s1]
    ldu.l t6, 0[s5]
    add.l t7, t6, 1
    st.l t7, 0[s5]
    bra .L932
.L935:
    ldu.l a0, 0[s0]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    add.l sp, sp, 80
    jump lr
strlen:
    add.l sp, sp, -32
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    smove t6, a0
    add.l t7, sp, 24
    add.l t8, sp, 28
    st.l t6, 24[sp]
    st.l zero, 28[sp]
.L940:
    ldu.l t6, 0[t7]
    ldu.l s0, 0[t8]
    smove t1, s0
    adds.l s1, t6, s0
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L943
    bra .L941
.L943:
    bra .L942
.L941:
    ldu.l t6, 0[t8]
    add.l s0, t6, 1
    st.l s0, 0[t8]
    bra .L940
.L942:
    ldu.l a0, 0[t8]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    add.l sp, sp, 32
    jump lr
strtol:
    add.l sp, sp, -80
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 48
    add.l s1, sp, 52
    add.l s2, sp, 56
    add.l s3, sp, 60
    add.l s4, sp, 64
    st.l t6, 48[sp]
    st.l t7, 52[sp]
    st.l t8, 56[sp]
    st.l zero, 60[sp]
    st.l zero, 64[sp]
    smove t1, t8
    st.l t8, 68[sp]
.L947:
    ldu.l t6, 0[s0]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 32
    bne t7, t1, .L965
    bra .L948
.L965:
    bra .L949
.L948:
    ldu.l t6, 0[s0]
    add.l t7, t6, 1
    st.l t7, 0[s0]
    bra .L947
.L949:
    ldu.l t6, 0[s0]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 45
    bne t7, t1, .L966
    bra .L950
.L966:
    bra .L951
.L950:
    movei t0, 1
    st.l t0, 0[s4]
    ldu.l t6, 0[s0]
    add.l t7, t6, 1
    st.l t7, 0[s0]
    bra .L955
.L951:
    ldu.l t6, 0[s0]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 43
    bne t7, t1, .L967
    bra .L952
.L967:
    bra .L955
.L952:
    ldu.l t6, 0[s0]
    add.l t7, t6, 1
    st.l t7, 0[s0]
.L955:
    ldu.l t6, 0[s0]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    smove t6, t7
    movei t1, 48
    blt t7, t1, .L968
    bra .L956
.L968:
    movei t6, 0
    bra .L957
.L956:
    ldu.l t6, 0[s0]
    ldu.b t7, 0[t6]
    movei t0, 255
    and t7, t7, t0
    movei t1, 57
    slts t7, t1, t7
    se t7, t7, zero
    smove t6, t7
.L957:
    beq t6, zero, .L969
    bra .L958
.L969:
    bra .L959
.L958:
    ldu.l t6, 0[s3]
    movei t1, 10
    mulu t6, t1
    getmd P, t7
    ldu.l t6, 0[s0]
    ldu.b t8, 0[t6]
    movei t0, 255
    and t8, t8, t0
    add.l t8, t8, -48
    adds.l t6, t7, t8
    st.l t6, 0[s3]
    ldu.l t6, 0[s0]
    add.l t7, t6, 1
    st.l t7, 0[s0]
    bra .L955
.L959:
    ldu.l t6, 0[s1]
    beq t6, zero, .L970
    bra .L960
.L970:
    bra .L961
.L960:
    ldu.l t6, 0[s0]
    ldu.l t7, 0[s1]
    st.l t6, 0[t7]
.L961:
    ldu.l t6, 0[s4]
    beq t6, zero, .L971
    bra .L962
.L971:
    bra .L963
.L962:
    ldu.l a0, 0[s3]
    subs.l a0, zero, a0
    bra .L945
.L963:
    ldu.l a0, 0[s3]
.L945:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    add.l sp, sp, 80
    jump lr
qsort:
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
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 88
    add.l s2, sp, 92
    add.l s3, sp, 96
    add.l s4, sp, 100
    add.l s5, sp, 104
    add.l s6, sp, 108
    add.l s7, sp, 112
    st.l t6, 88[sp]
    st.l t7, 92[sp]
    st.l t8, 96[sp]
    st.l s0, 100[sp]
    st.l t6, 104[sp]
    st.l zero, 108[sp]
.L975:
    ldu.l t6, 0[s6]
    ldu.l t7, 0[s2]
    bgeu t6, t7, .L985
    bra .L976
.L985:
    bra .L973
.L976:
    ldu.l t6, 0[s6]
    add.l t7, t6, 1
    st.l t7, 0[s7]
.L977:
    ldu.l t6, 0[s7]
    ldu.l t7, 0[s2]
    bgeu t6, t7, .L986
    bra .L978
.L986:
    bra .L983
.L978:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s5]
    ldu.l t8, 0[s6]
    ldu.l s0, 0[s3]
    mulu t8, s0
    getmd P, s1
    adds.l a0, t7, s1
    ldu.l t7, 0[s5]
    ldu.l s0, 0[s7]
    ldu.l s1, 0[s3]
    mulu s0, s1
    getmd P, s8
    smove t1, s8
    adds.l a1, t7, s8
    smove t0, t6
    callr lr, t6
    smove t7, a0
    bge zero, a0, .L987
    bra .L979
.L987:
    bra .L981
.L979:
    ldu.l t6, 0[s5]
    ldu.l t7, 0[s6]
    ldu.l t8, 0[s3]
    mulu t7, t8
    getmd P, s0
    adds.l a0, t6, s0
    ldu.l t6, 0[s5]
    ldu.l t8, 0[s7]
    ldu.l s0, 0[s3]
    mulu t8, s0
    getmd P, s1
    smove t1, s1
    adds.l a1, t6, s1
    ldu.l a2, 0[s3]
    call lr, swap_bytes
.L981:
    ldu.l t6, 0[s7]
    add.l t7, t6, 1
    st.l t7, 0[s7]
    bra .L977
.L983:
    ldu.l t6, 0[s6]
    add.l t7, t6, 1
    st.l t7, 0[s6]
    bra .L975
.L973:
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
    add.l sp, sp, 120
    jump lr
swap_bytes:
    add.l sp, sp, -80
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    st.l t6, 56[sp]
    st.l t7, 60[sp]
    st.l t8, 64[sp]
    st.l zero, 68[sp]
.L991:
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s2]
    bgeu t6, t7, .L995
    bra .L992
.L995:
    bra .L989
.L992:
    ldu.l t6, 0[s0]
    ldu.l t7, 0[s3]
    adds.l t8, t6, t7
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s4]
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s3]
    adds.l t8, t6, t7
    ldu.b t6, 0[t8]
    and t6, t6, t0
    ldu.l t7, 0[s0]
    ldu.l t8, 0[s3]
    adds.l s5, t7, t8
    st.b t6, 0[s5]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    ldu.l t8, 0[s3]
    smove t1, t8
    adds.l s5, t7, t8
    st.b t6, 0[s5]
    ldu.l t6, 0[s3]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    bra .L991
.L989:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    add.l sp, sp, 80
    jump lr
sprintf:
    add.l sp, sp, -56
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 32
    add.l s1, sp, 36
    add.l s2, sp, 40
    st.l t6, 32[sp]
    st.l t7, 36[sp]
    st.l t8, 40[sp]
    st.l t7, 44[sp]
    smove t1, t8
    st.l t8, 48[sp]
    smove t7, t6
    st.b zero, 0[t6]
    movei a0, 0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    add.l sp, sp, 56
    jump lr
fprintf:
    add.l sp, sp, -104
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    smove s1, a4
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    add.l s5, sp, 76
    add.l s6, sp, 80
    st.l t6, 64[sp]
    st.l t7, 68[sp]
    st.l t8, 72[sp]
    st.l s0, 76[sp]
    st.l s1, 80[sp]
    st.l t6, 84[sp]
    st.l t7, 88[sp]
    st.l t8, 92[sp]
    st.l s0, 96[sp]
    smove t1, s1
    st.l s1, 100[sp]
    movei a0, 0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    add.l sp, sp, 104
    jump lr
abort:
    add.l sp, sp, -8
    add.l sp, sp, 8
    jump lr
main:
    add.l sp, sp, -104
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    add.l s0, sp, 48
    add.l s1, sp, 52
    add.l s2, sp, 68
    add.l s3, sp, 72
    st.l zero, 48[sp]
    movei t0, 5
    st.l t0, 68[sp]
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    call lr, mu_init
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
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    call lr, mu_begin
    smove a0, s3
    movei a1, 10
    movei a2, 10
    movei a3, 200
    movei a4, 180
    call lr, mu_rect
    ldu.l a2, 0[s3]
    ldu.l a3, 4[s3]
    ldu.l a4, 8[s3]
    ldu.l a5, 12[s3]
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
    movei a6, 0
    call lr, mu_begin_window_ex
    smove t6, a0
    beq a0, zero, .L1014
    bra .L1008
.L1014:
    bra .L1013
.L1008:
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    movei a1, 1
    movei a2, 0
    movei a3, 20
    call lr, mu_layout_row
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
    beq a0, zero, .L1015
    bra .L1009
.L1015:
    bra .L1010
.L1009:
    ldu.l t6, 0[s0]
    add.l t7, t6, 1
    st.l t7, 0[s0]
.L1010:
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
    smove a2, s0
    call lr, mu_checkbox
    st.l a0, 88[sp]
    smove a1, s1
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    movei a2, 16
    movei a3, 0
    call lr, mu_textbox_ex
    st.l a0, 92[sp]
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    smove a1, s2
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
    st.l a0, 96[sp]
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    smove a1, s2
    movei a2, 1
    # .str.4.32 -> a3
    movei a3, (.str.4.32) >> 16
    movei t4, 16
    lsl a3, a3, t4
    movei t5, (.str.4.32) & 0xFFFF
    adds.l a3, a3, t5
    movei a4, 1
    call lr, mu_number_ex
    st.l a0, 100[sp]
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
    movei a2, 0
    call lr, mu_begin_treenode_ex
    smove t6, a0
    beq a0, zero, .L1016
    bra .L1011
.L1016:
    bra .L1012
.L1011:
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
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    call lr, mu_end_treenode
.L1012:
    # ctx -> a0
    movei a0, (ctx) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (ctx) & 0xFFFF
    adds.l a0, a0, t5
    call lr, mu_end_window
.L1013:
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
    ldu.l a0, 0[t0]
    ldu.l t7, 0[s0]
    adds.l a0, a0, t7
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 104
    jump lr
text_width:
    add.l sp, sp, -48
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 32
    add.l s1, sp, 36
    add.l s2, sp, 40
    st.l t6, 32[sp]
    st.l t7, 36[sp]
    st.l t8, 40[sp]
    smove t1, t6
    st.l t6, 44[sp]
    smove t6, t8
    bge t8, zero, .L1025
    bra .L1020
.L1025:
    bra .L1024
.L1020:
    st.l zero, 0[s2]
.L1021:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[s2]
    smove t1, t7
    adds.l t8, t6, t7
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L1026
    bra .L1022
.L1026:
    bra .L1024
.L1022:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    bra .L1021
.L1024:
    ldu.l a0, 0[s2]
    movei t1, 7
    mulu a0, t1
    getmd P, a0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    add.l sp, sp, 48
    jump lr
text_height:
    add.l sp, sp, -16
    smove t6, a0
    add.l t7, sp, 8
    st.l t6, 8[sp]
    smove t1, t6
    st.l t6, 12[sp]
    movei a0, 10
    add.l sp, sp, 16
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
default_style:    # 0x10270
    .data.b 0x00, 0x00, 0x00, 0x00, 0x44, 0x00, 0x00, 0x00, 0x0a, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00
    .data.b 0x04, 0x00, 0x00, 0x00, 0x18, 0x00, 0x00, 0x00, 0x18, 0x00, 0x00, 0x00, 0x0c, 0x00, 0x00, 0x00
    .data.b 0x08, 0x00, 0x00, 0x00, 0xe6, 0xe6, 0xe6, 0xff, 0x19, 0x19, 0x19, 0xff, 0x32, 0x32, 0x32, 0xff
    .data.b 0x19, 0x19, 0x19, 0xff, 0xf0, 0xf0, 0xf0, 0xff, 0x00, 0x00, 0x00, 0x00, 0x4b, 0x4b, 0x4b, 0xff
    .data.b 0x5f, 0x5f, 0x5f, 0xff, 0x73, 0x73, 0x73, 0xff, 0x1e, 0x1e, 0x1e, 0xff, 0x23, 0x23, 0x23, 0xff
    .data.b 0x28, 0x28, 0x28, 0xff, 0x2b, 0x2b, 0x2b, 0xff, 0x1e, 0x1e, 0x1e, 0xff
.str:    # 0x102cc
    .data.b 0x46, 0x61, 0x74, 0x61, 0x6c, 0x20, 0x65, 0x72, 0x72, 0x6f, 0x72, 0x3a, 0x20, 0x25, 0x73, 0x3a
    .data.b 0x25, 0x64, 0x3a, 0x20, 0x61, 0x73, 0x73, 0x65, 0x72, 0x74, 0x69, 0x6f, 0x6e, 0x20, 0x27, 0x25
    .data.b 0x73, 0x27, 0x20, 0x66, 0x61, 0x69, 0x6c, 0x65, 0x64, 0x0a, 0x00
.str.1:    # 0x102f7
    .data.b 0x6d, 0x69, 0x63, 0x72, 0x6f, 0x75, 0x69, 0x2e, 0x63, 0x00
.str.2:    # 0x10301
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x74, 0x65, 0x78, 0x74, 0x5f, 0x77, 0x69, 0x64, 0x74, 0x68, 0x20
    .data.b 0x26, 0x26, 0x20, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x74, 0x65, 0x78, 0x74, 0x5f, 0x68, 0x65, 0x69
    .data.b 0x67, 0x68, 0x74, 0x00
.str.3:    # 0x10325
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f, 0x73
    .data.b 0x74, 0x61, 0x63, 0x6b, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3d, 0x3d, 0x20, 0x30, 0x00
.str.4:    # 0x10343
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x2e
    .data.b 0x69, 0x64, 0x78, 0x20, 0x3d, 0x3d, 0x20, 0x30, 0x00
.str.5:    # 0x1035c
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x2e, 0x69, 0x64
    .data.b 0x78, 0x20, 0x3d, 0x3d, 0x20, 0x30, 0x00
.str.6:    # 0x10373
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x6c, 0x61, 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61, 0x63
    .data.b 0x6b, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3d, 0x3d, 0x20, 0x30, 0x00
.str.7:    # 0x1038e
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e
    .data.b 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e, 0x74, 0x29, 0x20, 0x28, 0x73, 0x69, 0x7a
    .data.b 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74, 0x61
    .data.b 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x20, 0x2f, 0x20, 0x73, 0x69, 0x7a
    .data.b 0x65, 0x6f, 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74
    .data.b 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x29, 0x00
.str.8:    # 0x103eb
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x69, 0x64, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e
    .data.b 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.9:    # 0x10403
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b
    .data.b 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e, 0x74, 0x29, 0x20, 0x28, 0x73
    .data.b 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70
    .data.b 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x20, 0x2f
    .data.b 0x20, 0x73, 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63
    .data.b 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73
    .data.b 0x29, 0x29, 0x00
.str.10:    # 0x10466
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b
    .data.b 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.11:    # 0x10480
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6c, 0x69, 0x70, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x2e
    .data.b 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.12:    # 0x10498
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f, 0x73
    .data.b 0x74, 0x61, 0x63, 0x6b, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.13:    # 0x104b5
    .data.b 0x6e, 0x20, 0x3e, 0x20, 0x2d, 0x31, 0x00
.str.15:    # 0x104bc
    .data.b 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6d, 0x6d, 0x61, 0x6e, 0x64, 0x5f, 0x6c, 0x69, 0x73
    .data.b 0x74, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x2b, 0x20, 0x73, 0x69, 0x7a, 0x65, 0x20, 0x3c, 0x20, 0x4d
    .data.b 0x55, 0x5f, 0x43, 0x4f, 0x4d, 0x4d, 0x41, 0x4e, 0x44, 0x4c, 0x49, 0x53, 0x54, 0x5f, 0x53, 0x49
    .data.b 0x5a, 0x45, 0x00
unclipped_rect:    # 0x104f0
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01
.str.16:    # 0x10500
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x6c, 0x61, 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61
    .data.b 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
.str.17:    # 0x1051c
    .data.b 0x69, 0x74, 0x65, 0x6d, 0x73, 0x20, 0x3c, 0x3d, 0x20, 0x4d, 0x55, 0x5f, 0x4d, 0x41, 0x58, 0x5f
    .data.b 0x57, 0x49, 0x44, 0x54, 0x48, 0x53, 0x00
.str.18:    # 0x10533
    .data.b 0x21, 0x74, 0x69, 0x74, 0x6c, 0x65, 0x00
.str.19:    # 0x1053a
    .data.b 0x21, 0x63, 0x6c, 0x6f, 0x73, 0x65, 0x00
.str.20:    # 0x10541
    .data.b 0x21, 0x72, 0x65, 0x73, 0x69, 0x7a, 0x65, 0x00
.str.21:    # 0x10549
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f
    .data.b 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e
    .data.b 0x74, 0x29, 0x20, 0x28, 0x73, 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d
    .data.b 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b
    .data.b 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x20, 0x2f, 0x20, 0x73, 0x69, 0x7a, 0x65, 0x6f
    .data.b 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e
    .data.b 0x65, 0x72, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29
    .data.b 0x29, 0x00
.str.22:    # 0x105bb
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x6c, 0x61, 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61
    .data.b 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e, 0x74, 0x29, 0x20
    .data.b 0x28, 0x73, 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x6c, 0x61
    .data.b 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d
    .data.b 0x73, 0x29, 0x20, 0x2f, 0x20, 0x73, 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74
    .data.b 0x78, 0x2d, 0x3e, 0x6c, 0x61, 0x79, 0x6f, 0x75, 0x74, 0x5f, 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29
    .data.b 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x29, 0x00
.str.23:    # 0x10624
    .data.b 0x25, 0x64, 0x00
.str.24:    # 0x10627
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x72, 0x6f, 0x6f, 0x74, 0x5f, 0x6c, 0x69, 0x73, 0x74, 0x29
    .data.b 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3c, 0x20, 0x28, 0x69, 0x6e, 0x74, 0x29, 0x20, 0x28, 0x73, 0x69
    .data.b 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x72, 0x6f, 0x6f, 0x74, 0x5f
    .data.b 0x6c, 0x69, 0x73, 0x74, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x20, 0x2f, 0x20, 0x73
    .data.b 0x69, 0x7a, 0x65, 0x6f, 0x66, 0x28, 0x2a, 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x72, 0x6f, 0x6f
    .data.b 0x74, 0x5f, 0x6c, 0x69, 0x73, 0x74, 0x29, 0x2e, 0x69, 0x74, 0x65, 0x6d, 0x73, 0x29, 0x29, 0x00
.str.25:    # 0x10687
    .data.b 0x21, 0x73, 0x63, 0x72, 0x6f, 0x6c, 0x6c, 0x62, 0x61, 0x72, 0x79, 0x00
.str.26:    # 0x10693
    .data.b 0x21, 0x73, 0x63, 0x72, 0x6f, 0x6c, 0x6c, 0x62, 0x61, 0x72, 0x78, 0x00
.str.27:    # 0x1069f
    .data.b 0x28, 0x63, 0x74, 0x78, 0x2d, 0x3e, 0x63, 0x6f, 0x6e, 0x74, 0x61, 0x69, 0x6e, 0x65, 0x72, 0x5f
    .data.b 0x73, 0x74, 0x61, 0x63, 0x6b, 0x29, 0x2e, 0x69, 0x64, 0x78, 0x20, 0x3e, 0x20, 0x30, 0x00
stderr:    # 0x106c0
    .data.b 0x00, 0x00, 0x00, 0x00
ctx:    # 0x106c4
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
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
.str.28:    # 0x12010
    .data.b 0x64, 0x65, 0x6d, 0x6f, 0x00
.str.1.29:    # 0x12015
    .data.b 0x68, 0x65, 0x6c, 0x6c, 0x6f, 0x00
.str.2.30:    # 0x1201b
    .data.b 0x69, 0x6e, 0x63, 0x72, 0x65, 0x6d, 0x65, 0x6e, 0x74, 0x00
.str.3.31:    # 0x12025
    .data.b 0x66, 0x6c, 0x61, 0x67, 0x00
.str.4.32:    # 0x1202a
    .data.b 0x25, 0x2e, 0x32, 0x66, 0x00
.str.5.33:    # 0x1202f
    .data.b 0x73, 0x65, 0x63, 0x74, 0x69, 0x6f, 0x6e, 0x00
.str.6.34:    # 0x12037
    .data.b 0x69, 0x6e, 0x73, 0x69, 0x64, 0x65, 0x00
