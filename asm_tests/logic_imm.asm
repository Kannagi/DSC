# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x2e0, fin des donnees 0x2e8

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
    add.l sp, sp, -8
    st.l s0, 0[sp]
    st.l s1, 4[sp]
    # VX -> t0
    movei t0, (VX) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (VX) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # VY -> t0
    movei t0, (VY) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (VY) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    and t8, t6, 255
    or s0, t6, 1
    xor s1, t6, 3
    and t6, t7, -16
    adds.l t7, t8, s0
    adds.l a0, t7, s1
    adds.l a0, a0, t6
    ldu.l s0, 0[sp]
    ldu.l s1, 4[sp]
    add.l sp, sp, 8
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
VX:    # 0x2e0
    .data.b 0x34, 0x12, 0x00, 0x00
VY:    # 0x2e4
    .data.b 0x0f, 0x0f, 0x00, 0x00
