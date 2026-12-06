# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x3c0, fin des donnees 0x3e0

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
center:
    add.l sp, sp, -8
    st.l s0, 0[sp]
    smove t6, a0
    ldu.l t7, 0[t6]
    ldu.l s0, -4[t6]
    adds.l t8, s0, t7
    add.l t7, t6, -12
    ldu.l s0, -12[t6]
    adds.l a0, t8, s0
    add.l t8, t6, 8
    ldu.l t6, 8[t6]
    adds.l a0, a0, t6
    ldu.l s0, 0[sp]
    add.l sp, sp, 8
    jump lr
set_sides:
    smove t6, a0
    movei t0, 5
    st.l t0, -8[t6]
    add.l t7, t6, 12
    movei t0, 7
    st.l t0, 12[t6]
    movei a0, 12
    jump lr
main:
    add.l sp, sp, -56
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    add.l s0, sp, 16
    smove s1, s0
    smove t0, s0
    # __const.main.a -> t1
    movei t1, (__const.main.a) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (__const.main.a) & 0xFFFF
    adds.l t1, t1, t5
    movei t2, 32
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
    add.l s2, s0, 16
    smove a0, s2
    call lr, center
    smove s0, a0
    smove a0, s2
    call lr, set_sides
    st.l a0, 48[sp]
    add.l s2, s0, 12
    smove a0, s2
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    add.l sp, sp, 56
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
__const.main.a:    # 0x3c0
    .data.b 0x0a, 0x00, 0x00, 0x00, 0x14, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x28, 0x00, 0x00, 0x00
    .data.b 0x32, 0x00, 0x00, 0x00, 0x3c, 0x00, 0x00, 0x00, 0x46, 0x00, 0x00, 0x00, 0x50, 0x00, 0x00, 0x00
