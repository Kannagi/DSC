# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0xc268, fin des donnees 0xc359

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
    add.l sp, sp, -40
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    add.l s0, sp, 24
    call lr, initialise_benchmark
    movei a0, 0
    call lr, warm_caches
    call lr, benchmark
    st.l a0, 0[s0]
    ldu.l a0, 0[s0]
    call lr, verify_benchmark
    smove t7, a0
    sen t6, a0, zero
    move t2, t6
    movei t0, 1
    and t2, t2, t0
    st.q t2, 32[sp]
    movei t2, 1
    smove a0, t2
    cmove.ne a0, t6, zero
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 40
    jump lr
memset:
    add.l sp, sp, -80
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    smove t6, a0
    smove t7, a1
    smove t8, a2
    add.l s0, sp, 56
    add.l s1, sp, 60
    add.l s2, sp, 64
    add.l s3, sp, 68
    add.l s4, sp, 72
    st.l t6, 56[sp]
    st.l t7, 60[sp]
    st.l t8, 64[sp]
    st.l t6, 68[sp]
    st.l zero, 72[sp]
.L9:
    ldu.l t6, 0[s4]
    ldu.l t7, 0[s2]
    bgeu t6, t7, .L13
    bra .L10
.L13:
    bra .L12
.L10:
    ldu.l t6, 0[s1]
    movei t0, 255
    and t7, t6, t0
    ldu.l t6, 0[s3]
    ldu.l t8, 0[s4]
    smove t1, t8
    adds.l s5, t6, t8
    st.b t7, 0[s5]
    ldu.l t6, 0[s4]
    add.l t7, t6, 1
    st.l t7, 0[s4]
    bra .L9
.L12:
    ldu.l a0, 0[s0]
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    add.l sp, sp, 80
    jump lr
interface:
    add.l sp, sp, -8
    # Bitlist + 4 -> t0
    movei t0, (Bitlist + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L40
    bra .L17
.L40:
    bra .L18
.L17:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL -> t1
    movei t1, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
.L18:
    # Bitlist + 4 -> t0
    movei t0, (Bitlist + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L19
    bra .L20
.L19:
    # Bitlist + 6 -> t0
    movei t0, (Bitlist + 6) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 6) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L42
    bra .L20
.L42:
    bra .L21
.L20:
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
.L21:
    # sc_FH_TUERMODUL_CTRL_2375_2 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2375_2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2375_2) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L43
    bra .L22
.L43:
    bra .L24
.L22:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_2375_2 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2375_2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2375_2) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    movei t1, 1
    bltu t8, t1, .L44
    bra .L23
.L44:
    bra .L24
.L23:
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
.L24:
    # sc_FH_TUERMODUL_CTRL_2352_1 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2352_1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2352_1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L45
    bra .L25
.L45:
    bra .L27
.L25:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_2352_1 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2352_1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2352_1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    movei t1, 1
    bltu t8, t1, .L46
    bra .L26
.L46:
    bra .L27
.L26:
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
.L27:
    # sc_FH_TUERMODUL_CTRL_2329_1 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2329_1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2329_1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L47
    bra .L28
.L47:
    bra .L30
.L28:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_2329_1 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_2329_1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2329_1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    movei t1, 1
    bltu t8, t1, .L48
    bra .L29
.L48:
    bra .L30
.L29:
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
.L30:
    # sc_FH_TUERMODUL_CTRL_1781_10 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_1781_10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1781_10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L49
    bra .L31
.L49:
    bra .L33
.L31:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_1781_10 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_1781_10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1781_10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    movei t1, 1
    bltu t8, t1, .L50
    bra .L32
.L50:
    bra .L33
.L32:
    # sc_FH_TUERMODUL_CTRL_1781_10 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_1781_10) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1781_10) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
.L33:
    # sc_FH_TUERMODUL_CTRL_1739_10 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_1739_10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1739_10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L51
    bra .L34
.L51:
    bra .L36
.L34:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_1739_10 -> t0
    movei t0, (sc_FH_TUERMODUL_CTRL_1739_10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1739_10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    movei t1, 1
    bltu t8, t1, .L52
    bra .L35
.L52:
    bra .L36
.L35:
    # sc_FH_TUERMODUL_CTRL_1739_10 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_1739_10) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_1739_10) & 0xFFFF
    adds.l t1, t1, t5
    st.l zero, 0[t1]
.L36:
    # Bitlist -> t0
    movei t0, (Bitlist) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L37
    bra .L38
.L37:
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
    beq t6, t7, .L54
    bra .L38
.L54:
    bra .L15
.L38:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy -> t1
    movei t1, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
.L15:
    add.l sp, sp, 8
    jump lr
init:
    add.l sp, sp, -8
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
    add.l sp, sp, 8
    jump lr
generic_KINDERSICHERUNG_CTRL:
    add.l sp, sp, -8
    # Bitlist + 10 -> t0
    movei t0, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L127
    bra .L61
.L127:
    bra .L59
.L61:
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
    beq t6, t1, .L129
    bra .L128
.L129:
    bra .L62
.L128:
    movei t1, 2
    beq t7, t1, .L131
    bra .L130
.L131:
    bra .L81
.L130:
    movei t1, 3
    beq t7, t1, .L133
    bra .L124
.L133:
    bra .L100
    bra .L124
.L62:
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L63
    bra .L65
.L63:
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L64
    bra .L65
.L64:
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
    bra .L59
.L65:
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L137
    bra .L79
.L137:
    bra .L66
    bra .L79
.L66:
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L138
    bra .L67
.L138:
    bra .L69
.L67:
    # FH_TUERMODUL__SFHA_ZENTRAL_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L68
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
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L59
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
    smove t7, t6
    beq t6, zero, .L140
    bra .L70
.L140:
    bra .L72
.L70:
    # FH_TUERMODUL__SFHZ_ZENTRAL_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L71
    bra .L72
.L71:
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
    bra .L59
.L72:
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L73
    bra .L75
.L73:
    # FH_TUERMODUL__SFHA_ZENTRAL_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L143
    bra .L74
.L143:
    bra .L75
.L74:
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
    bra .L59
.L75:
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L76
    bra .L59
.L76:
    # FH_TUERMODUL__SFHZ_ZENTRAL_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L145
    bra .L77
.L145:
    bra .L59
.L77:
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
    bra .L59
    bra .L59
.L79:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L59
.L81:
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L82
    bra .L84
.L82:
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L83
    bra .L84
.L83:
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
    bra .L59
.L84:
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L149
    bra .L98
.L149:
    bra .L85
    bra .L98
.L85:
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L150
    bra .L86
.L150:
    bra .L88
.L86:
    # FH_TUERMODUL__SFHA_MEC_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L87
    bra .L88
.L87:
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
    bra .L59
.L88:
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L152
    bra .L89
.L152:
    bra .L91
.L89:
    # FH_TUERMODUL__SFHZ_MEC_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L90
    bra .L91
.L90:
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
    bra .L59
.L91:
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L92
    bra .L94
.L92:
    # FH_TUERMODUL__SFHA_MEC_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L155
    bra .L93
.L155:
    bra .L94
.L93:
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
    bra .L59
.L94:
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L95
    bra .L59
.L95:
    # FH_TUERMODUL__SFHZ_MEC_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L157
    bra .L96
.L157:
    bra .L59
.L96:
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
    bra .L59
    bra .L59
.L98:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    bra .L59
.L100:
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L101
    bra .L104
.L101:
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L159
    bra .L102
.L159:
    bra .L104
.L102:
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L160
    bra .L103
.L160:
    bra .L104
.L103:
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
    bra .L59
.L104:
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L105
    bra .L108
.L105:
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L162
    bra .L106
.L162:
    bra .L108
.L106:
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L107
    bra .L108
.L107:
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
    bra .L59
.L108:
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L109
    bra .L112
.L109:
    # FH_TUERMODUL__SFHZ_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHZ_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L110
    bra .L112
.L110:
    # FH_TUERMODUL__SFHA_MEC -> t0
    movei t0, (FH_TUERMODUL__SFHA_MEC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L166
    bra .L111
.L166:
    bra .L112
.L111:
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
    bra .L59
.L112:
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L113
    bra .L116
.L113:
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L168
    bra .L114
.L168:
    bra .L116
.L114:
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L115
    bra .L116
.L115:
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
    bra .L59
.L116:
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L170
    bra .L117
.L170:
    bra .L119
.L117:
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L171
    bra .L118
.L171:
    bra .L119
.L118:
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
    bra .L59
.L119:
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L172
    bra .L120
.L172:
    bra .L59
.L120:
    # FH_TUERMODUL__SFHA_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHA_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L121
    bra .L59
.L121:
    # FH_TUERMODUL__KL_50 -> t0
    movei t0, (FH_TUERMODUL__KL_50) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__KL_50) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L122
    bra .L59
.L122:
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
    bra .L59
    bra .L59
.L124:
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
.L59:
    add.l sp, sp, 8
    jump lr
generic_FH_TUERMODUL_CTRL:
    add.l sp, sp, -8
    # Bitlist + 13 -> t0
    movei t0, (Bitlist + 13) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 13) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L178
    bra .L181
.L178:
    # Bitlist + 15 -> t0
    movei t0, (Bitlist + 15) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 15) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L309
    bra .L179
.L309:
    bra .L181
.L179:
    # Bitlist + 14 -> t0
    movei t0, (Bitlist + 14) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 14) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L180
    bra .L181
.L180:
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
.L181:
    # Bitlist + 13 -> t0
    movei t0, (Bitlist + 13) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 13) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L311
    bra .L182
.L311:
    bra .L176
.L182:
    # Bitlist + 10 -> t0
    movei t0, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L183
    bra .L184
.L183:
    movei t0, 3
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L184:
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
    beq t6, zero, .L185
    bra .L186
.L185:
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
.L186:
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
    beq t6, t1, .L315
    bra .L314
.L315:
    bra .L187
.L314:
    movei t1, 2
    beq t7, t1, .L317
    bra .L316
.L317:
    bra .L191
.L316:
    movei t1, 3
    beq t7, t1, .L319
    bra .L286
.L319:
    bra .L209
    bra .L286
.L187:
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 59
    bne t6, t1, .L320
    bra .L188
.L320:
    bra .L287
.L188:
    # FH_TUERMODUL_CTRL__N_old -> t0
    movei t0, (FH_TUERMODUL_CTRL__N_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 59
    bne t6, t1, .L189
    bra .L287
.L189:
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
    bra .L287
    bra .L287
.L191:
    # FH_TUERMODUL__BLOCK -> t0
    movei t0, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L322
    bra .L192
.L322:
    bra .L195
.L192:
    # FH_TUERMODUL__BLOCK_old -> t0
    movei t0, (FH_TUERMODUL__BLOCK_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L193
    bra .L195
.L193:
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L324
    bra .L194
.L324:
    bra .L195
.L194:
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
    bra .L287
.L195:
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
    beq t6, t1, .L326
    bra .L325
.L326:
    bra .L196
.L325:
    movei t1, 2
    beq t7, t1, .L328
    bra .L327
.L328:
    bra .L199
.L327:
    movei t1, 3
    beq t7, t1, .L330
    bra .L207
.L330:
    bra .L202
    bra .L207
.L196:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L197
    bra .L287
.L197:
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
    bra .L287
    bra .L287
.L199:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L200
    bra .L287
.L200:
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
    bra .L287
    bra .L287
.L202:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L333
    bra .L203
.L333:
    bra .L204
.L203:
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
    bra .L287
.L204:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L334
    bra .L205
.L334:
    bra .L287
.L205:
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
    bra .L287
    bra .L287
.L207:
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
    bra .L287
.L209:
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t0, 60
    bge t0, t6, .L335
    bra .L210
.L335:
    bra .L214
.L210:
    # FH_TUERMODUL_CTRL__N_old -> t0
    movei t0, (FH_TUERMODUL_CTRL__N_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t0, 60
    bge t0, t6, .L211
    bra .L214
.L211:
    # FH_TUERMODUL_CTRL__INREVERS1 -> t0
    movei t0, (FH_TUERMODUL_CTRL__INREVERS1) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__INREVERS1) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L212
    bra .L214
.L212:
    # FH_TUERMODUL_CTRL__INREVERS2 -> t0
    movei t0, (FH_TUERMODUL_CTRL__INREVERS2) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__INREVERS2) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L213
    bra .L214
.L213:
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
    bra .L287
.L214:
    # FH_TUERMODUL__BLOCK -> t0
    movei t0, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L339
    bra .L215
.L339:
    bra .L218
.L215:
    # FH_TUERMODUL__BLOCK_old -> t0
    movei t0, (FH_TUERMODUL__BLOCK_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L216
    bra .L218
.L216:
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L341
    bra .L217
.L341:
    bra .L218
.L217:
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
    ldu.l t6, 0[t0]
    # sc_FH_TUERMODUL_CTRL_2375_2 -> t1
    movei t1, (sc_FH_TUERMODUL_CTRL_2375_2) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (sc_FH_TUERMODUL_CTRL_2375_2) & 0xFFFF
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
    bra .L287
.L218:
    # FH_TUERMODUL__BLOCK -> t0
    movei t0, (FH_TUERMODUL__BLOCK) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L342
    bra .L219
.L342:
    bra .L222
.L219:
    # FH_TUERMODUL__BLOCK_old -> t0
    movei t0, (FH_TUERMODUL__BLOCK_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__BLOCK_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L220
    bra .L222
.L220:
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L344
    bra .L221
.L344:
    bra .L222
.L221:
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
    bra .L287
.L222:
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
    beq t6, t1, .L346
    bra .L345
.L346:
    bra .L223
.L345:
    movei t1, 2
    beq t7, t1, .L348
    bra .L347
.L348:
    bra .L241
.L347:
    movei t1, 3
    beq t7, t1, .L350
    bra .L284
.L350:
    bra .L275
    bra .L284
.L223:
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 405
    blt t6, t1, .L351
    bra .L224
.L351:
    bra .L225
.L224:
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
    bra .L287
.L225:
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
    beq t6, t1, .L353
    bra .L352
.L353:
    bra .L226
.L352:
    movei t1, 2
    beq t7, t1, .L355
    bra .L239
.L355:
    bra .L232
    bra .L239
.L226:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L356
    bra .L227
.L356:
    bra .L228
.L227:
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L357
    bra .L228
.L357:
    bra .L230
.L228:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L358
    bra .L229
.L358:
    bra .L287
.L229:
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L230
    bra .L287
.L230:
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
    bra .L287
    bra .L287
.L232:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L360
    bra .L233
.L360:
    bra .L235
.L233:
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L234
    bra .L235
.L234:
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
    bra .L287
.L235:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L236
    bra .L287
.L236:
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L363
    bra .L237
.L363:
    bra .L287
.L237:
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
    bra .L287
    bra .L287
.L239:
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
    bra .L287
.L241:
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    blt zero, t6, .L364
    bra .L242
.L364:
    bra .L243
.L242:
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
    bra .L287
.L243:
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
    beq t6, t1, .L366
    bra .L365
.L366:
    bra .L244
.L365:
    movei t1, 2
    beq t7, t1, .L368
    bra .L273
.L368:
    bra .L258
    bra .L273
.L244:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L369
    bra .L245
.L369:
    bra .L246
.L245:
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L370
    bra .L246
.L370:
    bra .L248
.L246:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L371
    bra .L247
.L371:
    bra .L249
.L247:
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L248
    bra .L249
.L248:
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
    bra .L287
.L249:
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
    beq t6, t1, .L374
    bra .L373
.L374:
    bra .L250
.L373:
    movei t1, 2
    beq t7, t1, .L376
    bra .L256
.L376:
    bra .L253
    bra .L256
.L250:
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
    beq t6, zero, .L377
    bra .L251
.L377:
    bra .L287
.L251:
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
    bra .L287
    bra .L287
.L253:
    # Bitlist + 24 -> t0
    movei t0, (Bitlist + 24) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 24) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L378
    bra .L254
.L378:
    bra .L287
.L254:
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
    bra .L287
    bra .L287
.L256:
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
    bra .L287
.L258:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L259
    bra .L261
.L259:
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L380
    bra .L260
.L380:
    bra .L261
.L260:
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
    bra .L287
.L261:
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
    beq t6, t1, .L382
    bra .L381
.L382:
    bra .L262
.L381:
    movei t1, 2
    beq t7, t1, .L384
    bra .L271
.L384:
    bra .L265
    bra .L271
.L262:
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
    beq t6, zero, .L385
    bra .L263
.L385:
    bra .L287
.L263:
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
    bra .L287
    bra .L287
.L265:
    # Bitlist + 24 -> t0
    movei t0, (Bitlist + 24) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 24) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L386
    bra .L266
.L386:
    bra .L267
.L266:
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
    bra .L287
.L267:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L387
    bra .L268
.L387:
    bra .L287
.L268:
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L269
    bra .L287
.L269:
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
    bra .L287
    bra .L287
.L271:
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
    bra .L287
.L273:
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
    bra .L287
.L275:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L389
    bra .L276
.L389:
    bra .L279
.L276:
    # FH_TUERMODUL__SFHZ_old -> t0
    movei t0, (FH_TUERMODUL__SFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L277
    bra .L279
.L277:
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    bge zero, t6, .L391
    bra .L278
.L391:
    bra .L279
.L278:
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
    bra .L287
.L279:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L392
    bra .L280
.L392:
    bra .L287
.L280:
    # FH_TUERMODUL__SFHA_old -> t0
    movei t0, (FH_TUERMODUL__SFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L281
    bra .L287
.L281:
    # FH_TUERMODUL__POSITION -> t0
    movei t0, (FH_TUERMODUL__POSITION) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__POSITION) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 405
    bge t6, t1, .L394
    bra .L282
.L394:
    bra .L287
.L282:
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
    bra .L287
    bra .L287
.L284:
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
    bra .L287
.L286:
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
.L287:
    # A_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (A_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (A_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L396
    bra .L305
.L396:
    bra .L288
    bra .L305
.L288:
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
    smove t7, t6
    movei t1, 1
    bne t6, t1, .L397
    bra .L289
.L397:
    bra .L294
.L289:
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L398
    bra .L290
.L398:
    bra .L294
.L290:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    movei t1, 1
    bne t8, t1, .L399
    bra .L291
.L399:
    bra .L294
.L291:
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L292
    bra .L293
.L292:
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L401
    bra .L293
.L401:
    bra .L294
.L293:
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
    add.l t7, t6, 1
    st.l t7, 0[t0]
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
    bra .L306
.L294:
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L403
    bra .L303
.L403:
    bra .L295
    bra .L303
.L295:
    # step -> t0
    movei t0, (step) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (step) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    bne t6, t1, .L404
    bra .L296
.L404:
    bra .L306
.L296:
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L405
    bra .L297
.L405:
    bra .L306
.L297:
    # time -> t0
    movei t0, (time) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (time) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    subs.l t8, t6, t7
    movei t1, 3
    bne t8, t1, .L406
    bra .L298
.L406:
    bra .L306
.L298:
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L299
    bra .L306
.L299:
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L300
    bra .L306
.L300:
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    bge zero, t6, .L409
    bra .L301
.L409:
    bra .L306
.L301:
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
    add.l t7, t6, -1
    st.l t7, 0[t0]
    movei t0, 1
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L306
    bra .L306
.L303:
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
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L306
.L305:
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
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t1
    movei t1, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L306:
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
.L176:
    add.l sp, sp, 8
    jump lr
generic_EINKLEMMSCHUTZ_CTRL:
    add.l sp, sp, -8
    # Bitlist + 16 -> t0
    movei t0, (Bitlist + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L427
    bra .L413
.L427:
    bra .L411
.L413:
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t0
    movei t0, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L429
    bra .L428
.L429:
    bra .L414
.L428:
    movei t1, 2
    beq t7, t1, .L431
    bra .L424
.L431:
    bra .L420
    bra .L424
.L414:
    # FH_TUERMODUL__EKS_LEISTE_AKTIV -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L432
    bra .L415
.L432:
    bra .L411
.L415:
    # FH_TUERMODUL__EKS_LEISTE_AKTIV_old -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L416
    bra .L411
.L416:
    # FH_TUERMODUL__SFHZ -> t0
    movei t0, (FH_TUERMODUL__SFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L434
    bra .L417
.L434:
    bra .L418
.L417:
    # FH_TUERMODUL__SFHA -> t0
    movei t0, (FH_TUERMODUL__SFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L418
    bra .L411
.L418:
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
    movei t0, 2
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t1
    movei t1, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L411
    bra .L411
.L420:
    # Bitlist + 24 -> t1
    movei t1, (Bitlist + 24) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 24) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    # FH_TUERMODUL__EKS_LEISTE_AKTIV -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L421
    bra .L411
.L421:
    # FH_TUERMODUL__EKS_LEISTE_AKTIV_old -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L437
    bra .L422
.L437:
    bra .L411
.L422:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t1
    movei t1, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L411
    bra .L411
.L424:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 1
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t1
    movei t1, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L411:
    add.l sp, sp, 8
    jump lr
generic_BLOCK_ERKENNUNG_CTRL:
    add.l sp, sp, -8
    # Bitlist + 19 -> t0
    movei t0, (Bitlist + 19) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 19) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L441
    bra .L444
.L441:
    # Bitlist + 21 -> t0
    movei t0, (Bitlist + 21) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 21) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L478
    bra .L442
.L478:
    bra .L444
.L442:
    # Bitlist + 20 -> t0
    movei t0, (Bitlist + 20) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 20) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L443
    bra .L444
.L443:
    # Bitlist -> t1
    movei t1, (Bitlist) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
.L444:
    # Bitlist + 19 -> t0
    movei t0, (Bitlist + 19) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 19) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L480
    bra .L445
.L480:
    bra .L439
.L445:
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
    beq t6, t1, .L482
    bra .L481
.L482:
    bra .L446
.L481:
    movei t1, 2
    beq t7, t1, .L484
    bra .L474
.L484:
    bra .L450
    bra .L474
.L446:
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
    beq t6, t7, .L485
    bra .L447
.L485:
    bra .L439
.L447:
    # FH_TUERMODUL__I_EIN -> t0
    movei t0, (FH_TUERMODUL__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    bge zero, t6, .L486
    bra .L448
.L486:
    bra .L439
.L448:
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
    bra .L439
    bra .L439
.L450:
    # FH_TUERMODUL__MFHA -> t0
    movei t0, (FH_TUERMODUL__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L451
    bra .L452
.L451:
    # FH_TUERMODUL__MFHA_old -> t0
    movei t0, (FH_TUERMODUL__MFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L452
    bra .L454
.L452:
    # FH_TUERMODUL__MFHZ -> t0
    movei t0, (FH_TUERMODUL__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L453
    bra .L455
.L453:
    # FH_TUERMODUL__MFHZ_old -> t0
    movei t0, (FH_TUERMODUL__MFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__MFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L490
    bra .L454
.L490:
    bra .L455
.L454:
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
    bra .L439
.L455:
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
    beq t6, t1, .L492
    bra .L491
.L492:
    bra .L439
.L491:
    movei t1, 2
    beq t7, t1, .L494
    bra .L493
.L494:
    bra .L457
.L493:
    movei t1, 3
    beq t7, t1, .L496
    bra .L472
.L496:
    bra .L460
    bra .L472
    bra .L439
.L457:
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
    bge t8, t6, .L497
    bra .L458
.L497:
    bra .L439
.L458:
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
    bra .L439
    bra .L439
.L460:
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
    bne t6, t1, .L498
    bra .L461
.L498:
    bra .L463
.L461:
    # BLOCK_ERKENNUNG_CTRL__N_old -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL__N_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 11
    bne t6, t1, .L462
    bra .L463
.L462:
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
    bra .L439
.L463:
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
    movei t1, 3
    bne t6, t1, .L500
    bra .L464
.L500:
    bra .L439
.L464:
    # step -> t0
    movei t0, (step) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (step) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    bne t6, t1, .L501
    bra .L465
.L501:
    bra .L439
.L465:
    # tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy -> t0
    movei t0, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L502
    bra .L466
.L502:
    bra .L439
.L466:
    beq zero, zero, .L503
    bra .L467
.L503:
    bra .L439
.L467:
    # BLOCK_ERKENNUNG_CTRL__N -> t0
    movei t0, (BLOCK_ERKENNUNG_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 1
    smove t1, t0
    st.l t7, 0[t0]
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
    bge t7, t6, .L504
    bra .L468
.L504:
    bra .L439
.L468:
    # FH_TUERMODUL__I_EIN -> t0
    movei t0, (FH_TUERMODUL__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # BLOCK_ERKENNUNG_CTRL__I_EIN_MAX -> t1
    movei t1, (BLOCK_ERKENNUNG_CTRL__I_EIN_MAX) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (BLOCK_ERKENNUNG_CTRL__I_EIN_MAX) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    bra .L439
.L472:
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
    bra .L439
.L474:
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
.L439:
    add.l sp, sp, 8
    jump lr
FH_DU:
    add.l sp, sp, -16
    st.l lr, 0[sp]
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
.L508:
    # stable -> t0
    movei t0, (stable) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (stable) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    sen t7, t6, zero
    movei t1, 1
    xor t6, t7, t1
    movei t0, 1
    and t6, t6, t0
    beq t6, zero, .L552
    bra .L509
.L552:
    bra .L506
.L509:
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
    beq t6, t1, .L554
    bra .L553
.L554:
    bra .L510
.L553:
    movei t1, 2
    beq t7, t1, .L556
    bra .L555
.L556:
    bra .L514
.L555:
    movei t1, 3
    beq t7, t1, .L558
    bra .L525
.L558:
    bra .L521
    bra .L525
.L510:
    # FH_DU__MFHZ -> t0
    movei t0, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L511
    bra .L526
.L511:
    # FH_DU__MFHZ_old -> t0
    movei t0, (FH_DU__MFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L560
    bra .L512
.L560:
    bra .L526
.L512:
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
    st.l zero, 0[t1]
    movei t0, 2
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t1
    movei t1, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L526
    bra .L526
.L514:
    # FH_DU__MFHZ -> t0
    movei t0, (FH_DU__MFHZ) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L561
    bra .L515
.L561:
    bra .L517
.L515:
    # FH_DU__MFHZ_old -> t0
    movei t0, (FH_DU__MFHZ_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHZ_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L516
    bra .L517
.L516:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, -100
    # FH_DU__MFH -> t1
    movei t1, (FH_DU__MFH) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFH) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 1
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t1
    movei t1, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L526
.L517:
    # FH_DU__MFHA -> t0
    movei t0, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L563
    bra .L518
.L563:
    bra .L526
.L518:
    # FH_DU__MFHA_old -> t0
    movei t0, (FH_DU__MFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L519
    bra .L526
.L519:
    # stable -> t1
    movei t1, (stable) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (stable) & 0xFFFF
    adds.l t1, t1, t5
    st.b zero, 0[t1]
    movei t0, 100
    # FH_DU__MFH -> t1
    movei t1, (FH_DU__MFH) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFH) & 0xFFFF
    adds.l t1, t1, t5
    st.l t0, 0[t1]
    movei t0, 3
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t1
    movei t1, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L526
    bra .L526
.L521:
    # FH_DU__MFHA -> t0
    movei t0, (FH_DU__MFHA) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L522
    bra .L526
.L522:
    # FH_DU__MFHA_old -> t0
    movei t0, (FH_DU__MFHA_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__MFHA_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L566
    bra .L523
.L566:
    bra .L526
.L523:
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
    st.l zero, 0[t1]
    movei t0, 2
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t1
    movei t1, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
    bra .L526
    bra .L526
.L525:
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
    st.l zero, 0[t1]
    movei t0, 2
    # FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state -> t1
    movei t1, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L526:
    # Bitlist + 10 -> t0
    movei t0, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L527
    bra .L528
.L527:
    movei t0, 3
    # KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state -> t1
    movei t1, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L528:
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
    beq t6, zero, .L529
    bra .L530
.L529:
    movei t0, 1
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t1
    movei t1, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t1, t1, t5
    st.b t0, 0[t1]
.L530:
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
    beq t6, zero, .L531
    bra .L532
.L531:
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
.L532:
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
    beq t6, zero, .L533
    bra .L534
.L533:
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
.L534:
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
    smove t7, t6
    # FH_DU__S_FH_TMBFZUCAN_old -> t0
    movei t0, (FH_DU__S_FH_TMBFZUCAN_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUCAN_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t8, t6
    beq t7, t6, .L571
    bra .L535
.L571:
    bra .L538
.L535:
    # FH_DU__DOOR_ID -> t0
    movei t0, (FH_DU__DOOR_ID) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__DOOR_ID) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L536
    bra .L538
.L536:
    # FH_DU__S_FH_TMBFZUCAN -> t0
    movei t0, (FH_DU__S_FH_TMBFZUCAN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUCAN) & 0xFFFF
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
.L538:
    # FH_DU__S_FH_TMBFZUDISC -> t0
    movei t0, (FH_DU__S_FH_TMBFZUDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    # FH_DU__S_FH_TMBFZUDISC_old -> t0
    movei t0, (FH_DU__S_FH_TMBFZUDISC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUDISC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t8, t6
    beq t7, t6, .L573
    bra .L539
.L573:
    bra .L542
.L539:
    # FH_DU__DOOR_ID -> t0
    movei t0, (FH_DU__DOOR_ID) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__DOOR_ID) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L574
    bra .L540
.L574:
    bra .L542
.L540:
    # FH_DU__S_FH_TMBFZUDISC -> t0
    movei t0, (FH_DU__S_FH_TMBFZUDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFZUDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFZUCAN -> t1
    movei t1, (FH_DU__S_FH_TMBFZUCAN) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_TMBFZUCAN) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
.L542:
    # FH_DU__S_FH_TMBFAUFCAN -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFCAN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    # FH_DU__S_FH_TMBFAUFCAN_old -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFCAN_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t8, t6
    beq t7, t6, .L575
    bra .L543
.L575:
    bra .L546
.L543:
    # FH_DU__DOOR_ID -> t0
    movei t0, (FH_DU__DOOR_ID) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__DOOR_ID) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L544
    bra .L546
.L544:
    # FH_DU__S_FH_TMBFAUFCAN -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFCAN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN) & 0xFFFF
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
.L546:
    # FH_DU__S_FH_TMBFAUFDISC -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    # FH_DU__S_FH_TMBFAUFDISC_old -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFDISC_old) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFDISC_old) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t8, t6
    beq t7, t6, .L577
    bra .L547
.L577:
    bra .L550
.L547:
    # FH_DU__DOOR_ID -> t0
    movei t0, (FH_DU__DOOR_ID) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__DOOR_ID) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    beq t6, zero, .L578
    bra .L548
.L578:
    bra .L550
.L548:
    # FH_DU__S_FH_TMBFAUFDISC -> t0
    movei t0, (FH_DU__S_FH_TMBFAUFDISC) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__S_FH_TMBFAUFDISC) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__S_FH_TMBFAUFCAN -> t1
    movei t1, (FH_DU__S_FH_TMBFAUFCAN) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__S_FH_TMBFAUFCAN) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
.L550:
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
    call lr, generic_EINKLEMMSCHUTZ_CTRL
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
    # Bitlist + 10 -> t0
    movei t0, (Bitlist + 10) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 10) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 11 -> t1
    movei t1, (Bitlist + 11) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 11) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # Bitlist + 13 -> t0
    movei t0, (Bitlist + 13) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 13) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 14 -> t1
    movei t1, (Bitlist + 14) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 14) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # Bitlist + 16 -> t0
    movei t0, (Bitlist + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 17 -> t1
    movei t1, (Bitlist + 17) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 17) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # Bitlist + 19 -> t0
    movei t0, (Bitlist + 19) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (Bitlist + 19) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # Bitlist + 20 -> t1
    movei t1, (Bitlist + 20) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (Bitlist + 20) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL_CTRL__N -> t0
    movei t0, (FH_TUERMODUL_CTRL__N) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL_CTRL__N) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # FH_TUERMODUL_CTRL__N_old -> t1
    movei t1, (FH_TUERMODUL_CTRL__N_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL_CTRL__N_old) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # FH_TUERMODUL__I_EIN -> t0
    movei t0, (FH_TUERMODUL__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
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
    ldu.l t6, 0[t0]
    # FH_DU__MFH -> t1
    movei t1, (FH_DU__MFH) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFH) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # FH_DU__I_EIN -> t0
    movei t0, (FH_DU__I_EIN) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__I_EIN) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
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
    # FH_TUERMODUL__SFHZ_ZENTRAL -> t0
    movei t0, (FH_TUERMODUL__SFHZ_ZENTRAL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__SFHZ_ZENTRAL_old -> t1
    movei t1, (FH_TUERMODUL__SFHZ_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_ZENTRAL_old) & 0xFFFF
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
    # FH_TUERMODUL__SFHZ_MEC_old -> t1
    movei t1, (FH_TUERMODUL__SFHZ_MEC_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHZ_MEC_old) & 0xFFFF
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
    # FH_TUERMODUL__SFHA_ZENTRAL_old -> t1
    movei t1, (FH_TUERMODUL__SFHA_ZENTRAL_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_ZENTRAL_old) & 0xFFFF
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
    # FH_TUERMODUL__SFHA_MEC_old -> t1
    movei t1, (FH_TUERMODUL__SFHA_MEC_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__SFHA_MEC_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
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
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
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
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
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
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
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
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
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
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__MFHA_old -> t1
    movei t1, (FH_TUERMODUL__MFHA_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__MFHA_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_TUERMODUL__EKS_LEISTE_AKTIV -> t0
    movei t0, (FH_TUERMODUL__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_TUERMODUL__EKS_LEISTE_AKTIV_old -> t1
    movei t1, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_TUERMODUL__EKS_LEISTE_AKTIV_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    # FH_DU__EKS_LEISTE_AKTIV -> t0
    movei t0, (FH_DU__EKS_LEISTE_AKTIV) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (FH_DU__EKS_LEISTE_AKTIV) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__EKS_LEISTE_AKTIV_old -> t1
    movei t1, (FH_DU__EKS_LEISTE_AKTIV_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__EKS_LEISTE_AKTIV_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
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
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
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
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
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
    ldu.b t6, 0[t1]
    movei t0, 255
    and t6, t6, t0
    # FH_DU__MFHA_old -> t1
    movei t1, (FH_DU__MFHA_old) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (FH_DU__MFHA_old) & 0xFFFF
    adds.l t1, t1, t5
    st.b t6, 0[t1]
    bra .L508
.L506:
    ldu.l lr, 0[sp]
    add.l sp, sp, 16
    jump lr
warm_caches:
    add.l sp, sp, -32
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    smove t6, a0
    add.l s0, sp, 28
    st.l t6, 24[sp]
    smove a1, t6
    movei a0, 1
    call lr, benchmark_body
    smove t7, a0
    st.l a0, 0[s0]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    add.l sp, sp, 32
    jump lr
benchmark_body:
    add.l sp, sp, -80
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    smove t6, a0
    smove t7, a1
    add.l s0, sp, 48
    add.l s1, sp, 52
    add.l t0, sp, 56
    st.l t0, 60[sp]
    add.l s2, sp, 64
    add.l s3, sp, 68
    st.l t6, 48[sp]
    st.l t7, 52[sp]
    st.l zero, 64[sp]
.L585:
    ldu.l t6, 0[s2]
    ldu.l t7, 0[s0]
    bgeu t6, t7, .L593
    bra .L586
.L593:
    bra .L592
.L586:
    st.l zero, 0[s3]
.L587:
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s1]
    bgeu t6, t7, .L594
    bra .L588
.L594:
    bra .L591
.L588:
    # Bitlist -> a0
    movei a0, (Bitlist) >> 16
    movei t4, 16
    lsl a0, a0, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l a0, a0, t5
    movei a1, 0
    movei a2, 64
    call lr, memset
    st.l a0, 72[sp]
    call lr, init
    call lr, interface
    call lr, FH_DU
    ldu.l t6, 0[s3]
    add.l t7, t6, 1
    st.l t7, 0[s3]
    bra .L587
.L591:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    bra .L585
.L592:
    movei a0, 0
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 80
    jump lr
benchmark:
    add.l sp, sp, -8
    movei a0, 3330
    movei a1, 1
    add.l sp, sp, 8
    jump benchmark_body
    add.l sp, sp, 8
    jump lr
initialise_benchmark:
    add.l sp, sp, -8
    add.l sp, sp, 8
    jump lr
verify_benchmark:
    add.l sp, sp, -128
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    smove t6, a0
    add.l s0, sp, 48
    add.l t7, sp, 52
    add.l s1, sp, 56
    add.l s2, sp, 120
    st.l t6, 52[sp]
    smove s3, s1
    smove t0, s1
    movei t1, 0
    movei t2, 64
.L631:
    beq t2, zero, .L632
    st.b t1, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L631
.L632:
    smove t6, s3
    add.l t7, s3, 5
    movei t0, 1
    st.b t0, 5[s3]
    st.l zero, 0[s2]
.L604:
    ldu.l t6, 0[s2]
    movei t1, 64
    bge t6, t1, .L633
    bra .L605
.L633:
    bra .L609
.L605:
    ldu.l t6, 0[s2]
    # Bitlist -> t7
    movei t7, (Bitlist) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (Bitlist) & 0xFFFF
    adds.l t7, t7, t5
    adds.l t7, t7, t6
    ldu.b t6, 0[t7]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    ldu.l t6, 0[s2]
    smove t1, t6
    adds.l t8, s1, t6
    ldu.b t6, 0[t8]
    and t6, t6, t0
    smove t8, t6
    beq t7, t6, .L634
    bra .L606
.L634:
    bra .L608
.L606:
    st.l zero, 0[s0]
    bra .L630
.L608:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    bra .L604
.L609:
    # tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy -> t0
    movei t0, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L610
    bra .L628
.L610:
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L611
    bra .L628
.L611:
    # tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL -> t0
    movei t0, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    beq t6, zero, .L612
    bra .L628
.L612:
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
    beq t6, zero, .L613
    bra .L628
.L613:
    # ZENTRAL_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (ZENTRAL_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L614
    bra .L628
.L614:
    # MEC_KINDERSICHERUNG_CTRL_next_state -> t0
    movei t0, (MEC_KINDERSICHERUNG_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (MEC_KINDERSICHERUNG_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    beq t6, zero, .L615
    bra .L628
.L615:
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
    movei t1, 3
    beq t6, t1, .L616
    bra .L628
.L616:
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
    movei t1, 2
    beq t6, t1, .L617
    bra .L628
.L617:
    # A_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (A_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (A_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L618
    bra .L628
.L618:
    # WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state -> t0
    movei t0, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L619
    bra .L628
.L619:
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
    beq t6, zero, .L620
    bra .L628
.L620:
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
    beq t6, zero, .L621
    bra .L628
.L621:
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
    beq t6, zero, .L622
    bra .L628
.L622:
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
    beq t6, zero, .L623
    bra .L628
.L623:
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
    beq t6, zero, .L624
    bra .L628
.L624:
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
    movei t1, 2
    beq t6, t1, .L625
    bra .L628
.L625:
    # EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state -> t0
    movei t0, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state) & 0xFFFF
    adds.l t0, t0, t5
    ldu.b t6, 0[t0]
    movei t0, 255
    and t6, t6, t0
    smove t7, t6
    movei t1, 1
    beq t6, t1, .L626
    bra .L628
.L626:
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
    beq t6, zero, .L627
    bra .L628
.L627:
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
    beq t6, t1, .L653
    bra .L628
.L653:
    bra .L629
.L628:
    st.l zero, 0[s0]
    bra .L630
.L629:
    movei t0, 1
    st.l t0, 0[s0]
.L630:
    ldu.l a0, 0[s0]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    add.l sp, sp, 128
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
Bitlist:    # 0xc268
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
time:    # 0xc2a8
    .data.b 0x00, 0x00, 0x00, 0x00
tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRL:    # 0xc2ac
    .data.b 0x00, 0x00, 0x00, 0x00
tm_entered_WIEDERHOLSPERRE_FH_TUERMODUL_CTRLexited_BEREIT_FH_TUERMODUL_CTRL:    # 0xc2b0
    .data.b 0x00, 0x00, 0x00, 0x00
sc_FH_TUERMODUL_CTRL_2375_2:    # 0xc2b4
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__MFHA_copy:    # 0xc2b8
    .data.b 0x00
sc_FH_TUERMODUL_CTRL_2352_1:    # 0xc2bc
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__MFHZ_copy:    # 0xc2c0
    .data.b 0x00
sc_FH_TUERMODUL_CTRL_2329_1:    # 0xc2c4
    .data.b 0x00, 0x00, 0x00, 0x00
sc_FH_TUERMODUL_CTRL_1781_10:    # 0xc2c8
    .data.b 0x00, 0x00, 0x00, 0x00
sc_FH_TUERMODUL_CTRL_1739_10:    # 0xc2cc
    .data.b 0x00, 0x00, 0x00, 0x00
BLOCK_ERKENNUNG_CTRL__N:    # 0xc2d0
    .data.b 0x00, 0x00, 0x00, 0x00
BLOCK_ERKENNUNG_CTRL__N_old:    # 0xc2d4
    .data.b 0x00, 0x00, 0x00, 0x00
tm_entered_EINSCHALTSTROM_MESSEN_BLOCK_ERKENNUNG_CTRLch_BLOCK_ERKENNUNG_CTRL__N_copy:    # 0xc2d8
    .data.b 0x00, 0x00, 0x00, 0x00
NICHT_INITIALISIERT_NICHT_INITIALISIERT_next_state:    # 0xc2dc
    .data.b 0x00
ZENTRAL_KINDERSICHERUNG_CTRL_next_state:    # 0xc2dd
    .data.b 0x00
MEC_KINDERSICHERUNG_CTRL_next_state:    # 0xc2de
    .data.b 0x00
KINDERSICHERUNG_CTRL_KINDERSICHERUNG_CTRL_next_state:    # 0xc2df
    .data.b 0x00
B_FH_TUERMODUL_CTRL_next_state:    # 0xc2e0
    .data.b 0x00
A_FH_TUERMODUL_CTRL_next_state:    # 0xc2e1
    .data.b 0x00
WIEDERHOLSPERRE_FH_TUERMODUL_CTRL_next_state:    # 0xc2e2
    .data.b 0x00
INITIALISIERT_FH_TUERMODUL_CTRL_next_state:    # 0xc2e3
    .data.b 0x00
TIPP_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state:    # 0xc2e4
    .data.b 0x00
MANUELL_SCHLIESSEN_FH_TUERMODUL_CTRL_next_state:    # 0xc2e5
    .data.b 0x00
OEFFNEN_FH_TUERMODUL_CTRL_next_state:    # 0xc2e6
    .data.b 0x00
SCHLIESSEN_FH_TUERMODUL_CTRL_next_state:    # 0xc2e7
    .data.b 0x00
FH_STEUERUNG_DUMMY_FH_STEUERUNG_DUMMY_next_state:    # 0xc2e8
    .data.b 0x00
EINKLEMMSCHUTZ_CTRL_EINKLEMMSCHUTZ_CTRL_next_state:    # 0xc2e9
    .data.b 0x00
BEWEGUNG_BLOCK_ERKENNUNG_CTRL_next_state:    # 0xc2ea
    .data.b 0x00
BLOCK_ERKENNUNG_CTRL_BLOCK_ERKENNUNG_CTRL_next_state:    # 0xc2eb
    .data.b 0x00
FH_TUERMODUL__SFHA_ZENTRAL:    # 0xc2ec
    .data.b 0x00
FH_TUERMODUL__SFHZ_ZENTRAL:    # 0xc2ed
    .data.b 0x00
stable:    # 0xc2ee
    .data.b 0x00
FH_TUERMODUL__SFHZ_copy:    # 0xc2ef
    .data.b 0x00
FH_TUERMODUL__SFHA_copy:    # 0xc2f0
    .data.b 0x00
FH_TUERMODUL__SFHA_ZENTRAL_old:    # 0xc2f1
    .data.b 0x00
FH_TUERMODUL__SFHZ_ZENTRAL_old:    # 0xc2f2
    .data.b 0x00
FH_TUERMODUL__SFHA_MEC:    # 0xc2f3
    .data.b 0x00
FH_TUERMODUL__SFHZ_MEC:    # 0xc2f4
    .data.b 0x00
FH_TUERMODUL__SFHA_MEC_old:    # 0xc2f5
    .data.b 0x00
FH_TUERMODUL__SFHZ_MEC_old:    # 0xc2f6
    .data.b 0x00
FH_TUERMODUL__KL_50:    # 0xc2f7
    .data.b 0x00
FH_TUERMODUL_CTRL__N:    # 0xc2f8
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL_CTRL__N_old:    # 0xc2fc
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__BLOCK:    # 0xc300
    .data.b 0x00
FH_TUERMODUL__BLOCK_old:    # 0xc301
    .data.b 0x00
FH_TUERMODUL__MFHZ:    # 0xc302
    .data.b 0x00
FH_TUERMODUL__SFHZ:    # 0xc303
    .data.b 0x00
FH_TUERMODUL__SFHA:    # 0xc304
    .data.b 0x00
FH_TUERMODUL_CTRL__INREVERS1:    # 0xc305
    .data.b 0x00
FH_TUERMODUL_CTRL__INREVERS2:    # 0xc306
    .data.b 0x00
FH_TUERMODUL__MFHA:    # 0xc307
    .data.b 0x00
FH_TUERMODUL__POSITION:    # 0xc308
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__SFHZ_old:    # 0xc30c
    .data.b 0x00
FH_TUERMODUL__SFHA_old:    # 0xc30d
    .data.b 0x00
FH_TUERMODUL_CTRL__INREVERS2_copy:    # 0xc30e
    .data.b 0x00
FH_TUERMODUL_CTRL__INREVERS1_copy:    # 0xc30f
    .data.b 0x00
step:    # 0xc310
    .data.b 0x00
FH_TUERMODUL__EKS_LEISTE_AKTIV:    # 0xc311
    .data.b 0x00
FH_TUERMODUL__EKS_LEISTE_AKTIV_old:    # 0xc312
    .data.b 0x00
FH_TUERMODUL__I_EIN:    # 0xc314
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__I_EIN_old:    # 0xc318
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__BLOCK_copy:    # 0xc31c
    .data.b 0x00
BLOCK_ERKENNUNG_CTRL__I_EIN_MAX:    # 0xc320
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__MFHA_old:    # 0xc324
    .data.b 0x00
FH_TUERMODUL__MFHZ_old:    # 0xc325
    .data.b 0x00
FH_DU__MFHZ:    # 0xc326
    .data.b 0x00
FH_DU__MFHZ_old:    # 0xc327
    .data.b 0x00
FH_DU__MFH:    # 0xc328
    .data.b 0x00, 0x00, 0x00, 0x00
FH_DU__MFHA:    # 0xc32c
    .data.b 0x00
FH_DU__MFHA_old:    # 0xc32d
    .data.b 0x00
FH_DU__S_FH_TMBFZUCAN:    # 0xc32e
    .data.b 0x00
FH_DU__S_FH_TMBFZUCAN_old:    # 0xc32f
    .data.b 0x00
FH_DU__DOOR_ID:    # 0xc330
    .data.b 0x00
FH_DU__S_FH_FTZU:    # 0xc331
    .data.b 0x00
FH_DU__S_FH_TMBFZUDISC:    # 0xc332
    .data.b 0x00
FH_DU__S_FH_TMBFZUDISC_old:    # 0xc333
    .data.b 0x00
FH_DU__S_FH_TMBFAUFCAN:    # 0xc334
    .data.b 0x00
FH_DU__S_FH_TMBFAUFCAN_old:    # 0xc335
    .data.b 0x00
FH_DU__S_FH_FTAUF:    # 0xc336
    .data.b 0x00
FH_DU__S_FH_TMBFAUFDISC:    # 0xc337
    .data.b 0x00
FH_DU__S_FH_TMBFAUFDISC_old:    # 0xc338
    .data.b 0x00
FH_DU__S_FH_AUFDISC:    # 0xc339
    .data.b 0x00
FH_DU__S_FH_ZUDISC:    # 0xc33a
    .data.b 0x00
FH_DU__I_EIN:    # 0xc33c
    .data.b 0x00, 0x00, 0x00, 0x00
FH_DU__EKS_LEISTE_AKTIV:    # 0xc340
    .data.b 0x00
FH_DU__POSITION:    # 0xc344
    .data.b 0x00, 0x00, 0x00, 0x00
FH_TUERMODUL__FT:    # 0xc348
    .data.b 0x00
FH_DU__FT:    # 0xc349
    .data.b 0x00
FH_DU__KL_50:    # 0xc34a
    .data.b 0x00
FH_DU__BLOCK:    # 0xc34b
    .data.b 0x00
FH_DU__MFH_copy:    # 0xc34c
    .data.b 0x00, 0x00, 0x00, 0x00
FH_DU__I_EIN_old:    # 0xc350
    .data.b 0x00, 0x00, 0x00, 0x00
FH_DU__EKS_LEISTE_AKTIV_old:    # 0xc354
    .data.b 0x00
FH_DU__BLOCK_copy:    # 0xc355
    .data.b 0x00
FH_DU__BLOCK_old:    # 0xc356
    .data.b 0x00
FH_DU__MFHZ_copy:    # 0xc357
    .data.b 0x00
FH_DU__MFHA_copy:    # 0xc358
    .data.b 0x00
