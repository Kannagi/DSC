# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x238, fin des donnees 0x23c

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
    # g -> t0
    movei t0, (g) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (g) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 11
    smove t1, t0
    st.l t7, 0[t0]
    smove a0, t7
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
g:    # 0x238
    .data.b 0x01, 0x00, 0x00, 0x00
