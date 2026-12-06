# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x1a98, fin des donnees 0x1ab0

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
main:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 24
    call lr, initialise_benchmark
    movei a0, 0
    call lr, warm_caches
    call lr, benchmark
    st.l a0, 0[s0]
    ldu.l a0, 0[s0]
    call lr, verify_benchmark
    smove t7, a0
    sen t6, a0, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 32[sp]
    movei t2, 1
    smove a0, t2
    cmove.ne a0, t6, zero
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 40
    jump lr
mulul64:
    add.l sp, sp, -216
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
    move t6, a0
    move t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 96
    add.l s2, sp, 104
    add.l s3, sp, 112
    add.l s4, sp, 116
    add.l s5, sp, 120
    add.l s6, sp, 128
    add.l s7, sp, 136
    add.l s8, sp, 144
    add.l s9, sp, 152
    add.l s10, sp, 160
    add.l t0, sp, 168
    st.l t0, 176[sp]
    add.l t0, sp, 184
    st.l t0, 192[sp]
    add.l t0, sp, 200
    st.l t0, 208[sp]
    st.q t6, 96[sp]
    st.q t7, 104[sp]
    st.l t8, 112[sp]
    st.l s0, 116[sp]
    movei t1, 32
    lsr t7, t6, t1
    st.q t7, 128[sp]
    ldu.q t6, 96[sp]
    st.q t6, 120[sp]
    ldu.q t6, 104[sp]
    movei t1, 32
    lsr t7, t6, t1
    st.q t7, 144[sp]
    ldu.q t6, 104[sp]
    st.q t6, 136[sp]
    ldu.q t6, 120[sp]
    ldu.q t7, 136[sp]
    mulu t6, t7
    getmd P, t8
    st.q t8, 160[sp]
    ldu.l t1, 176[sp]
    st.q t8, 0[t1]
    ldu.q t6, 160[sp]
    movei t1, 32
    lsr t7, t6, t1
    st.q t7, 152[sp]
    ldu.q t6, 128[sp]
    ldu.q t7, 136[sp]
    mulu t6, t7
    getmd P, t8
    ldu.q t6, 152[sp]
    add.q t7, t8, t6
    st.q t7, 160[sp]
    ldu.l t1, 192[sp]
    st.q t7, 0[t1]
    ldu.q t6, 160[sp]
    movei t1, 32
    lsr t7, t6, t1
    ldu.l t1, 208[sp]
    st.q t7, 0[t1]
    ldu.q t6, 120[sp]
    ldu.q t7, 144[sp]
    mulu t6, t7
    getmd P, t8
    ldu.l t0, 192[sp]
    ldu.q t6, 0[t0]
    add.q t7, t8, t6
    st.q t7, 160[sp]
    movei t1, 32
    lsr t7, t7, t1
    st.q t7, 152[sp]
    ldu.q t6, 160[sp]
    lsl t7, t6, t1
    ldu.l t0, 176[sp]
    ldu.q t6, 0[t0]
    add.q t8, t7, t6
    ldu.l t6, 116[sp]
    st.q t8, 0[t6]
    ldu.q t6, 128[sp]
    ldu.q t7, 144[sp]
    mulu t6, t7
    getmd P, t8
    ldu.l t0, 208[sp]
    ldu.q t6, 0[t0]
    add.q t7, t8, t6
    ldu.q t6, 152[sp]
    add.q t8, t7, t6
    ldu.l t6, 112[sp]
    st.q t8, 0[t6]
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
    add.l sp, sp, 216
    jump lr
modul64:
    add.l sp, sp, -88
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    move t6, a0
    move t7, a1
    move t8, a2
    add.l s0, sp, 48
    add.l s1, sp, 56
    add.l s2, sp, 64
    add.l s3, sp, 72
    add.l s4, sp, 80
    st.q t6, 48[sp]
    st.q t7, 56[sp]
    st.q t8, 64[sp]
    movei t0, 1
    st.q t0, 72[sp]
.L12:
    ldu.q t6, 0[s3]
    movei t0, 64
    blt t0, t6, .L18
    bra .L13
.L18:
    bra .L17
.L13:
    ldu.q t6, 0[s0]
    movei t1, 63
    asr t7, t6, t1
    st.q t7, 0[s4]
    ldu.q t6, 0[s0]
    movei t1, 1
    lsl t7, t6, t1
    ldu.q t6, 0[s1]
    movei t1, 63
    lsr t8, t6, t1
    or t6, t7, t8
    st.q t6, 0[s0]
    ldu.q t6, 0[s1]
    movei t1, 1
    lsl t7, t6, t1
    st.q t7, 0[s1]
    ldu.q t6, 0[s0]
    ldu.q t7, 0[s4]
    or t8, t6, t7
    ldu.q t6, 0[s2]
    bltu t8, t6, .L19
    bra .L14
.L19:
    bra .L16
.L14:
    ldu.q t6, 0[s0]
    ldu.q t7, 0[s2]
    sub.q t8, t6, t7
    st.q t8, 0[s0]
    ldu.q t6, 0[s1]
    movei t1, 1
    add.q t7, t6, t1
    st.q t7, 0[s1]
.L16:
    ldu.q t6, 0[s3]
    movei t1, 1
    add.q t7, t6, t1
    st.q t7, 0[s3]
    bra .L12
.L17:
    ldu.q a0, 0[s0]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    add.l sp, sp, 88
    jump lr
montmul:
    add.l sp, sp, -216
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
    move t6, a0
    move t7, a1
    move t8, a2
    move s0, a3
    add.l s1, sp, 104
    add.l s2, sp, 112
    add.l s3, sp, 120
    add.l s4, sp, 128
    add.l s5, sp, 136
    add.l s6, sp, 144
    add.l s7, sp, 152
    add.l s8, sp, 160
    add.l s9, sp, 168
    add.l s10, sp, 176
    add.l t0, sp, 184
    st.l t0, 192[sp]
    add.l t0, sp, 200
    st.l t0, 208[sp]
    st.q t6, 104[sp]
    st.q t7, 112[sp]
    st.q t8, 120[sp]
    st.q s0, 128[sp]
    smove a0, t6
    smove a1, t7
    smove a2, s5
    smove a3, s6
    call lr, mulul64
    ldu.q t6, 0[s6]
    ldu.q t7, 0[s4]
    mulu t6, t7
    getmd P, t8
    st.q t8, 0[s7]
    ldu.q a0, 0[s7]
    ldu.q a1, 0[s3]
    smove a2, s8
    smove a3, s9
    call lr, mulul64
    ldu.q t6, 0[s6]
    ldu.q t7, 0[s9]
    add.q t8, t6, t7
    ldu.l t1, 192[sp]
    st.q t8, 0[t1]
    ldu.q t6, 0[s5]
    ldu.q t7, 0[s8]
    add.q t8, t6, t7
    st.q t8, 0[s10]
    ldu.l t0, 192[sp]
    ldu.q t6, 0[t0]
    ldu.q t7, 0[s6]
    bgeu t6, t7, .L25
    bra .L23
.L25:
    bra .L24
.L23:
    ldu.q t6, 0[s10]
    movei t1, 1
    add.q t7, t6, t1
    st.q t7, 0[s10]
.L24:
    ldu.q t6, 0[s10]
    ldu.q t7, 0[s5]
    movei t8, 0
    bgeu t6, t7, .L26
    movei t8, 1
.L26:
    movei t0, 1
    and t6, t8, t0
    ldu.q t7, 0[s10]
    ldu.q t8, 0[s5]
    se s0, t7, t8
    and t7, s0, t0
    ldu.l t0, 192[sp]
    ldu.q t8, 0[t0]
    ldu.q s0, 0[s6]
    movei s1, 0
    bgeu t8, s0, .L27
    movei s1, 1
.L27:
    movei t0, 1
    and t8, s1, t0
    and s0, t7, t8
    or t7, t6, s0
    smove t6, t7
    movei t2, 1
    sub.q t2, zero, t2
    movei t3, 16
    lsr t2, t2, t3
    lsr t2, t2, t3
    lsl t2, t2, t3
    lsl t2, t2, t3
    slts t3, t7, zero
    beq t3, zero, .L28
    or t6, t6, t2
.L28:
    ldu.l t1, 208[sp]
    st.q t6, 0[t1]
    ldu.q t6, 0[s10]
    ldu.l t1, 192[sp]
    st.q t6, 0[t1]
    movei t0, 0
    st.q t0, 0[s10]
    ldu.l t0, 192[sp]
    ldu.q t6, 0[t0]
    ldu.q t7, 0[s3]
    ldu.l t0, 208[sp]
    ldu.q t8, 0[t0]
    ldu.l t0, 192[sp]
    ldu.q s0, 0[t0]
    ldu.q s1, 0[s3]
    movei s2, 0
    bltu s0, s1, .L29
    movei s2, 1
.L29:
    movei t0, 1
    and s0, s2, t0
    smove s1, s0
    movei t2, 1
    sub.q t2, zero, t2
    movei t3, 16
    lsr t2, t2, t3
    lsr t2, t2, t3
    lsl t2, t2, t3
    lsl t2, t2, t3
    slts t3, s0, zero
    beq t3, zero, .L30
    or s1, s1, t2
.L30:
    or s0, t8, s1
    movei t0, 0
    sub.q t8, t0, s0
    and s0, t7, t8
    sub.q t7, t6, s0
    ldu.l t1, 192[sp]
    st.q t7, 0[t1]
    ldu.l t0, 192[sp]
    ldu.q a0, 0[t0]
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
    add.l sp, sp, 216
    jump lr
xbinGCD:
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
    move t6, a0
    move t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 80
    add.l s2, sp, 88
    add.l s3, sp, 96
    add.l s4, sp, 100
    add.l s5, sp, 104
    add.l s6, sp, 112
    add.l s7, sp, 120
    add.l s8, sp, 128
    st.q t6, 80[sp]
    st.q t7, 88[sp]
    st.l t8, 96[sp]
    st.l s0, 100[sp]
    movei t0, 1
    st.q t0, 120[sp]
    movei t0, 0
    st.q t0, 128[sp]
    st.q t6, 104[sp]
    smove t6, t7
    st.q t7, 112[sp]
.L34:
    ldu.q t6, 0[s1]
    movei t0, 0
    bgeu t0, t6, .L40
    bra .L35
.L40:
    bra .L39
.L35:
    ldu.q t6, 0[s1]
    movei t1, 1
    lsr t7, t6, t1
    st.q t7, 0[s1]
    ldu.q t6, 0[s7]
    and t7, t6, t1
    movei t1, 0
    bne t7, t1, .L41
    bra .L36
.L41:
    bra .L37
.L36:
    ldu.q t6, 0[s7]
    movei t1, 1
    lsr t7, t6, t1
    st.q t7, 0[s7]
    ldu.q t6, 0[s8]
    lsr t7, t6, t1
    st.q t7, 0[s8]
    bra .L34
.L37:
    ldu.q t6, 0[s7]
    ldu.q t7, 0[s6]
    xor t8, t6, t7
    movei t1, 1
    lsr t6, t8, t1
    ldu.q t7, 0[s7]
    ldu.q t8, 0[s6]
    and s0, t7, t8
    add.q t7, t6, s0
    st.q t7, 0[s7]
    ldu.q t6, 0[s8]
    lsr t7, t6, t1
    ldu.q t6, 0[s5]
    add.q t8, t7, t6
    st.q t8, 0[s8]
    bra .L34
.L39:
    ldu.q t6, 0[s7]
    ldu.l t7, 0[s3]
    st.q t6, 0[t7]
    ldu.q t6, 0[s8]
    ldu.l t7, 0[s4]
    st.q t6, 0[t7]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    ldu.q s7, 56[sp]
    ldu.q s8, 64[sp]
    add.l sp, sp, 136
    jump lr
warm_caches:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 28
    st.l t6, 24[sp]
    smove a1, t6
    movei a0, 1
    call lr, benchmark_body
    smove t7, a0
    st.l a0, 0[s0]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
benchmark_body:
    add.l sp, sp, -376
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
    add.l s0, sp, 104
    add.l s1, sp, 108
    add.l t0, sp, 112
    st.l t0, 116[sp]
    add.l s2, sp, 120
    add.l s3, sp, 124
    add.l s4, sp, 128
    add.l s5, sp, 136
    add.l s6, sp, 144
    add.l s7, sp, 152
    add.l s8, sp, 160
    add.l s9, sp, 168
    add.l s10, sp, 176
    add.l t0, sp, 184
    st.l t0, 192[sp]
    add.l t0, sp, 200
    st.l t0, 208[sp]
    add.l t0, sp, 216
    st.l t0, 224[sp]
    add.l t0, sp, 232
    st.l t0, 240[sp]
    add.l t0, sp, 248
    st.l t0, 256[sp]
    add.l t0, sp, 264
    st.l t0, 272[sp]
    add.l t0, sp, 280
    st.l t0, 288[sp]
    add.l t0, sp, 296
    st.l t0, 304[sp]
    st.l t6, 104[sp]
    st.l t7, 108[sp]
    st.l zero, 124[sp]
.L48:
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s0]
    bgeu t6, t7, .L60
    bra .L49
.L60:
    bra .L59
.L49:
    st.l zero, 0[s4]
.L50:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s1]
    bgeu t6, t7, .L61
    bra .L51
.L61:
    bra .L58
.L51:
    st.l zero, 0[s2]
    # in_m -> t0
    movei t0, (in_m) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (in_m) & 0xFFFF
    adds.l t0, t0, t5
    ldu.q t6, 0[t0]
    st.q t6, 0[s7]
    # in_b -> t0
    movei t0, (in_b) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (in_b) & 0xFFFF
    adds.l t0, t0, t5
    ldu.q t6, 0[t0]
    st.q t6, 0[s6]
    # in_a -> t0
    movei t0, (in_a) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (in_a) & 0xFFFF
    adds.l t0, t0, t5
    ldu.q t6, 0[t0]
    st.q t6, 0[s5]
    ldu.q a0, 0[s5]
    ldu.q a1, 0[s6]
    smove a2, s9
    smove a3, s10
    call lr, mulul64
    ldu.q a0, 0[s9]
    ldu.q a1, 0[s10]
    ldu.q a2, 0[s7]
    call lr, modul64
    st.q a0, 312[sp]
    ldu.l t1, 192[sp]
    st.q a0, 0[t1]
    ldu.l t0, 192[sp]
    ldu.q a0, 0[t0]
    ldu.l t0, 192[sp]
    ldu.q a1, 0[t0]
    smove a2, s9
    smove a3, s10
    call lr, mulul64
    ldu.q a0, 0[s9]
    ldu.q a1, 0[s10]
    ldu.q a2, 0[s7]
    call lr, modul64
    st.q a0, 320[sp]
    ldu.l t1, 192[sp]
    st.q a0, 0[t1]
    ldu.l t0, 192[sp]
    ldu.q a0, 0[t0]
    ldu.l t0, 192[sp]
    ldu.q a1, 0[t0]
    smove a2, s9
    smove a3, s10
    call lr, mulul64
    ldu.q a0, 0[s9]
    ldu.q a1, 0[s10]
    ldu.q a2, 0[s7]
    call lr, modul64
    st.q a0, 328[sp]
    ldu.l t1, 192[sp]
    st.q a0, 0[t1]
    movei t4, 0
    st.l t4, 96[sp]
    movei t4, 32768
    movei t5, 16
    lsl t4, t4, t5
    movei t5, 0
    st.l t4, 100[sp]
    ldu.q t0, 96[sp]
    st.q t0, 0[s8]
    ldu.q a0, 0[s8]
    ldu.q a1, 0[s7]
    ldu.l a2, 288[sp]
    ldu.l a3, 304[sp]
    call lr, xbinGCD
    ldu.q t6, 0[s8]
    movei t0, 2
    mulu t0, t6
    getmd P, t7
    ldu.l t0, 288[sp]
    ldu.q t6, 0[t0]
    mulu t7, t6
    getmd P, t8
    ldu.q t6, 0[s7]
    ldu.l t0, 304[sp]
    ldu.q t7, 0[t0]
    mulu t6, t7
    getmd P, t2
    st.q t2, 336[sp]
    sub.q t6, t8, t2
    movei t1, 1
    beq t6, t1, .L62
    bra .L52
.L62:
    bra .L53
.L52:
    movei t0, 1
    st.l t0, 0[s2]
.L53:
    ldu.q a0, 0[s5]
    ldu.q a2, 0[s7]
    movei a1, 0
    call lr, modul64
    move t8, a0
    ldu.l t1, 224[sp]
    st.q t8, 0[t1]
    ldu.q a0, 0[s6]
    ldu.q a2, 0[s7]
    movei a1, 0
    call lr, modul64
    move t8, a0
    ldu.l t1, 240[sp]
    st.q t8, 0[t1]
    ldu.l t0, 224[sp]
    ldu.q a0, 0[t0]
    ldu.l t0, 240[sp]
    ldu.q a1, 0[t0]
    ldu.q a2, 0[s7]
    ldu.l t0, 304[sp]
    ldu.q a3, 0[t0]
    call lr, montmul
    st.q a0, 344[sp]
    ldu.l t1, 208[sp]
    st.q a0, 0[t1]
    ldu.l t0, 208[sp]
    ldu.q a0, 0[t0]
    ldu.l t0, 208[sp]
    ldu.q a1, 0[t0]
    ldu.q a2, 0[s7]
    ldu.l t0, 304[sp]
    ldu.q a3, 0[t0]
    call lr, montmul
    st.q a0, 352[sp]
    ldu.l t1, 208[sp]
    st.q a0, 0[t1]
    ldu.l t0, 208[sp]
    ldu.q a0, 0[t0]
    ldu.l t0, 208[sp]
    ldu.q a1, 0[t0]
    ldu.q a2, 0[s7]
    ldu.l t0, 304[sp]
    ldu.q a3, 0[t0]
    call lr, montmul
    st.q a0, 360[sp]
    ldu.l t1, 208[sp]
    st.q a0, 0[t1]
    ldu.l t0, 208[sp]
    ldu.q a0, 0[t0]
    ldu.l t0, 288[sp]
    ldu.q a1, 0[t0]
    ldu.l a2, 256[sp]
    ldu.l a3, 272[sp]
    call lr, mulul64
    ldu.l t0, 256[sp]
    ldu.q a0, 0[t0]
    ldu.l t0, 272[sp]
    ldu.q a1, 0[t0]
    ldu.q a2, 0[s7]
    call lr, modul64
    st.q a0, 368[sp]
    ldu.l t1, 208[sp]
    st.q a0, 0[t1]
    ldu.l t0, 208[sp]
    ldu.q t6, 0[t0]
    ldu.l t0, 192[sp]
    ldu.q t7, 0[t0]
    beq t6, t7, .L63
    bra .L54
.L63:
    bra .L56
.L54:
    movei t0, 1
    st.l t0, 0[s2]
.L56:
    ldu.l t6, 0[s4]
    add.l t7, t6, 1
    st.l t7, 0[s4]
    bra .L50
.L58:
    ldu.l t6, 0[s3]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    bra .L48
.L59:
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
    add.l sp, sp, 376
    jump lr
benchmark:
    add.l sp, sp, -8
    movei a0, 472
    movei a1, 1
    add.l sp, sp, 8
    jump benchmark_body
    add.l sp, sp, 8
    jump lr
initialise_benchmark:
    add.l sp, sp, -8
    movei t4, 14632
    movei t5, 16
    lsl t4, t4, t5
    movei t5, 63647
    adds.l t4, t4, t5
    st.l t4, 0[sp]
    movei t4, 64232
    movei t5, 16
    lsl t4, t4, t5
    movei t5, 18727
    adds.l t4, t4, t5
    st.l t4, 4[sp]
    ldu.q t0, 0[sp]
    # in_m -> t1
    movei t1, (in_m) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (in_m) & 0xFFFF
    adds.l t1, t1, t5
    st.q t0, 0[t1]
    movei t4, 47411
    movei t5, 16
    lsl t4, t4, t5
    movei t5, 1395
    adds.l t4, t4, t5
    st.l t4, 0[sp]
    movei t4, 5235
    movei t5, 16
    lsl t4, t4, t5
    movei t5, 28143
    adds.l t4, t4, t5
    st.l t4, 4[sp]
    ldu.q t0, 0[sp]
    # in_b -> t1
    movei t1, (in_b) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (in_b) & 0xFFFF
    adds.l t1, t1, t5
    st.q t0, 0[t1]
    movei t4, 34595
    movei t5, 16
    lsl t4, t4, t5
    movei t5, 32751
    adds.l t4, t4, t5
    st.l t4, 0[sp]
    movei t4, 1353
    movei t5, 16
    lsl t4, t4, t5
    movei t5, 14113
    adds.l t4, t4, t5
    st.l t4, 4[sp]
    ldu.q t0, 0[sp]
    # in_a -> t1
    movei t1, (in_a) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (in_a) & 0xFFFF
    adds.l t1, t1, t5
    st.q t0, 0[t1]
    add.l sp, sp, 8
    jump lr
verify_benchmark:
    add.l sp, sp, -16
    smove t6, a0
    add.l t7, sp, 8
    st.l t6, 8[sp]
    se a0, zero, t6
    movei t0, 1
    and a0, a0, t0
    add.l sp, sp, 16
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
in_m:    # 0x1a98
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
in_b:    # 0x1aa0
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
in_a:    # 0x1aa8
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
