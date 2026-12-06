# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0xa330, fin des donnees 0xa421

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
    add.l sp, sp, -24
    st.l lr, 0[sp]
    movei a0, 1
    movei a1, 0
    call lr, benchmark_body
    call lr, benchmark
    st.l a0, 16[sp]
    movei a0, 0
    call lr, verify_benchmark
    smove t6, a0
    se a0, a0, zero
    movei t0, 1
    and a0, a0, t0
    ldu.l lr, 0[sp]
    add.l sp, sp, 24
    jump lr
interface:
    add.l sp, sp, -16
    st.q s0, 0[sp]
    # Bitlist + 4 -> t0
    movei t0, (Bitlist + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L9
    bra .L10
.L9:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL -> t1
    movei t1, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t1, t1, t5
    st.l t7, 0[t1]
.L10:
    sen t7, t6, zero
    # Bitlist + 6 -> t0
    movei t0, (Bitlist + 6) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 6) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L27
    bra .L11
.L27:
    bra .L12
.L11:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL -> t1
    movei t1, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
.L12:
    # sc_FH_TUERMODUL_CTRL_2375_2 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2375_2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2375_2) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t7, t6, zero
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    se s0, t8, t6
    movei t1, 1
    smove t6, s0
    cmove.ne t6, t7, t1
    beq t6, zero, .L13
    bra .L14
.L13:
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # sc_FH_TUERMODUL_CTRL_2375_2 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_2375_2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2375_2) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
.L14:
    # sc_FH_TUERMODUL_CTRL_2352_1 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2352_1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2352_1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t7, t6, zero
    se s0, t8, t6
    movei t1, 1
    smove t6, s0
    cmove.ne t6, t7, t1
    beq t6, zero, .L15
    bra .L16
.L15:
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # sc_FH_TUERMODUL_CTRL_2352_1 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_2352_1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2352_1) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
.L16:
    # sc_FH_TUERMODUL_CTRL_2329_1 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2329_1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2329_1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t7, t6, zero
    se s0, t8, t6
    movei t1, 1
    smove t6, s0
    cmove.ne t6, t7, t1
    beq t6, zero, .L17
    bra .L18
.L17:
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # sc_FH_TUERMODUL_CTRL_2329_1 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_2329_1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2329_1) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
.L18:
    # sc_FH_TUERMODUL_CTRL_1781_10 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_1781_10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1781_10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t7, t6, zero
    se s0, t8, t6
    movei t1, 1
    smove t6, s0
    cmove.ne t6, t7, t1
    beq t6, zero, .L19
    bra .L20
.L19:
    # sc_FH_TUERMODUL_CTRL_1781_10 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_1781_10) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1781_10) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
.L20:
    # sc_FH_TUERMODUL_CTRL_1739_10 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_1739_10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1739_10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t7, t6, zero
    se s0, t8, t6
    movei t1, 1
    smove t6, s0
    cmove.ne t6, t7, t1
    beq t6, zero, .L21
    bra .L22
.L21:
    # sc_FH_TUERMODUL_CTRL_1739_10 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_1739_10) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1739_10) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
.L22:
    # Bitlist -> t0
    movei t0, (Bitlist) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L33
    bra .L23
.L33:
    bra .L24
.L23:
    # BLOCK_ERKENNUNG_CTRL__N -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # BLOCK_ERKENNUNG_CTRL__N_old -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL__N_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L24
    bra .L7
.L24:
    # tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy -> t1
    movei t1, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.l t8, 0[t1]
.L7:
    ldu.q s0, 0[sp]
    add.l sp, sp, 16
    jump lr
generic_KINDERSICHERUNG_CTRL:
    add.l sp, sp, -32
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    # Bitlist + 10 -> t0
    movei t0, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L38
    bra .L36
.L38:
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L79
    bra .L78
.L79:
    bra .L39
.L78:
    movei t1, 2
    beq t7, t1, .L81
    bra .L80
.L81:
    bra .L51
.L80:
    movei t1, 3
    beq t7, t1, .L83
    bra .L75
.L83:
    bra .L63
    bra .L75
.L39:
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t7, t6, zero
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    sen s0, t8, zero
    movei t1, 1
    smove s1, s0
    cmove.ne s1, t7, t1
    beq s1, zero, .L40
    bra .L41
.L40:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L36
.L41:
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    movei t1, 1
    bne t7, t1, .L85
    bra .L42
.L85:
    bra .L50
.L42:
    se t7, t6, zero
    # FH_TUERMODUL__SFHA_ZENTRAL_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen s0, t6, zero
    movei t1, 1
    smove t6, s0
    cmove.ne t6, t7, t1
    beq t6, zero, .L43
    bra .L44
.L43:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L44:
    se t6, t8, zero
    # FH_TUERMODUL__SFHZ_ZENTRAL_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    sen s1, t8, zero
    movei t1, 1
    smove t8, s1
    cmove.ne t8, t6, t1
    beq t8, zero, .L45
    bra .L46
.L45:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L46:
    smove t8, zero
    cmove.ne t8, t7, s0
    beq t8, zero, .L88
    bra .L47
.L88:
    bra .L48
.L47:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L48:
    smove t7, zero
    cmove.ne t7, t6, s1
    beq t7, zero, .L89
    bra .L49
.L89:
    bra .L36
.L49:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L50:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L36
.L51:
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t7, t6, zero
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    sen s0, t8, zero
    movei t1, 1
    smove s1, s0
    cmove.ne s1, t7, t1
    beq s1, zero, .L52
    bra .L53
.L52:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L36
.L53:
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    movei t1, 1
    bne t7, t1, .L91
    bra .L54
.L91:
    bra .L62
.L54:
    se t7, t6, zero
    # FH_TUERMODUL__SFHA_MEC_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen s0, t6, zero
    movei t1, 1
    smove t6, s0
    cmove.ne t6, t7, t1
    beq t6, zero, .L55
    bra .L56
.L55:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L56:
    se t6, t8, zero
    # FH_TUERMODUL__SFHZ_MEC_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    sen s1, t8, zero
    movei t1, 1
    smove t8, s1
    cmove.ne t8, t6, t1
    beq t8, zero, .L57
    bra .L58
.L57:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L58:
    smove t8, zero
    cmove.ne t8, t7, s0
    beq t8, zero, .L94
    bra .L59
.L94:
    bra .L60
.L59:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L60:
    smove t7, zero
    cmove.ne t7, t6, s1
    beq t7, zero, .L95
    bra .L61
.L95:
    bra .L36
.L61:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L62:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L36
.L63:
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    sen s0, t8, zero
    smove s1, zero
    cmove.ne s1, t7, s0
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen s0, t7, zero
    smove t7, zero
    cmove.ne t7, s1, s0
    beq t7, zero, .L96
    bra .L64
.L96:
    bra .L65
.L64:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L65:
    movei t1, 1
    xor t7, s1, t1
    movei t0, 1
    and t7, t7, t0
    smove s1, s0
    cmove.ne s1, t7, t1
    beq s1, zero, .L66
    bra .L67
.L66:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L67:
    sen t7, t6, zero
    se t6, t8, zero
    movei t1, 1
    xor t8, t7, t1
    movei t0, 1
    and t8, t8, t0
    smove s1, zero
    cmove.ne s1, t8, t6
    smove t6, zero
    cmove.ne t6, s1, s0
    beq t6, zero, .L98
    bra .L68
.L98:
    bra .L69
.L68:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L69:
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s0, 0[t0]
    movei t0, 255
    and s0, s0, t0
    sen s1, s0, zero
    smove s0, zero
    cmove.ne s0, t8, s1
    movei t1, 1
    xor s2, s0, t1
    movei t0, 1
    and s2, s2, t0
    smove s0, t7
    cmove.ne s0, s2, t1
    beq s0, zero, .L70
    bra .L71
.L70:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L71:
    sen s0, t6, zero
    smove t6, zero
    cmove.ne t6, s0, s1
    beq t6, zero, .L100
    bra .L72
.L100:
    bra .L73
.L72:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHA_copy -> t1
    movei t1, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L73:
    movei t1, 1
    smove t6, s1
    cmove.ne t6, t8, t1
    smove t8, t7
    cmove.ne t8, t6, t1
    beq t8, zero, .L74
    bra .L36
.L74:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__SFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L36
.L75:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L36:
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    add.l sp, sp, 32
    jump lr
generic_FH_TUERMODUL_CTRL:
    add.l sp, sp, -16
    st.q s0, 0[sp]
    # Bitlist + 13 -> t0
    movei t0, (Bitlist + 13) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 13) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t7, t6, zero
    # Bitlist + 15 -> t0
    movei t0, (Bitlist + 15) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 15) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    se s0, t8, zero
    movei t1, 1
    smove t8, s0
    cmove.ne t8, t7, t1
    # Bitlist + 14 -> t0
    movei t0, (Bitlist + 14) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 14) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen s0, t7, zero
    smove t7, s0
    cmove.ne t7, t8, t1
    beq t7, zero, .L105
    bra .L106
.L105:
    # Bitlist + 4 -> t1
    movei t1, (Bitlist + 4) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 4) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # Bitlist + 6 -> t1
    movei t1, (Bitlist + 6) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 6) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
.L106:
    bne t6, zero, .L107
    bra .L103
.L107:
    # Bitlist + 10 -> t0
    movei t0, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L189
    bra .L108
.L189:
    bra .L109
.L108:
    movei t0, 3
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L109:
    # Bitlist + 11 -> t1
    movei t1, (Bitlist + 11) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 11) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # Bitlist + 19 -> t0
    movei t0, (Bitlist + 19) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 19) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L190
    bra .L110
.L190:
    bra .L111
.L110:
    # Bitlist -> t1
    movei t1, (Bitlist) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L111:
    # Bitlist + 20 -> t1
    movei t1, (Bitlist + 20) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 20) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # Bitlist + 11 -> t1
    movei t1, (Bitlist + 11) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 11) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 20 -> t1
    movei t1, (Bitlist + 20) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 20) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # B_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L192
    bra .L191
.L192:
    bra .L112
.L191:
    movei t1, 2
    beq t7, t1, .L194
    bra .L193
.L194:
    bra .L114
.L193:
    movei t1, 3
    beq t7, t1, .L196
    bra .L172
.L196:
    bra .L126
    bra .L172
.L112:
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 59
    sen t7, t6, t1
    # FH_TUERMODUL_CTRL__N_old -> t0
    movei t0, (FH_TUERMODUL_CTRL__N_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t8, t6, t1
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L113
    bra .L173
.L113:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # B_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L114:
    # FH_TUERMODUL__BLOCK -> t0
    movei t0, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t7, t6, zero
    # FH_TUERMODUL__BLOCK_old -> t0
    movei t0, (FH_TUERMODUL__BLOCK_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    beq t7, zero, .L198
    bra .L115
.L198:
    bra .L116
.L115:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_2329_1 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_2329_1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2329_1) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    movei t0, 3
    # B_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L116:
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t0
    movei t0, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L200
    bra .L199
.L200:
    bra .L117
.L199:
    movei t1, 2
    beq t7, t1, .L202
    bra .L201
.L202:
    bra .L119
.L201:
    movei t1, 3
    beq t7, t1, .L204
    bra .L125
.L204:
    bra .L121
    bra .L125
.L117:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L205
    bra .L118
.L205:
    bra .L173
.L118:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t1
    movei t1, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L119:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L206
    bra .L120
.L206:
    bra .L173
.L120:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t1
    movei t1, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L121:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L122
    bra .L123
.L122:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t1
    movei t1, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L123:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L124
    bra .L173
.L124:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t1
    movei t1, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L125:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t1
    movei t1, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L126:
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 61
    slts t7, t6, t1
    # FH_TUERMODUL_CTRL__N_old -> t0
    movei t0, (FH_TUERMODUL_CTRL__N_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 60
    slts t8, t1, t6
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    # FH_TUERMODUL_CTRL__INREVERS1 -> t0
    movei t0, (FH_TUERMODUL_CTRL__INREVERS1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__INREVERS1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen t8, t7, zero
    smove t7, t8
    cmove.ne t7, t6, t1
    # FH_TUERMODUL_CTRL__INREVERS2 -> t0
    movei t0, (FH_TUERMODUL_CTRL__INREVERS2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__INREVERS2) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L127
    bra .L128
.L127:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # B_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L128:
    # FH_TUERMODUL__BLOCK -> t0
    movei t0, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t7, t6, zero
    # FH_TUERMODUL__BLOCK_old -> t0
    movei t0, (FH_TUERMODUL__BLOCK_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    beq t7, zero, .L210
    bra .L129
.L210:
    bra .L130
.L129:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    # sc_FH_TUERMODUL_CTRL_2375_2 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_2375_2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2375_2) & 0xFFFF
    adds.l t1, t1, t5
    st.l t7, 0[t1]
    movei t0, 2
    # B_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 3
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t1
    movei t1, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L130:
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    beq t7, zero, .L211
    bra .L131
.L211:
    bra .L132
.L131:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_2352_1 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_2352_1) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2352_1) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    movei t0, 2
    # B_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 3
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t1
    movei t1, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L132:
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L213
    bra .L212
.L213:
    bra .L133
.L212:
    movei t1, 2
    beq t7, t1, .L215
    bra .L214
.L215:
    bra .L144
.L214:
    movei t1, 3
    beq t7, t1, .L217
    bra .L171
.L217:
    bra .L167
    bra .L171
.L133:
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t0, 404
    bge t0, t6, .L218
    bra .L134
.L218:
    bra .L135
.L134:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L135:
    # OEFFNEN_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L220
    bra .L219
.L220:
    bra .L136
.L219:
    movei t1, 2
    beq t7, t1, .L222
    bra .L143
.L222:
    bra .L139
    bra .L143
.L136:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L223
    bra .L137
.L223:
    bra .L138
.L137:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L138
    bra .L173
.L138:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # OEFFNEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L173
.L139:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L140
    bra .L141
.L140:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # OEFFNEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L141:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    beq t6, zero, .L226
    bra .L142
.L226:
    bra .L173
.L142:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # OEFFNEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L173
.L143:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # OEFFNEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L144:
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 1
    bge t6, t1, .L227
    bra .L145
.L227:
    bra .L146
.L145:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L146:
    # SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L229
    bra .L228
.L229:
    bra .L147
.L228:
    movei t1, 2
    beq t7, t1, .L231
    bra .L166
.L231:
    bra .L156
    bra .L166
.L147:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L232
    bra .L148
.L232:
    bra .L149
.L148:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L149
    bra .L150
.L149:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L150:
    # TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L235
    bra .L234
.L235:
    bra .L151
.L234:
    movei t1, 2
    beq t7, t1, .L237
    bra .L155
.L237:
    bra .L153
    bra .L155
.L151:
    # Bitlist + 23 -> t1
    movei t1, (Bitlist + 23) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 23) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # Bitlist + 22 -> t0
    movei t0, (Bitlist + 22) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 22) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L152
    bra .L173
.L152:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL_CTRL__INREVERS2_copy -> t1
    movei t1, (FH_TUERMODUL_CTRL__INREVERS2_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__INREVERS2_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L153:
    # Bitlist + 24 -> t0
    movei t0, (Bitlist + 24) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 24) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L154
    bra .L173
.L154:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL_CTRL__INREVERS2_copy -> t1
    movei t1, (FH_TUERMODUL_CTRL__INREVERS2_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__INREVERS2_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 23 -> t1
    movei t1, (Bitlist + 23) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 23) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_1781_10 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_1781_10) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1781_10) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L155:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 1
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L156:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    beq t6, zero, .L240
    bra .L157
.L240:
    bra .L158
.L157:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L158:
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L242
    bra .L241
.L242:
    bra .L159
.L241:
    movei t1, 2
    beq t7, t1, .L244
    bra .L165
.L244:
    bra .L161
    bra .L165
.L159:
    # Bitlist + 23 -> t1
    movei t1, (Bitlist + 23) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 23) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # Bitlist + 22 -> t0
    movei t0, (Bitlist + 22) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 22) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L160
    bra .L173
.L160:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL_CTRL__INREVERS1_copy -> t1
    movei t1, (FH_TUERMODUL_CTRL__INREVERS1_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__INREVERS1_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L161:
    # Bitlist + 24 -> t0
    movei t0, (Bitlist + 24) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 24) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L162
    bra .L163
.L162:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL_CTRL__INREVERS1_copy -> t1
    movei t1, (FH_TUERMODUL_CTRL__INREVERS1_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__INREVERS1_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 23 -> t1
    movei t1, (Bitlist + 23) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 23) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_1739_10 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_1739_10) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1739_10) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L163:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L164
    bra .L173
.L164:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L173
.L165:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 1
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L166:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 1
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L167:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t7, t6, zero
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    slts t8, zero, t7
    smove s0, zero
    cmove.ne s0, t6, t8
    beq s0, zero, .L248
    bra .L168
.L248:
    bra .L169
.L168:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 1
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t1
    movei t1, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L169:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se s0, t6, zero
    smove t6, zero
    cmove.ne t6, t8, s0
    movei t1, 405
    slts t8, t7, t1
    smove t7, zero
    cmove.ne t7, t6, t8
    beq t7, zero, .L249
    bra .L170
.L249:
    bra .L173
.L170:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__MFHA_copy -> t1
    movei t1, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 2
    # OEFFNEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L171:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 3
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L173
.L172:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # B_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L173:
    # A_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (A_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (A_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    bne t6, t1, .L250
    bra .L174
.L250:
    bra .L183
.L174:
    # Bitlist + 5 -> t1
    movei t1, (Bitlist + 5) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 5) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # step -> t0
    movei t0, (step) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (step) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    se t7, t6, t1
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    sen t8, t6, zero
    smove s0, zero
    cmove.ne s0, t7, t8
    beq s0, zero, .L251
    bra .L175
.L251:
    bra .L178
.L175:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    subs.l s0, t8, t6
    movei t1, 1
    bne s0, t1, .L252
    bra .L176
.L252:
    bra .L178
.L176:
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen s0, t6, zero
    movei t1, 1
    smove t6, s0
    cmove.ne t6, t8, t1
    beq t6, zero, .L253
    bra .L177
.L253:
    bra .L178
.L177:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t8, t6, 1
    st.l t8, 0[t0]
    movei t0, 1
    # A_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (A_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (A_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 5 -> t1
    movei t1, (Bitlist + 5) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 5) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L184
.L178:
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    bne t6, t1, .L254
    bra .L179
.L254:
    bra .L182
.L179:
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    sen t8, t6, zero
    smove s0, zero
    cmove.ne s0, t7, t8
    beq s0, zero, .L255
    bra .L180
.L255:
    bra .L185
.L180:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t7, t6
    movei t1, 3
    se t6, t8, t1
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    se t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    slts t8, zero, t7
    smove s0, zero
    cmove.ne s0, t6, t8
    beq s0, zero, .L256
    bra .L181
.L256:
    bra .L185
.L181:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    add.l t6, t7, -1
    # FH_TUERMODUL_CTRL__N -> t1
    movei t1, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    bra .L184
.L182:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # Bitlist + 5 -> t1
    movei t1, (Bitlist + 5) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 5) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L184
.L183:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL_CTRL__N -> t1
    movei t1, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    movei t0, 1
    # A_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (A_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (A_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 5 -> t1
    movei t1, (Bitlist + 5) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 5) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L184:
    movei t0, 1
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L185:
    # Bitlist + 4 -> t0
    movei t0, (Bitlist + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 5 -> t1
    movei t1, (Bitlist + 5) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 5) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # Bitlist + 6 -> t0
    movei t0, (Bitlist + 6) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 6) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 7 -> t1
    movei t1, (Bitlist + 7) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 7) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
.L103:
    ldu.q s0, 0[sp]
    add.l sp, sp, 16
    jump lr
generic_BLOCK_ERKENNUNG_CTRL:
    add.l sp, sp, -16
    st.q s0, 0[sp]
    # Bitlist + 19 -> t0
    movei t0, (Bitlist + 19) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 19) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t7, t6, zero
    # Bitlist + 21 -> t0
    movei t0, (Bitlist + 21) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 21) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    se s0, t8, zero
    movei t1, 1
    smove t8, s0
    cmove.ne t8, t7, t1
    # Bitlist + 20 -> t0
    movei t0, (Bitlist + 20) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 20) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen s0, t7, zero
    smove t7, s0
    cmove.ne t7, t8, t1
    beq t7, zero, .L260
    bra .L261
.L260:
    # Bitlist -> t1
    movei t1, (Bitlist) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
.L261:
    bne t6, zero, .L262
    bra .L258
.L262:
    # BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L279
    bra .L278
.L279:
    bra .L263
.L278:
    movei t1, 2
    beq t7, t1, .L281
    bra .L274
.L281:
    bra .L265
    bra .L274
.L263:
    # FH_TUERMODUL__I_EIN -> t0
    movei t0, (FH_TUERMODUL__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # FH_TUERMODUL__I_EIN_old -> t0
    movei t0, (FH_TUERMODUL__I_EIN_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    sen t8, t6, t7
    slts t7, zero, t6
    and t6, t7, t8
    movei t0, 1
    and t6, t6, t0
    beq t6, zero, .L282
    bra .L264
.L282:
    bra .L258
.L264:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__BLOCK_copy -> t1
    movei t1, (FH_TUERMODUL__BLOCK_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__BLOCK_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # BLOCK_ERKENNUNG_CTRL__N -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL__N) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # BLOCK_ERKENNUNG_CTRL__I_EIN_MAX -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL__I_EIN_MAX) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__I_EIN_MAX) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 3
    # BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 1
    # Bitlist -> t1
    movei t1, (Bitlist) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L258
.L265:
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__MFHA_old -> t0
    movei t0, (FH_TUERMODUL__MFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    beq t6, zero, .L266
    bra .L267
.L266:
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_TUERMODUL__MFHZ_old -> t0
    movei t0, (FH_TUERMODUL__MFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    beq t6, zero, .L284
    bra .L267
.L284:
    bra .L268
.L267:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L258
.L268:
    # BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state -> t0
    movei t0, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L286
    bra .L285
.L286:
    bra .L258
.L285:
    movei t1, 2
    beq t7, t1, .L288
    bra .L287
.L288:
    bra .L269
.L287:
    movei t1, 3
    beq t7, t1, .L290
    bra .L273
.L290:
    bra .L271
    bra .L273
.L269:
    # FH_TUERMODUL__I_EIN -> t0
    movei t0, (FH_TUERMODUL__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # BLOCK_ERKENNUNG_CTRL__I_EIN_MAX -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL__I_EIN_MAX) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__I_EIN_MAX) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t8, t7, -2
    bge t8, t6, .L291
    bra .L270
.L291:
    bra .L258
.L270:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # FH_TUERMODUL__BLOCK_copy -> t1
    movei t1, (FH_TUERMODUL__BLOCK_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__BLOCK_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L258
.L271:
    # Bitlist -> t1
    movei t1, (Bitlist) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # BLOCK_ERKENNUNG_CTRL__N -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 11
    sen t7, t6, t1
    # BLOCK_ERKENNUNG_CTRL__N_old -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL__N_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t8, t6, t1
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L272
    bra .L258
.L272:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L258
.L273:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # BLOCK_ERKENNUNG_CTRL__N -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL__N) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    movei t0, 2
    # BLOCK_ERKENNUNG_CTRL__I_EIN_MAX -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL__I_EIN_MAX) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__I_EIN_MAX) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 3
    # BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei t0, 1
    # Bitlist -> t1
    movei t1, (Bitlist) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L258
.L274:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L258:
    ldu.q s0, 0[sp]
    add.l sp, sp, 16
    jump lr
FH_DU:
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
    st.q s9, 80[sp]
    st.q s10, 88[sp]
    movei t0, 1
    # time -> t1
    movei t1, (time) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (time) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # step -> t1
    movei t1, (step) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (step) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
.L296:
    movei t0, 1
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # step -> t0
    movei t0, (step) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (step) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 1
    adds.l t7, t6, t1
    and t7, t7, t0
    # step -> t1
    movei t1, (step) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (step) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t0
    movei t0, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L330
    bra .L329
.L330:
    bra .L297
.L329:
    movei t1, 2
    beq t7, t1, .L332
    bra .L331
.L332:
    bra .L298
.L331:
    movei t1, 3
    beq t7, t1, .L334
    bra .L333
.L334:
    bra .L300
.L333:
    movei t6, 0
    movei t7, 2
    bra .L301
.L297:
    # FH_DU__MFHZ -> t0
    movei t0, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_DU__MFHZ_old -> t0
    movei t0, (FH_DU__MFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    beq t6, zero, .L335
    movei t6, 0
    movei t7, 2
    bra .L301
.L335:
    bra .L302
.L298:
    # FH_DU__MFHZ -> t0
    movei t0, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_DU__MFHZ_old -> t0
    movei t0, (FH_DU__MFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L336
    bra .L299
.L336:
    movei t6, -100
    movei t7, 1
    bra .L301
.L299:
    # FH_DU__MFHA -> t0
    movei t0, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_DU__MFHA_old -> t0
    movei t0, (FH_DU__MFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    movei t1, 1
    smove t6, t8
    cmove.ne t6, t7, t1
    beq t6, zero, .L337
    bra .L302
.L337:
    movei t6, 100
    movei t7, 3
    bra .L301
.L300:
    # FH_DU__MFHA -> t0
    movei t0, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t7, t6, zero
    # FH_DU__MFHA_old -> t0
    movei t0, (FH_DU__MFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    beq t6, zero, .L338
    movei t6, 0
    movei t7, 2
    bra .L301
.L338:
    bra .L302
.L301:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_DU__MFH -> t1
    movei t1, (FH_DU__MFH) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFH) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t1
    movei t1, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
.L302:
    # Bitlist + 10 -> t0
    movei t0, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L339
    bra .L303
.L339:
    bra .L304
.L303:
    movei t0, 3
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L304:
    # Bitlist + 11 -> t1
    movei t1, (Bitlist + 11) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 11) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # Bitlist + 16 -> t0
    movei t0, (Bitlist + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L340
    bra .L305
.L340:
    bra .L306
.L305:
    movei t0, 1
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t1
    movei t1, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L306:
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # Bitlist + 19 -> t0
    movei t0, (Bitlist + 19) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 19) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L341
    bra .L307
.L341:
    bra .L308
.L307:
    # Bitlist -> t1
    movei t1, (Bitlist) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L308:
    # Bitlist + 20 -> t1
    movei t1, (Bitlist + 20) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 20) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # Bitlist + 13 -> t0
    movei t0, (Bitlist + 13) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 13) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L342
    bra .L309
.L342:
    bra .L310
.L309:
    # Bitlist + 4 -> t1
    movei t1, (Bitlist + 4) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 4) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # Bitlist + 6 -> t1
    movei t1, (Bitlist + 6) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 6) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 2
    # B_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_TUERMODUL_CTRL__N -> t1
    movei t1, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    movei t0, 1
    # A_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (A_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (A_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 5 -> t1
    movei t1, (Bitlist + 5) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 5) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L310:
    # Bitlist + 14 -> t1
    movei t1, (Bitlist + 14) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 14) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # Bitlist + 11 -> t1
    movei t1, (Bitlist + 11) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 11) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 20 -> t1
    movei t1, (Bitlist + 20) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 20) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # Bitlist + 14 -> t1
    movei t1, (Bitlist + 14) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 14) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    # FH_DU__S_FH_TMBFZUCAN -> t0
    movei t0, (FH_DU__S_FH_TMBFZUCAN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUCAN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFZUCAN_old -> t0
    movei t0, (FH_DU__S_FH_TMBFZUCAN_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUCAN_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    se t8, t6, t7
    # FH_DU__DOOR_ID -> t0
    movei t0, (FH_DU__DOOR_ID) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__DOOR_ID) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen s0, t7, zero
    movei t1, 1
    smove t7, s0
    cmove.ne t7, t8, t1
    beq t7, zero, .L311
    bra .L312
.L311:
    # FH_DU__S_FH_FTZU -> t1
    movei t1, (FH_DU__S_FH_FTZU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTZU) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
.L312:
    # FH_DU__S_FH_TMBFZUDISC -> t0
    movei t0, (FH_DU__S_FH_TMBFZUDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFZUDISC_old -> t0
    movei t0, (FH_DU__S_FH_TMBFZUDISC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUDISC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen t8, t6, t7
    smove t7, zero
    cmove.ne t7, t8, s0
    beq t7, zero, .L344
    bra .L313
.L344:
    bra .L314
.L313:
    # FH_DU__S_FH_TMBFZUCAN -> t1
    movei t1, (FH_DU__S_FH_TMBFZUCAN) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_TMBFZUCAN) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
.L314:
    # FH_DU__S_FH_TMBFAUFCAN -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFCAN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFAUFCAN_old -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFCAN_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    se t8, t6, t7
    movei t1, 1
    smove t7, s0
    cmove.ne t7, t8, t1
    beq t7, zero, .L315
    bra .L316
.L315:
    # FH_DU__S_FH_FTAUF -> t1
    movei t1, (FH_DU__S_FH_FTAUF) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTAUF) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
.L316:
    # FH_DU__S_FH_TMBFAUFDISC -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFAUFDISC_old -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFDISC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFDISC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    sen t8, t6, t7
    smove t7, zero
    cmove.ne t7, t8, s0
    beq t7, zero, .L346
    bra .L317
.L346:
    bra .L318
.L317:
    # FH_DU__S_FH_TMBFAUFCAN -> t1
    movei t1, (FH_DU__S_FH_TMBFAUFCAN) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
.L318:
    # Bitlist + 12 -> t0
    movei t0, (Bitlist + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 10 -> t1
    movei t1, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # Bitlist + 15 -> t0
    movei t0, (Bitlist + 15) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 15) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 13 -> t1
    movei t1, (Bitlist + 13) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 13) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # Bitlist + 18 -> t0
    movei t0, (Bitlist + 18) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 18) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 16 -> t1
    movei t1, (Bitlist + 16) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 16) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # Bitlist + 21 -> t0
    movei t0, (Bitlist + 21) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 21) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 19 -> t1
    movei t1, (Bitlist + 19) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 19) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__S_FH_AUFDISC -> t0
    movei t0, (FH_DU__S_FH_AUFDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_AUFDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__SFHA_MEC -> t1
    movei t1, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__S_FH_FTAUF -> t0
    movei t0, (FH_DU__S_FH_FTAUF) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_FTAUF) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__SFHA_ZENTRAL -> t1
    movei t1, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__S_FH_ZUDISC -> t0
    movei t0, (FH_DU__S_FH_ZUDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_ZUDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__SFHZ_MEC -> t1
    movei t1, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__S_FH_FTZU -> t0
    movei t0, (FH_DU__S_FH_FTZU) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_FTZU) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t1
    movei t1, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    call lr, generic_KINDERSICHERUNG_CTRL
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__MFHA -> t1
    movei t1, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__MFHZ -> t1
    movei t1, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__I_EIN -> t0
    movei t0, (FH_TUERMODUL__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # FH_DU__I_EIN -> t1
    movei t1, (FH_DU__I_EIN) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__I_EIN) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # FH_TUERMODUL__EKS_LEISTE_AKTIV -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__EKS_LEISTE_AKTIV -> t1
    movei t1, (FH_DU__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # FH_DU__POSITION -> t1
    movei t1, (FH_DU__POSITION) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__POSITION) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # FH_TUERMODUL__FT -> t0
    movei t0, (FH_TUERMODUL__FT) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__FT) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__FT -> t1
    movei t1, (FH_DU__FT) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__FT) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_AUFDISC -> t1
    movei t1, (FH_DU__S_FH_AUFDISC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_AUFDISC) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_FTAUF -> t1
    movei t1, (FH_DU__S_FH_FTAUF) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTAUF) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_ZUDISC -> t1
    movei t1, (FH_DU__S_FH_ZUDISC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_ZUDISC) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_FTZU -> t1
    movei t1, (FH_DU__S_FH_FTZU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTZU) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__KL_50 -> t1
    movei t1, (FH_DU__KL_50) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__KL_50) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__BLOCK -> t0
    movei t0, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__BLOCK -> t1
    movei t1, (FH_DU__BLOCK) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__BLOCK) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    call lr, generic_FH_TUERMODUL_CTRL
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__MFHA -> t1
    movei t1, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    # FH_DU__MFHZ -> t1
    movei t1, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    # FH_TUERMODUL__I_EIN -> t0
    movei t0, (FH_TUERMODUL__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    # FH_DU__I_EIN -> t1
    movei t1, (FH_DU__I_EIN) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__I_EIN) & 0xFFFF
    adds.l t1, t1, t5
    st.l t8, 0[t1]
    # FH_TUERMODUL__EKS_LEISTE_AKTIV -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s0, 0[t0]
    movei t0, 255
    and s0, s0, t0
    # FH_DU__EKS_LEISTE_AKTIV -> t1
    movei t1, (FH_DU__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t1, t1, t5
    st.b s0, 0[t1]
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s1, 0[t0]
    # FH_DU__POSITION -> t1
    movei t1, (FH_DU__POSITION) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__POSITION) & 0xFFFF
    adds.l t1, t1, t5
    st.l s1, 0[t1]
    # FH_TUERMODUL__FT -> t0
    movei t0, (FH_TUERMODUL__FT) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__FT) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s2, 0[t0]
    movei t0, 255
    and s2, s2, t0
    # FH_DU__FT -> t1
    movei t1, (FH_DU__FT) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__FT) & 0xFFFF
    adds.l t1, t1, t5
    st.b s2, 0[t1]
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s3, 0[t0]
    movei t0, 255
    and s3, s3, t0
    # FH_DU__S_FH_AUFDISC -> t1
    movei t1, (FH_DU__S_FH_AUFDISC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_AUFDISC) & 0xFFFF
    adds.l t1, t1, t5
    st.b s3, 0[t1]
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s4, 0[t0]
    movei t0, 255
    and s4, s4, t0
    # FH_DU__S_FH_FTAUF -> t1
    movei t1, (FH_DU__S_FH_FTAUF) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTAUF) & 0xFFFF
    adds.l t1, t1, t5
    st.b s4, 0[t1]
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s5, 0[t0]
    movei t0, 255
    and s5, s5, t0
    # FH_DU__S_FH_ZUDISC -> t1
    movei t1, (FH_DU__S_FH_ZUDISC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_ZUDISC) & 0xFFFF
    adds.l t1, t1, t5
    st.b s5, 0[t1]
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s6, 0[t0]
    movei t0, 255
    and s6, s6, t0
    # FH_DU__S_FH_FTZU -> t1
    movei t1, (FH_DU__S_FH_FTZU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTZU) & 0xFFFF
    adds.l t1, t1, t5
    st.b s6, 0[t1]
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s7, 0[t0]
    movei t0, 255
    and s7, s7, t0
    # FH_DU__KL_50 -> t1
    movei t1, (FH_DU__KL_50) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__KL_50) & 0xFFFF
    adds.l t1, t1, t5
    st.b s7, 0[t1]
    # FH_TUERMODUL__BLOCK -> t0
    movei t0, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s8, 0[t0]
    movei t0, 255
    and s8, s8, t0
    # FH_DU__BLOCK -> t1
    movei t1, (FH_DU__BLOCK) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__BLOCK) & 0xFFFF
    adds.l t1, t1, t5
    st.b s8, 0[t1]
    # Bitlist + 16 -> t0
    movei t0, (Bitlist + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s9, 0[t0]
    movei t0, 255
    and s9, s9, t0
    bne s9, zero, .L319
    bra .L327
.L319:
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t0
    movei t0, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s9, 0[t0]
    movei t0, 255
    and s9, s9, t0
    smove s10, s9
    movei t1, 1
    beq s9, t1, .L349
    bra .L348
.L349:
    bra .L320
.L348:
    movei t1, 2
    beq s10, t1, .L351
    bra .L325
.L351:
    bra .L323
    bra .L325
.L320:
    se s9, s0, zero
    # FH_TUERMODUL__EKS_LEISTE_AKTIV_old -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s10, 0[t0]
    movei t0, 255
    and s10, s10, t0
    sen t2, s10, zero
    st.l t2, 112[sp]
    movei t1, 1
    smove s10, t2
    cmove.ne s10, s9, t1
    beq s10, zero, .L321
    bra .L327
.L321:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s9, 0[t0]
    movei t0, 255
    and s9, s9, t0
    sen s10, s9, zero
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s9, 0[t0]
    movei t0, 255
    and s9, s9, t0
    sen t2, s9, zero
    st.l t2, 116[sp]
    smove t1, t2
    smove s9, zero
    cmove.ne s9, s10, t2
    beq s9, zero, .L322
    bra .L327
.L322:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # Bitlist + 24 -> t1
    movei t1, (Bitlist + 24) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 24) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    movei s9, 2
    bra .L326
.L323:
    # Bitlist + 24 -> t1
    movei t1, (Bitlist + 24) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 24) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    se s9, s0, zero
    # FH_TUERMODUL__EKS_LEISTE_AKTIV_old -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s10, 0[t0]
    movei t0, 255
    and s10, s10, t0
    sen t2, s10, zero
    st.l t2, 120[sp]
    smove t1, t2
    smove s10, zero
    cmove.ne s10, s9, t2
    beq s10, zero, .L354
    bra .L324
.L354:
    bra .L327
.L324:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei s9, 1
    bra .L326
.L325:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei s9, 1
.L326:
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t1
    movei t1, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b s9, 0[t1]
.L327:
    # FH_DU__MFHA -> t1
    movei t1, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__MFHZ -> t1
    movei t1, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    # FH_DU__I_EIN -> t1
    movei t1, (FH_DU__I_EIN) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__I_EIN) & 0xFFFF
    adds.l t1, t1, t5
    st.l t8, 0[t1]
    # FH_DU__EKS_LEISTE_AKTIV -> t1
    movei t1, (FH_DU__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t1, t1, t5
    st.b s0, 0[t1]
    # FH_DU__POSITION -> t1
    movei t1, (FH_DU__POSITION) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__POSITION) & 0xFFFF
    adds.l t1, t1, t5
    st.l s1, 0[t1]
    # FH_DU__FT -> t1
    movei t1, (FH_DU__FT) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__FT) & 0xFFFF
    adds.l t1, t1, t5
    st.b s2, 0[t1]
    # FH_DU__S_FH_AUFDISC -> t1
    movei t1, (FH_DU__S_FH_AUFDISC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_AUFDISC) & 0xFFFF
    adds.l t1, t1, t5
    st.b s3, 0[t1]
    # FH_DU__S_FH_FTAUF -> t1
    movei t1, (FH_DU__S_FH_FTAUF) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTAUF) & 0xFFFF
    adds.l t1, t1, t5
    st.b s4, 0[t1]
    # FH_DU__S_FH_ZUDISC -> t1
    movei t1, (FH_DU__S_FH_ZUDISC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_ZUDISC) & 0xFFFF
    adds.l t1, t1, t5
    st.b s5, 0[t1]
    # FH_DU__S_FH_FTZU -> t1
    movei t1, (FH_DU__S_FH_FTZU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTZU) & 0xFFFF
    adds.l t1, t1, t5
    st.b s6, 0[t1]
    # FH_DU__KL_50 -> t1
    movei t1, (FH_DU__KL_50) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__KL_50) & 0xFFFF
    adds.l t1, t1, t5
    st.b s7, 0[t1]
    # FH_DU__BLOCK -> t1
    movei t1, (FH_DU__BLOCK) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__BLOCK) & 0xFFFF
    adds.l t1, t1, t5
    st.b s8, 0[t1]
    call lr, generic_BLOCK_ERKENNUNG_CTRL
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__MFHA -> t1
    movei t1, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__MFHZ -> t1
    movei t1, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__I_EIN -> t0
    movei t0, (FH_TUERMODUL__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # FH_DU__I_EIN -> t1
    movei t1, (FH_DU__I_EIN) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__I_EIN) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # FH_TUERMODUL__EKS_LEISTE_AKTIV -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    # FH_DU__EKS_LEISTE_AKTIV -> t1
    movei t1, (FH_DU__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t8, 0[t0]
    # FH_DU__POSITION -> t1
    movei t1, (FH_DU__POSITION) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__POSITION) & 0xFFFF
    adds.l t1, t1, t5
    st.l t8, 0[t1]
    # FH_TUERMODUL__FT -> t0
    movei t0, (FH_TUERMODUL__FT) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__FT) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    # FH_DU__FT -> t1
    movei t1, (FH_DU__FT) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__FT) & 0xFFFF
    adds.l t1, t1, t5
    st.b t8, 0[t1]
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t8, 0[t0]
    movei t0, 255
    and t8, t8, t0
    # FH_DU__S_FH_AUFDISC -> t1
    movei t1, (FH_DU__S_FH_AUFDISC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_AUFDISC) & 0xFFFF
    adds.l t1, t1, t5
    st.b t8, 0[t1]
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s0, 0[t0]
    movei t0, 255
    and s0, s0, t0
    # FH_DU__S_FH_FTAUF -> t1
    movei t1, (FH_DU__S_FH_FTAUF) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTAUF) & 0xFFFF
    adds.l t1, t1, t5
    st.b s0, 0[t1]
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s1, 0[t0]
    movei t0, 255
    and s1, s1, t0
    # FH_DU__S_FH_ZUDISC -> t1
    movei t1, (FH_DU__S_FH_ZUDISC) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_ZUDISC) & 0xFFFF
    adds.l t1, t1, t5
    st.b s1, 0[t1]
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s2, 0[t0]
    movei t0, 255
    and s2, s2, t0
    # FH_DU__S_FH_FTZU -> t1
    movei t1, (FH_DU__S_FH_FTZU) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_FTZU) & 0xFFFF
    adds.l t1, t1, t5
    st.b s2, 0[t1]
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s3, 0[t0]
    movei t0, 255
    and s3, s3, t0
    # FH_DU__KL_50 -> t1
    movei t1, (FH_DU__KL_50) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__KL_50) & 0xFFFF
    adds.l t1, t1, t5
    st.b s3, 0[t1]
    # FH_TUERMODUL__BLOCK -> t0
    movei t0, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s3, 0[t0]
    movei t0, 255
    and s3, s3, t0
    # FH_DU__BLOCK -> t1
    movei t1, (FH_DU__BLOCK) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__BLOCK) & 0xFFFF
    adds.l t1, t1, t5
    st.b s3, 0[t1]
    # Bitlist + 10 -> t0
    movei t0, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s3, 0[t0]
    movei t0, 255
    and s3, s3, t0
    # Bitlist + 11 -> t1
    movei t1, (Bitlist + 11) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 11) & 0xFFFF
    adds.l t1, t1, t5
    st.b s3, 0[t1]
    # Bitlist + 13 -> t0
    movei t0, (Bitlist + 13) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 13) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s3, 0[t0]
    movei t0, 255
    and s3, s3, t0
    # Bitlist + 14 -> t1
    movei t1, (Bitlist + 14) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 14) & 0xFFFF
    adds.l t1, t1, t5
    st.b s3, 0[t1]
    # Bitlist + 16 -> t0
    movei t0, (Bitlist + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s3, 0[t0]
    movei t0, 255
    and s3, s3, t0
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b s3, 0[t1]
    # Bitlist + 19 -> t0
    movei t0, (Bitlist + 19) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 19) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b s3, 0[t0]
    movei t0, 255
    and s3, s3, t0
    # Bitlist + 20 -> t1
    movei t1, (Bitlist + 20) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 20) & 0xFFFF
    adds.l t1, t1, t5
    st.b s3, 0[t1]
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    # FH_TUERMODUL_CTRL__N_old -> t1
    movei t1, (FH_TUERMODUL_CTRL__N_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__N_old) & 0xFFFF
    adds.l t1, t1, t5
    st.l s3, 0[t1]
    # FH_TUERMODUL__I_EIN_old -> t1
    movei t1, (FH_TUERMODUL__I_EIN_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__I_EIN_old) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # FH_DU__MFH_copy -> t0
    movei t0, (FH_DU__MFH_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFH_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l s3, 0[t0]
    # FH_DU__MFH -> t1
    movei t1, (FH_DU__MFH) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFH) & 0xFFFF
    adds.l t1, t1, t5
    st.l s3, 0[t1]
    # FH_DU__I_EIN_old -> t1
    movei t1, (FH_DU__I_EIN_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__I_EIN_old) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # BLOCK_ERKENNUNG_CTRL__N -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # BLOCK_ERKENNUNG_CTRL__N_old -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL__N_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N_old) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # FH_TUERMODUL__SFHZ_ZENTRAL_old -> t1
    movei t1, (FH_TUERMODUL__SFHZ_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b s2, 0[t1]
    # FH_TUERMODUL__SFHZ_MEC_old -> t1
    movei t1, (FH_TUERMODUL__SFHZ_MEC_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b s1, 0[t1]
    # FH_TUERMODUL__SFHA_ZENTRAL_old -> t1
    movei t1, (FH_TUERMODUL__SFHA_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b s0, 0[t1]
    # FH_TUERMODUL__SFHA_MEC_old -> t1
    movei t1, (FH_TUERMODUL__SFHA_MEC_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t8, 0[t1]
    # FH_TUERMODUL__BLOCK_copy -> t0
    movei t0, (FH_TUERMODUL__BLOCK_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__BLOCK -> t1
    movei t1, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__BLOCK_old -> t1
    movei t1, (FH_TUERMODUL__BLOCK_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__BLOCK_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__SFHZ_copy -> t0
    movei t0, (FH_TUERMODUL__SFHZ_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__SFHZ -> t1
    movei t1, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__SFHZ_old -> t1
    movei t1, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__SFHA_copy -> t0
    movei t0, (FH_TUERMODUL__SFHA_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__SFHA -> t1
    movei t1, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__SFHA_old -> t1
    movei t1, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__MFHZ_copy -> t0
    movei t0, (FH_TUERMODUL__MFHZ_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__MFHZ -> t1
    movei t1, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__MFHZ_old -> t1
    movei t1, (FH_TUERMODUL__MFHZ_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHZ_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__MFHA_copy -> t0
    movei t0, (FH_TUERMODUL__MFHA_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__MFHA -> t1
    movei t1, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__MFHA_old -> t1
    movei t1, (FH_TUERMODUL__MFHA_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__EKS_LEISTE_AKTIV_old -> t1
    movei t1, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    # FH_DU__EKS_LEISTE_AKTIV_old -> t1
    movei t1, (FH_DU__EKS_LEISTE_AKTIV_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__EKS_LEISTE_AKTIV_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t7, 0[t1]
    # FH_DU__S_FH_TMBFAUFCAN -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFCAN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFAUFCAN_old -> t1
    movei t1, (FH_DU__S_FH_TMBFAUFCAN_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__S_FH_TMBFZUCAN -> t0
    movei t0, (FH_DU__S_FH_TMBFZUCAN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUCAN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFZUCAN_old -> t1
    movei t1, (FH_DU__S_FH_TMBFZUCAN_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_TMBFZUCAN_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__S_FH_TMBFZUDISC -> t0
    movei t0, (FH_DU__S_FH_TMBFZUDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFZUDISC_old -> t1
    movei t1, (FH_DU__S_FH_TMBFZUDISC_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_TMBFZUDISC_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__S_FH_TMBFAUFDISC -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFAUFDISC_old -> t1
    movei t1, (FH_DU__S_FH_TMBFAUFDISC_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_TMBFAUFDISC_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__BLOCK_copy -> t0
    movei t0, (FH_DU__BLOCK_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__BLOCK_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__BLOCK -> t1
    movei t1, (FH_DU__BLOCK) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__BLOCK) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__BLOCK_old -> t1
    movei t1, (FH_DU__BLOCK_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__BLOCK_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__MFHZ_copy -> t0
    movei t0, (FH_DU__MFHZ_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__MFHZ -> t1
    movei t1, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__MFHZ_old -> t1
    movei t1, (FH_DU__MFHZ_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHZ_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__MFHA_copy -> t0
    movei t0, (FH_DU__MFHA_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__MFHA -> t1
    movei t1, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__MFHA_old -> t1
    movei t1, (FH_DU__MFHA_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHA_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # stable -> t0
    movei t0, (stable) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stable) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    bne t6, zero, .L294
    bra .L296
.L294:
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
    add.l sp, sp, 128
    jump lr
benchmark_body:
    add.l sp, sp, -72
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    smove s0, a0
    smove s1, a1
    movei s3, 0
.L359:
    bne s1, zero, .L365
    bra .L361
.L365:
    movei s4, 0
    bra .L362
    bra .L357
.L361:
    add.l t6, s3, 1
    bne t6, s0, .L366
    bra .L357
.L366:
    smove s3, t6
    bra .L359
.L362:
    movei t6, 0
.L363:
    # Bitlist -> t7
    movei t7, (Bitlist) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t7, t7, t5
    adds.l t7, t7, t6
    st.b zero, 0[t7]
    add.l t7, t6, 1
    movei t1, 64
    bne t7, t1, .L367
    bra .L364
.L367:
    smove t6, t7
    bra .L363
.L364:
    # tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy -> t1
    movei t1, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL -> t1
    movei t1, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL -> t1
    movei t1, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t1
    movei t1, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # B_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # A_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (A_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (A_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # OEFFNEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t1
    movei t1, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t1
    movei t1, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    call lr, interface
    call lr, FH_DU
    add.l t6, s4, 1
    bne t6, s1, .L368
    bra .L361
.L368:
    smove s4, t6
    bra .L362
.L357:
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    add.l sp, sp, 72
    jump lr
benchmark:
    add.l sp, sp, -16
    st.l lr, 0[sp]
    movei a0, 3330
    movei a1, 1
    call lr, benchmark_body
    movei a0, 0
    ldu.l lr, 0[sp]
    add.l sp, sp, 16
    jump lr
verify_benchmark:
    add.l sp, sp, -120
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.l a0, 40[sp]
    add.l s0, sp, 44
    smove s1, s0
    smove t0, s0
    movei t1, 0
    movei t2, 64
.L379:
    beq t2, zero, .L380
    st.b t1, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L379
.L380:
    add.l t6, s0, 5
    movei t0, 1
    st.b t0, 5[s0]
    movei t7, 0
    bra .L376
.L375:
    add.l t6, t7, 1
    movei t1, 64
    bne t6, t1, .L381
    bra .L377
.L381:
    smove t7, t6
.L376:
    # Bitlist -> t6
    movei t6, (Bitlist) >> 16
    movei t4, 16
    lsl t6, t6, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t6, t6, t5
    adds.l t6, t6, t7
    ldu.b t8, 0[t6]
    movei t0, 255
    and t8, t8, t0
    smove t1, t7
    adds.l t6, s0, t7
    ldu.b s2, 0[t6]
    and s2, s2, t0
    bne t8, s2, .L382
    bra .L375
.L382:
    movei s0, 0
    bra .L378
.L377:
    # tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy -> t0
    movei t0, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t7, t6, zero
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    se t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    # NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state -> t0
    movei t0, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    se t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    movei t1, 3
    se t8, t7, t1
    smove t7, zero
    cmove.ne t7, t6, t8
    # B_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (B_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (B_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 2
    se t8, t6, t1
    smove t6, zero
    cmove.ne t6, t7, t8
    # A_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (A_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (A_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    movei t1, 1
    se t8, t7, t1
    smove t7, zero
    cmove.ne t7, t6, t8
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, t1
    smove t6, zero
    cmove.ne t6, t7, t8
    # INITIALISIERT_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (INITIALISIERT_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    se t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    # TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    se t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    # OEFFNEN_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (OEFFNEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # SCHLIESSEN_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (SCHLIESSEN_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    se t8, t7, zero
    smove t7, zero
    cmove.ne t7, t6, t8
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t0
    movei t0, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    movei t1, 2
    se t8, t6, t1
    smove t6, zero
    cmove.ne t6, t7, t8
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t0
    movei t0, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    movei t1, 1
    se t8, t7, t1
    smove t7, zero
    cmove.ne t7, t6, t8
    # BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state -> t0
    movei t0, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    se t8, t6, zero
    smove t6, zero
    cmove.ne t6, t7, t8
    # BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t7, 0[t0]
    movei t0, 255
    and t7, t7, t0
    se t8, t7, t1
    smove t7, zero
    cmove.ne t7, t6, t8
    movei t0, 1
    and t6, t7, t0
    smove s0, t6
.L378:
    smove a0, s0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    add.l sp, sp, 120
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
Bitlist:    # 0xa330
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
time:    # 0xa370
    .data.b 0x00, 0x00, 0x00, 0x00
tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL:    # 0xa374
    .data.b 0x00, 0x00, 0x00, 0x00
tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL:    # 0xa378
    .data.b 0x00, 0x00, 0x00, 0x00
sc_FH_TUERMODUL_CTRL_2375_2:    # 0xa37c
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__MFHA_copy:    # 0xa380
    .data.b 0x00
sc_FH_TUERMODUL_CTRL_2352_1:    # 0xa384
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__MFHZ_copy:    # 0xa388
    .data.b 0x00
sc_FH_TUERMODUL_CTRL_2329_1:    # 0xa38c
    .data.b 0x00, 0x00, 0x00, 0x00
sc_FH_TUERMODUL_CTRL_1781_10:    # 0xa390
    .data.b 0x00, 0x00, 0x00, 0x00
sc_FH_TUERMODUL_CTRL_1739_10:    # 0xa394
    .data.b 0x00, 0x00, 0x00, 0x00
BLOCK_ERKENNUNG_CTRL__N:    # 0xa398
    .data.b 0x00, 0x00, 0x00, 0x00
BLOCK_ERKENNUNG_CTRL__N_old:    # 0xa39c
    .data.b 0x00, 0x00, 0x00, 0x00
tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy:    # 0xa3a0
    .data.b 0x00, 0x00, 0x00, 0x00
NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state:    # 0xa3a4
    .data.b 0x00
ZENTRAL_KINDERSICHERUNG_CTRL_next_state:    # 0xa3a5
    .data.b 0x00
MEC_KINDERSICHERUNG_CTRL_next_state:    # 0xa3a6
    .data.b 0x00
KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state:    # 0xa3a7
    .data.b 0x00
B_FH_TUERMODUL_CTRL_next_state:    # 0xa3a8
    .data.b 0x00
A_FH_TUERMODUL_CTRL_next_state:    # 0xa3a9
    .data.b 0x00
WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state:    # 0xa3aa
    .data.b 0x00
INITIALISIERT_FH_TUERMODUL_CTRL_next_state:    # 0xa3ab
    .data.b 0x00
TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state:    # 0xa3ac
    .data.b 0x00
MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state:    # 0xa3ad
    .data.b 0x00
OEFFNEN_FH_TUERMODUL_CTRL_next_state:    # 0xa3ae
    .data.b 0x00
SCHLIESSEN_FH_TUERMODUL_CTRL_next_state:    # 0xa3af
    .data.b 0x00
FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state:    # 0xa3b0
    .data.b 0x00
EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state:    # 0xa3b1
    .data.b 0x00
BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state:    # 0xa3b2
    .data.b 0x00
BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state:    # 0xa3b3
    .data.b 0x00
FH_TUERMODUL__SFHA_ZENTRAL:    # 0xa3b4
    .data.b 0x00
FH_TUERMODUL__SFHZ_ZENTRAL:    # 0xa3b5
    .data.b 0x00
stable:    # 0xa3b6
    .data.b 0x00
FH_TUERMODUL__SFHZ_copy:    # 0xa3b7
    .data.b 0x00
FH_TUERMODUL__SFHA_copy:    # 0xa3b8
    .data.b 0x00
FH_TUERMODUL__SFHA_ZENTRAL_old:    # 0xa3b9
    .data.b 0x00
FH_TUERMODUL__SFHZ_ZENTRAL_old:    # 0xa3ba
    .data.b 0x00
FH_TUERMODUL__SFHA_MEC:    # 0xa3bb
    .data.b 0x00
FH_TUERMODUL__SFHZ_MEC:    # 0xa3bc
    .data.b 0x00
FH_TUERMODUL__SFHA_MEC_old:    # 0xa3bd
    .data.b 0x00
FH_TUERMODUL__SFHZ_MEC_old:    # 0xa3be
    .data.b 0x00
FH_TUERMODUL__KL_50:    # 0xa3bf
    .data.b 0x00
FH_TUERMODUL_CTRL__N:    # 0xa3c0
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL_CTRL__N_old:    # 0xa3c4
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__BLOCK:    # 0xa3c8
    .data.b 0x00
FH_TUERMODUL__BLOCK_old:    # 0xa3c9
    .data.b 0x00
FH_TUERMODUL__MFHZ:    # 0xa3ca
    .data.b 0x00
FH_TUERMODUL__SFHZ:    # 0xa3cb
    .data.b 0x00
FH_TUERMODUL__SFHA:    # 0xa3cc
    .data.b 0x00
FH_TUERMODUL_CTRL__INREVERS1:    # 0xa3cd
    .data.b 0x00
FH_TUERMODUL_CTRL__INREVERS2:    # 0xa3ce
    .data.b 0x00
FH_TUERMODUL__MFHA:    # 0xa3cf
    .data.b 0x00
FH_TUERMODUL__POSITION:    # 0xa3d0
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__SFHZ_old:    # 0xa3d4
    .data.b 0x00
FH_TUERMODUL__SFHA_old:    # 0xa3d5
    .data.b 0x00
FH_TUERMODUL_CTRL__INREVERS2_copy:    # 0xa3d6
    .data.b 0x00
FH_TUERMODUL_CTRL__INREVERS1_copy:    # 0xa3d7
    .data.b 0x00
step:    # 0xa3d8
    .data.b 0x00
FH_TUERMODUL__EKS_LEISTE_AKTIV:    # 0xa3d9
    .data.b 0x00
FH_TUERMODUL__EKS_LEISTE_AKTIV_old:    # 0xa3da
    .data.b 0x00
FH_TUERMODUL__I_EIN:    # 0xa3dc
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__I_EIN_old:    # 0xa3e0
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__BLOCK_copy:    # 0xa3e4
    .data.b 0x00
BLOCK_ERKENNUNG_CTRL__I_EIN_MAX:    # 0xa3e8
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__MFHA_old:    # 0xa3ec
    .data.b 0x00
FH_TUERMODUL__MFHZ_old:    # 0xa3ed
    .data.b 0x00
FH_DU__MFHZ:    # 0xa3ee
    .data.b 0x00
FH_DU__MFHZ_old:    # 0xa3ef
    .data.b 0x00
FH_DU__MFH:    # 0xa3f0
    .data.b 0x00, 0x00, 0x00, 0x00
FH_DU__MFHA:    # 0xa3f4
    .data.b 0x00
FH_DU__MFHA_old:    # 0xa3f5
    .data.b 0x00
FH_DU__S_FH_TMBFZUCAN:    # 0xa3f6
    .data.b 0x00
FH_DU__S_FH_TMBFZUCAN_old:    # 0xa3f7
    .data.b 0x00
FH_DU__DOOR_ID:    # 0xa3f8
    .data.b 0x00
FH_DU__S_FH_FTZU:    # 0xa3f9
    .data.b 0x00
FH_DU__S_FH_TMBFZUDISC:    # 0xa3fa
    .data.b 0x00
FH_DU__S_FH_TMBFZUDISC_old:    # 0xa3fb
    .data.b 0x00
FH_DU__S_FH_TMBFAUFCAN:    # 0xa3fc
    .data.b 0x00
FH_DU__S_FH_TMBFAUFCAN_old:    # 0xa3fd
    .data.b 0x00
FH_DU__S_FH_FTAUF:    # 0xa3fe
    .data.b 0x00
FH_DU__S_FH_TMBFAUFDISC:    # 0xa3ff
    .data.b 0x00
FH_DU__S_FH_TMBFAUFDISC_old:    # 0xa400
    .data.b 0x00
FH_DU__S_FH_AUFDISC:    # 0xa401
    .data.b 0x00
FH_DU__S_FH_ZUDISC:    # 0xa402
    .data.b 0x00
FH_DU__I_EIN:    # 0xa404
    .data.b 0x00, 0x00, 0x00, 0x00
FH_DU__EKS_LEISTE_AKTIV:    # 0xa408
    .data.b 0x00
FH_DU__POSITION:    # 0xa40c
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__FT:    # 0xa410
    .data.b 0x00
FH_DU__FT:    # 0xa411
    .data.b 0x00
FH_DU__KL_50:    # 0xa412
    .data.b 0x00
FH_DU__BLOCK:    # 0xa413
    .data.b 0x00
FH_DU__MFH_copy:    # 0xa414
    .data.b 0x00, 0x00, 0x00, 0x00
FH_DU__I_EIN_old:    # 0xa418
    .data.b 0x00, 0x00, 0x00, 0x00
FH_DU__EKS_LEISTE_AKTIV_old:    # 0xa41c
    .data.b 0x00
FH_DU__BLOCK_copy:    # 0xa41d
    .data.b 0x00
FH_DU__BLOCK_old:    # 0xa41e
    .data.b 0x00
FH_DU__MFHZ_copy:    # 0xa41f
    .data.b 0x00
FH_DU__MFHA_copy:    # 0xa420
    .data.b 0x00
