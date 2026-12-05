# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x5b0, fin des donnees 0x5e0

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
    # vals -> t0
    movei t0, (vals) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # vals + 4 -> t0
    movei t0, (vals + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    # vals + 8 -> t0
    movei t0, (vals + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    # vals + 12 -> t0
    movei t0, (vals + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s0, 0[t0]
    # vals + 16 -> t0
    movei t0, (vals + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # vals + 20 -> t0
    movei t0, (vals + 20) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 20) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s2, 0[t0]
    # vals + 24 -> t0
    movei t0, (vals + 24) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 24) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    # vals + 28 -> t0
    movei t0, (vals + 28) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 28) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # vals + 32 -> t0
    movei t0, (vals + 32) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 32) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # vals + 36 -> t0
    movei t0, (vals + 36) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 36) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s6, 0[t0]
    # vals + 40 -> t0
    movei t0, (vals + 40) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 40) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s7, 0[t0]
    # vals + 44 -> t0
    movei t0, (vals + 44) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (vals + 44) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s8, 0[t0]
    adds.l s9, t7, t6
    adds.l t6, s9, t8
    adds.l t7, t6, s0
    adds.l t6, t7, s1
    adds.l t7, t6, s2
    adds.l t6, t7, s3
    adds.l t7, t6, s4
    adds.l t6, t7, s5
    adds.l t7, t6, s6
    adds.l a0, t7, s7
    adds.l a0, a0, s8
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
    add.l sp, sp, 40
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
vals:    # 0x5b0
    .data.b 0x01, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00
    .data.b 0x05, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x07, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00
    .data.b 0x09, 0x00, 0x00, 0x00, 0x0a, 0x00, 0x00, 0x00, 0x0b, 0x00, 0x00, 0x00, 0x0c, 0x00, 0x00, 0x00
