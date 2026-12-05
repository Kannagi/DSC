# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x340, fin des donnees 0x354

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
    # g -> t0
    movei t0, (g) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (g) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # g + 4 -> t0
    movei t0, (g + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (g + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    adds.l t8, t7, t6
    # g + 8 -> t0
    movei t0, (g + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (g + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    adds.l t7, t6, t8
    # g + 12 -> t0
    movei t0, (g + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (g + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    adds.l t8, t6, t7
    # g + 16 -> t0
    movei t0, (g + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (g + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l a0, 0[t0]
    adds.l a0, a0, t8
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
g:    # 0x340
    .data.b 0x01, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00
    .data.b 0x05, 0x00, 0x00, 0x00
