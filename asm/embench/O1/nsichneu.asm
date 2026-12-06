# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x22210, fin des donnees 0x22254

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
    add.l sp, sp, -152
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    add.l s0, sp, 72
    add.l s1, sp, 84
    add.l s2, sp, 104
    movei a0, 1
    movei a1, 0
    call lr, benchmark_body
    call lr, benchmark
    st.l a0, 128[sp]
    smove s3, s0
    smove t0, s0
    movei t1, 0
    movei t2, 12
.L17:
    beq t2, zero, .L18
    st.b t1, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L17
.L18:
    smove s4, s1
    smove t0, s1
    movei t1, 0
    movei t2, 20
.L19:
    beq t2, zero, .L20
    st.b t1, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L19
.L20:
    smove s5, s2
    smove t0, s2
    movei t1, 0
    movei t2, 24
.L21:
    beq t2, zero, .L22
    st.b t1, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L21
.L22:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 3
    bne t6, t1, .L23
    bra .L6
.L23:
    movei s0, 1
    bra .L16
.L6:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    bne t6, t1, .L24
    bra .L7
.L24:
    movei s0, 1
    bra .L16
.L7:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    bne t6, zero, .L25
    movei t7, 0
    bra .L9
.L25:
    movei s0, 1
    bra .L16
.L8:
    add.l t6, t7, 1
    movei t1, 3
    bne t6, t1, .L26
    movei t0, 0
    st.l t0, 140[sp]
    movei t6, 3
    bra .L13
.L26:
    smove t7, t6
.L9:
    movei t0, 2
    lsl t1, t7, t0
    adds.l t6, s0, t1
    ldu.l t8, 0[t6]
    # P1_marking_member_0 -> t6
    movei t6, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t6, t6, t5
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l s6, 0[t6]
    bne t8, s6, .L27
    bra .L10
.L27:
    movei s0, 1
    bra .L16
.L10:
    movei t0, 2
    lsl t1, t7, t0
    adds.l t6, s1, t1
    ldu.l t8, 0[t6]
    # P2_marking_member_0 -> t6
    movei t6, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t6, t6, t5
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l s6, 0[t6]
    bne t8, s6, .L28
    bra .L11
.L28:
    movei s0, 1
    bra .L16
.L11:
    movei t0, 2
    lsl t1, t7, t0
    adds.l t6, s2, t1
    ldu.l t8, 0[t6]
    # P3_marking_member_0 -> t6
    movei t6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t6, t6, t5
    lsl t1, t7, t0
    adds.l t6, t6, t1
    ldu.l s6, 0[t6]
    bne t8, s6, .L29
    bra .L8
.L29:
    movei s0, 1
    bra .L16
.L12:
    ldu.l t0, 140[sp]
    beq t0, zero, .L30
    bra .L15
.L30:
    movei t0, 1
    st.l t0, 140[sp]
    movei t6, 4
.L13:
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, s1, t1
    ldu.l t8, 0[t7]
    # P2_marking_member_0 -> t7
    movei t7, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l s0, 0[t7]
    bne t8, s0, .L31
    bra .L14
.L31:
    movei s0, 1
    bra .L16
.L14:
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, s2, t1
    ldu.l t8, 0[t7]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    lsl t1, t6, t0
    adds.l t7, t7, t1
    ldu.l t6, 0[t7]
    bne t8, t6, .L32
    bra .L12
.L32:
    movei s0, 1
    bra .L16
.L15:
    ldu.l t7, 20[s2]
    # P3_marking_member_0 + 20 -> t0
    movei t0, (P3_marking_member_0 + 20) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_marking_member_0 + 20) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    sen t8, t7, t6
    movei t0, 1
    and t6, t8, t0
    smove s0, t6
.L16:
    smove a0, s0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    add.l sp, sp, 152
    jump lr
benchmark_body:
    add.l sp, sp, -72
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    smove t7, a0
    smove t6, a1
    movei s0, 0
.L36:
    bne t6, zero, .L790
    bra .L38
.L790:
    movei s2, 0
    bra .L39
    bra .L34
.L38:
    add.l s1, s0, 1
    bne s1, t7, .L791
    bra .L34
.L791:
    smove s0, s1
    bra .L36
.L39:
    movei t0, 3
    # P1_is_marked -> t1
    movei t1, (P1_is_marked) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 5
    # P2_is_marked -> t1
    movei t1, (P2_is_marked) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    # P3_is_marked -> t1
    movei t1, (P3_is_marked) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 2
    bge t0, s1, .L792
    bra .L40
.L792:
    bra .L44
.L40:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L793
    bra .L41
.L793:
    bra .L44
.L41:
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L794
    bra .L42
.L794:
    bra .L44
.L42:
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L795
    bra .L43
.L795:
    bra .L44
.L43:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -3
    st.l s5, 0[t0]
    subs.l s4, s1, s3
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L44:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 2
    bge t0, s1, .L796
    bra .L45
.L796:
    bra .L49
.L45:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L797
    bra .L46
.L797:
    bra .L49
.L46:
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L798
    bra .L47
.L798:
    bra .L49
.L47:
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L799
    bra .L48
.L799:
    bra .L49
.L48:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -3
    st.l s5, 0[t0]
    subs.l s4, s1, s3
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L49:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 2
    bge t0, s1, .L800
    bra .L50
.L800:
    bra .L54
.L50:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L801
    bra .L51
.L801:
    bra .L54
.L51:
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L802
    bra .L52
.L802:
    bra .L54
.L52:
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L803
    bra .L53
.L803:
    bra .L54
.L53:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -3
    st.l s5, 0[t0]
    subs.l s4, s1, s3
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L54:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 2
    bge t0, s1, .L804
    bra .L55
.L804:
    bra .L59
.L55:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L805
    bra .L56
.L805:
    bra .L59
.L56:
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L806
    bra .L57
.L806:
    bra .L59
.L57:
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L807
    bra .L58
.L807:
    bra .L59
.L58:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -3
    st.l s5, 0[t0]
    subs.l s4, s1, s3
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L59:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 2
    bge t0, s1, .L808
    bra .L60
.L808:
    bra .L64
.L60:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L809
    bra .L61
.L809:
    bra .L64
.L61:
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L810
    bra .L62
.L810:
    bra .L64
.L62:
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L811
    bra .L63
.L811:
    bra .L64
.L63:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -3
    st.l s5, 0[t0]
    subs.l s4, s1, s3
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L64:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 2
    bge t0, s1, .L812
    bra .L65
.L812:
    bra .L69
.L65:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L813
    bra .L66
.L813:
    bra .L69
.L66:
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L814
    bra .L67
.L814:
    bra .L69
.L67:
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L815
    bra .L68
.L815:
    bra .L69
.L68:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -3
    st.l s5, 0[t0]
    subs.l s4, s1, s3
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L69:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L816
    bra .L70
.L816:
    bra .L75
.L70:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L817
    bra .L71
.L817:
    bra .L75
.L71:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L818
    bra .L72
.L818:
    bra .L75
.L72:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L819
    bra .L73
.L819:
    bra .L75
.L73:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L820
    bra .L74
.L820:
    bra .L75
.L74:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L75:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L821
    bra .L76
.L821:
    bra .L81
.L76:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L822
    bra .L77
.L822:
    bra .L81
.L77:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L823
    bra .L78
.L823:
    bra .L81
.L78:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L824
    bra .L79
.L824:
    bra .L81
.L79:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L825
    bra .L80
.L825:
    bra .L81
.L80:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L81:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L826
    bra .L82
.L826:
    bra .L87
.L82:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L827
    bra .L83
.L827:
    bra .L87
.L83:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L828
    bra .L84
.L828:
    bra .L87
.L84:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L829
    bra .L85
.L829:
    bra .L87
.L85:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L830
    bra .L86
.L830:
    bra .L87
.L86:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L87:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L831
    bra .L88
.L831:
    bra .L93
.L88:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L832
    bra .L89
.L832:
    bra .L93
.L89:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L833
    bra .L90
.L833:
    bra .L93
.L90:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L834
    bra .L91
.L834:
    bra .L93
.L91:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L835
    bra .L92
.L835:
    bra .L93
.L92:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L93:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L836
    bra .L94
.L836:
    bra .L99
.L94:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L837
    bra .L95
.L837:
    bra .L99
.L95:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L838
    bra .L96
.L838:
    bra .L99
.L96:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L839
    bra .L97
.L839:
    bra .L99
.L97:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L840
    bra .L98
.L840:
    bra .L99
.L98:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L99:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L841
    bra .L100
.L841:
    bra .L105
.L100:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L842
    bra .L101
.L842:
    bra .L105
.L101:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L843
    bra .L102
.L843:
    bra .L105
.L102:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L844
    bra .L103
.L844:
    bra .L105
.L103:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L845
    bra .L104
.L845:
    bra .L105
.L104:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L105:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L846
    bra .L106
.L846:
    bra .L111
.L106:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L847
    bra .L107
.L847:
    bra .L111
.L107:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L848
    bra .L108
.L848:
    bra .L111
.L108:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L849
    bra .L109
.L849:
    bra .L111
.L109:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L850
    bra .L110
.L850:
    bra .L111
.L110:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L111:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L851
    bra .L112
.L851:
    bra .L117
.L112:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L852
    bra .L113
.L852:
    bra .L117
.L113:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L853
    bra .L114
.L853:
    bra .L117
.L114:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L854
    bra .L115
.L854:
    bra .L117
.L115:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L855
    bra .L116
.L855:
    bra .L117
.L116:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L117:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L856
    bra .L118
.L856:
    bra .L123
.L118:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L857
    bra .L119
.L857:
    bra .L123
.L119:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L858
    bra .L120
.L858:
    bra .L123
.L120:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L859
    bra .L121
.L859:
    bra .L123
.L121:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L860
    bra .L122
.L860:
    bra .L123
.L122:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L123:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L861
    bra .L124
.L861:
    bra .L129
.L124:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L862
    bra .L125
.L862:
    bra .L129
.L125:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L863
    bra .L126
.L863:
    bra .L129
.L126:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L864
    bra .L127
.L864:
    bra .L129
.L127:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L865
    bra .L128
.L865:
    bra .L129
.L128:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L129:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L866
    bra .L130
.L866:
    bra .L135
.L130:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L867
    bra .L131
.L867:
    bra .L135
.L131:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L868
    bra .L132
.L868:
    bra .L135
.L132:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L869
    bra .L133
.L869:
    bra .L135
.L133:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L870
    bra .L134
.L870:
    bra .L135
.L134:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L135:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L871
    bra .L136
.L871:
    bra .L141
.L136:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L872
    bra .L137
.L872:
    bra .L141
.L137:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L873
    bra .L138
.L873:
    bra .L141
.L138:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L874
    bra .L139
.L874:
    bra .L141
.L139:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L875
    bra .L140
.L875:
    bra .L141
.L140:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L141:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L876
    bra .L142
.L876:
    bra .L147
.L142:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L877
    bra .L143
.L877:
    bra .L147
.L143:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L878
    bra .L144
.L878:
    bra .L147
.L144:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L879
    bra .L145
.L879:
    bra .L147
.L145:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L880
    bra .L146
.L880:
    bra .L147
.L146:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L147:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L881
    bra .L148
.L881:
    bra .L153
.L148:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L882
    bra .L149
.L882:
    bra .L153
.L149:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L883
    bra .L150
.L883:
    bra .L153
.L150:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L884
    bra .L151
.L884:
    bra .L153
.L151:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L885
    bra .L152
.L885:
    bra .L153
.L152:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L153:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L886
    bra .L154
.L886:
    bra .L159
.L154:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L887
    bra .L155
.L887:
    bra .L159
.L155:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L888
    bra .L156
.L888:
    bra .L159
.L156:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L889
    bra .L157
.L889:
    bra .L159
.L157:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L890
    bra .L158
.L890:
    bra .L159
.L158:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L159:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L891
    bra .L160
.L891:
    bra .L165
.L160:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L892
    bra .L161
.L892:
    bra .L165
.L161:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L893
    bra .L162
.L893:
    bra .L165
.L162:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L894
    bra .L163
.L894:
    bra .L165
.L163:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L895
    bra .L164
.L895:
    bra .L165
.L164:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L165:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L896
    bra .L166
.L896:
    bra .L171
.L166:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L897
    bra .L167
.L897:
    bra .L171
.L167:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L898
    bra .L168
.L898:
    bra .L171
.L168:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L899
    bra .L169
.L899:
    bra .L171
.L169:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L900
    bra .L170
.L900:
    bra .L171
.L170:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L171:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L901
    bra .L172
.L901:
    bra .L177
.L172:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L902
    bra .L173
.L902:
    bra .L177
.L173:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L903
    bra .L174
.L903:
    bra .L177
.L174:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L904
    bra .L175
.L904:
    bra .L177
.L175:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L905
    bra .L176
.L905:
    bra .L177
.L176:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L177:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L906
    bra .L178
.L906:
    bra .L183
.L178:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L907
    bra .L179
.L907:
    bra .L183
.L179:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L908
    bra .L180
.L908:
    bra .L183
.L180:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L909
    bra .L181
.L909:
    bra .L183
.L181:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L910
    bra .L182
.L910:
    bra .L183
.L182:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L183:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L911
    bra .L184
.L911:
    bra .L189
.L184:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L912
    bra .L185
.L912:
    bra .L189
.L185:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L913
    bra .L186
.L913:
    bra .L189
.L186:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L914
    bra .L187
.L914:
    bra .L189
.L187:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L915
    bra .L188
.L915:
    bra .L189
.L188:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L189:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L916
    bra .L190
.L916:
    bra .L195
.L190:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L917
    bra .L191
.L917:
    bra .L195
.L191:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L918
    bra .L192
.L918:
    bra .L195
.L192:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L919
    bra .L193
.L919:
    bra .L195
.L193:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L920
    bra .L194
.L920:
    bra .L195
.L194:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L195:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L921
    bra .L196
.L921:
    bra .L201
.L196:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L922
    bra .L197
.L922:
    bra .L201
.L197:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L923
    bra .L198
.L923:
    bra .L201
.L198:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L924
    bra .L199
.L924:
    bra .L201
.L199:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L925
    bra .L200
.L925:
    bra .L201
.L200:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L201:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L926
    bra .L202
.L926:
    bra .L207
.L202:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L927
    bra .L203
.L927:
    bra .L207
.L203:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L928
    bra .L204
.L928:
    bra .L207
.L204:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L929
    bra .L205
.L929:
    bra .L207
.L205:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L930
    bra .L206
.L930:
    bra .L207
.L206:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L207:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 3
    bge t0, s1, .L931
    bra .L208
.L931:
    bra .L213
.L208:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L932
    bra .L209
.L932:
    bra .L213
.L209:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L933
    bra .L210
.L933:
    bra .L213
.L210:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L934
    bra .L211
.L934:
    bra .L213
.L211:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L935
    bra .L212
.L935:
    bra .L213
.L212:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L213:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L936
    bra .L214
.L936:
    bra .L219
.L214:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L937
    bra .L215
.L937:
    bra .L219
.L215:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L938
    bra .L216
.L938:
    bra .L219
.L216:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L939
    bra .L217
.L939:
    bra .L219
.L217:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L940
    bra .L218
.L940:
    bra .L219
.L218:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L219:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L941
    bra .L220
.L941:
    bra .L225
.L220:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L942
    bra .L221
.L942:
    bra .L225
.L221:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L943
    bra .L222
.L943:
    bra .L225
.L222:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L944
    bra .L223
.L944:
    bra .L225
.L223:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L945
    bra .L224
.L945:
    bra .L225
.L224:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L225:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L946
    bra .L226
.L946:
    bra .L231
.L226:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L947
    bra .L227
.L947:
    bra .L231
.L227:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L948
    bra .L228
.L948:
    bra .L231
.L228:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L949
    bra .L229
.L949:
    bra .L231
.L229:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L950
    bra .L230
.L950:
    bra .L231
.L230:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L231:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L951
    bra .L232
.L951:
    bra .L237
.L232:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L952
    bra .L233
.L952:
    bra .L237
.L233:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L953
    bra .L234
.L953:
    bra .L237
.L234:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L954
    bra .L235
.L954:
    bra .L237
.L235:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L955
    bra .L236
.L955:
    bra .L237
.L236:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L237:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L956
    bra .L238
.L956:
    bra .L243
.L238:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L957
    bra .L239
.L957:
    bra .L243
.L239:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L958
    bra .L240
.L958:
    bra .L243
.L240:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L959
    bra .L241
.L959:
    bra .L243
.L241:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L960
    bra .L242
.L960:
    bra .L243
.L242:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L243:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L961
    bra .L244
.L961:
    bra .L249
.L244:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L962
    bra .L245
.L962:
    bra .L249
.L245:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L963
    bra .L246
.L963:
    bra .L249
.L246:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L964
    bra .L247
.L964:
    bra .L249
.L247:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L965
    bra .L248
.L965:
    bra .L249
.L248:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L249:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L966
    bra .L250
.L966:
    bra .L255
.L250:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L967
    bra .L251
.L967:
    bra .L255
.L251:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L968
    bra .L252
.L968:
    bra .L255
.L252:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L969
    bra .L253
.L969:
    bra .L255
.L253:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L970
    bra .L254
.L970:
    bra .L255
.L254:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L255:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L971
    bra .L256
.L971:
    bra .L261
.L256:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L972
    bra .L257
.L972:
    bra .L261
.L257:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L973
    bra .L258
.L973:
    bra .L261
.L258:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L974
    bra .L259
.L974:
    bra .L261
.L259:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L975
    bra .L260
.L975:
    bra .L261
.L260:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L261:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L976
    bra .L262
.L976:
    bra .L267
.L262:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L977
    bra .L263
.L977:
    bra .L267
.L263:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L978
    bra .L264
.L978:
    bra .L267
.L264:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L979
    bra .L265
.L979:
    bra .L267
.L265:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L980
    bra .L266
.L980:
    bra .L267
.L266:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L267:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L981
    bra .L268
.L981:
    bra .L273
.L268:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L982
    bra .L269
.L982:
    bra .L273
.L269:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L983
    bra .L270
.L983:
    bra .L273
.L270:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L984
    bra .L271
.L984:
    bra .L273
.L271:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L985
    bra .L272
.L985:
    bra .L273
.L272:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L273:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L986
    bra .L274
.L986:
    bra .L279
.L274:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L987
    bra .L275
.L987:
    bra .L279
.L275:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L988
    bra .L276
.L988:
    bra .L279
.L276:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L989
    bra .L277
.L989:
    bra .L279
.L277:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L990
    bra .L278
.L990:
    bra .L279
.L278:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L279:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L991
    bra .L280
.L991:
    bra .L285
.L280:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L992
    bra .L281
.L992:
    bra .L285
.L281:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L993
    bra .L282
.L993:
    bra .L285
.L282:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L994
    bra .L283
.L994:
    bra .L285
.L283:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L995
    bra .L284
.L995:
    bra .L285
.L284:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L285:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L996
    bra .L286
.L996:
    bra .L291
.L286:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L997
    bra .L287
.L997:
    bra .L291
.L287:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L998
    bra .L288
.L998:
    bra .L291
.L288:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L999
    bra .L289
.L999:
    bra .L291
.L289:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1000
    bra .L290
.L1000:
    bra .L291
.L290:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L291:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1001
    bra .L292
.L1001:
    bra .L297
.L292:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1002
    bra .L293
.L1002:
    bra .L297
.L293:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1003
    bra .L294
.L1003:
    bra .L297
.L294:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1004
    bra .L295
.L1004:
    bra .L297
.L295:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1005
    bra .L296
.L1005:
    bra .L297
.L296:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L297:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1006
    bra .L298
.L1006:
    bra .L303
.L298:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1007
    bra .L299
.L1007:
    bra .L303
.L299:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1008
    bra .L300
.L1008:
    bra .L303
.L300:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1009
    bra .L301
.L1009:
    bra .L303
.L301:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1010
    bra .L302
.L1010:
    bra .L303
.L302:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L303:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1011
    bra .L304
.L1011:
    bra .L309
.L304:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1012
    bra .L305
.L1012:
    bra .L309
.L305:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1013
    bra .L306
.L1013:
    bra .L309
.L306:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1014
    bra .L307
.L1014:
    bra .L309
.L307:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1015
    bra .L308
.L1015:
    bra .L309
.L308:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L309:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1016
    bra .L310
.L1016:
    bra .L315
.L310:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1017
    bra .L311
.L1017:
    bra .L315
.L311:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1018
    bra .L312
.L1018:
    bra .L315
.L312:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1019
    bra .L313
.L1019:
    bra .L315
.L313:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1020
    bra .L314
.L1020:
    bra .L315
.L314:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L315:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1021
    bra .L316
.L1021:
    bra .L321
.L316:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1022
    bra .L317
.L1022:
    bra .L321
.L317:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1023
    bra .L318
.L1023:
    bra .L321
.L318:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1024
    bra .L319
.L1024:
    bra .L321
.L319:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1025
    bra .L320
.L1025:
    bra .L321
.L320:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L321:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1026
    bra .L322
.L1026:
    bra .L327
.L322:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1027
    bra .L323
.L1027:
    bra .L327
.L323:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1028
    bra .L324
.L1028:
    bra .L327
.L324:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1029
    bra .L325
.L1029:
    bra .L327
.L325:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1030
    bra .L326
.L1030:
    bra .L327
.L326:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L327:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1031
    bra .L328
.L1031:
    bra .L333
.L328:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1032
    bra .L329
.L1032:
    bra .L333
.L329:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1033
    bra .L330
.L1033:
    bra .L333
.L330:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1034
    bra .L331
.L1034:
    bra .L333
.L331:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1035
    bra .L332
.L1035:
    bra .L333
.L332:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L333:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1036
    bra .L334
.L1036:
    bra .L339
.L334:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1037
    bra .L335
.L1037:
    bra .L339
.L335:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1038
    bra .L336
.L1038:
    bra .L339
.L336:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1039
    bra .L337
.L1039:
    bra .L339
.L337:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1040
    bra .L338
.L1040:
    bra .L339
.L338:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L339:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1041
    bra .L340
.L1041:
    bra .L345
.L340:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1042
    bra .L341
.L1042:
    bra .L345
.L341:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1043
    bra .L342
.L1043:
    bra .L345
.L342:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1044
    bra .L343
.L1044:
    bra .L345
.L343:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1045
    bra .L344
.L1045:
    bra .L345
.L344:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L345:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1046
    bra .L346
.L1046:
    bra .L351
.L346:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1047
    bra .L347
.L1047:
    bra .L351
.L347:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1048
    bra .L348
.L1048:
    bra .L351
.L348:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1049
    bra .L349
.L1049:
    bra .L351
.L349:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1050
    bra .L350
.L1050:
    bra .L351
.L350:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L351:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1051
    bra .L352
.L1051:
    bra .L357
.L352:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1052
    bra .L353
.L1052:
    bra .L357
.L353:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1053
    bra .L354
.L1053:
    bra .L357
.L354:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1054
    bra .L355
.L1054:
    bra .L357
.L355:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1055
    bra .L356
.L1055:
    bra .L357
.L356:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L357:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1056
    bra .L358
.L1056:
    bra .L363
.L358:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1057
    bra .L359
.L1057:
    bra .L363
.L359:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1058
    bra .L360
.L1058:
    bra .L363
.L360:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1059
    bra .L361
.L1059:
    bra .L363
.L361:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1060
    bra .L362
.L1060:
    bra .L363
.L362:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L363:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1061
    bra .L364
.L1061:
    bra .L369
.L364:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1062
    bra .L365
.L1062:
    bra .L369
.L365:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1063
    bra .L366
.L1063:
    bra .L369
.L366:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1064
    bra .L367
.L1064:
    bra .L369
.L367:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1065
    bra .L368
.L1065:
    bra .L369
.L368:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L369:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1066
    bra .L370
.L1066:
    bra .L375
.L370:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1067
    bra .L371
.L1067:
    bra .L375
.L371:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1068
    bra .L372
.L1068:
    bra .L375
.L372:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1069
    bra .L373
.L1069:
    bra .L375
.L373:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1070
    bra .L374
.L1070:
    bra .L375
.L374:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L375:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1071
    bra .L376
.L1071:
    bra .L381
.L376:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1072
    bra .L377
.L1072:
    bra .L381
.L377:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1073
    bra .L378
.L1073:
    bra .L381
.L378:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1074
    bra .L379
.L1074:
    bra .L381
.L379:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1075
    bra .L380
.L1075:
    bra .L381
.L380:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L381:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1076
    bra .L382
.L1076:
    bra .L387
.L382:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1077
    bra .L383
.L1077:
    bra .L387
.L383:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1078
    bra .L384
.L1078:
    bra .L387
.L384:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1079
    bra .L385
.L1079:
    bra .L387
.L385:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1080
    bra .L386
.L1080:
    bra .L387
.L386:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L387:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1081
    bra .L388
.L1081:
    bra .L393
.L388:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1082
    bra .L389
.L1082:
    bra .L393
.L389:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1083
    bra .L390
.L1083:
    bra .L393
.L390:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1084
    bra .L391
.L1084:
    bra .L393
.L391:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1085
    bra .L392
.L1085:
    bra .L393
.L392:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L393:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1086
    bra .L394
.L1086:
    bra .L399
.L394:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1087
    bra .L395
.L1087:
    bra .L399
.L395:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1088
    bra .L396
.L1088:
    bra .L399
.L396:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1089
    bra .L397
.L1089:
    bra .L399
.L397:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1090
    bra .L398
.L1090:
    bra .L399
.L398:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L399:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1091
    bra .L400
.L1091:
    bra .L405
.L400:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1092
    bra .L401
.L1092:
    bra .L405
.L401:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1093
    bra .L402
.L1093:
    bra .L405
.L402:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1094
    bra .L403
.L1094:
    bra .L405
.L403:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1095
    bra .L404
.L1095:
    bra .L405
.L404:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L405:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1096
    bra .L406
.L1096:
    bra .L411
.L406:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1097
    bra .L407
.L1097:
    bra .L411
.L407:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1098
    bra .L408
.L1098:
    bra .L411
.L408:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1099
    bra .L409
.L1099:
    bra .L411
.L409:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1100
    bra .L410
.L1100:
    bra .L411
.L410:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L411:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1101
    bra .L412
.L1101:
    bra .L417
.L412:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1102
    bra .L413
.L1102:
    bra .L417
.L413:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1103
    bra .L414
.L1103:
    bra .L417
.L414:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1104
    bra .L415
.L1104:
    bra .L417
.L415:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1105
    bra .L416
.L1105:
    bra .L417
.L416:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L417:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1106
    bra .L418
.L1106:
    bra .L423
.L418:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1107
    bra .L419
.L1107:
    bra .L423
.L419:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1108
    bra .L420
.L1108:
    bra .L423
.L420:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1109
    bra .L421
.L1109:
    bra .L423
.L421:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1110
    bra .L422
.L1110:
    bra .L423
.L422:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L423:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1111
    bra .L424
.L1111:
    bra .L429
.L424:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1112
    bra .L425
.L1112:
    bra .L429
.L425:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1113
    bra .L426
.L1113:
    bra .L429
.L426:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1114
    bra .L427
.L1114:
    bra .L429
.L427:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1115
    bra .L428
.L1115:
    bra .L429
.L428:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L429:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1116
    bra .L430
.L1116:
    bra .L435
.L430:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1117
    bra .L431
.L1117:
    bra .L435
.L431:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1118
    bra .L432
.L1118:
    bra .L435
.L432:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1119
    bra .L433
.L1119:
    bra .L435
.L433:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1120
    bra .L434
.L1120:
    bra .L435
.L434:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L435:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1121
    bra .L436
.L1121:
    bra .L441
.L436:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1122
    bra .L437
.L1122:
    bra .L441
.L437:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1123
    bra .L438
.L1123:
    bra .L441
.L438:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1124
    bra .L439
.L1124:
    bra .L441
.L439:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1125
    bra .L440
.L1125:
    bra .L441
.L440:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L441:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1126
    bra .L442
.L1126:
    bra .L447
.L442:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1127
    bra .L443
.L1127:
    bra .L447
.L443:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1128
    bra .L444
.L1128:
    bra .L447
.L444:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1129
    bra .L445
.L1129:
    bra .L447
.L445:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1130
    bra .L446
.L1130:
    bra .L447
.L446:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L447:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1131
    bra .L448
.L1131:
    bra .L453
.L448:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1132
    bra .L449
.L1132:
    bra .L453
.L449:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1133
    bra .L450
.L1133:
    bra .L453
.L450:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1134
    bra .L451
.L1134:
    bra .L453
.L451:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1135
    bra .L452
.L1135:
    bra .L453
.L452:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L453:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1136
    bra .L454
.L1136:
    bra .L459
.L454:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1137
    bra .L455
.L1137:
    bra .L459
.L455:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1138
    bra .L456
.L1138:
    bra .L459
.L456:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1139
    bra .L457
.L1139:
    bra .L459
.L457:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1140
    bra .L458
.L1140:
    bra .L459
.L458:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L459:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1141
    bra .L460
.L1141:
    bra .L465
.L460:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1142
    bra .L461
.L1142:
    bra .L465
.L461:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1143
    bra .L462
.L1143:
    bra .L465
.L462:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1144
    bra .L463
.L1144:
    bra .L465
.L463:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1145
    bra .L464
.L1145:
    bra .L465
.L464:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L465:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1146
    bra .L466
.L1146:
    bra .L471
.L466:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1147
    bra .L467
.L1147:
    bra .L471
.L467:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1148
    bra .L468
.L1148:
    bra .L471
.L468:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1149
    bra .L469
.L1149:
    bra .L471
.L469:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1150
    bra .L470
.L1150:
    bra .L471
.L470:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L471:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1151
    bra .L472
.L1151:
    bra .L477
.L472:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1152
    bra .L473
.L1152:
    bra .L477
.L473:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1153
    bra .L474
.L1153:
    bra .L477
.L474:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1154
    bra .L475
.L1154:
    bra .L477
.L475:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1155
    bra .L476
.L1155:
    bra .L477
.L476:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L477:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1156
    bra .L478
.L1156:
    bra .L483
.L478:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1157
    bra .L479
.L1157:
    bra .L483
.L479:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1158
    bra .L480
.L1158:
    bra .L483
.L480:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1159
    bra .L481
.L1159:
    bra .L483
.L481:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1160
    bra .L482
.L1160:
    bra .L483
.L482:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L483:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1161
    bra .L484
.L1161:
    bra .L489
.L484:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1162
    bra .L485
.L1162:
    bra .L489
.L485:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1163
    bra .L486
.L1163:
    bra .L489
.L486:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1164
    bra .L487
.L1164:
    bra .L489
.L487:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1165
    bra .L488
.L1165:
    bra .L489
.L488:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L489:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1166
    bra .L490
.L1166:
    bra .L495
.L490:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1167
    bra .L491
.L1167:
    bra .L495
.L491:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1168
    bra .L492
.L1168:
    bra .L495
.L492:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1169
    bra .L493
.L1169:
    bra .L495
.L493:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1170
    bra .L494
.L1170:
    bra .L495
.L494:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L495:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1171
    bra .L496
.L1171:
    bra .L501
.L496:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1172
    bra .L497
.L1172:
    bra .L501
.L497:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1173
    bra .L498
.L1173:
    bra .L501
.L498:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1174
    bra .L499
.L1174:
    bra .L501
.L499:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1175
    bra .L500
.L1175:
    bra .L501
.L500:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L501:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1176
    bra .L502
.L1176:
    bra .L507
.L502:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1177
    bra .L503
.L1177:
    bra .L507
.L503:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1178
    bra .L504
.L1178:
    bra .L507
.L504:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1179
    bra .L505
.L1179:
    bra .L507
.L505:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1180
    bra .L506
.L1180:
    bra .L507
.L506:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L507:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1181
    bra .L508
.L1181:
    bra .L513
.L508:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1182
    bra .L509
.L1182:
    bra .L513
.L509:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1183
    bra .L510
.L1183:
    bra .L513
.L510:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1184
    bra .L511
.L1184:
    bra .L513
.L511:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1185
    bra .L512
.L1185:
    bra .L513
.L512:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L513:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1186
    bra .L514
.L1186:
    bra .L519
.L514:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1187
    bra .L515
.L1187:
    bra .L519
.L515:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1188
    bra .L516
.L1188:
    bra .L519
.L516:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1189
    bra .L517
.L1189:
    bra .L519
.L517:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1190
    bra .L518
.L1190:
    bra .L519
.L518:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L519:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1191
    bra .L520
.L1191:
    bra .L525
.L520:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1192
    bra .L521
.L1192:
    bra .L525
.L521:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1193
    bra .L522
.L1193:
    bra .L525
.L522:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1194
    bra .L523
.L1194:
    bra .L525
.L523:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1195
    bra .L524
.L1195:
    bra .L525
.L524:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L525:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1196
    bra .L526
.L1196:
    bra .L531
.L526:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1197
    bra .L527
.L1197:
    bra .L531
.L527:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1198
    bra .L528
.L1198:
    bra .L531
.L528:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1199
    bra .L529
.L1199:
    bra .L531
.L529:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1200
    bra .L530
.L1200:
    bra .L531
.L530:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L531:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1201
    bra .L532
.L1201:
    bra .L537
.L532:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1202
    bra .L533
.L1202:
    bra .L537
.L533:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1203
    bra .L534
.L1203:
    bra .L537
.L534:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1204
    bra .L535
.L1204:
    bra .L537
.L535:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1205
    bra .L536
.L1205:
    bra .L537
.L536:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L537:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1206
    bra .L538
.L1206:
    bra .L543
.L538:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1207
    bra .L539
.L1207:
    bra .L543
.L539:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1208
    bra .L540
.L1208:
    bra .L543
.L540:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1209
    bra .L541
.L1209:
    bra .L543
.L541:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1210
    bra .L542
.L1210:
    bra .L543
.L542:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L543:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1211
    bra .L544
.L1211:
    bra .L549
.L544:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1212
    bra .L545
.L1212:
    bra .L549
.L545:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1213
    bra .L546
.L1213:
    bra .L549
.L546:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1214
    bra .L547
.L1214:
    bra .L549
.L547:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1215
    bra .L548
.L1215:
    bra .L549
.L548:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L549:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1216
    bra .L550
.L1216:
    bra .L555
.L550:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1217
    bra .L551
.L1217:
    bra .L555
.L551:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1218
    bra .L552
.L1218:
    bra .L555
.L552:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1219
    bra .L553
.L1219:
    bra .L555
.L553:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1220
    bra .L554
.L1220:
    bra .L555
.L554:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L555:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1221
    bra .L556
.L1221:
    bra .L561
.L556:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1222
    bra .L557
.L1222:
    bra .L561
.L557:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1223
    bra .L558
.L1223:
    bra .L561
.L558:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1224
    bra .L559
.L1224:
    bra .L561
.L559:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1225
    bra .L560
.L1225:
    bra .L561
.L560:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L561:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1226
    bra .L562
.L1226:
    bra .L567
.L562:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1227
    bra .L563
.L1227:
    bra .L567
.L563:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1228
    bra .L564
.L1228:
    bra .L567
.L564:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1229
    bra .L565
.L1229:
    bra .L567
.L565:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1230
    bra .L566
.L1230:
    bra .L567
.L566:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L567:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1231
    bra .L568
.L1231:
    bra .L573
.L568:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1232
    bra .L569
.L1232:
    bra .L573
.L569:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1233
    bra .L570
.L1233:
    bra .L573
.L570:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1234
    bra .L571
.L1234:
    bra .L573
.L571:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1235
    bra .L572
.L1235:
    bra .L573
.L572:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L573:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1236
    bra .L574
.L1236:
    bra .L579
.L574:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1237
    bra .L575
.L1237:
    bra .L579
.L575:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1238
    bra .L576
.L1238:
    bra .L579
.L576:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1239
    bra .L577
.L1239:
    bra .L579
.L577:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1240
    bra .L578
.L1240:
    bra .L579
.L578:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L579:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1241
    bra .L580
.L1241:
    bra .L585
.L580:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1242
    bra .L581
.L1242:
    bra .L585
.L581:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1243
    bra .L582
.L1243:
    bra .L585
.L582:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1244
    bra .L583
.L1244:
    bra .L585
.L583:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1245
    bra .L584
.L1245:
    bra .L585
.L584:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L585:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1246
    bra .L586
.L1246:
    bra .L591
.L586:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1247
    bra .L587
.L1247:
    bra .L591
.L587:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1248
    bra .L588
.L1248:
    bra .L591
.L588:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1249
    bra .L589
.L1249:
    bra .L591
.L589:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1250
    bra .L590
.L1250:
    bra .L591
.L590:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L591:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1251
    bra .L592
.L1251:
    bra .L597
.L592:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1252
    bra .L593
.L1252:
    bra .L597
.L593:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1253
    bra .L594
.L1253:
    bra .L597
.L594:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1254
    bra .L595
.L1254:
    bra .L597
.L595:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1255
    bra .L596
.L1255:
    bra .L597
.L596:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L597:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1256
    bra .L598
.L1256:
    bra .L603
.L598:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1257
    bra .L599
.L1257:
    bra .L603
.L599:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1258
    bra .L600
.L1258:
    bra .L603
.L600:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1259
    bra .L601
.L1259:
    bra .L603
.L601:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1260
    bra .L602
.L1260:
    bra .L603
.L602:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L603:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1261
    bra .L604
.L1261:
    bra .L609
.L604:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1262
    bra .L605
.L1262:
    bra .L609
.L605:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1263
    bra .L606
.L1263:
    bra .L609
.L606:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1264
    bra .L607
.L1264:
    bra .L609
.L607:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1265
    bra .L608
.L1265:
    bra .L609
.L608:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L609:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1266
    bra .L610
.L1266:
    bra .L615
.L610:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1267
    bra .L611
.L1267:
    bra .L615
.L611:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1268
    bra .L612
.L1268:
    bra .L615
.L612:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1269
    bra .L613
.L1269:
    bra .L615
.L613:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1270
    bra .L614
.L1270:
    bra .L615
.L614:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L615:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1271
    bra .L616
.L1271:
    bra .L621
.L616:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1272
    bra .L617
.L1272:
    bra .L621
.L617:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1273
    bra .L618
.L1273:
    bra .L621
.L618:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1274
    bra .L619
.L1274:
    bra .L621
.L619:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1275
    bra .L620
.L1275:
    bra .L621
.L620:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L621:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1276
    bra .L622
.L1276:
    bra .L627
.L622:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1277
    bra .L623
.L1277:
    bra .L627
.L623:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1278
    bra .L624
.L1278:
    bra .L627
.L624:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1279
    bra .L625
.L1279:
    bra .L627
.L625:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1280
    bra .L626
.L1280:
    bra .L627
.L626:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L627:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1281
    bra .L628
.L1281:
    bra .L633
.L628:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1282
    bra .L629
.L1282:
    bra .L633
.L629:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1283
    bra .L630
.L1283:
    bra .L633
.L630:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1284
    bra .L631
.L1284:
    bra .L633
.L631:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1285
    bra .L632
.L1285:
    bra .L633
.L632:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L633:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1286
    bra .L634
.L1286:
    bra .L639
.L634:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1287
    bra .L635
.L1287:
    bra .L639
.L635:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1288
    bra .L636
.L1288:
    bra .L639
.L636:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1289
    bra .L637
.L1289:
    bra .L639
.L637:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1290
    bra .L638
.L1290:
    bra .L639
.L638:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L639:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1291
    bra .L640
.L1291:
    bra .L645
.L640:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1292
    bra .L641
.L1292:
    bra .L645
.L641:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1293
    bra .L642
.L1293:
    bra .L645
.L642:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1294
    bra .L643
.L1294:
    bra .L645
.L643:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1295
    bra .L644
.L1295:
    bra .L645
.L644:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L645:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1296
    bra .L646
.L1296:
    bra .L651
.L646:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1297
    bra .L647
.L1297:
    bra .L651
.L647:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1298
    bra .L648
.L1298:
    bra .L651
.L648:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1299
    bra .L649
.L1299:
    bra .L651
.L649:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1300
    bra .L650
.L1300:
    bra .L651
.L650:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L651:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1301
    bra .L652
.L1301:
    bra .L657
.L652:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1302
    bra .L653
.L1302:
    bra .L657
.L653:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1303
    bra .L654
.L1303:
    bra .L657
.L654:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1304
    bra .L655
.L1304:
    bra .L657
.L655:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1305
    bra .L656
.L1305:
    bra .L657
.L656:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L657:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1306
    bra .L658
.L1306:
    bra .L663
.L658:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1307
    bra .L659
.L1307:
    bra .L663
.L659:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1308
    bra .L660
.L1308:
    bra .L663
.L660:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1309
    bra .L661
.L1309:
    bra .L663
.L661:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1310
    bra .L662
.L1310:
    bra .L663
.L662:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L663:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1311
    bra .L664
.L1311:
    bra .L669
.L664:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1312
    bra .L665
.L1312:
    bra .L669
.L665:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1313
    bra .L666
.L1313:
    bra .L669
.L666:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1314
    bra .L667
.L1314:
    bra .L669
.L667:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1315
    bra .L668
.L1315:
    bra .L669
.L668:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L669:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1316
    bra .L670
.L1316:
    bra .L675
.L670:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1317
    bra .L671
.L1317:
    bra .L675
.L671:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1318
    bra .L672
.L1318:
    bra .L675
.L672:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1319
    bra .L673
.L1319:
    bra .L675
.L673:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1320
    bra .L674
.L1320:
    bra .L675
.L674:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L675:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1321
    bra .L676
.L1321:
    bra .L681
.L676:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1322
    bra .L677
.L1322:
    bra .L681
.L677:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1323
    bra .L678
.L1323:
    bra .L681
.L678:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1324
    bra .L679
.L1324:
    bra .L681
.L679:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1325
    bra .L680
.L1325:
    bra .L681
.L680:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L681:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1326
    bra .L682
.L1326:
    bra .L687
.L682:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1327
    bra .L683
.L1327:
    bra .L687
.L683:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1328
    bra .L684
.L1328:
    bra .L687
.L684:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1329
    bra .L685
.L1329:
    bra .L687
.L685:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1330
    bra .L686
.L1330:
    bra .L687
.L686:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L687:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1331
    bra .L688
.L1331:
    bra .L693
.L688:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1332
    bra .L689
.L1332:
    bra .L693
.L689:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1333
    bra .L690
.L1333:
    bra .L693
.L690:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1334
    bra .L691
.L1334:
    bra .L693
.L691:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1335
    bra .L692
.L1335:
    bra .L693
.L692:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L693:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1336
    bra .L694
.L1336:
    bra .L699
.L694:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1337
    bra .L695
.L1337:
    bra .L699
.L695:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1338
    bra .L696
.L1338:
    bra .L699
.L696:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1339
    bra .L697
.L1339:
    bra .L699
.L697:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1340
    bra .L698
.L1340:
    bra .L699
.L698:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L699:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1341
    bra .L700
.L1341:
    bra .L705
.L700:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1342
    bra .L701
.L1342:
    bra .L705
.L701:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1343
    bra .L702
.L1343:
    bra .L705
.L702:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1344
    bra .L703
.L1344:
    bra .L705
.L703:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1345
    bra .L704
.L1345:
    bra .L705
.L704:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L705:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1346
    bra .L706
.L1346:
    bra .L711
.L706:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1347
    bra .L707
.L1347:
    bra .L711
.L707:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1348
    bra .L708
.L1348:
    bra .L711
.L708:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1349
    bra .L709
.L1349:
    bra .L711
.L709:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1350
    bra .L710
.L1350:
    bra .L711
.L710:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L711:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1351
    bra .L712
.L1351:
    bra .L717
.L712:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1352
    bra .L713
.L1352:
    bra .L717
.L713:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1353
    bra .L714
.L1353:
    bra .L717
.L714:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1354
    bra .L715
.L1354:
    bra .L717
.L715:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1355
    bra .L716
.L1355:
    bra .L717
.L716:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L717:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1356
    bra .L718
.L1356:
    bra .L723
.L718:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1357
    bra .L719
.L1357:
    bra .L723
.L719:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1358
    bra .L720
.L1358:
    bra .L723
.L720:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1359
    bra .L721
.L1359:
    bra .L723
.L721:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1360
    bra .L722
.L1360:
    bra .L723
.L722:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L723:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1361
    bra .L724
.L1361:
    bra .L729
.L724:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1362
    bra .L725
.L1362:
    bra .L729
.L725:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1363
    bra .L726
.L1363:
    bra .L729
.L726:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1364
    bra .L727
.L1364:
    bra .L729
.L727:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1365
    bra .L728
.L1365:
    bra .L729
.L728:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L729:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1366
    bra .L730
.L1366:
    bra .L735
.L730:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1367
    bra .L731
.L1367:
    bra .L735
.L731:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1368
    bra .L732
.L1368:
    bra .L735
.L732:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1369
    bra .L733
.L1369:
    bra .L735
.L733:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1370
    bra .L734
.L1370:
    bra .L735
.L734:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L735:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1371
    bra .L736
.L1371:
    bra .L741
.L736:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1372
    bra .L737
.L1372:
    bra .L741
.L737:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1373
    bra .L738
.L1373:
    bra .L741
.L738:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1374
    bra .L739
.L1374:
    bra .L741
.L739:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1375
    bra .L740
.L1375:
    bra .L741
.L740:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L741:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1376
    bra .L742
.L1376:
    bra .L747
.L742:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1377
    bra .L743
.L1377:
    bra .L747
.L743:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1378
    bra .L744
.L1378:
    bra .L747
.L744:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1379
    bra .L745
.L1379:
    bra .L747
.L745:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1380
    bra .L746
.L1380:
    bra .L747
.L746:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L747:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1381
    bra .L748
.L1381:
    bra .L753
.L748:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1382
    bra .L749
.L1382:
    bra .L753
.L749:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1383
    bra .L750
.L1383:
    bra .L753
.L750:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1384
    bra .L751
.L1384:
    bra .L753
.L751:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1385
    bra .L752
.L1385:
    bra .L753
.L752:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L753:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1386
    bra .L754
.L1386:
    bra .L759
.L754:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1387
    bra .L755
.L1387:
    bra .L759
.L755:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1388
    bra .L756
.L1388:
    bra .L759
.L756:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1389
    bra .L757
.L1389:
    bra .L759
.L757:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1390
    bra .L758
.L1390:
    bra .L759
.L758:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L759:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1391
    bra .L760
.L1391:
    bra .L765
.L760:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1392
    bra .L761
.L1392:
    bra .L765
.L761:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1393
    bra .L762
.L1393:
    bra .L765
.L762:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1394
    bra .L763
.L1394:
    bra .L765
.L763:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1395
    bra .L764
.L1395:
    bra .L765
.L764:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L765:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1396
    bra .L766
.L1396:
    bra .L771
.L766:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1397
    bra .L767
.L1397:
    bra .L771
.L767:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1398
    bra .L768
.L1398:
    bra .L771
.L768:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1399
    bra .L769
.L1399:
    bra .L771
.L769:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1400
    bra .L770
.L1400:
    bra .L771
.L770:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L771:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1401
    bra .L772
.L1401:
    bra .L777
.L772:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1402
    bra .L773
.L1402:
    bra .L777
.L773:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1403
    bra .L774
.L1403:
    bra .L777
.L774:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1404
    bra .L775
.L1404:
    bra .L777
.L775:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1405
    bra .L776
.L1405:
    bra .L777
.L776:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L777:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1406
    bra .L778
.L1406:
    bra .L783
.L778:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1407
    bra .L779
.L1407:
    bra .L783
.L779:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1408
    bra .L780
.L1408:
    bra .L783
.L780:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1409
    bra .L781
.L1409:
    bra .L783
.L781:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1410
    bra .L782
.L1410:
    bra .L783
.L782:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l s4, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L783:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t0, 4
    bge t0, s1, .L1411
    bra .L784
.L1411:
    bra .L789
.L784:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    movei t1, 4
    bge s1, t1, .L1412
    bra .L785
.L1412:
    bra .L789
.L785:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1413
    bra .L786
.L1413:
    bra .L789
.L786:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bne s1, s3, .L1414
    bra .L787
.L1414:
    bra .L789
.L787:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    bge s1, s3, .L1415
    bra .L788
.L1415:
    bra .L789
.L788:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s4, 0[t0]
    add.l s5, s4, -4
    st.l s5, 0[t0]
    adds.l s4, s3, s1
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s5, 0[t0]
    # P3_marking_member_0 -> s6
    movei s6, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s6, s6, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s6, s6, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s6, s6, t1
    st.l s1, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s5, s1, 1
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s5, t0
    adds.l s1, s1, t1
    st.l s3, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 2
    # P3_marking_member_0 -> s1
    movei s1, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl s1, s1, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l s1, s1, t5
    movei t0, 2
    lsl t1, s3, t0
    adds.l s1, s1, t1
    st.l s4, 0[s1]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    add.l s3, s1, 3
    smove t1, t0
    st.l s3, 0[t0]
.L789:
    add.l s1, s2, 1
    bne s1, t6, .L1416
    bra .L38
.L1416:
    smove s2, s1
    bra .L39
.L34:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    add.l sp, sp, 72
    jump lr
benchmark:
    add.l sp, sp, -16
    st.l lr, 0[sp]
    movei a0, 1232
    movei a1, 1
    call lr, benchmark_body
    movei a0, 0
    ldu.l lr, 0[sp]
    add.l sp, sp, 16
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
P1_is_marked:    # 0x22210
    .data.b 0x03, 0x00, 0x00, 0x00
P2_is_marked:    # 0x22214
    .data.b 0x05, 0x00, 0x00, 0x00
P3_is_marked:    # 0x22218
    .data.b 0x00, 0x00, 0x00, 0x00
P1_marking_member_0:    # 0x2221c
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
P2_marking_member_0:    # 0x22228
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00
P3_marking_member_0:    # 0x2223c
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
