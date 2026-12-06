# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x15ba0, fin des donnees 0x16880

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
.L9:
    ldu.l t6, 0[s5]
    ldu.l t7, 0[s2]
    bgeu t6, t7, .L13
    bra .L10
.L13:
    bra .L12
.L10:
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
    bra .L9
.L12:
    ldu.l a0, 0[s0]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    add.l sp, sp, 80
    jump lr
memcmp:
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
    add.l s0, sp, 64
    add.l s1, sp, 68
    add.l s2, sp, 72
    add.l s3, sp, 76
    add.l s4, sp, 80
    add.l s5, sp, 84
    add.l s6, sp, 88
    st.l t6, 68[sp]
    st.l t7, 72[sp]
    st.l t8, 76[sp]
    st.l t6, 80[sp]
    smove t6, t7
    st.l t7, 84[sp]
    st.l zero, 88[sp]
.L17:
    ldu.l t6, 0[s6]
    ldu.l t7, 0[s3]
    bgeu t6, t7, .L24
    bra .L18
.L24:
    bra .L22
.L18:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s6]
    adds.l t8, t6, t7
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s5]
    ldu.l t8, 0[s6]
    smove t1, t8
    adds.l s1, t6, t8
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    beq t7, t8, .L25
    bra .L19
.L25:
    bra .L21
.L19:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s6]
    adds.l t8, t6, t7
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s5]
    ldu.l t8, 0[s6]
    smove t1, t8
    adds.l s1, t6, t8
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    subs.l t6, t7, t8
    st.l t6, 0[s0]
    bra .L23
.L21:
    ldu.l t6, 0[s6]
    add.l t7, t6, 1
    st.l t7, 0[s6]
    bra .L17
.L22:
    st.l zero, 0[s0]
.L23:
    ldu.l a0, 0[s0]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    add.l sp, sp, 96
    jump lr
pjpeg_decode_mcu:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 32
    add.l s1, sp, 36
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L40
    bra .L29
.L40:
    bra .L30
.L29:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L39
.L30:
    # gNumMCUSRemaining -> t0
    movei t0, (gNumMCUSRemaining) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gNumMCUSRemaining) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L31
    bra .L32
.L31:
    movei t0, 1
    st.b t0, 0[s0]
    bra .L39
.L32:
    call lr, decodeNextMCU
    st.b a0, 0[s1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L33
    bra .L34
.L33:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L43
    bra .L34
.L43:
    bra .L38
.L34:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L44
    bra .L35
.L44:
    bra .L36
.L35:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    smove t6, t7
    bra .L37
.L36:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    smove t6, t8
.L37:
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[s0]
    bra .L39
.L38:
    # gNumMCUSRemaining -> t0
    movei t0, (gNumMCUSRemaining) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gNumMCUSRemaining) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    # gNumMCUSRemaining -> t1
    movei t1, (gNumMCUSRemaining) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gNumMCUSRemaining) & 0xFFFF
    adds.l t1, t1, t5
    st.w t7, 0[t1]
    st.b zero, 0[s0]
.L39:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 48
    jump lr
decodeNextMCU:
    add.l sp, sp, -248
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
    # gRestartInterval -> t0
    movei t0, (gRestartInterval) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gRestartInterval) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L110
    bra .L48
.L110:
    bra .L53
.L48:
    # gRestartsLeft -> t0
    movei t0, (gRestartsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gRestartsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    bne t7, zero, .L111
    bra .L49
.L111:
    bra .L52
.L49:
    call lr, processRestart
    st.b a0, 0[s1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L112
    bra .L50
.L112:
    bra .L52
.L50:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L109
.L52:
    # gRestartsLeft -> t0
    movei t0, (gRestartsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gRestartsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    # gRestartsLeft -> t1
    movei t1, (gRestartsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gRestartsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.w t7, 0[t1]
.L53:
    st.b zero, 0[s2]
.L54:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gMaxBlocksPerMCU -> t0
    movei t0, (gMaxBlocksPerMCU) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxBlocksPerMCU) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    bge t7, t8, .L113
    bra .L55
.L113:
    bra .L108
.L55:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gMCUOrg -> t6
    movei t6, (gMCUOrg) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUOrg) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    st.b t7, 0[s3]
    ldu.b t6, 0[s3]
    and t6, t6, t0
    and t7, t6, t0
    # gCompQuant -> t6
    movei t6, (gCompQuant) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompQuant) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    st.b t7, 0[s4]
    ldu.b t6, 0[s3]
    and t6, t6, t0
    and t7, t6, t0
    # gCompDCTab -> t6
    movei t6, (gCompDCTab) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompDCTab) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    st.b t7, 0[s5]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and t7, t6, t0
    sen t6, t7, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 184[sp]
    # gQuant1 -> t1
    movei t1, (gQuant1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gQuant1) & 0xFFFF
    adds.l t1, t1, t5
    # gQuant0 -> t2
    movei t2, (gQuant0) >> 16
    movei t4, 16
    lsl t2, t2, t4
    movei t5, (gQuant0) & 0xFFFF
    adds.l t2, t2, t5
    smove t7, t2
    cmove.ne t7, t6, t1
    st.l t7, 0[s9]
    ldu.b t6, 0[s5]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    sen t6, t7, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 192[sp]
    # gHuffTab1 -> t1
    movei t1, (gHuffTab1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gHuffTab1) & 0xFFFF
    adds.l t1, t1, t5
    # gHuffTab0 -> t2
    movei t2, (gHuffTab0) >> 16
    movei t4, 16
    lsl t2, t2, t4
    movei t5, (gHuffTab0) & 0xFFFF
    adds.l t2, t2, t5
    smove a0, t2
    cmove.ne a0, t6, t1
    ldu.b t6, 0[s5]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    sen t6, t8, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 200[sp]
    # gHuffVal1 -> t1
    movei t1, (gHuffVal1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gHuffVal1) & 0xFFFF
    adds.l t1, t1, t5
    # gHuffVal0 -> t2
    movei t2, (gHuffVal0) >> 16
    movei t4, 16
    lsl t2, t2, t4
    movei t5, (gHuffVal0) & 0xFFFF
    adds.l t2, t2, t5
    smove a1, t2
    cmove.ne a1, t6, t1
    call lr, huffDecode
    ldu.l t1, 160[sp]
    st.b a0, 0[t1]
    st.w zero, 0[s10]
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 15
    and t7, t6, t0
    st.b t7, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    beq t6, zero, .L114
    bra .L56
.L114:
    bra .L57
.L56:
    ldu.b a0, 0[s6]
    movei t0, 255
    and a0, a0, t0
    call lr, getBits2
    smove t7, a0
    st.w a0, 0[s10]
.L57:
    ldu.w a0, 0[s10]
    movei t0, 65535
    and a0, a0, t0
    ldu.l t0, 160[sp]
    ldu.b a1, 0[t0]
    movei t0, 255
    and a1, a1, t0
    call lr, huffExtend
    ldu.l t1, 152[sp]
    st.w a0, 0[t1]
    ldu.l t0, 152[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    # gLastDC -> t6
    movei t6, (gLastDC) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gLastDC) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 1
    lsl t1, t8, t0
    adds.l t6, t6, t1
    ldu.w t8, 0[t6]
    movei t0, 65535
    and t8, t8, t0
    adds.l t8, t7, t8
    and t6, t8, t0
    ldu.l t1, 152[sp]
    st.w t6, 0[t1]
    ldu.l t0, 152[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    ldu.b t7, 0[s3]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    # gLastDC -> t7
    movei t7, (gLastDC) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gLastDC) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 1
    lsl t1, t8, t0
    adds.l t7, t7, t1
    st.w t6, 0[t7]
    ldu.l t0, 152[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s9]
    ldu.w t6, 0[t6]
    and t6, t6, t0
    smove t8, t6
    mulu t7, t6
    getmd P, t6
    and t7, t6, t0
    # gCoeffBuf -> t1
    movei t1, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w t7, 0[t1]
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCompACTab -> t6
    movei t6, (gCompACTab) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompACTab) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    st.b t7, 0[s7]
    # gReduce -> t0
    movei t0, (gReduce) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gReduce) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L115
    bra .L58
.L115:
    bra .L77
.L58:
    movei t0, 1
    st.b t0, 0[s8]
.L59:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 64
    bge t7, t1, .L116
    bra .L60
.L116:
    bra .L76
.L60:
    ldu.b t6, 0[s7]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    sen t6, t7, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 208[sp]
    # gHuffTab3 -> t1
    movei t1, (gHuffTab3) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gHuffTab3) & 0xFFFF
    adds.l t1, t1, t5
    # gHuffTab2 -> t2
    movei t2, (gHuffTab2) >> 16
    movei t4, 16
    lsl t2, t2, t4
    movei t5, (gHuffTab2) & 0xFFFF
    adds.l t2, t2, t5
    smove a0, t2
    cmove.ne a0, t6, t1
    ldu.b t6, 0[s7]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    sen t6, t8, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 216[sp]
    # gHuffVal3 -> t1
    movei t1, (gHuffVal3) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gHuffVal3) & 0xFFFF
    adds.l t1, t1, t5
    # gHuffVal2 -> t2
    movei t2, (gHuffVal2) >> 16
    movei t4, 16
    lsl t2, t2, t4
    movei t5, (gHuffVal2) & 0xFFFF
    adds.l t2, t2, t5
    smove a1, t2
    cmove.ne a1, t6, t1
    call lr, huffDecode
    ldu.l t1, 160[sp]
    st.b a0, 0[t1]
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 15
    and t7, t6, t0
    st.b t7, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    beq t6, zero, .L117
    bra .L61
.L117:
    bra .L62
.L61:
    ldu.b a0, 0[s6]
    movei t0, 255
    and a0, a0, t0
    call lr, getBits2
    st.l a0, 224[sp]
.L62:
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    lsr t6, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s10]
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 15
    and t7, t6, t0
    ldu.l t1, 160[sp]
    st.b t7, 0[t1]
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L118
    bra .L63
.L118:
    bra .L68
.L63:
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L119
    bra .L64
.L119:
    bra .L75
.L64:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    adds.l t6, t7, t8
    movei t0, 63
    bge t0, t6, .L120
    bra .L65
.L120:
    bra .L66
.L65:
    movei t0, 28
    st.b t0, 0[s0]
    bra .L109
.L66:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    adds.l t6, t7, t8
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[s8]
    bra .L75
.L68:
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 15
    bne t7, t1, .L121
    bra .L69
.L121:
    bra .L76
.L69:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, 16
    movei t0, 64
    bge t0, t6, .L122
    bra .L70
.L122:
    bra .L71
.L70:
    movei t0, 28
    st.b t0, 0[s0]
    bra .L109
.L71:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, 15
    and t7, t6, t0
    st.b t7, 0[s8]
    bra .L75
    bra .L76
.L75:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s8]
    bra .L59
.L76:
    ldu.b a0, 0[s2]
    movei t0, 255
    and a0, a0, t0
    call lr, transformBlockReduce
    bra .L107
.L77:
    movei t0, 1
    st.b t0, 0[s8]
.L78:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 64
    bge t7, t1, .L123
    bra .L79
.L123:
    bra .L103
.L79:
    ldu.b t6, 0[s7]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    sen t6, t7, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 232[sp]
    # gHuffTab3 -> t1
    movei t1, (gHuffTab3) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gHuffTab3) & 0xFFFF
    adds.l t1, t1, t5
    # gHuffTab2 -> t2
    movei t2, (gHuffTab2) >> 16
    movei t4, 16
    lsl t2, t2, t4
    movei t5, (gHuffTab2) & 0xFFFF
    adds.l t2, t2, t5
    smove a0, t2
    cmove.ne a0, t6, t1
    ldu.b t6, 0[s7]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    sen t6, t8, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 240[sp]
    # gHuffVal3 -> t1
    movei t1, (gHuffVal3) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gHuffVal3) & 0xFFFF
    adds.l t1, t1, t5
    # gHuffVal2 -> t2
    movei t2, (gHuffVal2) >> 16
    movei t4, 16
    lsl t2, t2, t4
    movei t5, (gHuffVal2) & 0xFFFF
    adds.l t2, t2, t5
    smove a1, t2
    cmove.ne a1, t6, t1
    call lr, huffDecode
    ldu.l t1, 160[sp]
    st.b a0, 0[t1]
    ldu.l t1, 168[sp]
    st.w zero, 0[t1]
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 15
    and t7, t6, t0
    st.b t7, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    beq t6, zero, .L124
    bra .L80
.L124:
    bra .L81
.L80:
    ldu.b a0, 0[s6]
    movei t0, 255
    and a0, a0, t0
    call lr, getBits2
    smove t7, a0
    ldu.l t1, 168[sp]
    st.w a0, 0[t1]
.L81:
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    lsr t6, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s10]
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 15
    and t7, t6, t0
    ldu.l t1, 160[sp]
    st.b t7, 0[t1]
    ldu.l t0, 160[sp]
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L125
    bra .L82
.L125:
    bra .L90
.L82:
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L126
    bra .L83
.L126:
    bra .L89
.L83:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    adds.l t6, t7, t8
    movei t0, 63
    bge t0, t6, .L127
    bra .L84
.L127:
    bra .L86
.L84:
    movei t0, 28
    st.b t0, 0[s0]
    bra .L109
.L86:
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L128
    bra .L87
.L128:
    bra .L89
.L87:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s8]
    and t7, t6, t0
    # ZAG -> t6
    movei t6, (ZAG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ZAG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    smove t6, t7
    # gCoeffBuf -> t7
    movei t7, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 1
    lsl t1, t6, t0
    adds.l t7, t7, t1
    st.w zero, 0[t7]
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    st.w t7, 0[s10]
    bra .L86
.L89:
    ldu.l t0, 168[sp]
    ldu.w a0, 0[t0]
    movei t0, 65535
    and a0, a0, t0
    ldu.l t0, 160[sp]
    ldu.b a1, 0[t0]
    movei t0, 255
    and a1, a1, t0
    call lr, huffExtend
    ldu.l t1, 176[sp]
    st.w a0, 0[t1]
    ldu.l t0, 176[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t6, 0[s9]
    ldu.b t8, 0[s8]
    movei t0, 255
    and t8, t8, t0
    and s1, t8, t0
    movei t0, 1
    lsl t1, s1, t0
    adds.l t8, t6, t1
    ldu.w t6, 0[t8]
    movei t0, 65535
    and t6, t6, t0
    mulu t7, t6
    getmd P, t6
    and t7, t6, t0
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    # ZAG -> t6
    movei t6, (ZAG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ZAG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t8
    ldu.b t8, 0[t6]
    and t8, t8, t0
    smove t6, t8
    # gCoeffBuf -> t8
    movei t8, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t8, t8, t5
    movei t0, 1
    lsl t1, t6, t0
    adds.l t8, t8, t1
    st.w t7, 0[t8]
    bra .L101
.L90:
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 15
    bne t7, t1, .L129
    bra .L91
.L129:
    bra .L103
.L91:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, 16
    movei t0, 64
    bge t0, t6, .L130
    bra .L92
.L130:
    bra .L93
.L92:
    movei t0, 28
    st.b t0, 0[s0]
    bra .L109
.L93:
    movei t0, 16
    st.w t0, 0[s10]
.L94:
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    bge zero, t7, .L131
    bra .L95
.L131:
    bra .L97
.L95:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s8]
    and t7, t6, t0
    # ZAG -> t6
    movei t6, (ZAG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ZAG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    smove t6, t7
    # gCoeffBuf -> t7
    movei t7, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 1
    lsl t1, t6, t0
    adds.l t7, t7, t1
    st.w zero, 0[t7]
    ldu.w t6, 0[s10]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    st.w t7, 0[s10]
    bra .L94
.L97:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    movei t1, 255
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s8]
    bra .L101
    bra .L103
.L101:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s8]
    bra .L78
.L103:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 64
    bge t7, t1, .L132
    bra .L104
.L132:
    bra .L105
.L104:
    ldu.b t6, 0[s8]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s8]
    and t7, t6, t0
    # ZAG -> t6
    movei t6, (ZAG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (ZAG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    smove t6, t7
    # gCoeffBuf -> t7
    movei t7, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 1
    lsl t1, t6, t0
    adds.l t7, t7, t1
    st.w zero, 0[t7]
    bra .L103
.L105:
    ldu.b a0, 0[s2]
    movei t0, 255
    and a0, a0, t0
    call lr, transformBlock
.L107:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s2]
    bra .L54
.L108:
    st.b zero, 0[s0]
.L109:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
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
    add.l sp, sp, 248
    jump lr
processRestart:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    st.b zero, 48[sp]
    movei t0, 1536
    st.w t0, 44[sp]
.L136:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    bge zero, t7, .L155
    bra .L137
.L155:
    bra .L141
.L137:
    call lr, getChar
    smove t6, a0
    movei t0, 255
    and t7, a0, t0
    movei t1, 255
    bne t7, t1, .L156
    bra .L141
.L156:
    bra .L140
    bra .L141
.L140:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    st.w t7, 0[s1]
    bra .L136
.L141:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    bne t7, zero, .L157
    bra .L142
.L157:
    bra .L144
.L142:
    movei t0, 29
    st.b t0, 0[s0]
    bra .L154
.L144:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    bge zero, t7, .L158
    bra .L145
.L158:
    bra .L149
.L145:
    call lr, getChar
    smove t6, a0
    st.b a0, 0[s2]
    movei t0, 255
    and t7, a0, t0
    movei t1, 255
    beq t7, t1, .L159
    bra .L149
.L159:
    bra .L148
    bra .L149
.L148:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    st.w t7, 0[s1]
    bra .L144
.L149:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    bne t7, zero, .L160
    bra .L150
.L160:
    bra .L151
.L150:
    movei t0, 29
    st.b t0, 0[s0]
    bra .L154
.L151:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gNextRestartNum -> t0
    movei t0, (gNextRestartNum) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gNextRestartNum) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    add.l t6, t8, 208
    beq t7, t6, .L161
    bra .L152
.L161:
    bra .L153
.L152:
    movei t0, 29
    st.b t0, 0[s0]
    bra .L154
.L153:
    # gLastDC -> t1
    movei t1, (gLastDC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gLastDC) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gLastDC + 2 -> t1
    movei t1, (gLastDC + 2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gLastDC + 2) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gLastDC + 4 -> t1
    movei t1, (gLastDC + 4) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gLastDC + 4) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gRestartInterval -> t0
    movei t0, (gRestartInterval) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gRestartInterval) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    # gRestartsLeft -> t1
    movei t1, (gRestartsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gRestartsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.w t6, 0[t1]
    # gNextRestartNum -> t0
    movei t0, (gNextRestartNum) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gNextRestartNum) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, 1
    and t7, t6, 7
    and t6, t7, t0
    # gNextRestartNum -> t1
    movei t1, (gNextRestartNum) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gNextRestartNum) & 0xFFFF
    adds.l t1, t1, t5
    st.w t6, 0[t1]
    movei t0, 8
    # gBitsLeft -> t1
    movei t1, (gBitsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei a0, 8
    call lr, getBits2
    st.l a0, 52[sp]
    movei a0, 8
    call lr, getBits2
    st.l a0, 56[sp]
    st.b zero, 0[s0]
.L154:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 64
    jump lr
huffDecode:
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
    add.l s0, sp, 72
    add.l s1, sp, 76
    add.l s2, sp, 80
    add.l s3, sp, 84
    add.l s4, sp, 88
    add.l s5, sp, 92
    add.l s6, sp, 96
    st.l t6, 76[sp]
    st.l t7, 80[sp]
    st.b zero, 84[sp]
    call lr, getBit
    smove t6, a0
    movei t0, 255
    and t7, a0, t0
    movei t0, 65535
    and t7, t7, t0
    st.w t7, 0[s5]
.L165:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 16
    bne t7, t1, .L173
    bra .L166
.L173:
    bra .L167
.L166:
    st.b zero, 0[s0]
    bra .L172
.L167:
    ldu.l t6, 0[s1]
    add.l t7, t6, 32
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    movei t0, 1
    lsl t1, t8, t0
    adds.l t6, t7, t1
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    st.w t7, 0[s6]
    ldu.w t6, 0[s5]
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s6]
    and t6, t6, t0
    and t8, t6, t0
    blt t8, t7, .L174
    bra .L168
.L174:
    bra .L170
.L168:
    ldu.w t6, 0[s6]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 65535
    beq t7, t1, .L175
    bra .L171
.L175:
    bra .L170
    bra .L171
.L170:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s3]
    ldu.w t6, 0[s5]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    lsl t6, t7, t1
    and t7, t6, t0
    st.w t7, 0[s5]
    call lr, getBit
    movei t0, 255
    and t7, a0, t0
    ldu.w t6, 0[s5]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    or t6, t8, t7
    and t7, t6, t0
    st.w t7, 0[s5]
    bra .L165
.L171:
    ldu.l t6, 0[s1]
    add.l t7, t6, 64
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    adds.l t6, t7, t8
    ldu.b t7, 0[t6]
    and t7, t7, t0
    st.b t7, 0[s4]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s5]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    ldu.l t6, 0[s1]
    smove s1, t6
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and s3, t6, t0
    movei t0, 1
    lsl t1, s3, t0
    adds.l t6, s1, t1
    ldu.w s1, 0[t6]
    movei t0, 65535
    and s1, s1, t0
    and t6, s1, t0
    subs.l s1, t8, t6
    adds.l t6, t7, s1
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[s4]
    ldu.l t6, 0[s2]
    ldu.b t7, 0[s4]
    and t7, t7, t0
    and t8, t7, t0
    smove t1, t8
    adds.l t7, t6, t8
    ldu.b t6, 0[t7]
    and t6, t6, t0
    st.b t6, 0[s0]
.L172:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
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
getBits2:
    add.l sp, sp, -16
    smove t6, a0
    st.b t6, 8[sp]
    movei t0, 255
    and t6, t6, t0
    smove a0, t6
    movei a1, 1
    add.l sp, sp, 16
    jump getBits
    add.l sp, sp, 16
    jump lr
huffExtend:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    smove t6, a0
    smove t7, a1
    add.l s0, sp, 40
    add.l s1, sp, 44
    st.w t6, 40[sp]
    st.b t7, 44[sp]
    movei t0, 65535
    and t6, t6, t0
    and s2, t6, t0
    movei t0, 255
    and a0, t7, t0
    call lr, getExtendTest
    smove t7, a0
    movei t0, 65535
    and t6, a0, t0
    bge s2, t6, .L185
    bra .L182
.L185:
    bra .L183
.L182:
    ldu.w t6, 0[s0]
    movei t0, 65535
    and t6, t6, t0
    smove s2, t6
    ldu.b a0, 0[s1]
    movei t0, 255
    and a0, a0, t0
    call lr, getExtendOffset
    adds.l t7, s2, a0
    smove t6, t7
    bra .L184
.L183:
    ldu.w t6, 0[s0]
    movei t0, 65535
    and t6, t6, t0
    smove t8, t6
.L184:
    movei t0, 65535
    and a0, t6, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 56
    jump lr
transformBlockReduce:
    add.l sp, sp, -88
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    smove t6, a0
    add.l s0, sp, 64
    add.l s1, sp, 68
    add.l s2, sp, 72
    add.l s3, sp, 76
    add.l s4, sp, 80
    add.l s5, sp, 84
    st.b t6, 64[sp]
    # gCoeffBuf -> t0
    movei t0, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    add.l t6, t6, 64
    movei t1, 7
    lsr t7, t6, t1
    add.l t6, t7, 128
    and a0, t6, t0
    call lr, clamp
    st.b a0, 0[s1]
    # gScanType -> t0
    movei t0, (gScanType) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gScanType) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L217
    bra .L216
.L217:
    bra .L189
.L216:
    movei t1, 1
    beq t6, t1, .L219
    bra .L218
.L219:
    bra .L190
.L218:
    movei t1, 3
    beq t6, t1, .L221
    bra .L220
.L221:
    bra .L195
.L220:
    movei t1, 2
    beq t6, t1, .L223
    bra .L222
.L223:
    bra .L201
.L222:
    movei t1, 4
    beq t6, t1, .L225
    bra .L187
.L225:
    bra .L207
    bra .L187
.L189:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L190:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L227
    bra .L226
.L227:
    bra .L191
.L226:
    movei t1, 1
    beq t7, t1, .L229
    bra .L228
.L229:
    bra .L192
.L228:
    movei t1, 2
    beq t7, t1, .L231
    bra .L187
.L231:
    bra .L193
    bra .L187
.L191:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB -> t1
    movei t1, (gMCUBufB) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L192:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 88
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -44
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s2]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 198
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -227
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s3]
    # gMCUBufB -> t0
    movei t0, (gMCUBufB) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    smove t8, a0
    # gMCUBufB -> t1
    movei t1, (gMCUBufB) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    bra .L187
.L193:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 103
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -179
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s4]
    # gMCUBufR -> t0
    movei t0, (gMCUBufR) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 183
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -91
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s5]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    smove t8, a0
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    bra .L187
.L195:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L233
    bra .L232
.L233:
    bra .L196
.L232:
    movei t1, 1
    beq t7, t1, .L235
    bra .L234
.L235:
    bra .L197
.L234:
    movei t1, 2
    beq t7, t1, .L237
    bra .L236
.L237:
    bra .L198
.L236:
    movei t1, 3
    beq t7, t1, .L239
    bra .L187
.L239:
    bra .L199
    bra .L187
.L196:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB -> t1
    movei t1, (gMCUBufB) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L197:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR + 128 -> t1
    movei t1, (gMCUBufR + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG + 128 -> t1
    movei t1, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB + 128 -> t1
    movei t1, (gMCUBufB + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L198:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 88
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -44
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s2]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 128 -> t0
    movei t0, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG + 128 -> t1
    movei t1, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 198
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -227
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s3]
    # gMCUBufB -> t0
    movei t0, (gMCUBufB) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufB -> t1
    movei t1, (gMCUBufB) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufB + 128 -> t0
    movei t0, (gMCUBufB + 128) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB + 128) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    smove t8, a0
    # gMCUBufB + 128 -> t1
    movei t1, (gMCUBufB + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    bra .L187
.L199:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 103
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -179
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s4]
    # gMCUBufR -> t0
    movei t0, (gMCUBufR) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufR + 128 -> t0
    movei t0, (gMCUBufR + 128) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR + 128) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR + 128 -> t1
    movei t1, (gMCUBufR + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 183
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -91
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s5]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 128 -> t0
    movei t0, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    smove t8, a0
    # gMCUBufG + 128 -> t1
    movei t1, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    bra .L187
.L201:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L241
    bra .L240
.L241:
    bra .L202
.L240:
    movei t1, 1
    beq t7, t1, .L243
    bra .L242
.L243:
    bra .L203
.L242:
    movei t1, 2
    beq t7, t1, .L245
    bra .L244
.L245:
    bra .L204
.L244:
    movei t1, 3
    beq t7, t1, .L247
    bra .L187
.L247:
    bra .L205
    bra .L187
.L202:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB -> t1
    movei t1, (gMCUBufB) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L203:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR + 64 -> t1
    movei t1, (gMCUBufR + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG + 64 -> t1
    movei t1, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB + 64 -> t1
    movei t1, (gMCUBufB + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L204:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 88
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -44
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s2]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 64 -> t0
    movei t0, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG + 64 -> t1
    movei t1, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 198
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -227
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s3]
    # gMCUBufB -> t0
    movei t0, (gMCUBufB) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufB -> t1
    movei t1, (gMCUBufB) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufB + 64 -> t0
    movei t0, (gMCUBufB + 64) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB + 64) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    smove t8, a0
    # gMCUBufB + 64 -> t1
    movei t1, (gMCUBufB + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    bra .L187
.L205:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 103
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -179
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s4]
    # gMCUBufR -> t0
    movei t0, (gMCUBufR) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufR + 64 -> t0
    movei t0, (gMCUBufR + 64) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR + 64) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR + 64 -> t1
    movei t1, (gMCUBufR + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 183
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -91
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s5]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 64 -> t0
    movei t0, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    smove t8, a0
    # gMCUBufG + 64 -> t1
    movei t1, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    bra .L187
.L207:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L249
    bra .L248
.L249:
    bra .L208
.L248:
    movei t1, 1
    beq t7, t1, .L251
    bra .L250
.L251:
    bra .L209
.L250:
    movei t1, 2
    beq t7, t1, .L253
    bra .L252
.L253:
    bra .L210
.L252:
    movei t1, 3
    beq t7, t1, .L255
    bra .L254
.L255:
    bra .L211
.L254:
    movei t1, 4
    beq t7, t1, .L257
    bra .L256
.L257:
    bra .L212
.L256:
    movei t1, 5
    beq t7, t1, .L259
    bra .L187
.L259:
    bra .L213
    bra .L187
.L208:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB -> t1
    movei t1, (gMCUBufB) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L209:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR + 64 -> t1
    movei t1, (gMCUBufR + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG + 64 -> t1
    movei t1, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB + 64 -> t1
    movei t1, (gMCUBufB + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L210:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR + 128 -> t1
    movei t1, (gMCUBufR + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG + 128 -> t1
    movei t1, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB + 128 -> t1
    movei t1, (gMCUBufB + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L211:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    # gMCUBufR + 192 -> t1
    movei t1, (gMCUBufR + 192) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 192) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufG + 192 -> t1
    movei t1, (gMCUBufG + 192) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 192) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    # gMCUBufB + 192 -> t1
    movei t1, (gMCUBufB + 192) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 192) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L187
.L212:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 88
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -44
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s2]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 64 -> t0
    movei t0, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG + 64 -> t1
    movei t1, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 128 -> t0
    movei t0, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG + 128 -> t1
    movei t1, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 192 -> t0
    movei t0, (gMCUBufG + 192) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 192) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s2]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG + 192 -> t1
    movei t1, (gMCUBufG + 192) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 192) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 198
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -227
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s3]
    # gMCUBufB -> t0
    movei t0, (gMCUBufB) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufB -> t1
    movei t1, (gMCUBufB) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufB + 64 -> t0
    movei t0, (gMCUBufB + 64) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB + 64) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufB + 64 -> t1
    movei t1, (gMCUBufB + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufB + 128 -> t0
    movei t0, (gMCUBufB + 128) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB + 128) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufB + 128 -> t1
    movei t1, (gMCUBufB + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufB + 192 -> t0
    movei t0, (gMCUBufB + 192) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB + 192) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s3]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    smove t8, a0
    # gMCUBufB + 192 -> t1
    movei t1, (gMCUBufB + 192) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufB + 192) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    bra .L187
.L213:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 103
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -179
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s4]
    # gMCUBufR -> t0
    movei t0, (gMCUBufR) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR -> t1
    movei t1, (gMCUBufR) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufR + 64 -> t0
    movei t0, (gMCUBufR + 64) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR + 64) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR + 64 -> t1
    movei t1, (gMCUBufR + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufR + 128 -> t0
    movei t0, (gMCUBufR + 128) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR + 128) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR + 128 -> t1
    movei t1, (gMCUBufR + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufR + 192 -> t0
    movei t0, (gMCUBufR + 192) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR + 192) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s4]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    # gMCUBufR + 192 -> t1
    movei t1, (gMCUBufR + 192) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufR + 192) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 183
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -91
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s5]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG -> t1
    movei t1, (gMCUBufG) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 64 -> t0
    movei t0, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG + 64 -> t1
    movei t1, (gMCUBufG + 64) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 64) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 128 -> t0
    movei t0, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    # gMCUBufG + 128 -> t1
    movei t1, (gMCUBufG + 128) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 128) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
    # gMCUBufG + 192 -> t0
    movei t0, (gMCUBufG + 192) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG + 192) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b a0, 0[t0]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    smove t8, a0
    # gMCUBufG + 192 -> t1
    movei t1, (gMCUBufG + 192) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUBufG + 192) & 0xFFFF
    adds.l t1, t1, t5
    st.b a0, 0[t1]
.L187:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    add.l sp, sp, 88
    jump lr
transformBlock:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 24
    st.b t6, 24[sp]
    call lr, idctRows
    call lr, idctCols
    # gScanType -> t0
    movei t0, (gScanType) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gScanType) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L291
    bra .L290
.L291:
    bra .L263
.L290:
    movei t1, 1
    beq t6, t1, .L293
    bra .L292
.L293:
    bra .L264
.L292:
    movei t1, 3
    beq t6, t1, .L295
    bra .L294
.L295:
    bra .L269
.L294:
    movei t1, 2
    beq t6, t1, .L297
    bra .L296
.L297:
    bra .L275
.L296:
    movei t1, 4
    beq t6, t1, .L299
    bra .L261
.L299:
    bra .L281
    bra .L261
.L263:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L264:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L301
    bra .L300
.L301:
    bra .L265
.L300:
    movei t1, 1
    beq t7, t1, .L303
    bra .L302
.L303:
    bra .L266
.L302:
    movei t1, 2
    beq t7, t1, .L305
    bra .L261
.L305:
    bra .L267
    bra .L261
.L265:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L266:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump convertCb
    bra .L261
.L267:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump convertCr
    bra .L261
.L269:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L307
    bra .L306
.L307:
    bra .L270
.L306:
    movei t1, 1
    beq t7, t1, .L309
    bra .L308
.L309:
    bra .L271
.L308:
    movei t1, 2
    beq t7, t1, .L311
    bra .L310
.L311:
    bra .L272
.L310:
    movei t1, 3
    beq t7, t1, .L313
    bra .L261
.L313:
    bra .L273
    bra .L261
.L270:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L271:
    movei a0, 128
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L272:
    movei a0, 0
    movei a1, 0
    call lr, upsampleCbV
    movei a0, 32
    movei a1, 128
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump upsampleCbV
    bra .L261
.L273:
    movei a0, 0
    movei a1, 0
    call lr, upsampleCrV
    movei a0, 32
    movei a1, 128
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump upsampleCrV
    bra .L261
.L275:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L315
    bra .L314
.L315:
    bra .L276
.L314:
    movei t1, 1
    beq t7, t1, .L317
    bra .L316
.L317:
    bra .L277
.L316:
    movei t1, 2
    beq t7, t1, .L319
    bra .L318
.L319:
    bra .L278
.L318:
    movei t1, 3
    beq t7, t1, .L321
    bra .L261
.L321:
    bra .L279
    bra .L261
.L276:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L277:
    movei a0, 64
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L278:
    movei a0, 0
    movei a1, 0
    call lr, upsampleCbH
    movei a0, 4
    movei a1, 64
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump upsampleCbH
    bra .L261
.L279:
    movei a0, 0
    movei a1, 0
    call lr, upsampleCrH
    movei a0, 4
    movei a1, 64
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump upsampleCrH
    bra .L261
.L281:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L323
    bra .L322
.L323:
    bra .L282
.L322:
    movei t1, 1
    beq t7, t1, .L325
    bra .L324
.L325:
    bra .L283
.L324:
    movei t1, 2
    beq t7, t1, .L327
    bra .L326
.L327:
    bra .L284
.L326:
    movei t1, 3
    beq t7, t1, .L329
    bra .L328
.L329:
    bra .L285
.L328:
    movei t1, 4
    beq t7, t1, .L331
    bra .L330
.L331:
    bra .L286
.L330:
    movei t1, 5
    beq t7, t1, .L333
    bra .L261
.L333:
    bra .L287
    bra .L261
.L282:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L283:
    movei a0, 64
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L284:
    movei a0, 128
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L285:
    movei a0, 192
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump copyY
    bra .L261
.L286:
    movei a0, 0
    movei a1, 0
    call lr, upsampleCb
    movei a0, 4
    movei a1, 64
    call lr, upsampleCb
    movei a0, 32
    movei a1, 128
    call lr, upsampleCb
    movei a0, 36
    movei a1, 192
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump upsampleCb
    bra .L261
.L287:
    movei a0, 0
    movei a1, 0
    call lr, upsampleCr
    movei a0, 4
    movei a1, 64
    call lr, upsampleCr
    movei a0, 32
    movei a1, 128
    call lr, upsampleCr
    movei a0, 36
    movei a1, 192
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump upsampleCr
.L261:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
idctRows:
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
    add.l t0, sp, 244
    st.l t0, 248[sp]
    add.l t0, sp, 252
    st.l t0, 256[sp]
    add.l t0, sp, 260
    st.l t0, 264[sp]
    add.l t0, sp, 268
    st.l t0, 272[sp]
    add.l t0, sp, 276
    st.l t0, 280[sp]
    add.l t0, sp, 284
    st.l t0, 288[sp]
    add.l t0, sp, 292
    st.l t0, 296[sp]
    add.l t0, sp, 300
    st.l t0, 304[sp]
    add.l t0, sp, 308
    st.l t0, 312[sp]
    # gCoeffBuf -> t0
    movei t0, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 108[sp]
    st.b zero, 104[sp]
.L337:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    bge t7, t1, .L344
    bra .L338
.L344:
    bra .L335
.L338:
    ldu.l t6, 0[s1]
    ldu.w t6, 2[t6]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t6, 0[s1]
    ldu.w t6, 4[t6]
    and t6, t6, t0
    or t6, t7, t6
    ldu.l t7, 0[s1]
    ldu.w t7, 6[t7]
    and t7, t7, t0
    or t7, t6, t7
    ldu.l t6, 0[s1]
    ldu.w t6, 8[t6]
    and t6, t6, t0
    or t6, t7, t6
    ldu.l t7, 0[s1]
    ldu.w t7, 10[t7]
    and t7, t7, t0
    or t7, t6, t7
    ldu.l t6, 0[s1]
    ldu.w t6, 12[t6]
    and t6, t6, t0
    or t6, t7, t6
    ldu.l t7, 0[s1]
    ldu.w t7, 14[t7]
    and t7, t7, t0
    smove t8, t7
    or t7, t6, t7
    bne t7, zero, .L345
    bra .L339
.L345:
    bra .L340
.L339:
    ldu.l t6, 0[s1]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    st.w t7, 0[s2]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 2[t7]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 4[t7]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 6[t7]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 8[t7]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 10[t7]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 12[t7]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    add.l t8, t7, 14
    st.w t6, 14[t7]
    bra .L341
.L340:
    ldu.l t6, 0[s1]
    ldu.w t6, 10[t6]
    movei t0, 65535
    and t6, t6, t0
    st.w t6, 0[s3]
    ldu.l t6, 0[s1]
    ldu.w t6, 6[t6]
    and t6, t6, t0
    st.w t6, 0[s4]
    ldu.w t6, 0[s3]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s4]
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 0[s5]
    ldu.w t6, 0[s3]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s4]
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 0[s6]
    ldu.l t6, 0[s1]
    ldu.w t6, 2[t6]
    and t6, t6, t0
    st.w t6, 0[s7]
    ldu.l t6, 0[s1]
    ldu.w t6, 14[t6]
    and t6, t6, t0
    st.w t6, 0[s8]
    ldu.w t6, 0[s7]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s8]
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 0[s9]
    ldu.w t6, 0[s7]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s8]
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 0[s10]
    ldu.w t6, 0[s5]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s10]
    and t6, t6, t0
    subs.l t6, t7, t6
    and a0, t6, t0
    call lr, imul_b5
    ldu.l t1, 152[sp]
    st.w a0, 0[t1]
    ldu.w a0, 0[s10]
    movei t0, 65535
    and a0, a0, t0
    call lr, imul_b4
    ldu.l t0, 152[sp]
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    subs.l t7, a0, t7
    and t6, t7, t0
    ldu.l t1, 160[sp]
    st.w t6, 0[t1]
    ldu.l t0, 152[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t2, t6
    st.l t6, 316[sp]
    ldu.w a0, 0[s5]
    and a0, a0, t0
    call lr, imul_b2
    ldu.l t0, 316[sp]
    subs.l t7, t0, a0
    movei t0, 65535
    and t6, t7, t0
    ldu.l t1, 168[sp]
    st.w t6, 0[t1]
    ldu.w t6, 0[s9]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s6]
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 176[sp]
    st.w t7, 0[t1]
    ldu.w t6, 0[s9]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s6]
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 184[sp]
    st.w t7, 0[t1]
    ldu.l t0, 160[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 184[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 192[sp]
    st.w t7, 0[t1]
    ldu.l t0, 176[sp]
    ldu.w a0, 0[t0]
    movei t0, 65535
    and a0, a0, t0
    call lr, imul_b1_b3
    ldu.l t0, 192[sp]
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    subs.l t7, a0, t7
    and t6, t7, t0
    ldu.l t1, 200[sp]
    st.w t6, 0[t1]
    ldu.l t0, 200[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 168[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 208[sp]
    st.w t7, 0[t1]
    ldu.l t6, 0[s1]
    ldu.w t6, 0[t6]
    and t6, t6, t0
    ldu.l t1, 216[sp]
    st.w t6, 0[t1]
    ldu.l t6, 0[s1]
    ldu.w t6, 8[t6]
    and t6, t6, t0
    ldu.l t1, 224[sp]
    st.w t6, 0[t1]
    ldu.l t0, 216[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 224[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 232[sp]
    st.w t7, 0[t1]
    ldu.l t0, 216[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 224[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 240[sp]
    st.w t7, 0[t1]
    ldu.l t6, 0[s1]
    ldu.w t6, 4[t6]
    and t6, t6, t0
    ldu.l t1, 248[sp]
    st.w t6, 0[t1]
    ldu.l t6, 0[s1]
    ldu.w t6, 12[t6]
    and t6, t6, t0
    ldu.l t1, 256[sp]
    st.w t6, 0[t1]
    ldu.l t0, 248[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 256[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 264[sp]
    st.w t7, 0[t1]
    ldu.l t0, 248[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 256[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 272[sp]
    st.w t7, 0[t1]
    ldu.l t0, 264[sp]
    ldu.w a0, 0[t0]
    movei t0, 65535
    and a0, a0, t0
    call lr, imul_b1_b3
    ldu.l t0, 272[sp]
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    subs.l t7, a0, t7
    and t6, t7, t0
    ldu.l t1, 280[sp]
    st.w t6, 0[t1]
    ldu.l t0, 232[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 272[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 288[sp]
    st.w t7, 0[t1]
    ldu.l t0, 232[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 272[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 296[sp]
    st.w t7, 0[t1]
    ldu.l t0, 240[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 280[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 304[sp]
    st.w t7, 0[t1]
    ldu.l t0, 240[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 280[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 312[sp]
    st.w t7, 0[t1]
    ldu.l t0, 288[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 184[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t6, 0[s1]
    st.w t7, 0[t6]
    ldu.l t0, 304[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 192[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t6, 0[s1]
    st.w t7, 2[t6]
    ldu.l t0, 312[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 200[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t6, 0[s1]
    st.w t7, 4[t6]
    ldu.l t0, 296[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 208[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t6, 0[s1]
    st.w t7, 6[t6]
    ldu.l t0, 296[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 208[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t6, 0[s1]
    st.w t7, 8[t6]
    ldu.l t0, 312[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 200[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t6, 0[s1]
    st.w t7, 10[t6]
    ldu.l t0, 304[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 192[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t6, 0[s1]
    st.w t7, 12[t6]
    ldu.l t0, 288[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 184[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t6, 0[s1]
    add.l t8, t6, 14
    st.w t7, 14[t6]
.L341:
    ldu.l t6, 0[s1]
    add.l t7, t6, 16
    st.l t7, 0[s1]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s0]
    bra .L337
.L335:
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
idctCols:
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
    add.l t0, sp, 244
    st.l t0, 248[sp]
    add.l t0, sp, 252
    st.l t0, 256[sp]
    add.l t0, sp, 260
    st.l t0, 264[sp]
    add.l t0, sp, 268
    st.l t0, 272[sp]
    add.l t0, sp, 276
    st.l t0, 280[sp]
    add.l t0, sp, 284
    st.l t0, 288[sp]
    add.l t0, sp, 292
    st.l t0, 296[sp]
    add.l t0, sp, 300
    st.l t0, 304[sp]
    add.l t0, sp, 308
    st.l t0, 312[sp]
    # gCoeffBuf -> t0
    movei t0, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 108[sp]
    st.b zero, 104[sp]
.L349:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    bge t7, t1, .L356
    bra .L350
.L356:
    bra .L347
.L350:
    ldu.l t6, 0[s1]
    ldu.w t6, 16[t6]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t6, 0[s1]
    ldu.w t6, 32[t6]
    and t6, t6, t0
    or t6, t7, t6
    ldu.l t7, 0[s1]
    ldu.w t7, 48[t7]
    and t7, t7, t0
    or t7, t6, t7
    ldu.l t6, 0[s1]
    ldu.w t6, 64[t6]
    and t6, t6, t0
    or t6, t7, t6
    ldu.l t7, 0[s1]
    ldu.w t7, 80[t7]
    and t7, t7, t0
    or t7, t6, t7
    ldu.l t6, 0[s1]
    ldu.w t6, 96[t6]
    and t6, t6, t0
    or t6, t7, t6
    ldu.l t7, 0[s1]
    ldu.w t7, 112[t7]
    and t7, t7, t0
    smove t8, t7
    or t7, t6, t7
    bne t7, zero, .L357
    bra .L351
.L357:
    bra .L352
.L351:
    ldu.l t6, 0[s1]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    add.l t7, t7, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 65535
    and t7, t7, t0
    ldu.l t6, 0[s1]
    st.w t7, 0[t6]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 65535
    and t7, t7, t0
    ldu.l t6, 0[s1]
    st.w t7, 16[t6]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 65535
    and t7, t7, t0
    ldu.l t6, 0[s1]
    st.w t7, 32[t6]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 65535
    and t7, t7, t0
    ldu.l t6, 0[s1]
    st.w t7, 48[t6]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 65535
    and t7, t7, t0
    ldu.l t6, 0[s1]
    st.w t7, 64[t6]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 65535
    and t7, t7, t0
    ldu.l t6, 0[s1]
    st.w t7, 80[t6]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 65535
    and t7, t7, t0
    ldu.l t6, 0[s1]
    st.w t7, 96[t6]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 65535
    and t7, t7, t0
    ldu.l t6, 0[s1]
    add.l t8, t6, 112
    st.w t7, 112[t6]
    bra .L353
.L352:
    ldu.l t6, 0[s1]
    ldu.w t6, 80[t6]
    movei t0, 65535
    and t6, t6, t0
    st.w t6, 0[s3]
    ldu.l t6, 0[s1]
    ldu.w t6, 48[t6]
    and t6, t6, t0
    st.w t6, 0[s4]
    ldu.w t6, 0[s3]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s4]
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 0[s5]
    ldu.w t6, 0[s3]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s4]
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 0[s6]
    ldu.l t6, 0[s1]
    ldu.w t6, 16[t6]
    and t6, t6, t0
    st.w t6, 0[s7]
    ldu.l t6, 0[s1]
    ldu.w t6, 112[t6]
    and t6, t6, t0
    st.w t6, 0[s8]
    ldu.w t6, 0[s7]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s8]
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 0[s9]
    ldu.w t6, 0[s7]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s8]
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 0[s10]
    ldu.w t6, 0[s5]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s10]
    and t6, t6, t0
    subs.l t6, t7, t6
    and a0, t6, t0
    call lr, imul_b5
    ldu.l t1, 152[sp]
    st.w a0, 0[t1]
    ldu.w a0, 0[s10]
    movei t0, 65535
    and a0, a0, t0
    call lr, imul_b4
    ldu.l t0, 152[sp]
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    subs.l t7, a0, t7
    and t6, t7, t0
    ldu.l t1, 160[sp]
    st.w t6, 0[t1]
    ldu.l t0, 152[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t2, t6
    st.l t6, 316[sp]
    ldu.w a0, 0[s5]
    and a0, a0, t0
    call lr, imul_b2
    ldu.l t0, 316[sp]
    subs.l t7, t0, a0
    movei t0, 65535
    and t6, t7, t0
    ldu.l t1, 168[sp]
    st.w t6, 0[t1]
    ldu.w t6, 0[s9]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s6]
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 176[sp]
    st.w t7, 0[t1]
    ldu.w t6, 0[s9]
    and t6, t6, t0
    smove t7, t6
    ldu.w t6, 0[s6]
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 184[sp]
    st.w t7, 0[t1]
    ldu.l t0, 160[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 184[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 192[sp]
    st.w t7, 0[t1]
    ldu.l t0, 176[sp]
    ldu.w a0, 0[t0]
    movei t0, 65535
    and a0, a0, t0
    call lr, imul_b1_b3
    ldu.l t0, 192[sp]
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    subs.l t7, a0, t7
    and t6, t7, t0
    ldu.l t1, 200[sp]
    st.w t6, 0[t1]
    ldu.l t0, 200[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 168[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 208[sp]
    st.w t7, 0[t1]
    ldu.l t6, 0[s1]
    ldu.w t6, 0[t6]
    and t6, t6, t0
    ldu.l t1, 216[sp]
    st.w t6, 0[t1]
    ldu.l t6, 0[s1]
    ldu.w t6, 64[t6]
    and t6, t6, t0
    ldu.l t1, 224[sp]
    st.w t6, 0[t1]
    ldu.l t0, 216[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 224[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 232[sp]
    st.w t7, 0[t1]
    ldu.l t0, 216[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 224[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 240[sp]
    st.w t7, 0[t1]
    ldu.l t6, 0[s1]
    ldu.w t6, 32[t6]
    and t6, t6, t0
    ldu.l t1, 248[sp]
    st.w t6, 0[t1]
    ldu.l t6, 0[s1]
    ldu.w t6, 96[t6]
    and t6, t6, t0
    ldu.l t1, 256[sp]
    st.w t6, 0[t1]
    ldu.l t0, 248[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 256[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 264[sp]
    st.w t7, 0[t1]
    ldu.l t0, 248[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 256[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 272[sp]
    st.w t7, 0[t1]
    ldu.l t0, 264[sp]
    ldu.w a0, 0[t0]
    movei t0, 65535
    and a0, a0, t0
    call lr, imul_b1_b3
    ldu.l t0, 272[sp]
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    subs.l t7, a0, t7
    and t6, t7, t0
    ldu.l t1, 280[sp]
    st.w t6, 0[t1]
    ldu.l t0, 232[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 272[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 288[sp]
    st.w t7, 0[t1]
    ldu.l t0, 232[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 272[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 296[sp]
    st.w t7, 0[t1]
    ldu.l t0, 240[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 280[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 304[sp]
    st.w t7, 0[t1]
    ldu.l t0, 240[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 280[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    and t7, t6, t0
    ldu.l t1, 312[sp]
    st.w t7, 0[t1]
    ldu.l t0, 288[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 184[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    add.l t7, t6, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    movei t0, 255
    and t6, a0, t0
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 0[t7]
    ldu.l t0, 304[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 192[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    add.l t7, t6, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    movei t0, 255
    and t6, a0, t0
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 16[t7]
    ldu.l t0, 312[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 200[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    add.l t7, t6, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    movei t0, 255
    and t6, a0, t0
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 32[t7]
    ldu.l t0, 296[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 208[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    add.l t7, t6, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    movei t0, 255
    and t6, a0, t0
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 48[t7]
    ldu.l t0, 296[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 208[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    adds.l t6, t7, t6
    add.l t7, t6, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    movei t0, 255
    and t6, a0, t0
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 64[t7]
    ldu.l t0, 312[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 200[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    add.l t7, t6, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    movei t0, 255
    and t6, a0, t0
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 80[t7]
    ldu.l t0, 304[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 192[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    add.l t7, t6, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    movei t0, 255
    and t6, a0, t0
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.w t6, 96[t7]
    ldu.l t0, 288[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    ldu.l t0, 184[sp]
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    subs.l t6, t7, t6
    add.l t7, t6, 64
    movei t1, 7
    lsr t6, t7, t1
    add.l t7, t6, 128
    and a0, t7, t0
    call lr, clamp
    movei t0, 255
    and t6, a0, t0
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s1]
    add.l t8, t7, 112
    st.w t6, 112[t7]
.L353:
    ldu.l t6, 0[s1]
    add.l t7, t6, 2
    st.l t7, 0[s1]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s0]
    bra .L349
.L347:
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
copyY:
    add.l sp, sp, -88
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    smove t6, a0
    add.l t8, sp, 60
    add.l s0, sp, 64
    add.l s1, sp, 68
    add.l s2, sp, 72
    add.l s3, sp, 76
    add.l s4, sp, 80
    st.b t6, 56[sp]
    movei t0, 255
    and t6, t6, t0
    and s5, t6, t0
    # gMCUBufR -> t6
    movei t6, (gMCUBufR) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, s5
    st.l t6, 64[sp]
    ldu.b t6, 56[sp]
    and t6, t6, t0
    and s5, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, s5
    st.l t6, 68[sp]
    ldu.b t6, 56[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufB -> t6
    movei t6, (gMCUBufB) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 72[sp]
    # gCoeffBuf -> t0
    movei t0, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 76[sp]
    movei t0, 64
    st.b t0, 60[sp]
.L361:
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    bge zero, t7, .L365
    bra .L362
.L365:
    bra .L359
.L362:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s4]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    ldu.l t7, 0[s0]
    add.l s5, t7, 1
    st.l s5, 0[s0]
    st.b t6, 0[t7]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    ldu.l t7, 0[s1]
    add.l s5, t7, 1
    st.l s5, 0[s1]
    st.b t6, 0[t7]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    ldu.l t7, 0[s2]
    add.l s5, t7, 1
    st.l s5, 0[s2]
    st.b t6, 0[t7]
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    movei t1, 255
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[t8]
    bra .L361
.L359:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    add.l sp, sp, 88
    jump lr
convertCb:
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
    add.l s0, sp, 76
    add.l s1, sp, 80
    add.l s2, sp, 84
    add.l s3, sp, 88
    add.l s4, sp, 92
    add.l s5, sp, 96
    add.l s6, sp, 100
    st.b t6, 72[sp]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t8
    st.l t6, 80[sp]
    ldu.b t6, 72[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufB -> t6
    movei t6, (gMCUBufB) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 84[sp]
    # gCoeffBuf -> t0
    movei t0, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 88[sp]
    movei t0, 64
    st.b t0, 76[sp]
.L369:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    bge zero, t7, .L373
    bra .L370
.L373:
    bra .L367
.L370:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s4]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 88
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -44
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s5]
    ldu.l t6, 0[s1]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s1]
    st.b a0, 0[t6]
    ldu.l t6, 0[s1]
    add.l t7, t6, 1
    st.l t7, 0[s1]
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 198
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -227
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s6]
    ldu.l t6, 0[s2]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s6]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    smove t8, a0
    ldu.l t6, 0[s2]
    st.b a0, 0[t6]
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 255
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s0]
    bra .L369
.L367:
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
convertCr:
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
    add.l s0, sp, 76
    add.l s1, sp, 80
    add.l s2, sp, 84
    add.l s3, sp, 88
    add.l s4, sp, 92
    add.l s5, sp, 96
    add.l s6, sp, 100
    st.b t6, 72[sp]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    # gMCUBufR -> t6
    movei t6, (gMCUBufR) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t8
    st.l t6, 80[sp]
    ldu.b t6, 72[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 84[sp]
    # gCoeffBuf -> t0
    movei t0, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 88[sp]
    movei t0, 64
    st.b t0, 76[sp]
.L377:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    bge zero, t7, .L381
    bra .L378
.L381:
    bra .L375
.L378:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s4]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 103
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -179
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s5]
    ldu.l t6, 0[s1]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s5]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s1]
    st.b a0, 0[t6]
    ldu.l t6, 0[s1]
    add.l t7, t6, 1
    st.l t7, 0[s1]
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 183
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -91
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s6]
    ldu.l t6, 0[s2]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s6]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    smove t8, a0
    ldu.l t6, 0[s2]
    st.b a0, 0[t6]
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 255
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s0]
    bra .L377
.L375:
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
upsampleCbV:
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
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 88
    add.l s0, sp, 92
    add.l s1, sp, 96
    add.l s2, sp, 100
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    st.b t6, 88[sp]
    st.b t7, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCoeffBuf -> t6
    movei t6, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 1
    lsl t1, t7, t0
    adds.l t6, t6, t1
    st.l t6, 104[sp]
    ldu.b t6, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    st.l t6, 108[sp]
    ldu.b t6, 92[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufB -> t6
    movei t6, (gMCUBufB) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 112[sp]
    st.b zero, 100[sp]
.L385:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    bge t7, t1, .L393
    bra .L386
.L393:
    bra .L383
.L386:
    st.b zero, 0[s1]
.L387:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    bge t7, t1, .L394
    bra .L388
.L394:
    bra .L390
.L388:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 88
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -44
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s7]
    ldu.l t6, 0[s4]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 0[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 8[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 8[t6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 198
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -227
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s8]
    ldu.l t6, 0[s5]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 0[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 8[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    smove t8, a0
    ldu.l t6, 0[s5]
    st.b a0, 8[t6]
    ldu.l t6, 0[s4]
    add.l t7, t6, 1
    st.l t7, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, 1
    st.l t7, 0[s5]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    bra .L387
.L390:
    ldu.l t6, 0[s4]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s5]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s2]
    bra .L385
.L383:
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
    add.l sp, sp, 128
    jump lr
upsampleCrV:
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
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 88
    add.l s0, sp, 92
    add.l s1, sp, 96
    add.l s2, sp, 100
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    st.b t6, 88[sp]
    st.b t7, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCoeffBuf -> t6
    movei t6, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 1
    lsl t1, t7, t0
    adds.l t6, t6, t1
    st.l t6, 104[sp]
    ldu.b t6, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufR -> t6
    movei t6, (gMCUBufR) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    st.l t6, 108[sp]
    ldu.b t6, 92[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 112[sp]
    st.b zero, 100[sp]
.L398:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    bge t7, t1, .L406
    bra .L399
.L406:
    bra .L396
.L399:
    st.b zero, 0[s1]
.L400:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    bge t7, t1, .L407
    bra .L401
.L407:
    bra .L403
.L401:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 103
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -179
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s7]
    ldu.l t6, 0[s4]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 0[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 8[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 8[t6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 183
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -91
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s8]
    ldu.l t6, 0[s5]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 0[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 8[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    smove t8, a0
    ldu.l t6, 0[s5]
    st.b a0, 8[t6]
    ldu.l t6, 0[s4]
    add.l t7, t6, 1
    st.l t7, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, 1
    st.l t7, 0[s5]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    bra .L400
.L403:
    ldu.l t6, 0[s4]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s5]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s2]
    bra .L398
.L396:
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
    add.l sp, sp, 128
    jump lr
upsampleCbH:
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
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 88
    add.l s0, sp, 92
    add.l s1, sp, 96
    add.l s2, sp, 100
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    st.b t6, 88[sp]
    st.b t7, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCoeffBuf -> t6
    movei t6, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 1
    lsl t1, t7, t0
    adds.l t6, t6, t1
    st.l t6, 104[sp]
    ldu.b t6, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    st.l t6, 108[sp]
    ldu.b t6, 92[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufB -> t6
    movei t6, (gMCUBufB) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 112[sp]
    st.b zero, 100[sp]
.L411:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    bge t7, t1, .L419
    bra .L412
.L419:
    bra .L409
.L412:
    st.b zero, 0[s1]
.L413:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    bge t7, t1, .L420
    bra .L414
.L420:
    bra .L416
.L414:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 88
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -44
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s7]
    ldu.l t6, 0[s4]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 0[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 1[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 1[t6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 198
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -227
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s8]
    ldu.l t6, 0[s5]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 0[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 1[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    smove t8, a0
    ldu.l t6, 0[s5]
    st.b a0, 1[t6]
    ldu.l t6, 0[s4]
    add.l t7, t6, 2
    st.l t7, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, 2
    st.l t7, 0[s5]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    bra .L413
.L416:
    ldu.l t6, 0[s3]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s3]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s2]
    bra .L411
.L409:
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
    add.l sp, sp, 128
    jump lr
upsampleCrH:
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
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 88
    add.l s0, sp, 92
    add.l s1, sp, 96
    add.l s2, sp, 100
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    st.b t6, 88[sp]
    st.b t7, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCoeffBuf -> t6
    movei t6, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 1
    lsl t1, t7, t0
    adds.l t6, t6, t1
    st.l t6, 104[sp]
    ldu.b t6, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufR -> t6
    movei t6, (gMCUBufR) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    st.l t6, 108[sp]
    ldu.b t6, 92[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 112[sp]
    st.b zero, 100[sp]
.L424:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    bge t7, t1, .L432
    bra .L425
.L432:
    bra .L422
.L425:
    st.b zero, 0[s1]
.L426:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    bge t7, t1, .L433
    bra .L427
.L433:
    bra .L429
.L427:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 103
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -179
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s7]
    ldu.l t6, 0[s4]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 0[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 1[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 1[t6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 183
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -91
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s8]
    ldu.l t6, 0[s5]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 0[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 1[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    smove t8, a0
    ldu.l t6, 0[s5]
    st.b a0, 1[t6]
    ldu.l t6, 0[s4]
    add.l t7, t6, 2
    st.l t7, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, 2
    st.l t7, 0[s5]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    bra .L426
.L429:
    ldu.l t6, 0[s3]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s3]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s2]
    bra .L424
.L422:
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
    add.l sp, sp, 128
    jump lr
upsampleCb:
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
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 88
    add.l s0, sp, 92
    add.l s1, sp, 96
    add.l s2, sp, 100
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    st.b t6, 88[sp]
    st.b t7, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCoeffBuf -> t6
    movei t6, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 1
    lsl t1, t7, t0
    adds.l t6, t6, t1
    st.l t6, 104[sp]
    ldu.b t6, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    st.l t6, 108[sp]
    ldu.b t6, 92[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufB -> t6
    movei t6, (gMCUBufB) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 112[sp]
    st.b zero, 100[sp]
.L437:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    bge t7, t1, .L445
    bra .L438
.L445:
    bra .L435
.L438:
    st.b zero, 0[s1]
.L439:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    bge t7, t1, .L446
    bra .L440
.L446:
    bra .L442
.L440:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 88
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -44
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s7]
    ldu.l t6, 0[s4]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 0[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 1[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 1[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 8[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 8[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 9[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 9[t6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 198
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -227
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s8]
    ldu.l t6, 0[s5]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 0[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 1[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 1[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 8[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 8[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 9[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    smove t8, a0
    ldu.l t6, 0[s5]
    st.b a0, 9[t6]
    ldu.l t6, 0[s4]
    add.l t7, t6, 2
    st.l t7, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, 2
    st.l t7, 0[s5]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    bra .L439
.L442:
    ldu.l t6, 0[s3]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s3]
    ldu.l t6, 0[s4]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s5]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s2]
    bra .L437
.L435:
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
    add.l sp, sp, 128
    jump lr
upsampleCr:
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
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 88
    add.l s0, sp, 92
    add.l s1, sp, 96
    add.l s2, sp, 100
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 112
    add.l s6, sp, 116
    add.l s7, sp, 120
    add.l s8, sp, 124
    st.b t6, 88[sp]
    st.b t7, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCoeffBuf -> t6
    movei t6, (gCoeffBuf) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCoeffBuf) & 0xFFFF
    adds.l t6, t6, t5
    movei t0, 1
    lsl t1, t7, t0
    adds.l t6, t6, t1
    st.l t6, 104[sp]
    ldu.b t6, 92[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufR -> t6
    movei t6, (gMCUBufR) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    st.l t6, 108[sp]
    ldu.b t6, 92[sp]
    and t6, t6, t0
    and t7, t6, t0
    # gMCUBufG -> t6
    movei t6, (gMCUBufG) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    st.l t6, 112[sp]
    st.b zero, 100[sp]
.L450:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    bge t7, t1, .L458
    bra .L451
.L458:
    bra .L448
.L451:
    st.b zero, 0[s1]
.L452:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    bge t7, t1, .L459
    bra .L453
.L459:
    bra .L455
.L453:
    ldu.l t6, 0[s3]
    add.l t7, t6, 2
    st.l t7, 0[s3]
    ldu.w t7, 0[t6]
    movei t0, 65535
    and t7, t7, t0
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s6]
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s6]
    and t6, t6, t0
    and t8, t6, t0
    movei t1, 103
    mulu t8, t1
    getmd P, t6
    movei t1, 8
    lsr t8, t6, t1
    adds.l t6, t7, t8
    add.l t7, t6, -179
    movei t0, 65535
    and t6, t7, t0
    st.w t6, 0[s7]
    ldu.l t6, 0[s4]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 0[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 1[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 1[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 8[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 8[t6]
    ldu.l t6, 0[s4]
    ldu.b a0, 9[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s7]
    movei t0, 65535
    and a1, a1, t0
    call lr, addAndClamp
    ldu.l t6, 0[s4]
    st.b a0, 9[t6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 183
    mulu t7, t1
    getmd P, t6
    movei t1, 8
    lsr t7, t6, t1
    add.l t6, t7, -91
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s8]
    ldu.l t6, 0[s5]
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 0[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 1[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 1[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 8[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    ldu.l t6, 0[s5]
    st.b a0, 8[t6]
    ldu.l t6, 0[s5]
    ldu.b a0, 9[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.w a1, 0[s8]
    movei t0, 65535
    and a1, a1, t0
    call lr, subAndClamp
    smove t8, a0
    ldu.l t6, 0[s5]
    st.b a0, 9[t6]
    ldu.l t6, 0[s4]
    add.l t7, t6, 2
    st.l t7, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, 2
    st.l t7, 0[s5]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    bra .L452
.L455:
    ldu.l t6, 0[s3]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s3]
    ldu.l t6, 0[s4]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s4]
    ldu.l t6, 0[s5]
    add.l t7, t6, -8
    add.l t6, t7, 16
    st.l t6, 0[s5]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s2]
    bra .L450
.L448:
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
    add.l sp, sp, 128
    jump lr
addAndClamp:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 24
    add.l s1, sp, 32
    st.b t6, 28[sp]
    st.w t7, 32[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 32[sp]
    movei t0, 65535
    and t6, t6, t0
    smove s0, t6
    adds.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 32[sp]
    and t6, t7, t0
    and t7, t6, t0
    movei t0, 255
    bgeu t0, t7, .L471
    bra .L463
.L471:
    bra .L469
.L463:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    bge t6, zero, .L472
    bra .L464
.L472:
    bra .L465
.L464:
    st.b zero, 0[t8]
    bra .L470
.L465:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    movei t0, 255
    bge t0, t6, .L473
    bra .L466
.L473:
    bra .L469
.L466:
    movei t0, 255
    st.b t0, 0[t8]
    bra .L470
.L469:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[t8]
.L470:
    ldu.b a0, 0[t8]
    movei t0, 255
    and a0, a0, t0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    add.l sp, sp, 40
    jump lr
subAndClamp:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 24
    add.l s1, sp, 32
    st.b t6, 28[sp]
    st.w t7, 32[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 32[sp]
    movei t0, 65535
    and t6, t6, t0
    smove s0, t6
    subs.l t6, t7, t6
    and t7, t6, t0
    st.w t7, 32[sp]
    and t6, t7, t0
    and t7, t6, t0
    movei t0, 255
    bgeu t0, t7, .L485
    bra .L477
.L485:
    bra .L483
.L477:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    bge t6, zero, .L486
    bra .L478
.L486:
    bra .L479
.L478:
    st.b zero, 0[t8]
    bra .L484
.L479:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    smove t7, t6
    movei t0, 255
    bge t0, t6, .L487
    bra .L480
.L487:
    bra .L483
.L480:
    movei t0, 255
    st.b t0, 0[t8]
    bra .L484
.L483:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[t8]
.L484:
    ldu.b a0, 0[t8]
    movei t0, 255
    and a0, a0, t0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    add.l sp, sp, 40
    jump lr
clamp:
    add.l sp, sp, -24
    st.q s0, 0[sp]
    smove t6, a0
    add.l t7, sp, 16
    add.l t8, sp, 20
    st.w t6, 20[sp]
    movei t0, 65535
    and t6, t6, t0
    and s0, t6, t0
    movei t0, 255
    bgeu t0, s0, .L499
    bra .L491
.L499:
    bra .L497
.L491:
    ldu.w t6, 0[t8]
    movei t0, 65535
    and t6, t6, t0
    smove s0, t6
    bge t6, zero, .L500
    bra .L492
.L500:
    bra .L493
.L492:
    st.b zero, 0[t7]
    bra .L498
.L493:
    ldu.w t6, 0[t8]
    movei t0, 65535
    and t6, t6, t0
    smove s0, t6
    movei t0, 255
    bge t0, t6, .L501
    bra .L494
.L501:
    bra .L497
.L494:
    movei t0, 255
    st.b t0, 0[t7]
    bra .L498
.L497:
    ldu.w t6, 0[t8]
    movei t0, 65535
    and t6, t6, t0
    movei t0, 255
    and t8, t6, t0
    st.b t8, 0[t7]
.L498:
    ldu.b a0, 0[t7]
    movei t0, 255
    and a0, a0, t0
    ldu.q s0, 0[sp]
    add.l sp, sp, 24
    jump lr
imul_b5:
    add.l sp, sp, -16
    smove t6, a0
    add.l t8, sp, 12
    st.w t6, 8[sp]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 196
    mulu t6, t1
    getmd P, t6
    st.l t6, 12[sp]
    add.l t7, t6, 128
    st.l t7, 12[sp]
    smove t6, t7
    movei t1, 8
    lsr a0, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or a0, a0, t3
    and a0, a0, t0
    add.l sp, sp, 16
    jump lr
imul_b4:
    add.l sp, sp, -16
    smove t6, a0
    add.l t8, sp, 12
    st.w t6, 8[sp]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 277
    mulu t6, t1
    getmd P, t6
    st.l t6, 12[sp]
    add.l t7, t6, 128
    st.l t7, 12[sp]
    smove t6, t7
    movei t1, 8
    lsr a0, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or a0, a0, t3
    and a0, a0, t0
    add.l sp, sp, 16
    jump lr
imul_b2:
    add.l sp, sp, -16
    smove t6, a0
    add.l t8, sp, 12
    st.w t6, 8[sp]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 669
    mulu t6, t1
    getmd P, t6
    st.l t6, 12[sp]
    add.l t7, t6, 128
    st.l t7, 12[sp]
    smove t6, t7
    movei t1, 8
    lsr a0, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or a0, a0, t3
    and a0, a0, t0
    add.l sp, sp, 16
    jump lr
imul_b1_b3:
    add.l sp, sp, -16
    smove t6, a0
    add.l t8, sp, 12
    st.w t6, 8[sp]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 362
    mulu t6, t1
    getmd P, t6
    st.l t6, 12[sp]
    add.l t7, t6, 128
    st.l t7, 12[sp]
    smove t6, t7
    movei t1, 8
    lsr a0, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or a0, a0, t3
    and a0, a0, t0
    add.l sp, sp, 16
    jump lr
getExtendTest:
    add.l sp, sp, -16
    smove t6, a0
    add.l t7, sp, 8
    st.b t6, 12[sp]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    beq t8, zero, .L536
    bra .L535
.L536:
    bra .L517
.L535:
    movei t1, 1
    beq t8, t1, .L538
    bra .L537
.L538:
    bra .L518
.L537:
    movei t1, 2
    beq t8, t1, .L540
    bra .L539
.L540:
    bra .L519
.L539:
    movei t1, 3
    beq t8, t1, .L542
    bra .L541
.L542:
    bra .L520
.L541:
    movei t1, 4
    beq t8, t1, .L544
    bra .L543
.L544:
    bra .L521
.L543:
    movei t1, 5
    beq t8, t1, .L546
    bra .L545
.L546:
    bra .L522
.L545:
    movei t1, 6
    beq t8, t1, .L548
    bra .L547
.L548:
    bra .L523
.L547:
    movei t1, 7
    beq t8, t1, .L550
    bra .L549
.L550:
    bra .L524
.L549:
    movei t1, 8
    beq t8, t1, .L552
    bra .L551
.L552:
    bra .L525
.L551:
    movei t1, 9
    beq t8, t1, .L554
    bra .L553
.L554:
    bra .L526
.L553:
    movei t1, 10
    beq t8, t1, .L556
    bra .L555
.L556:
    bra .L527
.L555:
    movei t1, 11
    beq t8, t1, .L558
    bra .L557
.L558:
    bra .L528
.L557:
    movei t1, 12
    beq t8, t1, .L560
    bra .L559
.L560:
    bra .L529
.L559:
    movei t1, 13
    beq t8, t1, .L562
    bra .L561
.L562:
    bra .L530
.L561:
    movei t1, 14
    beq t8, t1, .L564
    bra .L563
.L564:
    bra .L531
.L563:
    movei t1, 15
    beq t8, t1, .L566
    bra .L533
.L566:
    bra .L532
    bra .L533
.L517:
    st.w zero, 0[t7]
    bra .L534
.L518:
    movei t0, 1
    st.w t0, 0[t7]
    bra .L534
.L519:
    movei t0, 2
    st.w t0, 0[t7]
    bra .L534
.L520:
    movei t0, 4
    st.w t0, 0[t7]
    bra .L534
.L521:
    movei t0, 8
    st.w t0, 0[t7]
    bra .L534
.L522:
    movei t0, 16
    st.w t0, 0[t7]
    bra .L534
.L523:
    movei t0, 32
    st.w t0, 0[t7]
    bra .L534
.L524:
    movei t0, 64
    st.w t0, 0[t7]
    bra .L534
.L525:
    movei t0, 128
    st.w t0, 0[t7]
    bra .L534
.L526:
    movei t0, 256
    st.w t0, 0[t7]
    bra .L534
.L527:
    movei t0, 512
    st.w t0, 0[t7]
    bra .L534
.L528:
    movei t0, 1024
    st.w t0, 0[t7]
    bra .L534
.L529:
    movei t0, 2048
    st.w t0, 0[t7]
    bra .L534
.L530:
    movei t0, 4096
    st.w t0, 0[t7]
    bra .L534
.L531:
    movei t0, 8192
    st.w t0, 0[t7]
    bra .L534
.L532:
    movei t0, 16384
    st.w t0, 0[t7]
    bra .L534
.L533:
    st.w zero, 0[t7]
.L534:
    ldu.w a0, 0[t7]
    movei t0, 65535
    and a0, a0, t0
    add.l sp, sp, 16
    jump lr
getExtendOffset:
    add.l sp, sp, -16
    smove t6, a0
    add.l t7, sp, 8
    st.b t6, 12[sp]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    beq t8, zero, .L589
    bra .L588
.L589:
    bra .L570
.L588:
    movei t1, 1
    beq t8, t1, .L591
    bra .L590
.L591:
    bra .L571
.L590:
    movei t1, 2
    beq t8, t1, .L593
    bra .L592
.L593:
    bra .L572
.L592:
    movei t1, 3
    beq t8, t1, .L595
    bra .L594
.L595:
    bra .L573
.L594:
    movei t1, 4
    beq t8, t1, .L597
    bra .L596
.L597:
    bra .L574
.L596:
    movei t1, 5
    beq t8, t1, .L599
    bra .L598
.L599:
    bra .L575
.L598:
    movei t1, 6
    beq t8, t1, .L601
    bra .L600
.L601:
    bra .L576
.L600:
    movei t1, 7
    beq t8, t1, .L603
    bra .L602
.L603:
    bra .L577
.L602:
    movei t1, 8
    beq t8, t1, .L605
    bra .L604
.L605:
    bra .L578
.L604:
    movei t1, 9
    beq t8, t1, .L607
    bra .L606
.L607:
    bra .L579
.L606:
    movei t1, 10
    beq t8, t1, .L609
    bra .L608
.L609:
    bra .L580
.L608:
    movei t1, 11
    beq t8, t1, .L611
    bra .L610
.L611:
    bra .L581
.L610:
    movei t1, 12
    beq t8, t1, .L613
    bra .L612
.L613:
    bra .L582
.L612:
    movei t1, 13
    beq t8, t1, .L615
    bra .L614
.L615:
    bra .L583
.L614:
    movei t1, 14
    beq t8, t1, .L617
    bra .L616
.L617:
    bra .L584
.L616:
    movei t1, 15
    beq t8, t1, .L619
    bra .L586
.L619:
    bra .L585
    bra .L586
.L570:
    st.w zero, 0[t7]
    bra .L587
.L571:
    movei t0, 65535
    st.w t0, 0[t7]
    bra .L587
.L572:
    movei t0, 65533
    st.w t0, 0[t7]
    bra .L587
.L573:
    movei t0, 65529
    st.w t0, 0[t7]
    bra .L587
.L574:
    movei t0, 65521
    st.w t0, 0[t7]
    bra .L587
.L575:
    movei t0, 65505
    st.w t0, 0[t7]
    bra .L587
.L576:
    movei t0, 65473
    st.w t0, 0[t7]
    bra .L587
.L577:
    movei t0, 65409
    st.w t0, 0[t7]
    bra .L587
.L578:
    movei t0, 65281
    st.w t0, 0[t7]
    bra .L587
.L579:
    movei t0, 65025
    st.w t0, 0[t7]
    bra .L587
.L580:
    movei t0, 64513
    st.w t0, 0[t7]
    bra .L587
.L581:
    movei t0, 63489
    st.w t0, 0[t7]
    bra .L587
.L582:
    movei t0, 61441
    st.w t0, 0[t7]
    bra .L587
.L583:
    movei t0, 57345
    st.w t0, 0[t7]
    bra .L587
.L584:
    movei t0, 49153
    st.w t0, 0[t7]
    bra .L587
.L585:
    movei t0, 32769
    st.w t0, 0[t7]
    bra .L587
.L586:
    st.w zero, 0[t7]
.L587:
    ldu.w a0, 0[t7]
    movei t0, 65535
    and a0, a0, t0
    add.l sp, sp, 16
    jump lr
getBits:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    smove t6, a0
    smove t7, a1
    add.l s0, sp, 48
    add.l s1, sp, 52
    add.l s2, sp, 56
    add.l s3, sp, 60
    st.b t6, 48[sp]
    st.b t7, 52[sp]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 56[sp]
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    st.w t6, 60[sp]
    ldu.b t6, 48[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 8
    bge t0, t7, .L628
    bra .L623
.L628:
    bra .L624
.L623:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, -8
    and t7, t6, t0
    st.b t7, 0[s0]
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    lsl t6, t8, t7
    and t7, t6, t0
    # gBitBuf -> t1
    movei t1, (gBitBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w t7, 0[t1]
    ldu.b a0, 0[s1]
    movei t0, 255
    and a0, a0, t0
    call lr, getOctet
    movei t0, 255
    and t6, a0, t0
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    and t8, t7, t0
    or t7, t8, t6
    and t6, t7, t0
    # gBitBuf -> t1
    movei t1, (gBitBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w t6, 0[t1]
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 8
    subs.l t6, t0, t7
    ldu.w t7, 0[t1]
    movei t0, 65535
    and t7, t7, t0
    and t8, t7, t0
    lsl t7, t8, t6
    and t6, t7, t0
    st.w t6, 0[t1]
    ldu.w t6, 0[s3]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 65280
    and t6, t7, t1
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 8
    lsr t7, t8, t1
    slts t3, t8, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t7, t7, t3
    or t8, t6, t7
    and t6, t8, t0
    st.w t6, 0[s3]
.L624:
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s0]
    and t6, t6, t0
    and t8, t6, t0
    bge t7, t8, .L629
    bra .L625
.L629:
    bra .L626
.L625:
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    lsl t6, t8, t7
    and t7, t6, t0
    # gBitBuf -> t1
    movei t1, (gBitBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w t7, 0[t1]
    ldu.b a0, 0[s1]
    movei t0, 255
    and a0, a0, t0
    call lr, getOctet
    movei t0, 255
    and t6, a0, t0
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    and t8, t7, t0
    or t7, t8, t6
    and t6, t7, t0
    # gBitBuf -> t1
    movei t1, (gBitBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w t6, 0[t1]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    subs.l t6, t7, t8
    ldu.w t7, 0[t1]
    movei t0, 65535
    and t7, t7, t0
    and t8, t7, t0
    lsl t7, t8, t6
    and t6, t7, t0
    st.w t6, 0[t1]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    subs.l t6, t7, t8
    movei t0, 8
    subs.l t7, t0, t6
    movei t0, 255
    and t6, t7, t0
    # gBitsLeft -> t1
    movei t1, (gBitsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L627
.L626:
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s0]
    and t6, t6, t0
    and t8, t6, t0
    subs.l t6, t7, t8
    and t7, t6, t0
    # gBitsLeft -> t1
    movei t1, (gBitsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    ldu.b t6, 0[s0]
    and t6, t6, t0
    and t7, t6, t0
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    lsl t6, t8, t7
    and t7, t6, t0
    # gBitBuf -> t1
    movei t1, (gBitBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w t7, 0[t1]
.L627:
    ldu.w t6, 0[s3]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    movei t0, 16
    subs.l t6, t0, t8
    lsr a0, t7, t6
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t6
    lsl t3, t3, t4
    cmove t3, t6, zero
    or a0, a0, t3
    movei t0, 65535
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 64
    jump lr
getOctet:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    smove t6, a0
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    st.b t6, 40[sp]
    call lr, getChar
    st.b a0, 0[s1]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L638
    bra .L633
.L638:
    bra .L637
.L633:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 255
    bne t7, t1, .L639
    bra .L634
.L639:
    bra .L637
.L634:
    call lr, getChar
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L640
    bra .L635
.L640:
    bra .L637
.L635:
    ldu.b a0, 0[s2]
    movei t0, 255
    and a0, a0, t0
    call lr, stuffChar
    movei a0, 255
    call lr, stuffChar
.L637:
    ldu.b a0, 0[s1]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 56
    jump lr
getChar:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 24
    # gInBufLeft -> t0
    movei t0, (gInBufLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L644
    bra .L647
.L644:
    call lr, fillInBuf
    # gInBufLeft -> t0
    movei t0, (gInBufLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L645
    bra .L647
.L645:
    # gTemFlag -> t0
    movei t0, (gTemFlag) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gTemFlag) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, -1
    xor t6, t7, t1
    and t7, t6, t0
    # gTemFlag -> t1
    movei t1, (gTemFlag) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gTemFlag) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    sen t6, t7, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 32[sp]
    movei t1, 255
    movei t2, 217
    smove t7, t2
    cmove.ne t7, t6, t1
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s0]
    bra .L648
.L647:
    # gInBufLeft -> t0
    movei t0, (gInBufLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 255
    adds.l t7, t6, t1
    and t7, t7, t0
    # gInBufLeft -> t1
    movei t1, (gInBufLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    # gInBufOfs -> t0
    movei t0, (gInBufOfs) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gInBufOfs) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    # gInBufOfs -> t1
    movei t1, (gInBufOfs) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gInBufOfs) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    and t7, t6, t0
    # gInBuf -> t6
    movei t6, (gInBuf) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gInBuf) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    st.b t7, 0[s0]
.L648:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 40
    jump lr
stuffChar:
    add.l sp, sp, -16
    smove t6, a0
    st.b t6, 8[sp]
    # gInBufOfs -> t0
    movei t0, (gInBufOfs) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gInBufOfs) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 255
    adds.l t8, t6, t1
    and t8, t8, t0
    # gInBufOfs -> t1
    movei t1, (gInBufOfs) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gInBufOfs) & 0xFFFF
    adds.l t1, t1, t5
    st.b t8, 0[t1]
    ldu.b t6, 8[sp]
    and t6, t6, t0
    ldu.b t7, 0[t1]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    # gInBuf -> t7
    movei t7, (gInBuf) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gInBuf) & 0xFFFF
    adds.l t7, t7, t5
    adds.l t7, t7, t8
    st.b t6, 0[t7]
    # gInBufLeft -> t0
    movei t0, (gInBufLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    # gInBufLeft -> t1
    movei t1, (gInBufLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    add.l sp, sp, 16
    jump lr
fillInBuf:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 40
    movei t0, 4
    # gInBufOfs -> t1
    movei t1, (gInBufOfs) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gInBufOfs) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gInBufLeft -> t1
    movei t1, (gInBufLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # g_pNeedBytesCallback -> t0
    movei t0, (g_pNeedBytesCallback) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (g_pNeedBytesCallback) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # gInBufOfs -> t0
    movei t0, (gInBufOfs) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gInBufOfs) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    # gInBuf -> a0
    movei a0, (gInBuf) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (gInBuf) & 0xFFFF
    adds.l a0, a0, t5
    smove t1, t8
    adds.l a0, a0, t8
    # gInBufOfs -> t0
    movei t0, (gInBufOfs) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gInBufOfs) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    and s1, t8, t0
    movei t0, 256
    subs.l t8, t0, s1
    movei t0, 255
    and a1, t8, t0
    # g_pCallback_data -> t0
    movei t0, (g_pCallback_data) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (g_pCallback_data) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a3, 0[t0]
    # gInBufLeft -> a2
    movei a2, (gInBufLeft) >> 16
    movei t4, 16
    lsl a2, a2, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l a2, a2, t5
    callr lr, t6
    smove s2, a0
    st.b a0, 0[s0]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L659
    bra .L657
.L659:
    bra .L655
.L657:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    # gCallbackStatus -> t1
    movei t1, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
.L655:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 48
    jump lr
getBit:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 24
    st.b zero, 24[sp]
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 32768
    and t6, t7, t1
    beq t6, zero, .L667
    bra .L663
.L667:
    bra .L664
.L663:
    movei t0, 1
    st.b t0, 0[s0]
.L664:
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L665
    bra .L666
.L665:
    movei a0, 1
    call lr, getOctet
    movei t0, 255
    and t7, a0, t0
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    or t6, t8, t7
    and t7, t6, t0
    # gBitBuf -> t1
    movei t1, (gBitBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w t7, 0[t1]
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, 8
    and t7, t6, t0
    # gBitsLeft -> t1
    movei t1, (gBitsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
.L666:
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 255
    adds.l t7, t6, t1
    and t7, t7, t0
    # gBitsLeft -> t1
    movei t1, (gBitsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 1
    lsl t6, t7, t1
    and t7, t6, t0
    # gBitBuf -> t1
    movei t1, (gBitBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w t7, 0[t1]
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
pjpeg_decode_init:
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
    st.l t6, 76[sp]
    st.l t7, 80[sp]
    st.l t8, 84[sp]
    st.b s0, 88[sp]
    st.l zero, 0[t6]
    ldu.l t6, 76[sp]
    st.l zero, 4[t6]
    ldu.l t6, 76[sp]
    st.l zero, 8[t6]
    ldu.l t6, 76[sp]
    st.l zero, 12[t6]
    ldu.l t6, 76[sp]
    st.l zero, 16[t6]
    ldu.l t6, 76[sp]
    st.l zero, 20[t6]
    ldu.l t6, 76[sp]
    st.l zero, 24[t6]
    ldu.l t6, 76[sp]
    st.l zero, 28[t6]
    ldu.l t6, 76[sp]
    st.l zero, 32[t6]
    ldu.l t6, 76[sp]
    st.l zero, 36[t6]
    ldu.l t6, 76[sp]
    st.l zero, 40[t6]
    ldu.l t6, 80[sp]
    # g_pNeedBytesCallback -> t1
    movei t1, (g_pNeedBytesCallback) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (g_pNeedBytesCallback) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    ldu.l t6, 84[sp]
    # g_pCallback_data -> t1
    movei t1, (g_pCallback_data) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (g_pCallback_data) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # gCallbackStatus -> t1
    movei t1, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    ldu.b t6, 88[sp]
    movei t0, 255
    and t6, t6, t0
    # gReduce -> t1
    movei t1, (gReduce) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gReduce) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    call lr, init
    st.b a0, 0[s6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L672
    bra .L673
.L672:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L698
    bra .L673
.L698:
    bra .L677
.L673:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L699
    bra .L674
.L699:
    bra .L675
.L674:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    smove t6, t7
    bra .L676
.L675:
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    smove t6, t8
.L676:
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[s1]
    bra .L696
.L677:
    call lr, locateSOFMarker
    st.b a0, 0[s6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L678
    bra .L679
.L678:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L701
    bra .L679
.L701:
    bra .L683
.L679:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L702
    bra .L680
.L702:
    bra .L681
.L680:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    smove t6, t7
    bra .L682
.L681:
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    smove t6, t8
.L682:
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[s1]
    bra .L696
.L683:
    call lr, initFrame
    st.b a0, 0[s6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L684
    bra .L685
.L684:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L704
    bra .L685
.L704:
    bra .L689
.L685:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L705
    bra .L686
.L705:
    bra .L687
.L686:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    smove t6, t7
    bra .L688
.L687:
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    smove t6, t8
.L688:
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[s1]
    bra .L696
.L689:
    call lr, initScan
    st.b a0, 0[s6]
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L690
    bra .L691
.L690:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L707
    bra .L691
.L707:
    bra .L695
.L691:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    beq t7, zero, .L708
    bra .L692
.L708:
    bra .L693
.L692:
    # gCallbackStatus -> t0
    movei t0, (gCallbackStatus) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCallbackStatus) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    smove t6, t7
    bra .L694
.L693:
    ldu.b t6, 0[s6]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    smove t6, t8
.L694:
    movei t0, 255
    and t7, t6, t0
    st.b t7, 0[s1]
    bra .L696
.L695:
    # gImageXSize -> t0
    movei t0, (gImageXSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gImageXSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s2]
    st.l t7, 0[t6]
    # gImageYSize -> t0
    movei t0, (gImageYSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gImageYSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s2]
    st.l t7, 4[t6]
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s2]
    st.l t7, 8[t6]
    # gScanType -> t0
    movei t0, (gScanType) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gScanType) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t7, 0[s2]
    st.l t6, 20[t7]
    # gMaxMCUSPerRow -> t0
    movei t0, (gMaxMCUSPerRow) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUSPerRow) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s2]
    st.l t7, 12[t6]
    # gMaxMCUSPerCol -> t0
    movei t0, (gMaxMCUSPerCol) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUSPerCol) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s2]
    st.l t7, 16[t6]
    # gMaxMCUXSize -> t0
    movei t0, (gMaxMCUXSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUXSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s2]
    st.l t7, 24[t6]
    # gMaxMCUYSize -> t0
    movei t0, (gMaxMCUYSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUYSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.l t6, 0[s2]
    add.l t8, t6, 28
    st.l t7, 28[t6]
    ldu.l t6, 0[s2]
    # gMCUBufR -> t0
    movei t0, (gMCUBufR) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufR) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 32[t6]
    ldu.l t6, 0[s2]
    # gMCUBufG -> t0
    movei t0, (gMCUBufG) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufG) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 36[t6]
    ldu.l t6, 0[s2]
    add.l t7, t6, 40
    # gMCUBufB -> t0
    movei t0, (gMCUBufB) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMCUBufB) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 40[t6]
    st.b zero, 0[s1]
.L696:
    ldu.b a0, 0[s1]
    movei t0, 255
    and a0, a0, t0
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
init:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    # gImageXSize -> t1
    movei t1, (gImageXSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gImageXSize) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gImageYSize -> t1
    movei t1, (gImageYSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gImageYSize) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gCompsInFrame -> t1
    movei t1, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gRestartInterval -> t1
    movei t1, (gRestartInterval) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gRestartInterval) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gCompsInScan -> t1
    movei t1, (gCompsInScan) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gCompsInScan) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gValidHuffTables -> t1
    movei t1, (gValidHuffTables) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gValidHuffTables) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gValidQuantTables -> t1
    movei t1, (gValidQuantTables) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gValidQuantTables) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gTemFlag -> t1
    movei t1, (gTemFlag) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gTemFlag) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gInBufOfs -> t1
    movei t1, (gInBufOfs) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gInBufOfs) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gInBufLeft -> t1
    movei t1, (gInBufLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gInBufLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gBitBuf -> t1
    movei t1, (gBitBuf) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    movei t0, 8
    # gBitsLeft -> t1
    movei t1, (gBitsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei a0, 8
    call lr, getBits1
    st.l a0, 16[sp]
    movei a0, 8
    call lr, getBits1
    st.l a0, 20[sp]
    movei a0, 0
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
locateSOFMarker:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    call lr, locateSOIMarker
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L728
    bra .L715
.L728:
    bra .L716
.L715:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L727
.L716:
    smove a0, s1
    call lr, processMarkers
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L729
    bra .L717
.L729:
    bra .L718
.L717:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L727
.L718:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 194
    beq t7, t1, .L731
    bra .L730
.L731:
    bra .L719
.L730:
    movei t1, 192
    beq t7, t1, .L733
    bra .L732
.L733:
    bra .L720
.L732:
    movei t1, 201
    beq t7, t1, .L735
    bra .L734
.L735:
    bra .L723
.L734:
    movei t1, 193
    beq t7, t1, .L737
    bra .L725
.L737:
    bra .L725
    bra .L725
.L719:
    movei t0, 37
    st.b t0, 0[s0]
    bra .L727
.L720:
    call lr, readSOFMarker
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L738
    bra .L721
.L738:
    bra .L726
.L721:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L727
    bra .L726
.L723:
    movei t0, 17
    st.b t0, 0[s0]
    bra .L727
.L725:
    movei t0, 20
    st.b t0, 0[s0]
    bra .L727
.L726:
    st.b zero, 0[s0]
.L727:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 56
    jump lr
initFrame:
    add.l sp, sp, -40
    st.q s0, 0[sp]
    add.l t6, sp, 16
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    bne t8, t1, .L773
    bra .L742
.L773:
    bra .L746
.L742:
    # gCompHSamp -> t0
    movei t0, (gCompHSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompHSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    beq t8, t1, .L743
    bra .L744
.L743:
    # gCompVSamp -> t0
    movei t0, (gCompVSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompVSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    beq t8, t1, .L775
    bra .L744
.L775:
    bra .L745
.L744:
    movei t0, 27
    st.b t0, 0[t6]
    bra .L772
.L745:
    # gScanType -> t1
    movei t1, (gScanType) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gScanType) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    movei t0, 1
    # gMaxBlocksPerMCU -> t1
    movei t1, (gMaxBlocksPerMCU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxBlocksPerMCU) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gMCUOrg -> t1
    movei t1, (gMCUOrg) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 8
    # gMaxMCUXSize -> t1
    movei t1, (gMaxMCUXSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUXSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gMaxMCUYSize -> t1
    movei t1, (gMaxMCUYSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUYSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L771
.L746:
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 3
    bne t8, t1, .L776
    bra .L747
.L776:
    bra .L769
.L747:
    # gCompHSamp + 1 -> t0
    movei t0, (gCompHSamp + 1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompHSamp + 1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    beq t8, t1, .L748
    bra .L751
.L748:
    # gCompVSamp + 1 -> t0
    movei t0, (gCompVSamp + 1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompVSamp + 1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    beq t8, t1, .L749
    bra .L751
.L749:
    # gCompHSamp + 2 -> t0
    movei t0, (gCompHSamp + 2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompHSamp + 2) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    beq t8, t1, .L750
    bra .L751
.L750:
    # gCompVSamp + 2 -> t0
    movei t0, (gCompVSamp + 2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompVSamp + 2) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    beq t8, t1, .L780
    bra .L751
.L780:
    bra .L752
.L751:
    movei t0, 27
    st.b t0, 0[t6]
    bra .L772
.L752:
    # gCompHSamp -> t0
    movei t0, (gCompHSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompHSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    bne t8, t1, .L781
    bra .L753
.L781:
    bra .L755
.L753:
    # gCompVSamp -> t0
    movei t0, (gCompVSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompVSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    bne t8, t1, .L782
    bra .L754
.L782:
    bra .L755
.L754:
    movei t0, 1
    # gScanType -> t1
    movei t1, (gScanType) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gScanType) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 3
    # gMaxBlocksPerMCU -> t1
    movei t1, (gMaxBlocksPerMCU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxBlocksPerMCU) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gMCUOrg -> t1
    movei t1, (gMCUOrg) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # gMCUOrg + 1 -> t1
    movei t1, (gMCUOrg + 1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 1) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # gMCUOrg + 2 -> t1
    movei t1, (gMCUOrg + 2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 2) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 8
    # gMaxMCUXSize -> t1
    movei t1, (gMaxMCUXSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUXSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gMaxMCUYSize -> t1
    movei t1, (gMaxMCUYSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUYSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L771
.L755:
    # gCompHSamp -> t0
    movei t0, (gCompHSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompHSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    bne t8, t1, .L783
    bra .L756
.L783:
    bra .L758
.L756:
    # gCompVSamp -> t0
    movei t0, (gCompVSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompVSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 2
    bne t8, t1, .L784
    bra .L757
.L784:
    bra .L758
.L757:
    movei t0, 3
    # gScanType -> t1
    movei t1, (gScanType) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gScanType) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 4
    # gMaxBlocksPerMCU -> t1
    movei t1, (gMaxBlocksPerMCU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxBlocksPerMCU) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gMCUOrg -> t1
    movei t1, (gMCUOrg) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gMCUOrg + 1 -> t1
    movei t1, (gMCUOrg + 1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 1) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # gMCUOrg + 2 -> t1
    movei t1, (gMCUOrg + 2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 2) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # gMCUOrg + 3 -> t1
    movei t1, (gMCUOrg + 3) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 3) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 8
    # gMaxMCUXSize -> t1
    movei t1, (gMaxMCUXSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUXSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 16
    # gMaxMCUYSize -> t1
    movei t1, (gMaxMCUYSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUYSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L771
.L758:
    # gCompHSamp -> t0
    movei t0, (gCompHSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompHSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 2
    bne t8, t1, .L785
    bra .L759
.L785:
    bra .L761
.L759:
    # gCompVSamp -> t0
    movei t0, (gCompVSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompVSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 1
    bne t8, t1, .L786
    bra .L760
.L786:
    bra .L761
.L760:
    movei t0, 2
    # gScanType -> t1
    movei t1, (gScanType) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gScanType) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 4
    # gMaxBlocksPerMCU -> t1
    movei t1, (gMaxBlocksPerMCU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxBlocksPerMCU) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gMCUOrg -> t1
    movei t1, (gMCUOrg) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gMCUOrg + 1 -> t1
    movei t1, (gMCUOrg + 1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 1) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # gMCUOrg + 2 -> t1
    movei t1, (gMCUOrg + 2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 2) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # gMCUOrg + 3 -> t1
    movei t1, (gMCUOrg + 3) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 3) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 16
    # gMaxMCUXSize -> t1
    movei t1, (gMaxMCUXSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUXSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 8
    # gMaxMCUYSize -> t1
    movei t1, (gMaxMCUYSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUYSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L771
.L761:
    # gCompHSamp -> t0
    movei t0, (gCompHSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompHSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 2
    bne t8, t1, .L787
    bra .L762
.L787:
    bra .L764
.L762:
    # gCompVSamp -> t0
    movei t0, (gCompVSamp) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompVSamp) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 2
    bne t8, t1, .L788
    bra .L763
.L788:
    bra .L764
.L763:
    movei t0, 4
    # gScanType -> t1
    movei t1, (gScanType) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gScanType) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 6
    # gMaxBlocksPerMCU -> t1
    movei t1, (gMaxBlocksPerMCU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxBlocksPerMCU) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gMCUOrg -> t1
    movei t1, (gMCUOrg) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gMCUOrg + 1 -> t1
    movei t1, (gMCUOrg + 1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 1) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gMCUOrg + 2 -> t1
    movei t1, (gMCUOrg + 2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 2) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # gMCUOrg + 3 -> t1
    movei t1, (gMCUOrg + 3) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 3) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # gMCUOrg + 4 -> t1
    movei t1, (gMCUOrg + 4) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 4) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # gMCUOrg + 5 -> t1
    movei t1, (gMCUOrg + 5) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMCUOrg + 5) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 16
    # gMaxMCUXSize -> t1
    movei t1, (gMaxMCUXSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUXSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # gMaxMCUYSize -> t1
    movei t1, (gMaxMCUYSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUYSize) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L771
.L764:
    movei t0, 27
    st.b t0, 0[t6]
    bra .L772
    bra .L771
.L769:
    movei t0, 26
    st.b t0, 0[t6]
    bra .L772
.L771:
    # gImageXSize -> t0
    movei t0, (gImageXSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gImageXSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    and t8, t7, t0
    # gMaxMCUXSize -> t0
    movei t0, (gMaxMCUXSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUXSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and s0, t7, t0
    add.l t7, s0, -1
    adds.l s0, t8, t7
    # gMaxMCUXSize -> t0
    movei t0, (gMaxMCUXSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUXSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 8
    se t7, t8, t1
    move t2, t7
    movei t0, 1
    and t2, t2, t0
    st.q t2, 24[sp]
    movei t1, 3
    movei t2, 4
    smove t8, t2
    cmove.ne t8, t7, t1
    lsr t7, s0, t8
    slts t3, s0, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t8
    lsl t3, t3, t4
    cmove t3, t8, zero
    or t7, t7, t3
    movei t0, 65535
    and t8, t7, t0
    # gMaxMCUSPerRow -> t1
    movei t1, (gMaxMCUSPerRow) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUSPerRow) & 0xFFFF
    adds.l t1, t1, t5
    st.w t8, 0[t1]
    # gImageYSize -> t0
    movei t0, (gImageYSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gImageYSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    and t8, t7, t0
    # gMaxMCUYSize -> t0
    movei t0, (gMaxMCUYSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUYSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and s0, t7, t0
    add.l t7, s0, -1
    adds.l s0, t8, t7
    # gMaxMCUYSize -> t0
    movei t0, (gMaxMCUYSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUYSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    movei t1, 8
    se t7, t8, t1
    move t2, t7
    movei t0, 1
    and t2, t2, t0
    st.q t2, 32[sp]
    movei t1, 3
    movei t2, 4
    smove t8, t2
    cmove.ne t8, t7, t1
    lsr t7, s0, t8
    slts t3, s0, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t8
    lsl t3, t3, t4
    cmove t3, t8, zero
    or t7, t7, t3
    movei t0, 65535
    and t8, t7, t0
    # gMaxMCUSPerCol -> t1
    movei t1, (gMaxMCUSPerCol) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gMaxMCUSPerCol) & 0xFFFF
    adds.l t1, t1, t5
    st.w t8, 0[t1]
    # gMaxMCUSPerRow -> t0
    movei t0, (gMaxMCUSPerRow) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gMaxMCUSPerRow) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t7, 0[t0]
    movei t0, 65535
    and t7, t7, t0
    and t8, t7, t0
    ldu.w t7, 0[t1]
    movei t0, 65535
    and t7, t7, t0
    and s0, t7, t0
    mulu t8, s0
    getmd P, t7
    and t8, t7, t0
    # gNumMCUSRemaining -> t1
    movei t1, (gNumMCUSRemaining) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gNumMCUSRemaining) & 0xFFFF
    adds.l t1, t1, t5
    st.w t8, 0[t1]
    st.b zero, 0[t6]
.L772:
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.q s0, 0[sp]
    add.l sp, sp, 40
    jump lr
initScan:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    smove a0, s1
    call lr, locateSOSMarker
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L803
    bra .L792
.L803:
    bra .L793
.L792:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L802
.L793:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L804
    bra .L794
.L804:
    bra .L795
.L794:
    movei t0, 18
    st.b t0, 0[s0]
    bra .L802
.L795:
    call lr, checkHuffTables
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L805
    bra .L796
.L805:
    bra .L797
.L796:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L802
.L797:
    call lr, checkQuantTables
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L806
    bra .L798
.L806:
    bra .L799
.L798:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L802
.L799:
    # gLastDC -> t1
    movei t1, (gLastDC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gLastDC) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gLastDC + 2 -> t1
    movei t1, (gLastDC + 2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gLastDC + 2) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gLastDC + 4 -> t1
    movei t1, (gLastDC + 4) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gLastDC + 4) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
    # gRestartInterval -> t0
    movei t0, (gRestartInterval) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gRestartInterval) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L807
    bra .L800
.L807:
    bra .L801
.L800:
    # gRestartInterval -> t0
    movei t0, (gRestartInterval) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gRestartInterval) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    # gRestartsLeft -> t1
    movei t1, (gRestartsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gRestartsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.w t6, 0[t1]
    # gNextRestartNum -> t1
    movei t1, (gNextRestartNum) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gNextRestartNum) & 0xFFFF
    adds.l t1, t1, t5
    st.w zero, 0[t1]
.L801:
    call lr, fixInBuffer
    st.b zero, 0[s0]
.L802:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 56
    jump lr
locateSOSMarker:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    smove t6, a0
    add.l s0, sp, 48
    add.l s1, sp, 52
    add.l s2, sp, 56
    add.l s3, sp, 60
    st.l t6, 52[sp]
    st.b zero, 0[t6]
    smove a0, s2
    call lr, processMarkers
    st.b a0, 0[s3]
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L819
    bra .L811
.L819:
    bra .L812
.L811:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s0]
    bra .L818
.L812:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 217
    bne t7, t1, .L820
    bra .L813
.L820:
    bra .L814
.L813:
    ldu.l t6, 0[s1]
    movei t0, 1
    st.b t0, 0[t6]
    st.b zero, 0[s0]
    bra .L818
.L814:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 218
    beq t7, t1, .L821
    bra .L815
.L821:
    bra .L817
.L815:
    movei t0, 18
    st.b t0, 0[s0]
    bra .L818
.L817:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 64
    jump readSOSMarker
    st.b t6, 0[s0]
.L818:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 64
    jump lr
checkHuffTables:
    add.l sp, sp, -56
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    add.l t6, sp, 40
    add.l t7, sp, 44
    add.l t8, sp, 48
    add.l s0, sp, 52
    st.b zero, 44[sp]
.L825:
    ldu.b s1, 0[t7]
    movei t0, 255
    and s1, s1, t0
    and s2, s1, t0
    # gCompsInScan -> t0
    movei t0, (gCompsInScan) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInScan) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s1, 0[t0]
    movei t0, 255
    and s1, s1, t0
    and s3, s1, t0
    bge s2, s3, .L833
    bra .L826
.L833:
    bra .L831
.L826:
    ldu.b s1, 0[t7]
    movei t0, 255
    and s1, s1, t0
    and s2, s1, t0
    # gCompList -> s1
    movei s1, (gCompList) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (gCompList) & 0xFFFF
    adds.l s1, s1, t5
    adds.l s1, s1, s2
    ldu.b s2, 0[s1]
    and s2, s2, t0
    and s1, s2, t0
    # gCompDCTab -> s2
    movei s2, (gCompDCTab) >> 16
    movei t4, 16
    lsl s2, s2, t4
    movei t5, (gCompDCTab) & 0xFFFF
    adds.l s2, s2, t5
    adds.l s2, s2, s1
    ldu.b s1, 0[s2]
    and s1, s1, t0
    st.b s1, 0[t8]
    ldu.b s1, 0[t7]
    and s1, s1, t0
    and s2, s1, t0
    # gCompList -> s1
    movei s1, (gCompList) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (gCompList) & 0xFFFF
    adds.l s1, s1, t5
    adds.l s1, s1, s2
    ldu.b s2, 0[s1]
    and s2, s2, t0
    and s1, s2, t0
    # gCompACTab -> s2
    movei s2, (gCompACTab) >> 16
    movei t4, 16
    lsl s2, s2, t4
    movei t5, (gCompACTab) & 0xFFFF
    adds.l s2, s2, t5
    smove t1, s1
    adds.l s2, s2, s1
    ldu.b s1, 0[s2]
    and s1, s1, t0
    and s2, s1, t0
    add.l s1, s2, 2
    and s2, s1, t0
    st.b s2, 0[s0]
    # gValidHuffTables -> t0
    movei t0, (gValidHuffTables) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gValidHuffTables) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s1, 0[t0]
    movei t0, 255
    and s1, s1, t0
    and s2, s1, t0
    ldu.b s1, 0[t8]
    and s1, s1, t0
    and s3, s1, t0
    movei t0, 1
    lsl s1, t0, s3
    and s3, s2, s1
    bne s3, zero, .L827
    bra .L828
.L827:
    # gValidHuffTables -> t0
    movei t0, (gValidHuffTables) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gValidHuffTables) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s1, 0[t0]
    movei t0, 255
    and s1, s1, t0
    and s2, s1, t0
    ldu.b s1, 0[s0]
    and s1, s1, t0
    and s3, s1, t0
    movei t0, 1
    lsl s1, t0, s3
    and s3, s2, s1
    bne s3, zero, .L835
    bra .L828
.L835:
    bra .L830
.L828:
    movei t0, 24
    st.b t0, 0[t6]
    bra .L832
.L830:
    ldu.b s1, 0[t7]
    movei t0, 255
    and s1, s1, t0
    movei t1, 1
    adds.l s2, s1, t1
    and s2, s2, t0
    st.b s2, 0[t7]
    bra .L825
.L831:
    st.b zero, 0[t6]
.L832:
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    add.l sp, sp, 56
    jump lr
checkQuantTables:
    add.l sp, sp, -56
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    add.l t6, sp, 32
    add.l t7, sp, 36
    add.l t8, sp, 40
    st.b zero, 36[sp]
.L839:
    ldu.b s0, 0[t7]
    movei t0, 255
    and s0, s0, t0
    and s1, s0, t0
    # gCompsInScan -> t0
    movei t0, (gCompsInScan) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInScan) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s0, 0[t0]
    movei t0, 255
    and s0, s0, t0
    and s2, s0, t0
    bge s1, s2, .L846
    bra .L840
.L846:
    bra .L844
.L840:
    ldu.b s0, 0[t7]
    movei t0, 255
    and s0, s0, t0
    and s1, s0, t0
    # gCompList -> s0
    movei s0, (gCompList) >> 16
    movei t4, 16
    lsl s0, s0, t4
    movei t5, (gCompList) & 0xFFFF
    adds.l s0, s0, t5
    adds.l s0, s0, s1
    ldu.b s1, 0[s0]
    and s1, s1, t0
    and s0, s1, t0
    # gCompQuant -> s1
    movei s1, (gCompQuant) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (gCompQuant) & 0xFFFF
    adds.l s1, s1, t5
    adds.l s1, s1, s0
    ldu.b s0, 0[s1]
    and s0, s0, t0
    and s1, s0, t0
    sen s0, s1, zero
    move t2, s0
    movei t0, 1
    and t2, t2, t0
    st.q t2, 48[sp]
    movei t1, 2
    movei t2, 1
    smove s1, t2
    cmove.ne s1, s0, t1
    movei t0, 255
    and s0, s1, t0
    st.b s0, 0[t8]
    # gValidQuantTables -> t0
    movei t0, (gValidQuantTables) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gValidQuantTables) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s0, 0[t0]
    movei t0, 255
    and s0, s0, t0
    and s1, s0, t0
    ldu.b s0, 0[t8]
    and s0, s0, t0
    and s2, s0, t0
    and s0, s1, s2
    bne s0, zero, .L847
    bra .L841
.L847:
    bra .L843
.L841:
    movei t0, 23
    st.b t0, 0[t6]
    bra .L845
.L843:
    ldu.b s0, 0[t7]
    movei t0, 255
    and s0, s0, t0
    movei t1, 1
    adds.l s1, s0, t1
    and s1, s1, t0
    st.b s1, 0[t7]
    bra .L839
.L844:
    st.b zero, 0[t6]
.L845:
    ldu.b a0, 0[t6]
    movei t0, 255
    and a0, a0, t0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    add.l sp, sp, 56
    jump lr
fixInBuffer:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    # gBitsLeft -> t0
    movei t0, (gBitsLeft) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    bge zero, t7, .L853
    bra .L851
.L853:
    bra .L852
.L851:
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    movei t0, 255
    and a0, t6, t0
    call lr, stuffChar
.L852:
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    lsr t6, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    movei t0, 255
    and a0, t6, t0
    call lr, stuffChar
    movei t0, 8
    # gBitsLeft -> t1
    movei t1, (gBitsLeft) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gBitsLeft) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei a0, 8
    call lr, getBits2
    st.l a0, 16[sp]
    movei a0, 8
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump getBits2
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
processMarkers:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    smove t6, a0
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    st.l t6, 44[sp]
.L857:
    call lr, nextMarker
    st.b a0, 0[s2]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 192
    beq t7, t1, .L868
    bra .L867
.L868:
    bra .L858
.L867:
    movei t1, 193
    beq t7, t1, .L870
    bra .L869
.L870:
    bra .L858
.L869:
    movei t1, 194
    beq t7, t1, .L872
    bra .L871
.L872:
    bra .L858
.L871:
    movei t1, 195
    beq t7, t1, .L874
    bra .L873
.L874:
    bra .L858
.L873:
    movei t1, 197
    beq t7, t1, .L876
    bra .L875
.L876:
    bra .L858
.L875:
    movei t1, 198
    beq t7, t1, .L878
    bra .L877
.L878:
    bra .L858
.L877:
    movei t1, 199
    beq t7, t1, .L880
    bra .L879
.L880:
    bra .L858
.L879:
    movei t1, 201
    beq t7, t1, .L882
    bra .L881
.L882:
    bra .L858
.L881:
    movei t1, 202
    beq t7, t1, .L884
    bra .L883
.L884:
    bra .L858
.L883:
    movei t1, 203
    beq t7, t1, .L886
    bra .L885
.L886:
    bra .L858
.L885:
    movei t1, 205
    beq t7, t1, .L888
    bra .L887
.L888:
    bra .L858
.L887:
    movei t1, 206
    beq t7, t1, .L890
    bra .L889
.L890:
    bra .L858
.L889:
    movei t1, 207
    beq t7, t1, .L892
    bra .L891
.L892:
    bra .L858
.L891:
    movei t1, 216
    beq t7, t1, .L894
    bra .L893
.L894:
    bra .L858
.L893:
    movei t1, 217
    beq t7, t1, .L896
    bra .L895
.L896:
    bra .L858
.L895:
    movei t1, 218
    beq t7, t1, .L898
    bra .L897
.L898:
    bra .L858
.L897:
    movei t1, 196
    beq t7, t1, .L900
    bra .L899
.L900:
    bra .L859
.L899:
    movei t1, 204
    beq t7, t1, .L902
    bra .L901
.L902:
    bra .L860
.L901:
    movei t1, 219
    beq t7, t1, .L904
    bra .L903
.L904:
    bra .L861
.L903:
    movei t1, 221
    beq t7, t1, .L906
    bra .L905
.L906:
    bra .L862
.L905:
    movei t1, 200
    beq t7, t1, .L908
    bra .L907
.L908:
    bra .L863
.L907:
    movei t1, 208
    beq t7, t1, .L910
    bra .L909
.L910:
    bra .L863
.L909:
    movei t1, 209
    beq t7, t1, .L912
    bra .L911
.L912:
    bra .L863
.L911:
    movei t1, 210
    beq t7, t1, .L914
    bra .L913
.L914:
    bra .L863
.L913:
    movei t1, 211
    beq t7, t1, .L916
    bra .L915
.L916:
    bra .L863
.L915:
    movei t1, 212
    beq t7, t1, .L918
    bra .L917
.L918:
    bra .L863
.L917:
    movei t1, 213
    beq t7, t1, .L920
    bra .L919
.L920:
    bra .L863
.L919:
    movei t1, 214
    beq t7, t1, .L922
    bra .L921
.L922:
    bra .L863
.L921:
    movei t1, 215
    beq t7, t1, .L924
    bra .L923
.L924:
    bra .L863
.L923:
    movei t1, 1
    beq t7, t1, .L926
    bra .L864
.L926:
    bra .L863
    bra .L864
.L858:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    ldu.l t7, 0[s1]
    st.b t6, 0[t7]
    st.b zero, 0[s0]
    bra .L866
.L859:
    call lr, readDHTMarker
    st.l a0, 52[sp]
    bra .L857
.L860:
    movei t0, 17
    st.b t0, 0[s0]
    bra .L866
.L861:
    call lr, readDQTMarker
    st.l a0, 56[sp]
    bra .L857
.L862:
    call lr, readDRIMarker
    st.l a0, 60[sp]
    bra .L857
.L863:
    movei t0, 18
    st.b t0, 0[s0]
    bra .L866
.L864:
    call lr, skipVariableMarker
    st.l a0, 64[sp]
    bra .L857
.L866:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 72
    jump lr
readSOSMarker:
    add.l sp, sp, -104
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
    add.l s2, sp, 80
    add.l s3, sp, 84
    add.l s4, sp, 88
    add.l s5, sp, 92
    movei a0, 16
    call lr, getBits1
    st.w a0, 0[s2]
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    # gCompsInScan -> t1
    movei t1, (gCompsInScan) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gCompsInScan) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, -3
    and t7, t6, t0
    st.w t7, 0[s2]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
    and s6, t6, t0
    adds.l t6, t8, s6
    add.l t8, t6, 3
    beq t7, t8, .L930
    bra .L932
.L930:
    # gCompsInScan -> t0
    movei t0, (gCompsInScan) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInScan) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 1
    bge t7, t1, .L931
    bra .L932
.L931:
    # gCompsInScan -> t0
    movei t0, (gCompsInScan) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInScan) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 3
    bge t0, t7, .L952
    bra .L932
.L952:
    bra .L933
.L932:
    movei t0, 14
    st.b t0, 0[s0]
    bra .L949
.L933:
    st.b zero, 0[s1]
.L934:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCompsInScan -> t0
    movei t0, (gCompsInScan) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInScan) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    bge t7, t8, .L953
    bra .L935
.L953:
    bra .L945
.L935:
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s3]
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s4]
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, -2
    and t7, t6, t0
    st.w t7, 0[s2]
    st.b zero, 0[s5]
.L936:
    ldu.b t6, 0[s5]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    bge t7, t8, .L954
    bra .L937
.L954:
    bra .L941
.L937:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s5]
    and t6, t6, t0
    and t8, t6, t0
    # gCompIdent -> t6
    movei t6, (gCompIdent) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompIdent) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t8
    adds.l t6, t6, t8
    ldu.b t8, 0[t6]
    and t8, t8, t0
    and t6, t8, t0
    bne t7, t6, .L955
    bra .L941
.L955:
    bra .L940
    bra .L941
.L940:
    ldu.b t6, 0[s5]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s5]
    bra .L936
.L941:
    ldu.b t6, 0[s5]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    blt t7, t8, .L956
    bra .L942
.L956:
    bra .L943
.L942:
    movei t0, 15
    st.b t0, 0[s0]
    bra .L949
.L943:
    ldu.b t6, 0[s5]
    movei t0, 255
    and t6, t6, t0
    ldu.b t7, 0[s1]
    and t7, t7, t0
    and t8, t7, t0
    # gCompList -> t7
    movei t7, (gCompList) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gCompList) & 0xFFFF
    adds.l t7, t7, t5
    adds.l t7, t7, t8
    st.b t6, 0[t7]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    lsr t6, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    and t7, t6, 15
    and t6, t7, t0
    ldu.b t7, 0[s5]
    and t7, t7, t0
    and t8, t7, t0
    # gCompDCTab -> t7
    movei t7, (gCompDCTab) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gCompDCTab) & 0xFFFF
    adds.l t7, t7, t5
    adds.l t7, t7, t8
    st.b t6, 0[t7]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 15
    and t7, t6, t0
    ldu.b t6, 0[s5]
    and t6, t6, t0
    and t8, t6, t0
    # gCompACTab -> t6
    movei t6, (gCompACTab) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompACTab) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t8
    adds.l t6, t6, t8
    st.b t7, 0[t6]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    bra .L934
.L945:
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    # spectral_start -> t1
    movei t1, (spectral_start) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (spectral_start) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    # spectral_end -> t1
    movei t1, (spectral_end) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (spectral_end) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    movei a0, 4
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    # successive_high -> t1
    movei t1, (successive_high) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (successive_high) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    movei a0, 4
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    # successive_low -> t1
    movei t1, (successive_low) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (successive_low) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, -3
    and t7, t6, t0
    st.w t7, 0[s2]
.L946:
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L957
    bra .L947
.L957:
    bra .L948
.L947:
    movei a0, 8
    call lr, getBits1
    st.l a0, 96[sp]
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    st.w t7, 0[s2]
    bra .L946
.L948:
    st.b zero, 0[s0]
.L949:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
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
getBits1:
    add.l sp, sp, -16
    smove t6, a0
    st.b t6, 8[sp]
    movei t0, 255
    and t6, t6, t0
    smove a0, t6
    movei a1, 0
    add.l sp, sp, 16
    jump getBits
    add.l sp, sp, 16
    jump lr
nextMarker:
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 32
    add.l s1, sp, 36
    st.b zero, 36[sp]
.L965:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    movei a0, 8
    call lr, getBits1
    smove t6, a0
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s0]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 255
    beq t7, t1, .L968
    bra .L965
.L968:
    movei a0, 8
    call lr, getBits1
    smove t6, a0
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s0]
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 255
    bne t7, t1, .L971
    bra .L968
.L971:
    ldu.b t6, 0[s0]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    bne t7, zero, .L972
    bra .L965
.L972:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 40
    jump lr
readDHTMarker:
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
    add.l s0, sp, 104
    add.l s1, sp, 108
    add.l s2, sp, 124
    add.l s3, sp, 128
    add.l s4, sp, 132
    add.l s5, sp, 136
    add.l s6, sp, 140
    add.l s7, sp, 144
    add.l s8, sp, 148
    add.l s9, sp, 152
    add.l s10, sp, 156
    movei a0, 16
    call lr, getBits1
    st.w a0, 0[s2]
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 2
    bge t7, t1, .L1000
    bra .L979
.L1000:
    bra .L980
.L979:
    movei t0, 4
    st.b t0, 0[s0]
    bra .L999
.L980:
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, -2
    and t7, t6, t0
    st.w t7, 0[s2]
.L981:
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L1001
    bra .L982
.L1001:
    bra .L998
.L982:
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s5]
    ldu.b t6, 0[s5]
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 15
    movei t0, 1
    bge t0, t6, .L983
    bra .L984
.L983:
    ldu.b t6, 0[s5]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 240
    movei t0, 16
    bge t0, t6, .L1003
    bra .L984
.L1003:
    bra .L985
.L984:
    movei t0, 3
    st.b t0, 0[s0]
    bra .L999
.L985:
    ldu.b t6, 0[s5]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 3
    lsr t6, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    and t7, t6, 2
    ldu.b t6, 0[s5]
    and t6, t6, t0
    and t8, t6, t0
    and t6, t8, 1
    adds.l t8, t7, t6
    and t6, t8, t0
    st.b t6, 0[s4]
    ldu.b a0, 0[s4]
    and a0, a0, t0
    call lr, getHuffTable
    st.l a0, 0[s7]
    ldu.b a0, 0[s4]
    movei t0, 255
    and a0, a0, t0
    call lr, getHuffVal
    st.l a0, 0[s6]
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 1
    lsl t6, t0, t7
    # gValidHuffTables -> t0
    movei t0, (gValidHuffTables) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gValidHuffTables) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    or t7, t8, t6
    and t6, t7, t0
    # gValidHuffTables -> t1
    movei t1, (gValidHuffTables) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gValidHuffTables) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    st.w zero, 0[s8]
    st.b zero, 0[s3]
.L986:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 15
    blt t0, t7, .L1004
    bra .L987
.L1004:
    bra .L989
.L987:
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s10]
    ldu.b t6, 0[s10]
    and t6, t6, t0
    ldu.b t7, 0[s3]
    and t7, t7, t0
    and t8, t7, t0
    smove t1, t8
    adds.l t7, s1, t8
    st.b t6, 0[t7]
    ldu.w t6, 0[s8]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s10]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    adds.l t6, t7, t8
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s8]
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s3]
    bra .L986
.L989:
    ldu.w t6, 0[s8]
    movei t0, 65535
    and t6, t6, t0
    and t2, t6, t0
    st.l t2, 160[sp]
    ldu.b a0, 0[s4]
    movei t0, 255
    and a0, a0, t0
    call lr, getMaxHuffCodes
    smove t7, a0
    movei t0, 65535
    and t6, a0, t0
    ldu.l t1, 160[sp]
    bge t6, t1, .L1005
    bra .L990
.L1005:
    bra .L991
.L990:
    movei t0, 2
    st.b t0, 0[s0]
    bra .L999
.L991:
    st.b zero, 0[s3]
.L992:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s8]
    movei t0, 65535
    and t6, t6, t0
    and t8, t6, t0
    bge t7, t8, .L1006
    bra .L993
.L1006:
    bra .L995
.L993:
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    ldu.l t6, 0[s6]
    ldu.b t8, 0[s3]
    and t8, t8, t0
    and t2, t8, t0
    st.l t2, 164[sp]
    smove t1, t2
    adds.l t8, t6, t2
    st.b t7, 0[t8]
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s3]
    bra .L992
.L995:
    ldu.w t6, 0[s8]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, 17
    and t7, t6, t0
    st.w t7, 0[s9]
    ldu.w t6, 0[s2]
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s9]
    and t6, t6, t0
    and t8, t6, t0
    bge t7, t8, .L1007
    bra .L996
.L1007:
    bra .L997
.L996:
    movei t0, 4
    st.b t0, 0[s0]
    bra .L999
.L997:
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s9]
    and t6, t6, t0
    and t8, t6, t0
    subs.l t6, t7, t8
    and t7, t6, t0
    st.w t7, 0[s2]
    smove a0, s1
    ldu.l a1, 0[s7]
    call lr, huffCreate
    bra .L981
.L998:
    st.b zero, 0[s0]
.L999:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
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
readDQTMarker:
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
    add.l s0, sp, 80
    add.l s1, sp, 84
    add.l s2, sp, 88
    add.l s3, sp, 92
    add.l s4, sp, 96
    add.l s5, sp, 100
    add.l s6, sp, 104
    movei a0, 16
    call lr, getBits1
    st.w a0, 0[s1]
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 2
    bge t7, t1, .L1032
    bra .L1011
.L1032:
    bra .L1012
.L1011:
    movei t0, 5
    st.b t0, 0[s0]
    bra .L1031
.L1012:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, -2
    and t7, t6, t0
    st.w t7, 0[s1]
.L1013:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L1033
    bra .L1014
.L1033:
    bra .L1030
.L1014:
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s3]
    ldu.b t6, 0[s3]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 4
    lsr t6, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    and t7, t6, t0
    st.b t7, 0[s4]
    ldu.b t6, 0[s3]
    and t6, t6, t0
    and t7, t6, t0
    and t6, t7, 15
    and t7, t6, t0
    st.b t7, 0[s3]
    ldu.b t6, 0[s3]
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 1
    bge t0, t7, .L1034
    bra .L1015
.L1034:
    bra .L1016
.L1015:
    movei t0, 6
    st.b t0, 0[s0]
    bra .L1031
.L1016:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    sen t6, t7, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 112[sp]
    movei t1, 2
    movei t2, 1
    smove t7, t2
    cmove.ne t7, t6, t1
    # gValidQuantTables -> t0
    movei t0, (gValidQuantTables) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gValidQuantTables) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    or t6, t8, t7
    and t7, t6, t0
    # gValidQuantTables -> t1
    movei t1, (gValidQuantTables) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gValidQuantTables) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    st.b zero, 0[s2]
.L1017:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 64
    bge t7, t1, .L1035
    bra .L1018
.L1035:
    bra .L1025
.L1018:
    movei a0, 8
    call lr, getBits1
    st.w a0, 0[s6]
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L1036
    bra .L1019
.L1036:
    bra .L1020
.L1019:
    ldu.w t6, 0[s6]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    lsl s7, t7, t1
    movei a0, 8
    call lr, getBits1
    movei t0, 65535
    and t7, a0, t0
    adds.l t6, s7, t7
    and t7, t6, t0
    st.w t7, 0[s6]
.L1020:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L1037
    bra .L1021
.L1037:
    bra .L1022
.L1021:
    ldu.w t6, 0[s6]
    movei t0, 65535
    and t6, t6, t0
    ldu.b t7, 0[s2]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    # gQuant1 -> t7
    movei t7, (gQuant1) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gQuant1) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 1
    lsl t1, t8, t0
    adds.l t7, t7, t1
    st.w t6, 0[t7]
    bra .L1024
.L1022:
    ldu.w t6, 0[s6]
    movei t0, 65535
    and t6, t6, t0
    ldu.b t7, 0[s2]
    movei t0, 255
    and t7, t7, t0
    and t8, t7, t0
    # gQuant0 -> t7
    movei t7, (gQuant0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (gQuant0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 1
    lsl t1, t8, t0
    adds.l t7, t7, t1
    st.w t6, 0[t7]
.L1024:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s2]
    bra .L1017
.L1025:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    sen t6, t7, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 120[sp]
    # gQuant1 -> t1
    movei t1, (gQuant1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gQuant1) & 0xFFFF
    adds.l t1, t1, t5
    # gQuant0 -> t2
    movei t2, (gQuant0) >> 16
    movei t4, 16
    lsl t2, t2, t4
    movei t5, (gQuant0) & 0xFFFF
    adds.l t2, t2, t5
    smove a0, t2
    cmove.ne a0, t6, t1
    call lr, createWinogradQuant
    movei t0, 65
    st.w t0, 0[s5]
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L1038
    bra .L1026
.L1038:
    bra .L1027
.L1026:
    ldu.w t6, 0[s5]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, 64
    and t7, t6, t0
    st.w t7, 0[s5]
.L1027:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s5]
    and t6, t6, t0
    and t8, t6, t0
    bge t7, t8, .L1039
    bra .L1028
.L1039:
    bra .L1029
.L1028:
    movei t0, 21
    st.b t0, 0[s0]
    bra .L1031
.L1029:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.w t6, 0[s5]
    and t6, t6, t0
    and t8, t6, t0
    subs.l t6, t7, t8
    and t7, t6, t0
    st.w t7, 0[s1]
    bra .L1013
.L1030:
    st.b zero, 0[s0]
.L1031:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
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
readDRIMarker:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 24
    movei a0, 16
    call lr, getBits1
    smove t6, a0
    movei t0, 65535
    and t7, a0, t0
    movei t1, 4
    beq t7, t1, .L1046
    bra .L1043
.L1046:
    bra .L1044
.L1043:
    movei t0, 13
    st.b t0, 0[s0]
    bra .L1045
.L1044:
    movei a0, 16
    call lr, getBits1
    smove t6, a0
    # gRestartInterval -> t1
    movei t1, (gRestartInterval) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gRestartInterval) & 0xFFFF
    adds.l t1, t1, t5
    st.w a0, 0[t1]
    st.b zero, 0[s0]
.L1045:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
skipVariableMarker:
    add.l sp, sp, -48
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    add.l s0, sp, 32
    add.l s1, sp, 36
    movei a0, 16
    call lr, getBits1
    st.w a0, 0[s1]
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 2
    bge t7, t1, .L1056
    bra .L1050
.L1056:
    bra .L1051
.L1050:
    movei t0, 12
    st.b t0, 0[s0]
    bra .L1055
.L1051:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    add.l t6, t7, -2
    and t7, t6, t0
    st.w t7, 0[s1]
.L1052:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L1057
    bra .L1053
.L1057:
    bra .L1054
.L1053:
    movei a0, 8
    call lr, getBits1
    st.l a0, 40[sp]
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    st.w t7, 0[s1]
    bra .L1052
.L1054:
    st.b zero, 0[s0]
.L1055:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    add.l sp, sp, 48
    jump lr
createWinogradQuant:
    add.l sp, sp, -56
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    smove t6, a0
    add.l t7, sp, 40
    add.l t8, sp, 44
    add.l s0, sp, 48
    st.l t6, 40[sp]
    st.b zero, 44[sp]
.L1061:
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    and s1, t6, t0
    movei t1, 64
    bge s1, t1, .L1065
    bra .L1062
.L1065:
    bra .L1059
.L1062:
    ldu.l t6, 0[t7]
    ldu.b s1, 0[t8]
    movei t0, 255
    and s1, s1, t0
    and s2, s1, t0
    movei t0, 1
    lsl t1, s2, t0
    adds.l s1, t6, t1
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    st.l t6, 0[s0]
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    and s1, t6, t0
    # gWinogradQuant -> t6
    movei t6, (gWinogradQuant) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gWinogradQuant) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, s1
    ldu.b s1, 0[t6]
    and s1, s1, t0
    and t6, s1, t0
    ldu.l s1, 0[s0]
    mulu s1, t6
    getmd P, s2
    st.l s2, 0[s0]
    ldu.l t6, 0[s0]
    add.l s1, t6, 4
    movei t1, 3
    lsr t6, s1, t1
    slts t3, s1, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    movei t0, 65535
    and s1, t6, t0
    ldu.l t6, 0[t7]
    ldu.b s2, 0[t8]
    movei t0, 255
    and s2, s2, t0
    and s3, s2, t0
    movei t0, 1
    lsl t1, s3, t0
    adds.l s2, t6, t1
    st.w s1, 0[s2]
    ldu.b t6, 0[t8]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l s1, t6, t1
    and s1, s1, t0
    st.b s1, 0[t8]
    bra .L1061
.L1059:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    add.l sp, sp, 56
    jump lr
getHuffTable:
    add.l sp, sp, -16
    smove t6, a0
    add.l t7, sp, 8
    st.b t6, 12[sp]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    beq t8, zero, .L1076
    bra .L1075
.L1076:
    bra .L1069
.L1075:
    movei t1, 1
    beq t8, t1, .L1078
    bra .L1077
.L1078:
    bra .L1070
.L1077:
    movei t1, 2
    beq t8, t1, .L1080
    bra .L1079
.L1080:
    bra .L1071
.L1079:
    movei t1, 3
    beq t8, t1, .L1082
    bra .L1073
.L1082:
    bra .L1072
    bra .L1073
.L1069:
    # gHuffTab0 -> t0
    movei t0, (gHuffTab0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gHuffTab0) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 0[t7]
    bra .L1074
.L1070:
    # gHuffTab1 -> t0
    movei t0, (gHuffTab1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gHuffTab1) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 0[t7]
    bra .L1074
.L1071:
    # gHuffTab2 -> t0
    movei t0, (gHuffTab2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gHuffTab2) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 0[t7]
    bra .L1074
.L1072:
    # gHuffTab3 -> t0
    movei t0, (gHuffTab3) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gHuffTab3) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 0[t7]
    bra .L1074
.L1073:
    st.l zero, 0[t7]
.L1074:
    ldu.l a0, 0[t7]
    add.l sp, sp, 16
    jump lr
getHuffVal:
    add.l sp, sp, -16
    smove t6, a0
    add.l t7, sp, 8
    st.b t6, 12[sp]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    beq t8, zero, .L1093
    bra .L1092
.L1093:
    bra .L1086
.L1092:
    movei t1, 1
    beq t8, t1, .L1095
    bra .L1094
.L1095:
    bra .L1087
.L1094:
    movei t1, 2
    beq t8, t1, .L1097
    bra .L1096
.L1097:
    bra .L1088
.L1096:
    movei t1, 3
    beq t8, t1, .L1099
    bra .L1090
.L1099:
    bra .L1089
    bra .L1090
.L1086:
    # gHuffVal0 -> t0
    movei t0, (gHuffVal0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gHuffVal0) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 0[t7]
    bra .L1091
.L1087:
    # gHuffVal1 -> t0
    movei t0, (gHuffVal1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gHuffVal1) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 0[t7]
    bra .L1091
.L1088:
    # gHuffVal2 -> t0
    movei t0, (gHuffVal2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gHuffVal2) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 0[t7]
    bra .L1091
.L1089:
    # gHuffVal3 -> t0
    movei t0, (gHuffVal3) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gHuffVal3) & 0xFFFF
    adds.l t0, t0, t5
    st.l t0, 0[t7]
    bra .L1091
.L1090:
    st.l zero, 0[t7]
.L1091:
    ldu.l a0, 0[t7]
    add.l sp, sp, 16
    jump lr
getMaxHuffCodes:
    add.l sp, sp, -24
    smove t6, a0
    st.b t6, 8[sp]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 2
    slts t6, t7, t1
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 16[sp]
    movei t1, 12
    movei t2, 255
    smove a0, t2
    cmove.ne a0, t6, t1
    movei t0, 65535
    and a0, a0, t0
    add.l sp, sp, 24
    jump lr
huffCreate:
    add.l sp, sp, -88
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 64
    add.l s0, sp, 68
    add.l s1, sp, 72
    add.l s2, sp, 76
    add.l s3, sp, 80
    add.l s4, sp, 84
    st.l t6, 64[sp]
    st.l t7, 68[sp]
    st.b zero, 72[sp]
    st.b zero, 76[sp]
    st.w zero, 80[sp]
.L1106:
    ldu.l t6, 0[t8]
    ldu.b t7, 0[s1]
    movei t0, 255
    and t7, t7, t0
    and s5, t7, t0
    smove t1, s5
    adds.l t7, t6, s5
    ldu.b t6, 0[t7]
    and t6, t6, t0
    st.b t6, 0[s4]
    ldu.b t6, 0[s4]
    and t6, t6, t0
    beq t6, zero, .L1107
    bra .L1108
.L1107:
    ldu.l t6, 0[s0]
    smove t7, t6
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and s5, t6, t0
    movei t0, 1
    lsl t1, s5, t0
    adds.l t6, t7, t1
    st.w zero, 0[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 32
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and s5, t6, t0
    movei t0, 1
    lsl t1, s5, t0
    adds.l t6, t7, t1
    movei t0, 65535
    st.w t0, 0[t6]
    ldu.l t6, 0[s0]
    add.l t7, t6, 64
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and s5, t6, t0
    smove t1, s5
    adds.l t6, t7, s5
    st.b zero, 0[t6]
    bra .L1109
.L1108:
    ldu.w t6, 0[s3]
    movei t0, 65535
    and t6, t6, t0
    ldu.l t7, 0[s0]
    smove s5, t7
    ldu.b t7, 0[s1]
    movei t0, 255
    and t7, t7, t0
    and s6, t7, t0
    movei t0, 1
    lsl t1, s6, t0
    adds.l t7, s5, t1
    st.w t6, 0[t7]
    ldu.w t6, 0[s3]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    and s5, t6, t0
    adds.l t6, t7, s5
    add.l t7, t6, -1
    movei t0, 65535
    and t6, t7, t0
    ldu.l t7, 0[s0]
    add.l s5, t7, 32
    ldu.b t7, 0[s1]
    movei t0, 255
    and t7, t7, t0
    and s6, t7, t0
    movei t0, 1
    lsl t1, s6, t0
    adds.l t7, s5, t1
    st.w t6, 0[t7]
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    ldu.l t7, 0[s0]
    add.l s5, t7, 64
    ldu.b t7, 0[s1]
    and t7, t7, t0
    and s6, t7, t0
    smove t1, s6
    adds.l t7, s5, s6
    st.b t6, 0[t7]
    ldu.b t6, 0[s2]
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s4]
    and t6, t6, t0
    and s5, t6, t0
    adds.l t6, t7, s5
    and t7, t6, t0
    st.b t7, 0[s2]
    ldu.w t6, 0[s3]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    and s5, t6, t0
    adds.l t6, t7, s5
    movei t0, 65535
    and t7, t6, t0
    st.w t7, 0[s3]
.L1109:
    ldu.w t6, 0[s3]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 1
    lsl t6, t7, t1
    and t7, t6, t0
    st.w t7, 0[s3]
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 15
    bge t0, t7, .L1114
    bra .L1104
.L1114:
    bra .L1106
    bra .L1104
    bra .L1106
.L1104:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    add.l sp, sp, 88
    jump lr
locateSOIMarker:
    add.l sp, sp, -64
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    add.l s0, sp, 48
    add.l s1, sp, 52
    add.l s2, sp, 56
    add.l s3, sp, 60
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s2]
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s3]
    ldu.b t6, 0[s2]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 255
    bne t7, t1, .L1135
    bra .L1118
.L1135:
    bra .L1120
.L1118:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 216
    bne t7, t1, .L1136
    bra .L1119
.L1136:
    bra .L1120
.L1119:
    st.b zero, 0[s0]
    bra .L1134
.L1120:
    movei t0, 4096
    st.w t0, 0[s1]
.L1121:
    ldu.w t6, 0[s1]
    movei t0, 65535
    and t6, t6, t0
    movei t1, 65535
    adds.l t7, t6, t1
    and t7, t7, t0
    st.w t7, 0[s1]
    and t6, t7, t0
    bne t6, zero, .L1137
    bra .L1122
.L1137:
    bra .L1123
.L1122:
    movei t0, 19
    st.b t0, 0[s0]
    bra .L1134
.L1123:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    st.b t6, 0[s2]
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    st.b t7, 0[s3]
    ldu.b t6, 0[s2]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 255
    bne t7, t1, .L1138
    bra .L1124
.L1138:
    bra .L1121
.L1124:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 216
    bne t7, t1, .L1139
    bra .L1131
.L1139:
    bra .L1126
    bra .L1131
.L1126:
    ldu.b t6, 0[s3]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 217
    bne t7, t1, .L1140
    bra .L1127
.L1140:
    bra .L1121
.L1127:
    movei t0, 19
    st.b t0, 0[s0]
    bra .L1134
    bra .L1121
.L1131:
    # gBitBuf -> t0
    movei t0, (gBitBuf) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gBitBuf) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 8
    lsr t6, t7, t1
    slts t3, t7, zero
    subs.l t3, zero, t3
    movei t4, 32
    subs.l t4, t4, t1
    lsl t3, t3, t4
    cmove t3, t1, zero
    or t6, t6, t3
    and t7, t6, 255
    movei t0, 255
    and t6, t7, t0
    st.b t6, 0[s3]
    ldu.b t6, 0[s3]
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 255
    beq t7, t1, .L1141
    bra .L1132
.L1141:
    bra .L1133
.L1132:
    movei t0, 19
    st.b t0, 0[s0]
    bra .L1134
.L1133:
    st.b zero, 0[s0]
.L1134:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 64
    jump lr
readSOFMarker:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    add.l s0, sp, 40
    add.l s1, sp, 44
    add.l s2, sp, 48
    movei a0, 16
    call lr, getBits1
    st.w a0, 0[s2]
    movei a0, 8
    call lr, getBits1
    smove t6, a0
    movei t0, 65535
    and t7, a0, t0
    movei t1, 8
    beq t7, t1, .L1164
    bra .L1145
.L1164:
    bra .L1146
.L1145:
    movei t0, 7
    st.b t0, 0[s0]
    bra .L1163
.L1146:
    movei a0, 16
    call lr, getBits1
    # gImageYSize -> t1
    movei t1, (gImageYSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gImageYSize) & 0xFFFF
    adds.l t1, t1, t5
    st.w a0, 0[t1]
    ldu.w t6, 0[t1]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L1165
    bra .L1147
.L1165:
    bra .L1148
.L1147:
    # gImageYSize -> t0
    movei t0, (gImageYSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gImageYSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 16384
    bge t0, t7, .L1166
    bra .L1148
.L1166:
    bra .L1149
.L1148:
    movei t0, 8
    st.b t0, 0[s0]
    bra .L1163
.L1149:
    movei a0, 16
    call lr, getBits1
    # gImageXSize -> t1
    movei t1, (gImageXSize) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gImageXSize) & 0xFFFF
    adds.l t1, t1, t5
    st.w a0, 0[t1]
    ldu.w t6, 0[t1]
    movei t0, 65535
    and t6, t6, t0
    beq t6, zero, .L1167
    bra .L1150
.L1167:
    bra .L1151
.L1150:
    # gImageXSize -> t0
    movei t0, (gImageXSize) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gImageXSize) & 0xFFFF
    adds.l t0, t0, t5
    ldu.w t6, 0[t0]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 16384
    bge t0, t7, .L1168
    bra .L1151
.L1168:
    bra .L1152
.L1151:
    movei t0, 9
    st.b t0, 0[s0]
    bra .L1163
.L1152:
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    # gCompsInFrame -> t1
    movei t1, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t0, 3
    bge t0, t7, .L1169
    bra .L1153
.L1169:
    bra .L1154
.L1153:
    movei t0, 10
    st.b t0, 0[s0]
    bra .L1163
.L1154:
    ldu.w t6, 0[s2]
    movei t0, 65535
    and t6, t6, t0
    and t7, t6, t0
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and s2, t6, t0
    adds.l t6, t8, s2
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    and s2, t8, t0
    adds.l t8, t6, s2
    add.l t6, t8, 8
    beq t7, t6, .L1170
    bra .L1155
.L1170:
    bra .L1156
.L1155:
    movei t0, 11
    st.b t0, 0[s0]
    bra .L1163
.L1156:
    st.b zero, 0[s1]
.L1157:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    # gCompsInFrame -> t0
    movei t0, (gCompsInFrame) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (gCompsInFrame) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    bge t7, t8, .L1171
    bra .L1158
.L1171:
    bra .L1162
.L1158:
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    # gCompIdent -> t6
    movei t6, (gCompIdent) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompIdent) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t8
    st.b t7, 0[t6]
    movei a0, 4
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    # gCompHSamp -> t6
    movei t6, (gCompHSamp) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompHSamp) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t8
    st.b t7, 0[t6]
    movei a0, 4
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    # gCompVSamp -> t6
    movei t6, (gCompVSamp) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompVSamp) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t8
    st.b t7, 0[t6]
    movei a0, 8
    call lr, getBits1
    movei t0, 255
    and t7, a0, t0
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t8, t6, t0
    # gCompQuant -> t6
    movei t6, (gCompQuant) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompQuant) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t8
    st.b t7, 0[t6]
    ldu.b t6, 0[s1]
    and t6, t6, t0
    and t7, t6, t0
    # gCompQuant -> t6
    movei t6, (gCompQuant) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (gCompQuant) & 0xFFFF
    adds.l t6, t6, t5
    smove t1, t7
    adds.l t6, t6, t7
    ldu.b t7, 0[t6]
    and t7, t7, t0
    and t6, t7, t0
    movei t0, 1
    bge t0, t6, .L1172
    bra .L1159
.L1172:
    bra .L1161
.L1159:
    movei t0, 36
    st.b t0, 0[s0]
    bra .L1163
.L1161:
    ldu.b t6, 0[s1]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    st.b t7, 0[s1]
    bra .L1157
.L1162:
    st.b zero, 0[s0]
.L1163:
    ldu.b a0, 0[s0]
    movei t0, 255
    and a0, a0, t0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 56
    jump lr
pjpeg_need_bytes_callback:
    add.l sp, sp, -96
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    smove s0, a3
    add.l s1, sp, 64
    add.l s2, sp, 68
    add.l s3, sp, 72
    add.l s4, sp, 76
    add.l s5, sp, 80
    st.l t6, 64[sp]
    st.b t7, 68[sp]
    st.l t8, 72[sp]
    st.l s0, 76[sp]
    # jpeg_off -> t0
    movei t0, (jpeg_off) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (jpeg_off) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t0, 570
    subs.l t7, t0, t6
    ldu.b t6, 68[sp]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    bgeu t7, t8, .L1179
    bra .L1176
.L1179:
    bra .L1177
.L1176:
    # jpeg_off -> t0
    movei t0, (jpeg_off) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (jpeg_off) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t0, 570
    subs.l t7, t0, t6
    smove t6, t7
    bra .L1178
.L1177:
    ldu.b t6, 0[s2]
    movei t0, 255
    and t6, t6, t0
    and t8, t6, t0
    smove t6, t8
.L1178:
    st.l t6, 0[s5]
    ldu.l a0, 0[s1]
    # jpeg_off -> t0
    movei t0, (jpeg_off) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (jpeg_off) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    # jpeg_data -> a1
    movei a1, (jpeg_data) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (jpeg_data) & 0xFFFF
    adds.l a1, a1, t5
    adds.l a1, a1, t7
    ldu.l a2, 0[s5]
    call lr, memcpy
    st.l a0, 88[sp]
    ldu.l t6, 0[s5]
    movei t0, 255
    and t7, t6, t0
    ldu.l t6, 0[s3]
    st.b t7, 0[t6]
    ldu.l t6, 0[s5]
    # jpeg_off -> t0
    movei t0, (jpeg_off) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (jpeg_off) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    adds.l t8, t7, t6
    smove t1, t0
    st.l t8, 0[t0]
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    add.l sp, sp, 96
    jump lr
verify_benchmark:
    add.l sp, sp, -24
    st.l lr, 0[sp]
    smove t6, a0
    st.l t6, 16[sp]
    # pInfo + 32 -> t0
    movei t0, (pInfo + 32) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (pInfo + 32) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # verify_benchmark.r_ref -> a1
    movei a1, (verify_benchmark.r_ref) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (verify_benchmark.r_ref) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 64
    call lr, memcmp
    smove t7, a0
    bne zero, a0, .L1186
    bra .L1183
.L1186:
    movei t7, 0
    bra .L1185
.L1183:
    # pInfo + 36 -> t0
    movei t0, (pInfo + 36) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (pInfo + 36) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # verify_benchmark.g_ref -> a1
    movei a1, (verify_benchmark.g_ref) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (verify_benchmark.g_ref) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 64
    call lr, memcmp
    smove t7, a0
    bne zero, a0, .L1187
    bra .L1184
.L1187:
    movei t7, 0
    bra .L1185
.L1184:
    # pInfo + 40 -> t0
    movei t0, (pInfo + 40) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (pInfo + 40) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    # verify_benchmark.b_ref -> a1
    movei a1, (verify_benchmark.b_ref) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (verify_benchmark.b_ref) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 64
    call lr, memcmp
    se t6, zero, a0
    smove t7, t6
.L1185:
    movei t0, 1
    and a0, t7, t0
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
initialise_benchmark:
    add.l sp, sp, -8
    add.l sp, sp, 8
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
    add.l sp, sp, -88
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    smove t6, a0
    smove t7, a1
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l t0, sp, 64
    st.l t0, 68[sp]
    add.l s2, sp, 72
    add.l s3, sp, 76
    add.l s4, sp, 80
    st.l t6, 56[sp]
    st.l t7, 60[sp]
    st.l zero, 72[sp]
.L1197:
    ldu.l t6, 0[s2]
    ldu.l t7, 0[s0]
    bgeu t6, t7, .L1209
    bra .L1198
.L1209:
    bra .L1208
.L1198:
    st.l zero, 0[s3]
.L1199:
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s1]
    bgeu t6, t7, .L1210
    bra .L1200
.L1210:
    bra .L1207
.L1200:
    # jpeg_off -> t1
    movei t1, (jpeg_off) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (jpeg_off) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # pInfo -> a0
    movei a0, (pInfo) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (pInfo) & 0xFFFF
    adds.l a0, a0, t5
    # pjpeg_need_bytes_callback -> a1
    movei a1, (pjpeg_need_bytes_callback) >> 16
    movei t4, 16
    lsl a1, a1, t4
    movei t5, (pjpeg_need_bytes_callback) & 0xFFFF
    adds.l a1, a1, t5
    movei a2, 0
    movei a3, 0
    call lr, pjpeg_decode_init
    smove t6, a0
    st.b a0, 0[s4]
.L1201:
    call lr, pjpeg_decode_mcu
    st.b a0, 0[s4]
    ldu.b t6, 0[s4]
    movei t0, 255
    and t6, t6, t0
    and t7, t6, t0
    movei t1, 1
    bne t7, t1, .L1211
    bra .L1205
.L1211:
    bra .L1201
    bra .L1205
    bra .L1201
.L1205:
    ldu.l t6, 0[s3]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    bra .L1199
.L1207:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    bra .L1197
.L1208:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    add.l sp, sp, 88
    jump lr
benchmark:
    add.l sp, sp, -8
    movei a0, 5
    movei a1, 1
    add.l sp, sp, 8
    jump benchmark_body
    add.l sp, sp, 8
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
gWinogradQuant:    # 0x15ba0
    .data.b 0x80, 0xb2, 0xb2, 0xa7, 0xf6, 0xa7, 0x97, 0xe8, 0xe8, 0x97, 0x80, 0xd1, 0xdb, 0xd1, 0x80, 0x65
    .data.b 0xb2, 0xc5, 0xc5, 0xb2, 0x65, 0x45, 0x8b, 0xa7, 0xb1, 0xa7, 0x8b, 0x45, 0x23, 0x60, 0x83, 0x97
    .data.b 0x97, 0x83, 0x60, 0x23, 0x31, 0x5b, 0x76, 0x80, 0x76, 0x5b, 0x31, 0x2e, 0x51, 0x65, 0x65, 0x51
    .data.b 0x2e, 0x2a, 0x45, 0x4f, 0x45, 0x2a, 0x23, 0x36, 0x36, 0x23, 0x1c, 0x25, 0x1c, 0x13, 0x13, 0x0a
gCallbackStatus:    # 0x15be0
    .data.b 0x00
gNumMCUSRemaining:    # 0x15be2
    .data.b 0x00, 0x00
g_pNeedBytesCallback:    # 0x15be4
    .data.b 0x00, 0x00, 0x00, 0x00
g_pCallback_data:    # 0x15be8
    .data.b 0x00, 0x00, 0x00, 0x00
gReduce:    # 0x15bec
    .data.b 0x00
gImageXSize:    # 0x15bee
    .data.b 0x00, 0x00
gImageYSize:    # 0x15bf0
    .data.b 0x00, 0x00
gCompsInFrame:    # 0x15bf2
    .data.b 0x00
gScanType:    # 0x15bf4
    .data.b 0x00, 0x00, 0x00, 0x00
gMaxMCUSPerRow:    # 0x15bf8
    .data.b 0x00, 0x00
gMaxMCUSPerCol:    # 0x15bfa
    .data.b 0x00, 0x00
gMaxMCUXSize:    # 0x15bfc
    .data.b 0x00
gMaxMCUYSize:    # 0x15bfd
    .data.b 0x00
gMCUBufR:    # 0x15bfe
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gMCUBufG:    # 0x15cfe
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gMCUBufB:    # 0x15dfe
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
spectral_start:    # 0x15efe
    .data.b 0x00
spectral_end:    # 0x15eff
    .data.b 0x00
successive_high:    # 0x15f00
    .data.b 0x00
successive_low:    # 0x15f01
    .data.b 0x00
gRestartInterval:    # 0x15f02
    .data.b 0x00, 0x00
gRestartsLeft:    # 0x15f04
    .data.b 0x00, 0x00
gMaxBlocksPerMCU:    # 0x15f06
    .data.b 0x00
gMCUOrg:    # 0x15f07
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gCompQuant:    # 0x15f0d
    .data.b 0x00, 0x00, 0x00
gCompDCTab:    # 0x15f10
    .data.b 0x00, 0x00, 0x00
gQuant1:    # 0x15f14
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gQuant0:    # 0x15f94
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gHuffTab1:    # 0x16014
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gHuffTab0:    # 0x16064
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gHuffVal1:    # 0x160b4
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gHuffVal0:    # 0x160c4
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gLastDC:    # 0x160d4
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gCoeffBuf:    # 0x160da
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gCompACTab:    # 0x1615a
    .data.b 0x00, 0x00, 0x00
gHuffTab3:    # 0x1615e
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gHuffTab2:    # 0x161ae
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gHuffVal3:    # 0x161fe
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gHuffVal2:    # 0x162fe
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
ZAG:    # 0x163fe
    .data.b 0x00, 0x01, 0x08, 0x10, 0x09, 0x02, 0x03, 0x0a, 0x11, 0x18, 0x20, 0x19, 0x12, 0x0b, 0x04, 0x05
    .data.b 0x0c, 0x13, 0x1a, 0x21, 0x28, 0x30, 0x29, 0x22, 0x1b, 0x14, 0x0d, 0x06, 0x07, 0x0e, 0x15, 0x1c
    .data.b 0x23, 0x2a, 0x31, 0x38, 0x39, 0x32, 0x2b, 0x24, 0x1d, 0x16, 0x0f, 0x17, 0x1e, 0x25, 0x2c, 0x33
    .data.b 0x3a, 0x3b, 0x34, 0x2d, 0x26, 0x1f, 0x27, 0x2e, 0x35, 0x3c, 0x3d, 0x36, 0x2f, 0x37, 0x3e, 0x3f
gNextRestartNum:    # 0x1643e
    .data.b 0x00, 0x00
gBitsLeft:    # 0x16440
    .data.b 0x00
gInBufLeft:    # 0x16441
    .data.b 0x00
gTemFlag:    # 0x16442
    .data.b 0x00
gInBuf:    # 0x16443
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
gInBufOfs:    # 0x16543
    .data.b 0x00
gBitBuf:    # 0x16544
    .data.b 0x00, 0x00
gCompsInScan:    # 0x16546
    .data.b 0x00
gValidHuffTables:    # 0x16547
    .data.b 0x00
gValidQuantTables:    # 0x16548
    .data.b 0x00
gCompIdent:    # 0x16549
    .data.b 0x00, 0x00, 0x00
gCompHSamp:    # 0x1654c
    .data.b 0x00, 0x00, 0x00
gCompVSamp:    # 0x1654f
    .data.b 0x00, 0x00, 0x00
gCompList:    # 0x16552
    .data.b 0x00, 0x00, 0x00
jpeg_data:    # 0x16555
    .data.b 0xff, 0xd8, 0xff, 0xe0, 0x00, 0x10, 0x4a, 0x46, 0x49, 0x46, 0x00, 0x01, 0x01, 0x01, 0x00, 0x48
    .data.b 0x00, 0x48, 0x00, 0x00, 0xff, 0xdb, 0x00, 0x43, 0x00, 0x50, 0x37, 0x3c, 0x46, 0x3c, 0x32, 0x50
    .data.b 0x46, 0x41, 0x46, 0x5a, 0x55, 0x50, 0x5f, 0x78, 0xc8, 0x82, 0x78, 0x6e, 0x6e, 0x78, 0xf5, 0xaf
    .data.b 0xb9, 0x91, 0xc8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
    .data.b 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
    .data.b 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xdb, 0x00, 0x43, 0x01, 0x55, 0x5a
    .data.b 0x5a, 0x78, 0x69, 0x78, 0xeb, 0x82, 0x82, 0xeb, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
    .data.b 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
    .data.b 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
    .data.b 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xc0
    .data.b 0x00, 0x11, 0x08, 0x00, 0x40, 0x00, 0x33, 0x03, 0x01, 0x11, 0x00, 0x02, 0x11, 0x01, 0x03, 0x11
    .data.b 0x01, 0xff, 0xc4, 0x00, 0x18, 0x00, 0x00, 0x03, 0x01, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x03, 0x00, 0x04, 0xff, 0xc4, 0x00, 0x26, 0x10
    .data.b 0x00, 0x02, 0x02, 0x01, 0x03, 0x03, 0x04, 0x03, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x01, 0x02, 0x00, 0x11, 0x03, 0x12, 0x21, 0x31, 0x41, 0x61, 0x71, 0x04, 0x22, 0x53, 0x91, 0x13
    .data.b 0x23, 0x51, 0x62, 0xff, 0xc4, 0x00, 0x15, 0x01, 0x01, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xff, 0xc4, 0x00, 0x14, 0x11, 0x01
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0xff, 0xda, 0x00, 0x0c, 0x03, 0x01, 0x00, 0x02, 0x11, 0x03, 0x11, 0x00, 0x3f, 0x00, 0xc7, 0x88
    .data.b 0x0b, 0x28, 0x4d, 0x66, 0xe1, 0x02, 0xcf, 0x58, 0x05, 0x45, 0x88, 0x00, 0xa9, 0x10, 0x34, 0x0e
    .data.b 0xaf, 0x6f, 0x68, 0x54, 0x33, 0x64, 0x03, 0x61, 0x02, 0x6a, 0x49, 0xdb, 0x49, 0x84, 0x59, 0x50
    .data.b 0x91, 0x50, 0xa0, 0x3d, 0xa4, 0x80, 0x7c, 0x88, 0x18, 0xd5, 0x48, 0x05, 0x09, 0x43, 0xeb, 0xff
    .data.b 0x00, 0x2b, 0xf5, 0x02, 0x78, 0xd4, 0x1c, 0xac, 0x48, 0x10, 0x8e, 0xb5, 0x55, 0xa8, 0x0c, 0xa5
    .data.b 0x2f, 0xdb, 0x52, 0x2a, 0x19, 0x53, 0xf6, 0x82, 0x04, 0xa1, 0x0e, 0x45, 0xf8, 0x84, 0x0d, 0xad
    .data.b 0x7e, 0x21, 0x20, 0xd0, 0x30, 0x04, 0x93, 0x5c, 0x99, 0x43, 0xe2, 0xc6, 0x57, 0x20, 0xd4, 0xd7
    .data.b 0x7d, 0x20, 0x3a, 0xe1, 0x40, 0xf6, 0x49, 0xf1, 0x20, 0xa3, 0x8b, 0x17, 0xc5, 0x09, 0x47, 0x26
    .data.b 0x35, 0x05, 0xb5, 0x1e, 0x20, 0x75, 0x02, 0x95, 0xc0, 0xfa, 0x81, 0xcf, 0x52, 0x0c, 0x6c, 0x0d
    .data.b 0xa0, 0x25, 0xbd, 0xdd, 0xd1, 0xf3, 0x2a, 0x28, 0x43, 0xb0, 0x04, 0x0e, 0x3a, 0xdc, 0x29, 0xb2
    .data.b 0x13, 0xf8, 0x6a, 0x11, 0x25, 0x53, 0x22, 0xa9, 0x7d, 0xe0, 0x2e, 0xa8, 0x06, 0xc1, 0xda, 0xa0
    .data.b 0x29, 0x21, 0x4d, 0x30, 0x35, 0x2a, 0x28, 0xb9, 0x17, 0x85, 0x06, 0x15, 0x50, 0x97, 0x8c, 0xd8
    .data.b 0xef, 0x20, 0xe5, 0x01, 0xf9, 0xd3, 0x52, 0xa1, 0xb5, 0x0e, 0xb0, 0x14, 0x90, 0x39, 0x32, 0x28
    .data.b 0xe2, 0x60, 0xd9, 0x17, 0xcc, 0xa2, 0xd9, 0xb1, 0x02, 0x35, 0x58, 0x1e, 0x60, 0x0c, 0x58, 0x95
    .data.b 0x06, 0xa6, 0x20, 0xf8, 0x90, 0x3b, 0x67, 0x41, 0xb0, 0xb3, 0x02, 0x4f, 0x9c, 0x55, 0x40, 0x8e
    .data.b 0xb5, 0xfe, 0x09, 0x51, 0x12, 0xd7, 0x01, 0xfd, 0x3b, 0x11, 0x99, 0x7b, 0x98, 0x55, 0x7d, 0x4b
    .data.b 0xbb, 0x64, 0x00, 0xec, 0xbd, 0x04, 0x05, 0x45, 0x62, 0x36, 0xb2, 0x3b, 0x42, 0x1b, 0x2a, 0x1c
    .data.b 0x40, 0x74, 0xb8, 0x11, 0x06, 0x00, 0xb8, 0x1f, 0xff, 0xd9
jpeg_off:    # 0x16790
    .data.b 0x00, 0x00, 0x00, 0x00
verify_benchmark.r_ref:    # 0x16794
    .data.b 0x21, 0x21, 0x21, 0x21, 0x21, 0x21, 0x21, 0x21, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
    .data.b 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19
    .data.b 0x15, 0x15, 0x15, 0x15, 0x15, 0x15, 0x15, 0x15, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11
    .data.b 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0d, 0x0d, 0x0d, 0x0d, 0x0d, 0x0d, 0x0d, 0x0d
verify_benchmark.g_ref:    # 0x167d4
    .data.b 0x35, 0x35, 0x35, 0x35, 0x35, 0x35, 0x35, 0x35, 0x34, 0x34, 0x34, 0x34, 0x34, 0x34, 0x34, 0x34
    .data.b 0x31, 0x31, 0x31, 0x31, 0x31, 0x31, 0x31, 0x31, 0x2d, 0x2d, 0x2d, 0x2d, 0x2d, 0x2d, 0x2d, 0x2d
    .data.b 0x29, 0x29, 0x29, 0x29, 0x29, 0x29, 0x29, 0x29, 0x25, 0x25, 0x25, 0x25, 0x25, 0x25, 0x25, 0x25
    .data.b 0x22, 0x22, 0x22, 0x22, 0x22, 0x22, 0x22, 0x22, 0x21, 0x21, 0x21, 0x21, 0x21, 0x21, 0x21, 0x21
verify_benchmark.b_ref:    # 0x16814
    .data.b 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x42, 0x42, 0x42, 0x42, 0x42, 0x42, 0x42, 0x42
    .data.b 0x3f, 0x3f, 0x3f, 0x3f, 0x3f, 0x3f, 0x3f, 0x3f, 0x3b, 0x3b, 0x3b, 0x3b, 0x3b, 0x3b, 0x3b, 0x3b
    .data.b 0x37, 0x37, 0x37, 0x37, 0x37, 0x37, 0x37, 0x37, 0x33, 0x33, 0x33, 0x33, 0x33, 0x33, 0x33, 0x33
    .data.b 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x2f, 0x2f, 0x2f, 0x2f, 0x2f, 0x2f, 0x2f, 0x2f
pInfo:    # 0x16854
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
