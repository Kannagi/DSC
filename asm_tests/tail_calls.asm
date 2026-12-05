# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x370, fin des donnees 0x378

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
    # VN -> t0
    movei t0, (VN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    adds.l t0, t0, zero
    movei t5, (VN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    smove a0, t6
    jump even
    jump lr
even:
    add.l sp, sp, -8
    smove t6, a0
    # VSINK -> t1
    movei t1, (VSINK) >> 16
    movei t4, 16
    lsl t1, t1, t4
    adds.l t1, t1, zero
    movei t5, (VSINK) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    bne t6, zero, .L9
    movei a0, 1
    bra .L7
.L9:
    add.l t7, t6, -1
    smove a0, t7
    add.l sp, sp, 8
    jump odd
.L7:
    add.l sp, sp, 8
    jump lr
odd:
    add.l sp, sp, -8
    smove t6, a0
    # VSINK -> t1
    movei t1, (VSINK) >> 16
    movei t4, 16
    lsl t1, t1, t4
    adds.l t1, t1, zero
    movei t5, (VSINK) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    bne t6, zero, .L15
    movei a0, 0
    bra .L13
.L15:
    add.l t7, t6, -1
    smove a0, t7
    add.l sp, sp, 8
    jump even
.L13:
    add.l sp, sp, 8
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
VN:    # 0x370
    .data.b 0xa0, 0x86, 0x01, 0x00
VSINK:    # 0x374
    .data.b 0x00, 0x00, 0x00, 0x00
