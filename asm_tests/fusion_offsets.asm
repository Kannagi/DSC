# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x4c8, fin des donnees 0x4d8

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
load_fields:
    smove t6, a0
    ldu.l t8, 12[t6]
    add.l t7, t6, 28
    ldu.l a0, 28[t6]
    adds.l a0, a0, t8
    jump lr
store_then_load:
    smove t6, a0
    movei t0, 40
    st.l t0, 8[t6]
    add.l t7, t6, 32
    movei t0, 2
    st.l t0, 32[t6]
    movei a0, 42
    jump lr
struct_fields:
    smove t6, a0
    movei t0, 20
    st.l t0, 4[t6]
    movei t0, 22
    st.l t0, 12[t6]
    ldu.l t8, 0[t6]
    add.l t7, t6, 8
    ldu.l t6, 8[t6]
    add.l a0, t8, 42
    adds.l a0, a0, t6
    jump lr
main:
    add.l sp, sp, -88
    st.l lr, 0[sp]
    st.l s0, 4[sp]
    st.l s1, 8[sp]
    st.l s2, 12[sp]
    st.l s3, 16[sp]
    st.l s4, 20[sp]
    add.l s0, sp, 24
    add.l s1, sp, 64
    smove s2, s0
    smove s3, s0
    movei t0, 1
    st.l t0, 24[sp]
    movei t0, 2
    st.l t0, 28[sp]
    movei t0, 3
    st.l t0, 32[sp]
    movei t0, 4
    st.l t0, 36[sp]
    movei t0, 5
    st.l t0, 40[sp]
    movei t0, 6
    st.l t0, 44[sp]
    movei t0, 7
    st.l t0, 48[sp]
    movei t0, 8
    st.l t0, 52[sp]
    movei t0, 9
    st.l t0, 56[sp]
    add.l t6, s0, 36
    movei t0, 10
    st.l t0, 60[sp]
    smove s0, s1
    smove t0, s1
    # __const.main.s -> t1
    movei t1, (__const.main.s) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (__const.main.s) & 0xFFFF
    adds.l t1, t1, t5
    movei t2, 16
.L15:
    beq t2, zero, .L16
    ldu.b t3, 0[t1]
    st.b t3, 0[t0]
    add.l t1, t1, 1
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L15
.L16:
    smove a0, s3
    call lr, load_fields
    smove s4, a0
    smove a0, s3
    call lr, store_then_load
    st.l a0, 80[sp]
    add.l s3, s4, 42
    smove a0, s1
    call lr, struct_fields
    smove t6, a0
    adds.l s1, s3, a0
    smove a0, s1
    ldu.l lr, 0[sp]
    ldu.l s0, 4[sp]
    ldu.l s1, 8[sp]
    ldu.l s2, 12[sp]
    ldu.l s3, 16[sp]
    ldu.l s4, 20[sp]
    add.l sp, sp, 88
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
__const.main.s:    # 0x4c8
    .data.b 0x01, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00
