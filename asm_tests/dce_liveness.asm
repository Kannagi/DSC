# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x290, fin des donnees 0x294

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
with_dead_values:
    smove t6, a0
    movei t1, 5
    mulu t6, t1
    getmd P, t7
    add.l t8, t7, 3
    # sink -> t1
    movei t1, (sink) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sink) & 0xFFFF
    adds.l t1, t1, t5
    st.l t8, 0[t1]
    smove a0, t6
    jump lr
main:
    add.l sp, sp, -8
    st.l lr, 0[sp]
    movei a0, 1
    call lr, with_dead_values
    st.l a0, 4[sp]
    movei a0, 3
    ldu.l lr, 0[sp]
    add.l sp, sp, 8
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
sink:    # 0x290
    .data.b 0x00, 0x00, 0x00, 0x00
