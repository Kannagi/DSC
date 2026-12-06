# Listing assembleur AX genere par DSC
# Disposition : code a 0x100, fin du code 0x2ac58, fin des donnees 0x2ac9c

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
initialise_benchmark:
    add.l sp, sp, -8
    add.l sp, sp, 8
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
    movei t0, 6624
    subs.l sp, sp, t0
    st.q s0, 0[sp]
    st.q s1, 8[sp]
    st.q s2, 16[sp]
    st.q s3, 24[sp]
    st.q s4, 32[sp]
    st.q s5, 40[sp]
    st.q s6, 48[sp]
    st.q s7, 56[sp]
    st.q s8, 64[sp]
    st.q s9, 72[sp]
    st.q s10, 80[sp]
    smove t6, a0
    smove t7, a1
    add.l t8, sp, 96
    add.l s0, sp, 100
    add.l t0, sp, 104
    st.l t0, 108[sp]
    add.l s1, sp, 112
    add.l s2, sp, 116
    add.l s3, sp, 120
    add.l s4, sp, 124
    add.l s5, sp, 128
    add.l s6, sp, 132
    add.l s7, sp, 136
    add.l s8, sp, 140
    add.l s9, sp, 144
    add.l s10, sp, 148
    add.l t0, sp, 152
    st.l t0, 156[sp]
    add.l t0, sp, 160
    st.l t0, 164[sp]
    add.l t0, sp, 168
    st.l t0, 172[sp]
    add.l t0, sp, 176
    st.l t0, 180[sp]
    add.l t0, sp, 184
    st.l t0, 188[sp]
    add.l t0, sp, 192
    st.l t0, 196[sp]
    add.l t0, sp, 200
    st.l t0, 204[sp]
    add.l t0, sp, 208
    st.l t0, 212[sp]
    add.l t0, sp, 216
    st.l t0, 220[sp]
    add.l t0, sp, 224
    st.l t0, 228[sp]
    add.l t0, sp, 232
    st.l t0, 236[sp]
    add.l t0, sp, 240
    st.l t0, 244[sp]
    add.l t0, sp, 248
    st.l t0, 252[sp]
    add.l t0, sp, 256
    st.l t0, 260[sp]
    add.l t0, sp, 264
    st.l t0, 268[sp]
    add.l t0, sp, 272
    st.l t0, 276[sp]
    add.l t0, sp, 280
    st.l t0, 284[sp]
    add.l t0, sp, 288
    st.l t0, 292[sp]
    add.l t0, sp, 296
    st.l t0, 300[sp]
    add.l t0, sp, 304
    st.l t0, 308[sp]
    add.l t0, sp, 312
    st.l t0, 316[sp]
    add.l t0, sp, 320
    st.l t0, 324[sp]
    add.l t0, sp, 328
    st.l t0, 332[sp]
    add.l t0, sp, 336
    st.l t0, 340[sp]
    add.l t0, sp, 344
    st.l t0, 348[sp]
    add.l t0, sp, 352
    st.l t0, 356[sp]
    add.l t0, sp, 360
    st.l t0, 364[sp]
    add.l t0, sp, 368
    st.l t0, 372[sp]
    add.l t0, sp, 376
    st.l t0, 380[sp]
    add.l t0, sp, 384
    st.l t0, 388[sp]
    add.l t0, sp, 392
    st.l t0, 396[sp]
    add.l t0, sp, 400
    st.l t0, 404[sp]
    add.l t0, sp, 408
    st.l t0, 412[sp]
    add.l t0, sp, 416
    st.l t0, 420[sp]
    add.l t0, sp, 424
    st.l t0, 428[sp]
    add.l t0, sp, 432
    st.l t0, 436[sp]
    add.l t0, sp, 440
    st.l t0, 444[sp]
    add.l t0, sp, 448
    st.l t0, 452[sp]
    add.l t0, sp, 456
    st.l t0, 460[sp]
    add.l t0, sp, 464
    st.l t0, 468[sp]
    add.l t0, sp, 472
    st.l t0, 476[sp]
    add.l t0, sp, 480
    st.l t0, 484[sp]
    add.l t0, sp, 488
    st.l t0, 492[sp]
    add.l t0, sp, 496
    st.l t0, 500[sp]
    add.l t0, sp, 504
    st.l t0, 508[sp]
    movei t1, 512
    adds.l t0, sp, t1
    st.l t0, 516[sp]
    movei t1, 520
    adds.l t0, sp, t1
    st.l t0, 524[sp]
    movei t1, 528
    adds.l t0, sp, t1
    st.l t0, 532[sp]
    movei t1, 536
    adds.l t0, sp, t1
    st.l t0, 540[sp]
    movei t1, 544
    adds.l t0, sp, t1
    st.l t0, 548[sp]
    movei t1, 552
    adds.l t0, sp, t1
    st.l t0, 556[sp]
    movei t1, 560
    adds.l t0, sp, t1
    st.l t0, 564[sp]
    movei t1, 568
    adds.l t0, sp, t1
    st.l t0, 572[sp]
    movei t1, 576
    adds.l t0, sp, t1
    st.l t0, 580[sp]
    movei t1, 584
    adds.l t0, sp, t1
    st.l t0, 588[sp]
    movei t1, 592
    adds.l t0, sp, t1
    st.l t0, 596[sp]
    movei t1, 600
    adds.l t0, sp, t1
    st.l t0, 604[sp]
    movei t1, 608
    adds.l t0, sp, t1
    st.l t0, 612[sp]
    movei t1, 616
    adds.l t0, sp, t1
    st.l t0, 620[sp]
    movei t1, 624
    adds.l t0, sp, t1
    st.l t0, 628[sp]
    movei t1, 632
    adds.l t0, sp, t1
    st.l t0, 636[sp]
    movei t1, 640
    adds.l t0, sp, t1
    st.l t0, 644[sp]
    movei t1, 648
    adds.l t0, sp, t1
    st.l t0, 652[sp]
    movei t1, 656
    adds.l t0, sp, t1
    st.l t0, 660[sp]
    movei t1, 664
    adds.l t0, sp, t1
    st.l t0, 668[sp]
    movei t1, 672
    adds.l t0, sp, t1
    st.l t0, 676[sp]
    movei t1, 680
    adds.l t0, sp, t1
    st.l t0, 684[sp]
    movei t1, 688
    adds.l t0, sp, t1
    st.l t0, 692[sp]
    movei t1, 696
    adds.l t0, sp, t1
    st.l t0, 700[sp]
    movei t1, 704
    adds.l t0, sp, t1
    st.l t0, 708[sp]
    movei t1, 712
    adds.l t0, sp, t1
    st.l t0, 716[sp]
    movei t1, 720
    adds.l t0, sp, t1
    st.l t0, 724[sp]
    movei t1, 728
    adds.l t0, sp, t1
    st.l t0, 732[sp]
    movei t1, 736
    adds.l t0, sp, t1
    st.l t0, 740[sp]
    movei t1, 744
    adds.l t0, sp, t1
    st.l t0, 748[sp]
    movei t1, 752
    adds.l t0, sp, t1
    st.l t0, 756[sp]
    movei t1, 760
    adds.l t0, sp, t1
    st.l t0, 764[sp]
    movei t1, 768
    adds.l t0, sp, t1
    st.l t0, 772[sp]
    movei t1, 776
    adds.l t0, sp, t1
    st.l t0, 780[sp]
    movei t1, 784
    adds.l t0, sp, t1
    st.l t0, 788[sp]
    movei t1, 792
    adds.l t0, sp, t1
    st.l t0, 796[sp]
    movei t1, 800
    adds.l t0, sp, t1
    st.l t0, 804[sp]
    movei t1, 808
    adds.l t0, sp, t1
    st.l t0, 812[sp]
    movei t1, 816
    adds.l t0, sp, t1
    st.l t0, 820[sp]
    movei t1, 824
    adds.l t0, sp, t1
    st.l t0, 828[sp]
    movei t1, 832
    adds.l t0, sp, t1
    st.l t0, 836[sp]
    movei t1, 840
    adds.l t0, sp, t1
    st.l t0, 844[sp]
    movei t1, 848
    adds.l t0, sp, t1
    st.l t0, 852[sp]
    movei t1, 856
    adds.l t0, sp, t1
    st.l t0, 860[sp]
    movei t1, 864
    adds.l t0, sp, t1
    st.l t0, 868[sp]
    movei t1, 872
    adds.l t0, sp, t1
    st.l t0, 876[sp]
    movei t1, 880
    adds.l t0, sp, t1
    st.l t0, 884[sp]
    movei t1, 888
    adds.l t0, sp, t1
    st.l t0, 892[sp]
    movei t1, 896
    adds.l t0, sp, t1
    st.l t0, 900[sp]
    movei t1, 904
    adds.l t0, sp, t1
    st.l t0, 908[sp]
    movei t1, 912
    adds.l t0, sp, t1
    st.l t0, 916[sp]
    movei t1, 920
    adds.l t0, sp, t1
    st.l t0, 924[sp]
    movei t1, 928
    adds.l t0, sp, t1
    st.l t0, 932[sp]
    movei t1, 936
    adds.l t0, sp, t1
    st.l t0, 940[sp]
    movei t1, 944
    adds.l t0, sp, t1
    st.l t0, 948[sp]
    movei t1, 952
    adds.l t0, sp, t1
    st.l t0, 956[sp]
    movei t1, 960
    adds.l t0, sp, t1
    st.l t0, 964[sp]
    movei t1, 968
    adds.l t0, sp, t1
    st.l t0, 972[sp]
    movei t1, 976
    adds.l t0, sp, t1
    st.l t0, 980[sp]
    movei t1, 984
    adds.l t0, sp, t1
    st.l t0, 988[sp]
    movei t1, 992
    adds.l t0, sp, t1
    st.l t0, 996[sp]
    movei t1, 1000
    adds.l t0, sp, t1
    st.l t0, 1004[sp]
    movei t1, 1008
    adds.l t0, sp, t1
    st.l t0, 1012[sp]
    movei t1, 1016
    adds.l t0, sp, t1
    st.l t0, 1020[sp]
    movei t1, 1024
    adds.l t0, sp, t1
    st.l t0, 1028[sp]
    movei t1, 1032
    adds.l t0, sp, t1
    st.l t0, 1036[sp]
    movei t1, 1040
    adds.l t0, sp, t1
    st.l t0, 1044[sp]
    movei t1, 1048
    adds.l t0, sp, t1
    st.l t0, 1052[sp]
    movei t1, 1056
    adds.l t0, sp, t1
    st.l t0, 1060[sp]
    movei t1, 1064
    adds.l t0, sp, t1
    st.l t0, 1068[sp]
    movei t1, 1072
    adds.l t0, sp, t1
    st.l t0, 1076[sp]
    movei t1, 1080
    adds.l t0, sp, t1
    st.l t0, 1084[sp]
    movei t1, 1088
    adds.l t0, sp, t1
    st.l t0, 1092[sp]
    movei t1, 1096
    adds.l t0, sp, t1
    st.l t0, 1100[sp]
    movei t1, 1104
    adds.l t0, sp, t1
    st.l t0, 1108[sp]
    movei t1, 1112
    adds.l t0, sp, t1
    st.l t0, 1116[sp]
    movei t1, 1120
    adds.l t0, sp, t1
    st.l t0, 1124[sp]
    movei t1, 1128
    adds.l t0, sp, t1
    st.l t0, 1132[sp]
    movei t1, 1136
    adds.l t0, sp, t1
    st.l t0, 1140[sp]
    movei t1, 1144
    adds.l t0, sp, t1
    st.l t0, 1148[sp]
    movei t1, 1152
    adds.l t0, sp, t1
    st.l t0, 1156[sp]
    movei t1, 1160
    adds.l t0, sp, t1
    st.l t0, 1164[sp]
    movei t1, 1168
    adds.l t0, sp, t1
    st.l t0, 1172[sp]
    movei t1, 1176
    adds.l t0, sp, t1
    st.l t0, 1180[sp]
    movei t1, 1184
    adds.l t0, sp, t1
    st.l t0, 1188[sp]
    movei t1, 1192
    adds.l t0, sp, t1
    st.l t0, 1196[sp]
    movei t1, 1200
    adds.l t0, sp, t1
    st.l t0, 1204[sp]
    movei t1, 1208
    adds.l t0, sp, t1
    st.l t0, 1212[sp]
    movei t1, 1216
    adds.l t0, sp, t1
    st.l t0, 1220[sp]
    movei t1, 1224
    adds.l t0, sp, t1
    st.l t0, 1228[sp]
    movei t1, 1232
    adds.l t0, sp, t1
    st.l t0, 1236[sp]
    movei t1, 1240
    adds.l t0, sp, t1
    st.l t0, 1244[sp]
    movei t1, 1248
    adds.l t0, sp, t1
    st.l t0, 1252[sp]
    movei t1, 1256
    adds.l t0, sp, t1
    st.l t0, 1260[sp]
    movei t1, 1264
    adds.l t0, sp, t1
    st.l t0, 1268[sp]
    movei t1, 1272
    adds.l t0, sp, t1
    st.l t0, 1276[sp]
    movei t1, 1280
    adds.l t0, sp, t1
    st.l t0, 1284[sp]
    movei t1, 1288
    adds.l t0, sp, t1
    st.l t0, 1292[sp]
    movei t1, 1296
    adds.l t0, sp, t1
    st.l t0, 1300[sp]
    movei t1, 1304
    adds.l t0, sp, t1
    st.l t0, 1308[sp]
    movei t1, 1312
    adds.l t0, sp, t1
    st.l t0, 1316[sp]
    movei t1, 1320
    adds.l t0, sp, t1
    st.l t0, 1324[sp]
    movei t1, 1328
    adds.l t0, sp, t1
    st.l t0, 1332[sp]
    movei t1, 1336
    adds.l t0, sp, t1
    st.l t0, 1340[sp]
    movei t1, 1344
    adds.l t0, sp, t1
    st.l t0, 1348[sp]
    movei t1, 1352
    adds.l t0, sp, t1
    st.l t0, 1356[sp]
    movei t1, 1360
    adds.l t0, sp, t1
    st.l t0, 1364[sp]
    movei t1, 1368
    adds.l t0, sp, t1
    st.l t0, 1372[sp]
    movei t1, 1376
    adds.l t0, sp, t1
    st.l t0, 1380[sp]
    movei t1, 1384
    adds.l t0, sp, t1
    st.l t0, 1388[sp]
    movei t1, 1392
    adds.l t0, sp, t1
    st.l t0, 1396[sp]
    movei t1, 1400
    adds.l t0, sp, t1
    st.l t0, 1404[sp]
    movei t1, 1408
    adds.l t0, sp, t1
    st.l t0, 1412[sp]
    movei t1, 1416
    adds.l t0, sp, t1
    st.l t0, 1420[sp]
    movei t1, 1424
    adds.l t0, sp, t1
    st.l t0, 1428[sp]
    movei t1, 1432
    adds.l t0, sp, t1
    st.l t0, 1436[sp]
    movei t1, 1440
    adds.l t0, sp, t1
    st.l t0, 1444[sp]
    movei t1, 1448
    adds.l t0, sp, t1
    st.l t0, 1452[sp]
    movei t1, 1456
    adds.l t0, sp, t1
    st.l t0, 1460[sp]
    movei t1, 1464
    adds.l t0, sp, t1
    st.l t0, 1468[sp]
    movei t1, 1472
    adds.l t0, sp, t1
    st.l t0, 1476[sp]
    movei t1, 1480
    adds.l t0, sp, t1
    st.l t0, 1484[sp]
    movei t1, 1488
    adds.l t0, sp, t1
    st.l t0, 1492[sp]
    movei t1, 1496
    adds.l t0, sp, t1
    st.l t0, 1500[sp]
    movei t1, 1504
    adds.l t0, sp, t1
    st.l t0, 1508[sp]
    movei t1, 1512
    adds.l t0, sp, t1
    st.l t0, 1516[sp]
    movei t1, 1520
    adds.l t0, sp, t1
    st.l t0, 1524[sp]
    movei t1, 1528
    adds.l t0, sp, t1
    st.l t0, 1532[sp]
    movei t1, 1536
    adds.l t0, sp, t1
    st.l t0, 1540[sp]
    movei t1, 1544
    adds.l t0, sp, t1
    st.l t0, 1548[sp]
    movei t1, 1552
    adds.l t0, sp, t1
    st.l t0, 1556[sp]
    movei t1, 1560
    adds.l t0, sp, t1
    st.l t0, 1564[sp]
    movei t1, 1568
    adds.l t0, sp, t1
    st.l t0, 1572[sp]
    movei t1, 1576
    adds.l t0, sp, t1
    st.l t0, 1580[sp]
    movei t1, 1584
    adds.l t0, sp, t1
    st.l t0, 1588[sp]
    movei t1, 1592
    adds.l t0, sp, t1
    st.l t0, 1596[sp]
    movei t1, 1600
    adds.l t0, sp, t1
    st.l t0, 1604[sp]
    movei t1, 1608
    adds.l t0, sp, t1
    st.l t0, 1612[sp]
    movei t1, 1616
    adds.l t0, sp, t1
    st.l t0, 1620[sp]
    movei t1, 1624
    adds.l t0, sp, t1
    st.l t0, 1628[sp]
    movei t1, 1632
    adds.l t0, sp, t1
    st.l t0, 1636[sp]
    movei t1, 1640
    adds.l t0, sp, t1
    st.l t0, 1644[sp]
    movei t1, 1648
    adds.l t0, sp, t1
    st.l t0, 1652[sp]
    movei t1, 1656
    adds.l t0, sp, t1
    st.l t0, 1660[sp]
    movei t1, 1664
    adds.l t0, sp, t1
    st.l t0, 1668[sp]
    movei t1, 1672
    adds.l t0, sp, t1
    st.l t0, 1676[sp]
    movei t1, 1680
    adds.l t0, sp, t1
    st.l t0, 1684[sp]
    movei t1, 1688
    adds.l t0, sp, t1
    st.l t0, 1692[sp]
    movei t1, 1696
    adds.l t0, sp, t1
    st.l t0, 1700[sp]
    movei t1, 1704
    adds.l t0, sp, t1
    st.l t0, 1708[sp]
    movei t1, 1712
    adds.l t0, sp, t1
    st.l t0, 1716[sp]
    movei t1, 1720
    adds.l t0, sp, t1
    st.l t0, 1724[sp]
    movei t1, 1728
    adds.l t0, sp, t1
    st.l t0, 1732[sp]
    movei t1, 1736
    adds.l t0, sp, t1
    st.l t0, 1740[sp]
    movei t1, 1744
    adds.l t0, sp, t1
    st.l t0, 1748[sp]
    movei t1, 1752
    adds.l t0, sp, t1
    st.l t0, 1756[sp]
    movei t1, 1760
    adds.l t0, sp, t1
    st.l t0, 1764[sp]
    movei t1, 1768
    adds.l t0, sp, t1
    st.l t0, 1772[sp]
    movei t1, 1776
    adds.l t0, sp, t1
    st.l t0, 1780[sp]
    movei t1, 1784
    adds.l t0, sp, t1
    st.l t0, 1788[sp]
    movei t1, 1792
    adds.l t0, sp, t1
    st.l t0, 1796[sp]
    movei t1, 1800
    adds.l t0, sp, t1
    st.l t0, 1804[sp]
    movei t1, 1808
    adds.l t0, sp, t1
    st.l t0, 1812[sp]
    movei t1, 1816
    adds.l t0, sp, t1
    st.l t0, 1820[sp]
    movei t1, 1824
    adds.l t0, sp, t1
    st.l t0, 1828[sp]
    movei t1, 1832
    adds.l t0, sp, t1
    st.l t0, 1836[sp]
    movei t1, 1840
    adds.l t0, sp, t1
    st.l t0, 1844[sp]
    movei t1, 1848
    adds.l t0, sp, t1
    st.l t0, 1852[sp]
    movei t1, 1856
    adds.l t0, sp, t1
    st.l t0, 1860[sp]
    movei t1, 1864
    adds.l t0, sp, t1
    st.l t0, 1868[sp]
    movei t1, 1872
    adds.l t0, sp, t1
    st.l t0, 1876[sp]
    movei t1, 1880
    adds.l t0, sp, t1
    st.l t0, 1884[sp]
    movei t1, 1888
    adds.l t0, sp, t1
    st.l t0, 1892[sp]
    movei t1, 1896
    adds.l t0, sp, t1
    st.l t0, 1900[sp]
    movei t1, 1904
    adds.l t0, sp, t1
    st.l t0, 1908[sp]
    movei t1, 1912
    adds.l t0, sp, t1
    st.l t0, 1916[sp]
    movei t1, 1920
    adds.l t0, sp, t1
    st.l t0, 1924[sp]
    movei t1, 1928
    adds.l t0, sp, t1
    st.l t0, 1932[sp]
    movei t1, 1936
    adds.l t0, sp, t1
    st.l t0, 1940[sp]
    movei t1, 1944
    adds.l t0, sp, t1
    st.l t0, 1948[sp]
    movei t1, 1952
    adds.l t0, sp, t1
    st.l t0, 1956[sp]
    movei t1, 1960
    adds.l t0, sp, t1
    st.l t0, 1964[sp]
    movei t1, 1968
    adds.l t0, sp, t1
    st.l t0, 1972[sp]
    movei t1, 1976
    adds.l t0, sp, t1
    st.l t0, 1980[sp]
    movei t1, 1984
    adds.l t0, sp, t1
    st.l t0, 1988[sp]
    movei t1, 1992
    adds.l t0, sp, t1
    st.l t0, 1996[sp]
    movei t1, 2000
    adds.l t0, sp, t1
    st.l t0, 2004[sp]
    movei t1, 2008
    adds.l t0, sp, t1
    st.l t0, 2012[sp]
    movei t1, 2016
    adds.l t0, sp, t1
    st.l t0, 2020[sp]
    movei t1, 2024
    adds.l t0, sp, t1
    st.l t0, 2028[sp]
    movei t1, 2032
    adds.l t0, sp, t1
    st.l t0, 2036[sp]
    movei t1, 2040
    adds.l t0, sp, t1
    st.l t0, 2044[sp]
    movei t1, 2048
    adds.l t0, sp, t1
    st.l t0, 2052[sp]
    movei t1, 2056
    adds.l t0, sp, t1
    st.l t0, 2060[sp]
    movei t1, 2064
    adds.l t0, sp, t1
    st.l t0, 2068[sp]
    movei t1, 2072
    adds.l t0, sp, t1
    st.l t0, 2076[sp]
    movei t1, 2080
    adds.l t0, sp, t1
    st.l t0, 2084[sp]
    movei t1, 2088
    adds.l t0, sp, t1
    st.l t0, 2092[sp]
    movei t1, 2096
    adds.l t0, sp, t1
    st.l t0, 2100[sp]
    movei t1, 2104
    adds.l t0, sp, t1
    st.l t0, 2108[sp]
    movei t1, 2112
    adds.l t0, sp, t1
    st.l t0, 2116[sp]
    movei t1, 2120
    adds.l t0, sp, t1
    st.l t0, 2124[sp]
    movei t1, 2128
    adds.l t0, sp, t1
    st.l t0, 2132[sp]
    movei t1, 2136
    adds.l t0, sp, t1
    st.l t0, 2140[sp]
    movei t1, 2144
    adds.l t0, sp, t1
    st.l t0, 2148[sp]
    movei t1, 2152
    adds.l t0, sp, t1
    st.l t0, 2156[sp]
    movei t1, 2160
    adds.l t0, sp, t1
    st.l t0, 2164[sp]
    movei t1, 2168
    adds.l t0, sp, t1
    st.l t0, 2172[sp]
    movei t1, 2176
    adds.l t0, sp, t1
    st.l t0, 2180[sp]
    movei t1, 2184
    adds.l t0, sp, t1
    st.l t0, 2188[sp]
    movei t1, 2192
    adds.l t0, sp, t1
    st.l t0, 2196[sp]
    movei t1, 2200
    adds.l t0, sp, t1
    st.l t0, 2204[sp]
    movei t1, 2208
    adds.l t0, sp, t1
    st.l t0, 2212[sp]
    movei t1, 2216
    adds.l t0, sp, t1
    st.l t0, 2220[sp]
    movei t1, 2224
    adds.l t0, sp, t1
    st.l t0, 2228[sp]
    movei t1, 2232
    adds.l t0, sp, t1
    st.l t0, 2236[sp]
    movei t1, 2240
    adds.l t0, sp, t1
    st.l t0, 2244[sp]
    movei t1, 2248
    adds.l t0, sp, t1
    st.l t0, 2252[sp]
    movei t1, 2256
    adds.l t0, sp, t1
    st.l t0, 2260[sp]
    movei t1, 2264
    adds.l t0, sp, t1
    st.l t0, 2268[sp]
    movei t1, 2272
    adds.l t0, sp, t1
    st.l t0, 2276[sp]
    movei t1, 2280
    adds.l t0, sp, t1
    st.l t0, 2284[sp]
    movei t1, 2288
    adds.l t0, sp, t1
    st.l t0, 2292[sp]
    movei t1, 2296
    adds.l t0, sp, t1
    st.l t0, 2300[sp]
    movei t1, 2304
    adds.l t0, sp, t1
    st.l t0, 2308[sp]
    movei t1, 2312
    adds.l t0, sp, t1
    st.l t0, 2316[sp]
    movei t1, 2320
    adds.l t0, sp, t1
    st.l t0, 2324[sp]
    movei t1, 2328
    adds.l t0, sp, t1
    st.l t0, 2332[sp]
    movei t1, 2336
    adds.l t0, sp, t1
    st.l t0, 2340[sp]
    movei t1, 2344
    adds.l t0, sp, t1
    st.l t0, 2348[sp]
    movei t1, 2352
    adds.l t0, sp, t1
    st.l t0, 2356[sp]
    movei t1, 2360
    adds.l t0, sp, t1
    st.l t0, 2364[sp]
    movei t1, 2368
    adds.l t0, sp, t1
    st.l t0, 2372[sp]
    movei t1, 2376
    adds.l t0, sp, t1
    st.l t0, 2380[sp]
    movei t1, 2384
    adds.l t0, sp, t1
    st.l t0, 2388[sp]
    movei t1, 2392
    adds.l t0, sp, t1
    st.l t0, 2396[sp]
    movei t1, 2400
    adds.l t0, sp, t1
    st.l t0, 2404[sp]
    movei t1, 2408
    adds.l t0, sp, t1
    st.l t0, 2412[sp]
    movei t1, 2416
    adds.l t0, sp, t1
    st.l t0, 2420[sp]
    movei t1, 2424
    adds.l t0, sp, t1
    st.l t0, 2428[sp]
    movei t1, 2432
    adds.l t0, sp, t1
    st.l t0, 2436[sp]
    movei t1, 2440
    adds.l t0, sp, t1
    st.l t0, 2444[sp]
    movei t1, 2448
    adds.l t0, sp, t1
    st.l t0, 2452[sp]
    movei t1, 2456
    adds.l t0, sp, t1
    st.l t0, 2460[sp]
    movei t1, 2464
    adds.l t0, sp, t1
    st.l t0, 2468[sp]
    movei t1, 2472
    adds.l t0, sp, t1
    st.l t0, 2476[sp]
    movei t1, 2480
    adds.l t0, sp, t1
    st.l t0, 2484[sp]
    movei t1, 2488
    adds.l t0, sp, t1
    st.l t0, 2492[sp]
    movei t1, 2496
    adds.l t0, sp, t1
    st.l t0, 2500[sp]
    movei t1, 2504
    adds.l t0, sp, t1
    st.l t0, 2508[sp]
    movei t1, 2512
    adds.l t0, sp, t1
    st.l t0, 2516[sp]
    movei t1, 2520
    adds.l t0, sp, t1
    st.l t0, 2524[sp]
    movei t1, 2528
    adds.l t0, sp, t1
    st.l t0, 2532[sp]
    movei t1, 2536
    adds.l t0, sp, t1
    st.l t0, 2540[sp]
    movei t1, 2544
    adds.l t0, sp, t1
    st.l t0, 2548[sp]
    movei t1, 2552
    adds.l t0, sp, t1
    st.l t0, 2556[sp]
    movei t1, 2560
    adds.l t0, sp, t1
    st.l t0, 2564[sp]
    movei t1, 2568
    adds.l t0, sp, t1
    st.l t0, 2572[sp]
    movei t1, 2576
    adds.l t0, sp, t1
    st.l t0, 2580[sp]
    movei t1, 2584
    adds.l t0, sp, t1
    st.l t0, 2588[sp]
    movei t1, 2592
    adds.l t0, sp, t1
    st.l t0, 2596[sp]
    movei t1, 2600
    adds.l t0, sp, t1
    st.l t0, 2604[sp]
    movei t1, 2608
    adds.l t0, sp, t1
    st.l t0, 2612[sp]
    movei t1, 2616
    adds.l t0, sp, t1
    st.l t0, 2620[sp]
    movei t1, 2624
    adds.l t0, sp, t1
    st.l t0, 2628[sp]
    movei t1, 2632
    adds.l t0, sp, t1
    st.l t0, 2636[sp]
    movei t1, 2640
    adds.l t0, sp, t1
    st.l t0, 2644[sp]
    movei t1, 2648
    adds.l t0, sp, t1
    st.l t0, 2652[sp]
    movei t1, 2656
    adds.l t0, sp, t1
    st.l t0, 2660[sp]
    movei t1, 2664
    adds.l t0, sp, t1
    st.l t0, 2668[sp]
    movei t1, 2672
    adds.l t0, sp, t1
    st.l t0, 2676[sp]
    movei t1, 2680
    adds.l t0, sp, t1
    st.l t0, 2684[sp]
    movei t1, 2688
    adds.l t0, sp, t1
    st.l t0, 2692[sp]
    movei t1, 2696
    adds.l t0, sp, t1
    st.l t0, 2700[sp]
    movei t1, 2704
    adds.l t0, sp, t1
    st.l t0, 2708[sp]
    movei t1, 2712
    adds.l t0, sp, t1
    st.l t0, 2716[sp]
    movei t1, 2720
    adds.l t0, sp, t1
    st.l t0, 2724[sp]
    movei t1, 2728
    adds.l t0, sp, t1
    st.l t0, 2732[sp]
    movei t1, 2736
    adds.l t0, sp, t1
    st.l t0, 2740[sp]
    movei t1, 2744
    adds.l t0, sp, t1
    st.l t0, 2748[sp]
    movei t1, 2752
    adds.l t0, sp, t1
    st.l t0, 2756[sp]
    movei t1, 2760
    adds.l t0, sp, t1
    st.l t0, 2764[sp]
    movei t1, 2768
    adds.l t0, sp, t1
    st.l t0, 2772[sp]
    movei t1, 2776
    adds.l t0, sp, t1
    st.l t0, 2780[sp]
    movei t1, 2784
    adds.l t0, sp, t1
    st.l t0, 2788[sp]
    movei t1, 2792
    adds.l t0, sp, t1
    st.l t0, 2796[sp]
    movei t1, 2800
    adds.l t0, sp, t1
    st.l t0, 2804[sp]
    movei t1, 2808
    adds.l t0, sp, t1
    st.l t0, 2812[sp]
    movei t1, 2816
    adds.l t0, sp, t1
    st.l t0, 2820[sp]
    movei t1, 2824
    adds.l t0, sp, t1
    st.l t0, 2828[sp]
    movei t1, 2832
    adds.l t0, sp, t1
    st.l t0, 2836[sp]
    movei t1, 2840
    adds.l t0, sp, t1
    st.l t0, 2844[sp]
    movei t1, 2848
    adds.l t0, sp, t1
    st.l t0, 2852[sp]
    movei t1, 2856
    adds.l t0, sp, t1
    st.l t0, 2860[sp]
    movei t1, 2864
    adds.l t0, sp, t1
    st.l t0, 2868[sp]
    movei t1, 2872
    adds.l t0, sp, t1
    st.l t0, 2876[sp]
    movei t1, 2880
    adds.l t0, sp, t1
    st.l t0, 2884[sp]
    movei t1, 2888
    adds.l t0, sp, t1
    st.l t0, 2892[sp]
    movei t1, 2896
    adds.l t0, sp, t1
    st.l t0, 2900[sp]
    movei t1, 2904
    adds.l t0, sp, t1
    st.l t0, 2908[sp]
    movei t1, 2912
    adds.l t0, sp, t1
    st.l t0, 2916[sp]
    movei t1, 2920
    adds.l t0, sp, t1
    st.l t0, 2924[sp]
    movei t1, 2928
    adds.l t0, sp, t1
    st.l t0, 2932[sp]
    movei t1, 2936
    adds.l t0, sp, t1
    st.l t0, 2940[sp]
    movei t1, 2944
    adds.l t0, sp, t1
    st.l t0, 2948[sp]
    movei t1, 2952
    adds.l t0, sp, t1
    st.l t0, 2956[sp]
    movei t1, 2960
    adds.l t0, sp, t1
    st.l t0, 2964[sp]
    movei t1, 2968
    adds.l t0, sp, t1
    st.l t0, 2972[sp]
    movei t1, 2976
    adds.l t0, sp, t1
    st.l t0, 2980[sp]
    movei t1, 2984
    adds.l t0, sp, t1
    st.l t0, 2988[sp]
    movei t1, 2992
    adds.l t0, sp, t1
    st.l t0, 2996[sp]
    movei t1, 3000
    adds.l t0, sp, t1
    st.l t0, 3004[sp]
    movei t1, 3008
    adds.l t0, sp, t1
    st.l t0, 3012[sp]
    movei t1, 3016
    adds.l t0, sp, t1
    st.l t0, 3020[sp]
    movei t1, 3024
    adds.l t0, sp, t1
    st.l t0, 3028[sp]
    movei t1, 3032
    adds.l t0, sp, t1
    st.l t0, 3036[sp]
    movei t1, 3040
    adds.l t0, sp, t1
    st.l t0, 3044[sp]
    movei t1, 3048
    adds.l t0, sp, t1
    st.l t0, 3052[sp]
    movei t1, 3056
    adds.l t0, sp, t1
    st.l t0, 3060[sp]
    movei t1, 3064
    adds.l t0, sp, t1
    st.l t0, 3068[sp]
    movei t1, 3072
    adds.l t0, sp, t1
    st.l t0, 3076[sp]
    movei t1, 3080
    adds.l t0, sp, t1
    st.l t0, 3084[sp]
    movei t1, 3088
    adds.l t0, sp, t1
    st.l t0, 3092[sp]
    movei t1, 3096
    adds.l t0, sp, t1
    st.l t0, 3100[sp]
    movei t1, 3104
    adds.l t0, sp, t1
    st.l t0, 3108[sp]
    st.l t6, 96[sp]
    st.l t7, 100[sp]
    st.l zero, 112[sp]
.L15:
    ldu.l t6, 0[s1]
    ldu.l t7, 0[t8]
    bgeu t6, t7, .L899
    bra .L16
.L899:
    bra .L898
.L16:
    st.l zero, 0[s2]
.L17:
    ldu.l t6, 0[s2]
    ldu.l t7, 0[s0]
    bgeu t6, t7, .L900
    bra .L18
.L900:
    bra .L897
.L18:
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
    ldu.l t6, 0[t0]
    movei t1, 3
    blt t6, t1, .L901
    bra .L19
.L901:
    bra .L24
.L19:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L902
    bra .L20
.L902:
    bra .L24
.L20:
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L903
    bra .L21
.L903:
    bra .L24
.L21:
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    st.l t6, 0[s3]
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    st.l t6, 0[s4]
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s4]
    bge t6, t7, .L904
    bra .L22
.L904:
    bra .L24
.L22:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -3
    st.l t7, 0[t0]
    ldu.l t6, 0[s3]
    ldu.l t7, 0[s4]
    subs.l t2, t6, t7
    st.l t2, 3128[sp]
    st.l t2, 0[s5]
    ldu.l t6, 0[s3]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3132[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3132[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t6, 0[s4]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3136[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t6, 0[s5]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3140[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L24:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 3
    blt t6, t1, .L905
    bra .L25
.L905:
    bra .L30
.L25:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L906
    bra .L26
.L906:
    bra .L30
.L26:
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L907
    bra .L27
.L907:
    bra .L30
.L27:
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    st.l t6, 0[s6]
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    st.l t6, 0[s7]
    ldu.l t6, 0[s6]
    ldu.l t7, 0[s7]
    bge t6, t7, .L908
    bra .L28
.L908:
    bra .L30
.L28:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -3
    st.l t7, 0[t0]
    ldu.l t6, 0[s6]
    ldu.l t7, 0[s7]
    subs.l t2, t6, t7
    st.l t2, 3152[sp]
    st.l t2, 0[s8]
    ldu.l t6, 0[s6]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3156[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3156[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t6, 0[s7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3160[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t6, 0[s8]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3164[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L30:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 3
    blt t6, t1, .L909
    bra .L31
.L909:
    bra .L36
.L31:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L910
    bra .L32
.L910:
    bra .L36
.L32:
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L911
    bra .L33
.L911:
    bra .L36
.L33:
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    st.l t6, 0[s9]
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    st.l t6, 0[s10]
    ldu.l t6, 0[s9]
    ldu.l t7, 0[s10]
    bge t6, t7, .L912
    bra .L34
.L912:
    bra .L36
.L34:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -3
    st.l t7, 0[t0]
    ldu.l t6, 0[s9]
    ldu.l t7, 0[s10]
    subs.l t2, t6, t7
    st.l t2, 3176[sp]
    ldu.l t1, 156[sp]
    st.l t2, 0[t1]
    ldu.l t6, 0[s9]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3180[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3180[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t6, 0[s10]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3184[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 156[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3188[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L36:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 3
    blt t6, t1, .L913
    bra .L37
.L913:
    bra .L42
.L37:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L914
    bra .L38
.L914:
    bra .L42
.L38:
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L915
    bra .L39
.L915:
    bra .L42
.L39:
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 164[sp]
    st.l t6, 0[t1]
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 172[sp]
    st.l t6, 0[t1]
    ldu.l t0, 164[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 172[sp]
    ldu.l t7, 0[t0]
    bge t6, t7, .L916
    bra .L40
.L916:
    bra .L42
.L40:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -3
    st.l t7, 0[t0]
    ldu.l t0, 164[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 172[sp]
    ldu.l t7, 0[t0]
    subs.l t2, t6, t7
    st.l t2, 3200[sp]
    ldu.l t1, 180[sp]
    st.l t2, 0[t1]
    ldu.l t0, 164[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3204[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3204[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 172[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3208[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 180[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3212[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L42:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 3
    blt t6, t1, .L917
    bra .L43
.L917:
    bra .L48
.L43:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L918
    bra .L44
.L918:
    bra .L48
.L44:
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L919
    bra .L45
.L919:
    bra .L48
.L45:
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 188[sp]
    st.l t6, 0[t1]
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 196[sp]
    st.l t6, 0[t1]
    ldu.l t0, 188[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 196[sp]
    ldu.l t7, 0[t0]
    bge t6, t7, .L920
    bra .L46
.L920:
    bra .L48
.L46:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -3
    st.l t7, 0[t0]
    ldu.l t0, 188[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 196[sp]
    ldu.l t7, 0[t0]
    subs.l t2, t6, t7
    st.l t2, 3224[sp]
    ldu.l t1, 204[sp]
    st.l t2, 0[t1]
    ldu.l t0, 188[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3228[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3228[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 196[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3232[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 204[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3236[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L48:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 3
    blt t6, t1, .L921
    bra .L49
.L921:
    bra .L54
.L49:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L922
    bra .L50
.L922:
    bra .L54
.L50:
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P1_marking_member_0 -> t0
    movei t0, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L923
    bra .L51
.L923:
    bra .L54
.L51:
    # P1_marking_member_0 + 8 -> t0
    movei t0, (P1_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 212[sp]
    st.l t6, 0[t1]
    # P1_marking_member_0 + 4 -> t0
    movei t0, (P1_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 220[sp]
    st.l t6, 0[t1]
    ldu.l t0, 212[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 220[sp]
    ldu.l t7, 0[t0]
    bge t6, t7, .L924
    bra .L52
.L924:
    bra .L54
.L52:
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -3
    st.l t7, 0[t0]
    ldu.l t0, 212[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 220[sp]
    ldu.l t7, 0[t0]
    subs.l t2, t6, t7
    st.l t2, 3248[sp]
    ldu.l t1, 228[sp]
    st.l t2, 0[t1]
    ldu.l t0, 212[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3252[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3252[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 220[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3256[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 228[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3260[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L54:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L925
    bra .L55
.L925:
    bra .L61
.L55:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L926
    bra .L56
.L926:
    bra .L61
.L56:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L927
    bra .L57
.L927:
    bra .L61
.L57:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L928
    bra .L58
.L928:
    bra .L61
.L58:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 236[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 244[sp]
    st.l t6, 0[t1]
    ldu.l t0, 244[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 236[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L929
    bra .L59
.L929:
    bra .L61
.L59:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 236[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 244[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3276[sp]
    ldu.l t1, 252[sp]
    st.l t2, 0[t1]
    ldu.l t0, 236[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3280[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3280[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 244[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3284[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 252[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3288[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L61:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L930
    bra .L62
.L930:
    bra .L68
.L62:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L931
    bra .L63
.L931:
    bra .L68
.L63:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L932
    bra .L64
.L932:
    bra .L68
.L64:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L933
    bra .L65
.L933:
    bra .L68
.L65:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 260[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 268[sp]
    st.l t6, 0[t1]
    ldu.l t0, 268[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 260[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L934
    bra .L66
.L934:
    bra .L68
.L66:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 260[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 268[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3304[sp]
    ldu.l t1, 276[sp]
    st.l t2, 0[t1]
    ldu.l t0, 260[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3308[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3308[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 268[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3312[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 276[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3316[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L68:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L935
    bra .L69
.L935:
    bra .L75
.L69:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L936
    bra .L70
.L936:
    bra .L75
.L70:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L937
    bra .L71
.L937:
    bra .L75
.L71:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L938
    bra .L72
.L938:
    bra .L75
.L72:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 284[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 292[sp]
    st.l t6, 0[t1]
    ldu.l t0, 292[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 284[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L939
    bra .L73
.L939:
    bra .L75
.L73:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 284[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 292[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3332[sp]
    ldu.l t1, 300[sp]
    st.l t2, 0[t1]
    ldu.l t0, 284[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3336[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3336[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 292[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3340[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 300[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3344[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L75:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L940
    bra .L76
.L940:
    bra .L82
.L76:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L941
    bra .L77
.L941:
    bra .L82
.L77:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L942
    bra .L78
.L942:
    bra .L82
.L78:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L943
    bra .L79
.L943:
    bra .L82
.L79:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 308[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 316[sp]
    st.l t6, 0[t1]
    ldu.l t0, 316[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 308[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L944
    bra .L80
.L944:
    bra .L82
.L80:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 308[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 316[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3360[sp]
    ldu.l t1, 324[sp]
    st.l t2, 0[t1]
    ldu.l t0, 308[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3364[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3364[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 316[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3368[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 324[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3372[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L82:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L945
    bra .L83
.L945:
    bra .L89
.L83:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L946
    bra .L84
.L946:
    bra .L89
.L84:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L947
    bra .L85
.L947:
    bra .L89
.L85:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L948
    bra .L86
.L948:
    bra .L89
.L86:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 332[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 340[sp]
    st.l t6, 0[t1]
    ldu.l t0, 340[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 332[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L949
    bra .L87
.L949:
    bra .L89
.L87:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 332[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 340[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3388[sp]
    ldu.l t1, 348[sp]
    st.l t2, 0[t1]
    ldu.l t0, 332[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3392[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3392[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 340[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3396[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 348[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3400[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L89:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L950
    bra .L90
.L950:
    bra .L96
.L90:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L951
    bra .L91
.L951:
    bra .L96
.L91:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L952
    bra .L92
.L952:
    bra .L96
.L92:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L953
    bra .L93
.L953:
    bra .L96
.L93:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 356[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 364[sp]
    st.l t6, 0[t1]
    ldu.l t0, 364[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 356[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L954
    bra .L94
.L954:
    bra .L96
.L94:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 356[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 364[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3416[sp]
    ldu.l t1, 372[sp]
    st.l t2, 0[t1]
    ldu.l t0, 356[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3420[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3420[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 364[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3424[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 372[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3428[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L96:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L955
    bra .L97
.L955:
    bra .L103
.L97:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L956
    bra .L98
.L956:
    bra .L103
.L98:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L957
    bra .L99
.L957:
    bra .L103
.L99:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L958
    bra .L100
.L958:
    bra .L103
.L100:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 380[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 388[sp]
    st.l t6, 0[t1]
    ldu.l t0, 388[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 380[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L959
    bra .L101
.L959:
    bra .L103
.L101:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 380[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 388[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3444[sp]
    ldu.l t1, 396[sp]
    st.l t2, 0[t1]
    ldu.l t0, 380[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3448[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3448[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 388[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3452[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 396[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3456[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L103:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L960
    bra .L104
.L960:
    bra .L110
.L104:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L961
    bra .L105
.L961:
    bra .L110
.L105:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L962
    bra .L106
.L962:
    bra .L110
.L106:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L963
    bra .L107
.L963:
    bra .L110
.L107:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 404[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 412[sp]
    st.l t6, 0[t1]
    ldu.l t0, 412[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 404[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L964
    bra .L108
.L964:
    bra .L110
.L108:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 404[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 412[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3472[sp]
    ldu.l t1, 420[sp]
    st.l t2, 0[t1]
    ldu.l t0, 404[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3476[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3476[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 412[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3480[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 420[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3484[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L110:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L965
    bra .L111
.L965:
    bra .L117
.L111:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L966
    bra .L112
.L966:
    bra .L117
.L112:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L967
    bra .L113
.L967:
    bra .L117
.L113:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L968
    bra .L114
.L968:
    bra .L117
.L114:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 428[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 436[sp]
    st.l t6, 0[t1]
    ldu.l t0, 436[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 428[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L969
    bra .L115
.L969:
    bra .L117
.L115:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 428[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 436[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3500[sp]
    ldu.l t1, 444[sp]
    st.l t2, 0[t1]
    ldu.l t0, 428[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3504[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3504[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 436[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3508[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 444[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3512[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L117:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L970
    bra .L118
.L970:
    bra .L124
.L118:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L971
    bra .L119
.L971:
    bra .L124
.L119:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L972
    bra .L120
.L972:
    bra .L124
.L120:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L973
    bra .L121
.L973:
    bra .L124
.L121:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 452[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 460[sp]
    st.l t6, 0[t1]
    ldu.l t0, 460[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 452[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L974
    bra .L122
.L974:
    bra .L124
.L122:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 452[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 460[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3528[sp]
    ldu.l t1, 468[sp]
    st.l t2, 0[t1]
    ldu.l t0, 452[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3532[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3532[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 460[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3536[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 468[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3540[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L124:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L975
    bra .L125
.L975:
    bra .L131
.L125:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L976
    bra .L126
.L976:
    bra .L131
.L126:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L977
    bra .L127
.L977:
    bra .L131
.L127:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L978
    bra .L128
.L978:
    bra .L131
.L128:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 476[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 484[sp]
    st.l t6, 0[t1]
    ldu.l t0, 484[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 476[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L979
    bra .L129
.L979:
    bra .L131
.L129:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 476[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 484[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3556[sp]
    ldu.l t1, 492[sp]
    st.l t2, 0[t1]
    ldu.l t0, 476[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3560[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3560[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 484[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3564[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 492[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3568[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L131:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L980
    bra .L132
.L980:
    bra .L138
.L132:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L981
    bra .L133
.L981:
    bra .L138
.L133:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L982
    bra .L134
.L982:
    bra .L138
.L134:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L983
    bra .L135
.L983:
    bra .L138
.L135:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 500[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 508[sp]
    st.l t6, 0[t1]
    ldu.l t0, 508[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 500[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L984
    bra .L136
.L984:
    bra .L138
.L136:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 500[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 508[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3584[sp]
    ldu.l t1, 516[sp]
    st.l t2, 0[t1]
    ldu.l t0, 500[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3588[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3588[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 508[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3592[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 516[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3596[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L138:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L985
    bra .L139
.L985:
    bra .L145
.L139:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L986
    bra .L140
.L986:
    bra .L145
.L140:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L987
    bra .L141
.L987:
    bra .L145
.L141:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L988
    bra .L142
.L988:
    bra .L145
.L142:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 524[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 532[sp]
    st.l t6, 0[t1]
    ldu.l t0, 532[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 524[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L989
    bra .L143
.L989:
    bra .L145
.L143:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 524[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 532[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3612[sp]
    ldu.l t1, 540[sp]
    st.l t2, 0[t1]
    ldu.l t0, 524[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3616[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3616[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 532[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3620[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 540[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3624[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L145:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L990
    bra .L146
.L990:
    bra .L152
.L146:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L991
    bra .L147
.L991:
    bra .L152
.L147:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L992
    bra .L148
.L992:
    bra .L152
.L148:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L993
    bra .L149
.L993:
    bra .L152
.L149:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 548[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 556[sp]
    st.l t6, 0[t1]
    ldu.l t0, 556[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 548[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L994
    bra .L150
.L994:
    bra .L152
.L150:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 548[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 556[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3640[sp]
    ldu.l t1, 564[sp]
    st.l t2, 0[t1]
    ldu.l t0, 548[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3644[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3644[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 556[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3648[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 564[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3652[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L152:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L995
    bra .L153
.L995:
    bra .L159
.L153:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L996
    bra .L154
.L996:
    bra .L159
.L154:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L997
    bra .L155
.L997:
    bra .L159
.L155:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L998
    bra .L156
.L998:
    bra .L159
.L156:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 572[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 580[sp]
    st.l t6, 0[t1]
    ldu.l t0, 580[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 572[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L999
    bra .L157
.L999:
    bra .L159
.L157:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 572[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 580[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3668[sp]
    ldu.l t1, 588[sp]
    st.l t2, 0[t1]
    ldu.l t0, 572[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3672[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3672[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 580[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3676[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 588[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3680[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L159:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1000
    bra .L160
.L1000:
    bra .L166
.L160:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1001
    bra .L161
.L1001:
    bra .L166
.L161:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1002
    bra .L162
.L1002:
    bra .L166
.L162:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1003
    bra .L163
.L1003:
    bra .L166
.L163:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 596[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 604[sp]
    st.l t6, 0[t1]
    ldu.l t0, 604[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 596[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1004
    bra .L164
.L1004:
    bra .L166
.L164:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 596[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 604[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3696[sp]
    ldu.l t1, 612[sp]
    st.l t2, 0[t1]
    ldu.l t0, 596[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3700[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3700[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 604[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3704[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 612[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3708[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L166:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1005
    bra .L167
.L1005:
    bra .L173
.L167:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1006
    bra .L168
.L1006:
    bra .L173
.L168:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1007
    bra .L169
.L1007:
    bra .L173
.L169:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1008
    bra .L170
.L1008:
    bra .L173
.L170:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 620[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 628[sp]
    st.l t6, 0[t1]
    ldu.l t0, 628[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 620[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1009
    bra .L171
.L1009:
    bra .L173
.L171:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 620[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 628[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3724[sp]
    ldu.l t1, 636[sp]
    st.l t2, 0[t1]
    ldu.l t0, 620[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3728[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3728[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 628[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3732[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 636[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3736[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L173:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1010
    bra .L174
.L1010:
    bra .L180
.L174:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1011
    bra .L175
.L1011:
    bra .L180
.L175:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1012
    bra .L176
.L1012:
    bra .L180
.L176:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1013
    bra .L177
.L1013:
    bra .L180
.L177:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 644[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 652[sp]
    st.l t6, 0[t1]
    ldu.l t0, 652[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 644[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1014
    bra .L178
.L1014:
    bra .L180
.L178:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 644[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 652[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3752[sp]
    ldu.l t1, 660[sp]
    st.l t2, 0[t1]
    ldu.l t0, 644[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3756[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3756[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 652[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3760[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 660[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3764[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L180:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1015
    bra .L181
.L1015:
    bra .L187
.L181:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1016
    bra .L182
.L1016:
    bra .L187
.L182:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1017
    bra .L183
.L1017:
    bra .L187
.L183:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1018
    bra .L184
.L1018:
    bra .L187
.L184:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 668[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 676[sp]
    st.l t6, 0[t1]
    ldu.l t0, 676[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 668[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1019
    bra .L185
.L1019:
    bra .L187
.L185:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 668[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 676[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3780[sp]
    ldu.l t1, 684[sp]
    st.l t2, 0[t1]
    ldu.l t0, 668[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3784[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3784[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 676[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3788[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 684[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3792[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L187:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1020
    bra .L188
.L1020:
    bra .L194
.L188:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1021
    bra .L189
.L1021:
    bra .L194
.L189:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1022
    bra .L190
.L1022:
    bra .L194
.L190:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1023
    bra .L191
.L1023:
    bra .L194
.L191:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 692[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 700[sp]
    st.l t6, 0[t1]
    ldu.l t0, 700[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 692[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1024
    bra .L192
.L1024:
    bra .L194
.L192:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 692[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 700[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3808[sp]
    ldu.l t1, 708[sp]
    st.l t2, 0[t1]
    ldu.l t0, 692[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3812[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3812[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 700[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3816[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 708[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3820[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L194:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1025
    bra .L195
.L1025:
    bra .L201
.L195:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1026
    bra .L196
.L1026:
    bra .L201
.L196:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1027
    bra .L197
.L1027:
    bra .L201
.L197:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1028
    bra .L198
.L1028:
    bra .L201
.L198:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 716[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 724[sp]
    st.l t6, 0[t1]
    ldu.l t0, 724[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 716[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1029
    bra .L199
.L1029:
    bra .L201
.L199:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 716[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 724[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3836[sp]
    ldu.l t1, 732[sp]
    st.l t2, 0[t1]
    ldu.l t0, 716[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3840[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3840[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 724[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3844[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 732[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3848[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L201:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1030
    bra .L202
.L1030:
    bra .L208
.L202:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1031
    bra .L203
.L1031:
    bra .L208
.L203:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1032
    bra .L204
.L1032:
    bra .L208
.L204:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1033
    bra .L205
.L1033:
    bra .L208
.L205:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 740[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 748[sp]
    st.l t6, 0[t1]
    ldu.l t0, 748[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 740[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1034
    bra .L206
.L1034:
    bra .L208
.L206:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 740[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 748[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3864[sp]
    ldu.l t1, 756[sp]
    st.l t2, 0[t1]
    ldu.l t0, 740[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3868[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3868[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 748[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3872[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 756[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3876[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L208:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1035
    bra .L209
.L1035:
    bra .L215
.L209:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1036
    bra .L210
.L1036:
    bra .L215
.L210:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1037
    bra .L211
.L1037:
    bra .L215
.L211:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1038
    bra .L212
.L1038:
    bra .L215
.L212:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 764[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 772[sp]
    st.l t6, 0[t1]
    ldu.l t0, 772[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 764[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1039
    bra .L213
.L1039:
    bra .L215
.L213:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 764[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 772[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3892[sp]
    ldu.l t1, 780[sp]
    st.l t2, 0[t1]
    ldu.l t0, 764[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3896[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3896[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 772[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3900[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 780[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3904[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L215:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 4
    blt t6, t1, .L1040
    bra .L216
.L1040:
    bra .L222
.L216:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1041
    bra .L217
.L1041:
    bra .L222
.L217:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1042
    bra .L218
.L1042:
    bra .L222
.L218:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1043
    bra .L219
.L1043:
    bra .L222
.L219:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 788[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 796[sp]
    st.l t6, 0[t1]
    ldu.l t0, 796[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 788[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1044
    bra .L220
.L1044:
    bra .L222
.L220:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 788[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 796[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3920[sp]
    ldu.l t1, 804[sp]
    st.l t2, 0[t1]
    ldu.l t0, 788[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3924[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3924[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 796[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3928[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 804[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3932[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L222:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1045
    bra .L223
.L1045:
    bra .L229
.L223:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1046
    bra .L224
.L1046:
    bra .L229
.L224:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1047
    bra .L225
.L1047:
    bra .L229
.L225:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1048
    bra .L226
.L1048:
    bra .L229
.L226:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 812[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 820[sp]
    st.l t6, 0[t1]
    ldu.l t0, 820[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 812[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1049
    bra .L227
.L1049:
    bra .L229
.L227:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 812[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 820[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3948[sp]
    ldu.l t1, 828[sp]
    st.l t2, 0[t1]
    ldu.l t0, 812[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3952[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3952[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 820[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3956[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 828[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3960[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L229:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1050
    bra .L230
.L1050:
    bra .L236
.L230:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1051
    bra .L231
.L1051:
    bra .L236
.L231:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1052
    bra .L232
.L1052:
    bra .L236
.L232:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1053
    bra .L233
.L1053:
    bra .L236
.L233:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 836[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 844[sp]
    st.l t6, 0[t1]
    ldu.l t0, 844[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 836[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1054
    bra .L234
.L1054:
    bra .L236
.L234:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 836[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 844[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 3976[sp]
    ldu.l t1, 852[sp]
    st.l t2, 0[t1]
    ldu.l t0, 836[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 3980[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 3980[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 844[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 3984[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 852[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 3988[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L236:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1055
    bra .L237
.L1055:
    bra .L243
.L237:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1056
    bra .L238
.L1056:
    bra .L243
.L238:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1057
    bra .L239
.L1057:
    bra .L243
.L239:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1058
    bra .L240
.L1058:
    bra .L243
.L240:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 860[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 868[sp]
    st.l t6, 0[t1]
    ldu.l t0, 868[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 860[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1059
    bra .L241
.L1059:
    bra .L243
.L241:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 860[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 868[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4004[sp]
    ldu.l t1, 876[sp]
    st.l t2, 0[t1]
    ldu.l t0, 860[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4008[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4008[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 868[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4012[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 876[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4016[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L243:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1060
    bra .L244
.L1060:
    bra .L250
.L244:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1061
    bra .L245
.L1061:
    bra .L250
.L245:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1062
    bra .L246
.L1062:
    bra .L250
.L246:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1063
    bra .L247
.L1063:
    bra .L250
.L247:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 884[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 892[sp]
    st.l t6, 0[t1]
    ldu.l t0, 892[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 884[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1064
    bra .L248
.L1064:
    bra .L250
.L248:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 884[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 892[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4032[sp]
    ldu.l t1, 900[sp]
    st.l t2, 0[t1]
    ldu.l t0, 884[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4036[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4036[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 892[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4040[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 900[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4044[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L250:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1065
    bra .L251
.L1065:
    bra .L257
.L251:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1066
    bra .L252
.L1066:
    bra .L257
.L252:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1067
    bra .L253
.L1067:
    bra .L257
.L253:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1068
    bra .L254
.L1068:
    bra .L257
.L254:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 908[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 916[sp]
    st.l t6, 0[t1]
    ldu.l t0, 916[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 908[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1069
    bra .L255
.L1069:
    bra .L257
.L255:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 908[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 916[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4060[sp]
    ldu.l t1, 924[sp]
    st.l t2, 0[t1]
    ldu.l t0, 908[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4064[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4064[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 916[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4068[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 924[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4072[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L257:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1070
    bra .L258
.L1070:
    bra .L264
.L258:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1071
    bra .L259
.L1071:
    bra .L264
.L259:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1072
    bra .L260
.L1072:
    bra .L264
.L260:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1073
    bra .L261
.L1073:
    bra .L264
.L261:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 932[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 940[sp]
    st.l t6, 0[t1]
    ldu.l t0, 940[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 932[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1074
    bra .L262
.L1074:
    bra .L264
.L262:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 932[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 940[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4088[sp]
    ldu.l t1, 948[sp]
    st.l t2, 0[t1]
    ldu.l t0, 932[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4092[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4092[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 940[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4096[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 948[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4100[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L264:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1075
    bra .L265
.L1075:
    bra .L271
.L265:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1076
    bra .L266
.L1076:
    bra .L271
.L266:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1077
    bra .L267
.L1077:
    bra .L271
.L267:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1078
    bra .L268
.L1078:
    bra .L271
.L268:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 956[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 964[sp]
    st.l t6, 0[t1]
    ldu.l t0, 964[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 956[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1079
    bra .L269
.L1079:
    bra .L271
.L269:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 956[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 964[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4116[sp]
    ldu.l t1, 972[sp]
    st.l t2, 0[t1]
    ldu.l t0, 956[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4120[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4120[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 964[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4124[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 972[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4128[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L271:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1080
    bra .L272
.L1080:
    bra .L278
.L272:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1081
    bra .L273
.L1081:
    bra .L278
.L273:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1082
    bra .L274
.L1082:
    bra .L278
.L274:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1083
    bra .L275
.L1083:
    bra .L278
.L275:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 980[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 988[sp]
    st.l t6, 0[t1]
    ldu.l t0, 988[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 980[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1084
    bra .L276
.L1084:
    bra .L278
.L276:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 980[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 988[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4144[sp]
    ldu.l t1, 996[sp]
    st.l t2, 0[t1]
    ldu.l t0, 980[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4148[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4148[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 988[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4152[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 996[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4156[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L278:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1085
    bra .L279
.L1085:
    bra .L285
.L279:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1086
    bra .L280
.L1086:
    bra .L285
.L280:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1087
    bra .L281
.L1087:
    bra .L285
.L281:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1088
    bra .L282
.L1088:
    bra .L285
.L282:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1004[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1012[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1012[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1004[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1089
    bra .L283
.L1089:
    bra .L285
.L283:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1004[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1012[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4172[sp]
    ldu.l t1, 1020[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1004[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4176[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4176[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1012[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4180[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1020[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4184[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L285:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1090
    bra .L286
.L1090:
    bra .L292
.L286:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1091
    bra .L287
.L1091:
    bra .L292
.L287:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1092
    bra .L288
.L1092:
    bra .L292
.L288:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1093
    bra .L289
.L1093:
    bra .L292
.L289:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1028[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1036[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1036[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1028[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1094
    bra .L290
.L1094:
    bra .L292
.L290:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1028[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1036[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4200[sp]
    ldu.l t1, 1044[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1028[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4204[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4204[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1036[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4208[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1044[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4212[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L292:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1095
    bra .L293
.L1095:
    bra .L299
.L293:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1096
    bra .L294
.L1096:
    bra .L299
.L294:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1097
    bra .L295
.L1097:
    bra .L299
.L295:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1098
    bra .L296
.L1098:
    bra .L299
.L296:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1052[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1060[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1060[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1052[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1099
    bra .L297
.L1099:
    bra .L299
.L297:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1052[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1060[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4228[sp]
    ldu.l t1, 1068[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1052[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4232[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4232[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1060[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4236[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1068[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4240[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L299:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1100
    bra .L300
.L1100:
    bra .L306
.L300:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1101
    bra .L301
.L1101:
    bra .L306
.L301:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1102
    bra .L302
.L1102:
    bra .L306
.L302:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1103
    bra .L303
.L1103:
    bra .L306
.L303:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1076[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1084[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1084[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1076[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1104
    bra .L304
.L1104:
    bra .L306
.L304:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1076[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1084[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4256[sp]
    ldu.l t1, 1092[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1076[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4260[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4260[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1084[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4264[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1092[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4268[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L306:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1105
    bra .L307
.L1105:
    bra .L313
.L307:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1106
    bra .L308
.L1106:
    bra .L313
.L308:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1107
    bra .L309
.L1107:
    bra .L313
.L309:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1108
    bra .L310
.L1108:
    bra .L313
.L310:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1100[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1108[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1108[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1100[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1109
    bra .L311
.L1109:
    bra .L313
.L311:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1100[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1108[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4284[sp]
    ldu.l t1, 1116[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1100[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4288[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4288[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1108[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4292[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1116[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4296[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L313:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1110
    bra .L314
.L1110:
    bra .L320
.L314:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1111
    bra .L315
.L1111:
    bra .L320
.L315:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1112
    bra .L316
.L1112:
    bra .L320
.L316:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1113
    bra .L317
.L1113:
    bra .L320
.L317:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1124[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1132[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1132[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1124[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1114
    bra .L318
.L1114:
    bra .L320
.L318:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1124[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1132[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4312[sp]
    ldu.l t1, 1140[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1124[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4316[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4316[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1132[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4320[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1140[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4324[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L320:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1115
    bra .L321
.L1115:
    bra .L327
.L321:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1116
    bra .L322
.L1116:
    bra .L327
.L322:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1117
    bra .L323
.L1117:
    bra .L327
.L323:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1118
    bra .L324
.L1118:
    bra .L327
.L324:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1148[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1156[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1156[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1148[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1119
    bra .L325
.L1119:
    bra .L327
.L325:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1148[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1156[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4340[sp]
    ldu.l t1, 1164[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1148[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4344[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4344[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1156[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4348[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1164[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4352[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L327:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1120
    bra .L328
.L1120:
    bra .L334
.L328:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1121
    bra .L329
.L1121:
    bra .L334
.L329:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1122
    bra .L330
.L1122:
    bra .L334
.L330:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1123
    bra .L331
.L1123:
    bra .L334
.L331:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1172[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1180[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1180[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1172[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1124
    bra .L332
.L1124:
    bra .L334
.L332:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1172[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1180[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4368[sp]
    ldu.l t1, 1188[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1172[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4372[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4372[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1180[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4376[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1188[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4380[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L334:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1125
    bra .L335
.L1125:
    bra .L341
.L335:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1126
    bra .L336
.L1126:
    bra .L341
.L336:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1127
    bra .L337
.L1127:
    bra .L341
.L337:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1128
    bra .L338
.L1128:
    bra .L341
.L338:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1196[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1204[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1204[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1196[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1129
    bra .L339
.L1129:
    bra .L341
.L339:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1196[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1204[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4396[sp]
    ldu.l t1, 1212[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1196[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4400[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4400[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1204[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4404[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1212[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4408[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L341:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1130
    bra .L342
.L1130:
    bra .L348
.L342:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1131
    bra .L343
.L1131:
    bra .L348
.L343:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1132
    bra .L344
.L1132:
    bra .L348
.L344:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1133
    bra .L345
.L1133:
    bra .L348
.L345:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1220[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1228[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1228[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1220[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1134
    bra .L346
.L1134:
    bra .L348
.L346:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1220[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1228[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4424[sp]
    ldu.l t1, 1236[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1220[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4428[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4428[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1228[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4432[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1236[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4436[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L348:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1135
    bra .L349
.L1135:
    bra .L355
.L349:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1136
    bra .L350
.L1136:
    bra .L355
.L350:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1137
    bra .L351
.L1137:
    bra .L355
.L351:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1138
    bra .L352
.L1138:
    bra .L355
.L352:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1244[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1252[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1252[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1244[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1139
    bra .L353
.L1139:
    bra .L355
.L353:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1244[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1252[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4452[sp]
    ldu.l t1, 1260[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1244[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4456[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4456[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1252[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4460[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1260[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4464[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L355:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1140
    bra .L356
.L1140:
    bra .L362
.L356:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1141
    bra .L357
.L1141:
    bra .L362
.L357:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1142
    bra .L358
.L1142:
    bra .L362
.L358:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1143
    bra .L359
.L1143:
    bra .L362
.L359:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1268[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1276[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1276[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1268[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1144
    bra .L360
.L1144:
    bra .L362
.L360:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1268[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1276[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4480[sp]
    ldu.l t1, 1284[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1268[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4484[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4484[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1276[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4488[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1284[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4492[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L362:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1145
    bra .L363
.L1145:
    bra .L369
.L363:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1146
    bra .L364
.L1146:
    bra .L369
.L364:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1147
    bra .L365
.L1147:
    bra .L369
.L365:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1148
    bra .L366
.L1148:
    bra .L369
.L366:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1292[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1300[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1300[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1292[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1149
    bra .L367
.L1149:
    bra .L369
.L367:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1292[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1300[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4508[sp]
    ldu.l t1, 1308[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1292[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4512[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4512[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1300[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4516[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1308[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4520[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L369:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1150
    bra .L370
.L1150:
    bra .L376
.L370:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1151
    bra .L371
.L1151:
    bra .L376
.L371:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1152
    bra .L372
.L1152:
    bra .L376
.L372:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1153
    bra .L373
.L1153:
    bra .L376
.L373:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1316[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1324[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1324[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1316[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1154
    bra .L374
.L1154:
    bra .L376
.L374:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1316[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1324[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4536[sp]
    ldu.l t1, 1332[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1316[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4540[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4540[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1324[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4544[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1332[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4548[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L376:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1155
    bra .L377
.L1155:
    bra .L383
.L377:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1156
    bra .L378
.L1156:
    bra .L383
.L378:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1157
    bra .L379
.L1157:
    bra .L383
.L379:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1158
    bra .L380
.L1158:
    bra .L383
.L380:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1340[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1348[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1348[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1340[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1159
    bra .L381
.L1159:
    bra .L383
.L381:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1340[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1348[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4564[sp]
    ldu.l t1, 1356[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1340[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4568[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4568[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1348[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4572[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1356[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4576[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L383:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1160
    bra .L384
.L1160:
    bra .L390
.L384:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1161
    bra .L385
.L1161:
    bra .L390
.L385:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1162
    bra .L386
.L1162:
    bra .L390
.L386:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1163
    bra .L387
.L1163:
    bra .L390
.L387:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1364[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1372[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1372[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1364[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1164
    bra .L388
.L1164:
    bra .L390
.L388:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1364[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1372[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4592[sp]
    ldu.l t1, 1380[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1364[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4596[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4596[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1372[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4600[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1380[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4604[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L390:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1165
    bra .L391
.L1165:
    bra .L397
.L391:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1166
    bra .L392
.L1166:
    bra .L397
.L392:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1167
    bra .L393
.L1167:
    bra .L397
.L393:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1168
    bra .L394
.L1168:
    bra .L397
.L394:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1388[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1396[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1396[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1388[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1169
    bra .L395
.L1169:
    bra .L397
.L395:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1388[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1396[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4620[sp]
    ldu.l t1, 1404[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1388[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4624[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4624[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1396[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4628[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1404[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4632[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L397:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1170
    bra .L398
.L1170:
    bra .L404
.L398:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1171
    bra .L399
.L1171:
    bra .L404
.L399:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1172
    bra .L400
.L1172:
    bra .L404
.L400:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1173
    bra .L401
.L1173:
    bra .L404
.L401:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1412[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1420[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1420[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1412[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1174
    bra .L402
.L1174:
    bra .L404
.L402:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1412[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1420[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4648[sp]
    ldu.l t1, 1428[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1412[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4652[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4652[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1420[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4656[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1428[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4660[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L404:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1175
    bra .L405
.L1175:
    bra .L411
.L405:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1176
    bra .L406
.L1176:
    bra .L411
.L406:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1177
    bra .L407
.L1177:
    bra .L411
.L407:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1178
    bra .L408
.L1178:
    bra .L411
.L408:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1436[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1444[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1444[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1436[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1179
    bra .L409
.L1179:
    bra .L411
.L409:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1436[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1444[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4676[sp]
    ldu.l t1, 1452[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1436[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4680[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4680[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1444[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4684[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1452[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4688[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L411:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1180
    bra .L412
.L1180:
    bra .L418
.L412:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1181
    bra .L413
.L1181:
    bra .L418
.L413:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1182
    bra .L414
.L1182:
    bra .L418
.L414:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1183
    bra .L415
.L1183:
    bra .L418
.L415:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1460[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1468[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1468[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1460[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1184
    bra .L416
.L1184:
    bra .L418
.L416:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1460[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1468[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4704[sp]
    ldu.l t1, 1476[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1460[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4708[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4708[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1468[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4712[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1476[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4716[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L418:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1185
    bra .L419
.L1185:
    bra .L425
.L419:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1186
    bra .L420
.L1186:
    bra .L425
.L420:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1187
    bra .L421
.L1187:
    bra .L425
.L421:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1188
    bra .L422
.L1188:
    bra .L425
.L422:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1484[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1492[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1492[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1484[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1189
    bra .L423
.L1189:
    bra .L425
.L423:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1484[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1492[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4732[sp]
    ldu.l t1, 1500[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1484[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4736[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4736[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1492[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4740[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1500[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4744[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L425:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1190
    bra .L426
.L1190:
    bra .L432
.L426:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1191
    bra .L427
.L1191:
    bra .L432
.L427:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1192
    bra .L428
.L1192:
    bra .L432
.L428:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1193
    bra .L429
.L1193:
    bra .L432
.L429:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1508[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1516[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1516[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1508[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1194
    bra .L430
.L1194:
    bra .L432
.L430:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1508[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1516[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4760[sp]
    ldu.l t1, 1524[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1508[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4764[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4764[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1516[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4768[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1524[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4772[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L432:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1195
    bra .L433
.L1195:
    bra .L439
.L433:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1196
    bra .L434
.L1196:
    bra .L439
.L434:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1197
    bra .L435
.L1197:
    bra .L439
.L435:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1198
    bra .L436
.L1198:
    bra .L439
.L436:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1532[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1540[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1540[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1532[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1199
    bra .L437
.L1199:
    bra .L439
.L437:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1532[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1540[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4788[sp]
    ldu.l t1, 1548[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1532[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4792[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4792[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1540[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4796[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1548[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4800[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L439:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1200
    bra .L440
.L1200:
    bra .L446
.L440:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1201
    bra .L441
.L1201:
    bra .L446
.L441:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1202
    bra .L442
.L1202:
    bra .L446
.L442:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1203
    bra .L443
.L1203:
    bra .L446
.L443:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1556[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1564[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1564[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1556[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1204
    bra .L444
.L1204:
    bra .L446
.L444:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1556[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1564[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4816[sp]
    ldu.l t1, 1572[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1556[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4820[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4820[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1564[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4824[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1572[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4828[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L446:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1205
    bra .L447
.L1205:
    bra .L453
.L447:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1206
    bra .L448
.L1206:
    bra .L453
.L448:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1207
    bra .L449
.L1207:
    bra .L453
.L449:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1208
    bra .L450
.L1208:
    bra .L453
.L450:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1580[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1588[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1588[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1580[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1209
    bra .L451
.L1209:
    bra .L453
.L451:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1580[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1588[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4844[sp]
    ldu.l t1, 1596[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1580[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4848[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4848[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1588[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4852[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1596[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4856[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L453:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1210
    bra .L454
.L1210:
    bra .L460
.L454:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1211
    bra .L455
.L1211:
    bra .L460
.L455:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1212
    bra .L456
.L1212:
    bra .L460
.L456:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1213
    bra .L457
.L1213:
    bra .L460
.L457:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1604[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1612[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1612[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1604[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1214
    bra .L458
.L1214:
    bra .L460
.L458:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1604[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1612[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4872[sp]
    ldu.l t1, 1620[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1604[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4876[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4876[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1612[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4880[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1620[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4884[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L460:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1215
    bra .L461
.L1215:
    bra .L467
.L461:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1216
    bra .L462
.L1216:
    bra .L467
.L462:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1217
    bra .L463
.L1217:
    bra .L467
.L463:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1218
    bra .L464
.L1218:
    bra .L467
.L464:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1628[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1636[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1636[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1628[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1219
    bra .L465
.L1219:
    bra .L467
.L465:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1628[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1636[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4900[sp]
    ldu.l t1, 1644[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1628[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4904[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4904[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1636[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4908[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1644[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4912[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L467:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1220
    bra .L468
.L1220:
    bra .L474
.L468:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1221
    bra .L469
.L1221:
    bra .L474
.L469:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1222
    bra .L470
.L1222:
    bra .L474
.L470:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1223
    bra .L471
.L1223:
    bra .L474
.L471:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1652[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1660[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1660[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1652[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1224
    bra .L472
.L1224:
    bra .L474
.L472:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1652[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1660[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4928[sp]
    ldu.l t1, 1668[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1652[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4932[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4932[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1660[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4936[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1668[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4940[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L474:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1225
    bra .L475
.L1225:
    bra .L481
.L475:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1226
    bra .L476
.L1226:
    bra .L481
.L476:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1227
    bra .L477
.L1227:
    bra .L481
.L477:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1228
    bra .L478
.L1228:
    bra .L481
.L478:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1676[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1684[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1684[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1676[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1229
    bra .L479
.L1229:
    bra .L481
.L479:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1676[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1684[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4956[sp]
    ldu.l t1, 1692[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1676[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4960[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4960[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1684[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4964[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1692[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4968[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L481:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1230
    bra .L482
.L1230:
    bra .L488
.L482:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1231
    bra .L483
.L1231:
    bra .L488
.L483:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1232
    bra .L484
.L1232:
    bra .L488
.L484:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1233
    bra .L485
.L1233:
    bra .L488
.L485:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1700[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1708[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1708[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1700[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1234
    bra .L486
.L1234:
    bra .L488
.L486:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1700[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1708[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 4984[sp]
    ldu.l t1, 1716[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1700[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 4988[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 4988[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1708[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 4992[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1716[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 4996[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L488:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1235
    bra .L489
.L1235:
    bra .L495
.L489:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1236
    bra .L490
.L1236:
    bra .L495
.L490:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1237
    bra .L491
.L1237:
    bra .L495
.L491:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1238
    bra .L492
.L1238:
    bra .L495
.L492:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1724[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1732[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1732[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1724[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1239
    bra .L493
.L1239:
    bra .L495
.L493:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1724[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1732[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5012[sp]
    ldu.l t1, 1740[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1724[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5016[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5016[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1732[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5020[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1740[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5024[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L495:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1240
    bra .L496
.L1240:
    bra .L502
.L496:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1241
    bra .L497
.L1241:
    bra .L502
.L497:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1242
    bra .L498
.L1242:
    bra .L502
.L498:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1243
    bra .L499
.L1243:
    bra .L502
.L499:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1748[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1756[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1756[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1748[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1244
    bra .L500
.L1244:
    bra .L502
.L500:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1748[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1756[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5040[sp]
    ldu.l t1, 1764[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1748[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5044[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5044[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1756[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5048[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1764[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5052[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L502:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1245
    bra .L503
.L1245:
    bra .L509
.L503:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1246
    bra .L504
.L1246:
    bra .L509
.L504:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1247
    bra .L505
.L1247:
    bra .L509
.L505:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1248
    bra .L506
.L1248:
    bra .L509
.L506:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1772[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1780[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1780[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1772[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1249
    bra .L507
.L1249:
    bra .L509
.L507:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1772[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1780[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5068[sp]
    ldu.l t1, 1788[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1772[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5072[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5072[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1780[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5076[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1788[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5080[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L509:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1250
    bra .L510
.L1250:
    bra .L516
.L510:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1251
    bra .L511
.L1251:
    bra .L516
.L511:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1252
    bra .L512
.L1252:
    bra .L516
.L512:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1253
    bra .L513
.L1253:
    bra .L516
.L513:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1796[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1804[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1804[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1796[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1254
    bra .L514
.L1254:
    bra .L516
.L514:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1796[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1804[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5096[sp]
    ldu.l t1, 1812[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1796[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5100[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5100[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1804[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5104[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1812[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5108[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L516:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1255
    bra .L517
.L1255:
    bra .L523
.L517:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1256
    bra .L518
.L1256:
    bra .L523
.L518:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1257
    bra .L519
.L1257:
    bra .L523
.L519:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1258
    bra .L520
.L1258:
    bra .L523
.L520:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1820[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1828[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1828[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1820[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1259
    bra .L521
.L1259:
    bra .L523
.L521:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1820[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1828[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5124[sp]
    ldu.l t1, 1836[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1820[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5128[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5128[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1828[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5132[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1836[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5136[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L523:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1260
    bra .L524
.L1260:
    bra .L530
.L524:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1261
    bra .L525
.L1261:
    bra .L530
.L525:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1262
    bra .L526
.L1262:
    bra .L530
.L526:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1263
    bra .L527
.L1263:
    bra .L530
.L527:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1844[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1852[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1852[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1844[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1264
    bra .L528
.L1264:
    bra .L530
.L528:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1844[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1852[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5152[sp]
    ldu.l t1, 1860[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1844[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5156[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5156[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1852[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5160[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1860[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5164[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L530:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1265
    bra .L531
.L1265:
    bra .L537
.L531:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1266
    bra .L532
.L1266:
    bra .L537
.L532:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1267
    bra .L533
.L1267:
    bra .L537
.L533:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1268
    bra .L534
.L1268:
    bra .L537
.L534:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1868[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1876[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1876[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1868[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1269
    bra .L535
.L1269:
    bra .L537
.L535:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1868[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1876[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5180[sp]
    ldu.l t1, 1884[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1868[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5184[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5184[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1876[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5188[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1884[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5192[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L537:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1270
    bra .L538
.L1270:
    bra .L544
.L538:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1271
    bra .L539
.L1271:
    bra .L544
.L539:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1272
    bra .L540
.L1272:
    bra .L544
.L540:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1273
    bra .L541
.L1273:
    bra .L544
.L541:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1892[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1900[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1900[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1892[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1274
    bra .L542
.L1274:
    bra .L544
.L542:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1892[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1900[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5208[sp]
    ldu.l t1, 1908[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1892[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5212[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5212[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1900[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5216[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1908[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5220[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L544:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1275
    bra .L545
.L1275:
    bra .L551
.L545:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1276
    bra .L546
.L1276:
    bra .L551
.L546:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1277
    bra .L547
.L1277:
    bra .L551
.L547:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1278
    bra .L548
.L1278:
    bra .L551
.L548:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1916[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1924[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1924[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1916[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1279
    bra .L549
.L1279:
    bra .L551
.L549:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1916[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1924[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5236[sp]
    ldu.l t1, 1932[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1916[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5240[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5240[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1924[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5244[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1932[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5248[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L551:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1280
    bra .L552
.L1280:
    bra .L558
.L552:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1281
    bra .L553
.L1281:
    bra .L558
.L553:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1282
    bra .L554
.L1282:
    bra .L558
.L554:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1283
    bra .L555
.L1283:
    bra .L558
.L555:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1940[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1948[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1948[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1940[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1284
    bra .L556
.L1284:
    bra .L558
.L556:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1940[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1948[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5264[sp]
    ldu.l t1, 1956[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1940[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5268[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5268[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1948[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5272[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1956[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5276[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L558:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1285
    bra .L559
.L1285:
    bra .L565
.L559:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1286
    bra .L560
.L1286:
    bra .L565
.L560:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1287
    bra .L561
.L1287:
    bra .L565
.L561:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1288
    bra .L562
.L1288:
    bra .L565
.L562:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1964[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1972[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1972[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1964[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1289
    bra .L563
.L1289:
    bra .L565
.L563:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1964[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1972[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5292[sp]
    ldu.l t1, 1980[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1964[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5296[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5296[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1972[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5300[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1980[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5304[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L565:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1290
    bra .L566
.L1290:
    bra .L572
.L566:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1291
    bra .L567
.L1291:
    bra .L572
.L567:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1292
    bra .L568
.L1292:
    bra .L572
.L568:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1293
    bra .L569
.L1293:
    bra .L572
.L569:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1988[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 1996[sp]
    st.l t6, 0[t1]
    ldu.l t0, 1996[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1988[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1294
    bra .L570
.L1294:
    bra .L572
.L570:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 1988[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 1996[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5320[sp]
    ldu.l t1, 2004[sp]
    st.l t2, 0[t1]
    ldu.l t0, 1988[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5324[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5324[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 1996[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5328[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2004[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5332[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L572:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1295
    bra .L573
.L1295:
    bra .L579
.L573:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1296
    bra .L574
.L1296:
    bra .L579
.L574:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1297
    bra .L575
.L1297:
    bra .L579
.L575:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1298
    bra .L576
.L1298:
    bra .L579
.L576:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2012[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2020[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2020[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2012[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1299
    bra .L577
.L1299:
    bra .L579
.L577:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2012[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2020[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5348[sp]
    ldu.l t1, 2028[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2012[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5352[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5352[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2020[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5356[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2028[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5360[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L579:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1300
    bra .L580
.L1300:
    bra .L586
.L580:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1301
    bra .L581
.L1301:
    bra .L586
.L581:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1302
    bra .L582
.L1302:
    bra .L586
.L582:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1303
    bra .L583
.L1303:
    bra .L586
.L583:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2036[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2044[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2044[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2036[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1304
    bra .L584
.L1304:
    bra .L586
.L584:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2036[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2044[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5376[sp]
    ldu.l t1, 2052[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2036[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5380[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5380[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2044[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5384[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2052[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5388[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L586:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1305
    bra .L587
.L1305:
    bra .L593
.L587:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1306
    bra .L588
.L1306:
    bra .L593
.L588:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1307
    bra .L589
.L1307:
    bra .L593
.L589:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1308
    bra .L590
.L1308:
    bra .L593
.L590:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2060[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2068[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2068[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2060[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1309
    bra .L591
.L1309:
    bra .L593
.L591:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2060[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2068[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5404[sp]
    ldu.l t1, 2076[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2060[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5408[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5408[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2068[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5412[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2076[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5416[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L593:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1310
    bra .L594
.L1310:
    bra .L600
.L594:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1311
    bra .L595
.L1311:
    bra .L600
.L595:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1312
    bra .L596
.L1312:
    bra .L600
.L596:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1313
    bra .L597
.L1313:
    bra .L600
.L597:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2084[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2092[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2092[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2084[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1314
    bra .L598
.L1314:
    bra .L600
.L598:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2084[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2092[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5432[sp]
    ldu.l t1, 2100[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2084[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5436[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5436[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2092[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5440[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2100[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5444[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L600:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1315
    bra .L601
.L1315:
    bra .L607
.L601:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1316
    bra .L602
.L1316:
    bra .L607
.L602:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1317
    bra .L603
.L1317:
    bra .L607
.L603:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1318
    bra .L604
.L1318:
    bra .L607
.L604:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2108[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2116[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2116[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2108[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1319
    bra .L605
.L1319:
    bra .L607
.L605:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2108[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2116[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5460[sp]
    ldu.l t1, 2124[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2108[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5464[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5464[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2116[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5468[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2124[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5472[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L607:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1320
    bra .L608
.L1320:
    bra .L614
.L608:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1321
    bra .L609
.L1321:
    bra .L614
.L609:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1322
    bra .L610
.L1322:
    bra .L614
.L610:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1323
    bra .L611
.L1323:
    bra .L614
.L611:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2132[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2140[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2140[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2132[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1324
    bra .L612
.L1324:
    bra .L614
.L612:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2132[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2140[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5488[sp]
    ldu.l t1, 2148[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2132[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5492[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5492[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2140[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5496[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2148[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5500[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L614:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1325
    bra .L615
.L1325:
    bra .L621
.L615:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1326
    bra .L616
.L1326:
    bra .L621
.L616:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1327
    bra .L617
.L1327:
    bra .L621
.L617:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1328
    bra .L618
.L1328:
    bra .L621
.L618:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2156[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2164[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2164[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2156[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1329
    bra .L619
.L1329:
    bra .L621
.L619:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2156[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2164[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5516[sp]
    ldu.l t1, 2172[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2156[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5520[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5520[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2164[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5524[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2172[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5528[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L621:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1330
    bra .L622
.L1330:
    bra .L628
.L622:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1331
    bra .L623
.L1331:
    bra .L628
.L623:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1332
    bra .L624
.L1332:
    bra .L628
.L624:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1333
    bra .L625
.L1333:
    bra .L628
.L625:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2180[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2188[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2188[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2180[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1334
    bra .L626
.L1334:
    bra .L628
.L626:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2180[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2188[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5544[sp]
    ldu.l t1, 2196[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2180[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5548[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5548[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2188[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5552[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2196[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5556[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L628:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1335
    bra .L629
.L1335:
    bra .L635
.L629:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1336
    bra .L630
.L1336:
    bra .L635
.L630:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1337
    bra .L631
.L1337:
    bra .L635
.L631:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1338
    bra .L632
.L1338:
    bra .L635
.L632:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2204[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2212[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2212[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2204[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1339
    bra .L633
.L1339:
    bra .L635
.L633:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2204[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2212[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5572[sp]
    ldu.l t1, 2220[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2204[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5576[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5576[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2212[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5580[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2220[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5584[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L635:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1340
    bra .L636
.L1340:
    bra .L642
.L636:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1341
    bra .L637
.L1341:
    bra .L642
.L637:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1342
    bra .L638
.L1342:
    bra .L642
.L638:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1343
    bra .L639
.L1343:
    bra .L642
.L639:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2228[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2236[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2236[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2228[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1344
    bra .L640
.L1344:
    bra .L642
.L640:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2228[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2236[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5600[sp]
    ldu.l t1, 2244[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2228[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5604[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5604[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2236[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5608[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2244[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5612[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L642:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1345
    bra .L643
.L1345:
    bra .L649
.L643:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1346
    bra .L644
.L1346:
    bra .L649
.L644:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1347
    bra .L645
.L1347:
    bra .L649
.L645:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1348
    bra .L646
.L1348:
    bra .L649
.L646:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2252[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2260[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2260[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2252[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1349
    bra .L647
.L1349:
    bra .L649
.L647:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2252[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2260[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5628[sp]
    ldu.l t1, 2268[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2252[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5632[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5632[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2260[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5636[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2268[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5640[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L649:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1350
    bra .L650
.L1350:
    bra .L656
.L650:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1351
    bra .L651
.L1351:
    bra .L656
.L651:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1352
    bra .L652
.L1352:
    bra .L656
.L652:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1353
    bra .L653
.L1353:
    bra .L656
.L653:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2276[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2284[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2284[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2276[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1354
    bra .L654
.L1354:
    bra .L656
.L654:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2276[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2284[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5656[sp]
    ldu.l t1, 2292[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2276[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5660[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5660[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2284[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5664[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2292[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5668[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L656:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1355
    bra .L657
.L1355:
    bra .L663
.L657:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1356
    bra .L658
.L1356:
    bra .L663
.L658:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1357
    bra .L659
.L1357:
    bra .L663
.L659:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1358
    bra .L660
.L1358:
    bra .L663
.L660:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2300[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2308[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2308[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2300[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1359
    bra .L661
.L1359:
    bra .L663
.L661:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2300[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2308[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5684[sp]
    ldu.l t1, 2316[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2300[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5688[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5688[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2308[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5692[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2316[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5696[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L663:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1360
    bra .L664
.L1360:
    bra .L670
.L664:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1361
    bra .L665
.L1361:
    bra .L670
.L665:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1362
    bra .L666
.L1362:
    bra .L670
.L666:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1363
    bra .L667
.L1363:
    bra .L670
.L667:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2324[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2332[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2332[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2324[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1364
    bra .L668
.L1364:
    bra .L670
.L668:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2324[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2332[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5712[sp]
    ldu.l t1, 2340[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2324[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5716[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5716[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2332[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5720[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2340[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5724[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L670:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1365
    bra .L671
.L1365:
    bra .L677
.L671:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1366
    bra .L672
.L1366:
    bra .L677
.L672:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1367
    bra .L673
.L1367:
    bra .L677
.L673:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1368
    bra .L674
.L1368:
    bra .L677
.L674:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2348[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2356[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2356[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2348[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1369
    bra .L675
.L1369:
    bra .L677
.L675:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2348[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2356[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5740[sp]
    ldu.l t1, 2364[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2348[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5744[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5744[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2356[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5748[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2364[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5752[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L677:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1370
    bra .L678
.L1370:
    bra .L684
.L678:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1371
    bra .L679
.L1371:
    bra .L684
.L679:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1372
    bra .L680
.L1372:
    bra .L684
.L680:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1373
    bra .L681
.L1373:
    bra .L684
.L681:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2372[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2380[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2380[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2372[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1374
    bra .L682
.L1374:
    bra .L684
.L682:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2372[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2380[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5768[sp]
    ldu.l t1, 2388[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2372[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5772[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5772[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2380[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5776[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2388[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5780[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L684:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1375
    bra .L685
.L1375:
    bra .L691
.L685:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1376
    bra .L686
.L1376:
    bra .L691
.L686:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1377
    bra .L687
.L1377:
    bra .L691
.L687:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1378
    bra .L688
.L1378:
    bra .L691
.L688:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2396[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2404[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2404[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2396[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1379
    bra .L689
.L1379:
    bra .L691
.L689:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2396[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2404[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5796[sp]
    ldu.l t1, 2412[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2396[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5800[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5800[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2404[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5804[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2412[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5808[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L691:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1380
    bra .L692
.L1380:
    bra .L698
.L692:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1381
    bra .L693
.L1381:
    bra .L698
.L693:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1382
    bra .L694
.L1382:
    bra .L698
.L694:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1383
    bra .L695
.L1383:
    bra .L698
.L695:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2420[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2428[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2428[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2420[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1384
    bra .L696
.L1384:
    bra .L698
.L696:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2420[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2428[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5824[sp]
    ldu.l t1, 2436[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2420[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5828[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5828[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2428[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5832[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2436[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5836[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L698:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1385
    bra .L699
.L1385:
    bra .L705
.L699:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1386
    bra .L700
.L1386:
    bra .L705
.L700:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1387
    bra .L701
.L1387:
    bra .L705
.L701:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1388
    bra .L702
.L1388:
    bra .L705
.L702:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2444[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2452[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2452[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2444[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1389
    bra .L703
.L1389:
    bra .L705
.L703:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2444[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2452[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5852[sp]
    ldu.l t1, 2460[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2444[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5856[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5856[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2452[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5860[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2460[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5864[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L705:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1390
    bra .L706
.L1390:
    bra .L712
.L706:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1391
    bra .L707
.L1391:
    bra .L712
.L707:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1392
    bra .L708
.L1392:
    bra .L712
.L708:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1393
    bra .L709
.L1393:
    bra .L712
.L709:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2468[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2476[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2476[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2468[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1394
    bra .L710
.L1394:
    bra .L712
.L710:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2468[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2476[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5880[sp]
    ldu.l t1, 2484[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2468[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5884[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5884[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2476[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5888[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2484[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5892[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L712:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1395
    bra .L713
.L1395:
    bra .L719
.L713:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1396
    bra .L714
.L1396:
    bra .L719
.L714:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1397
    bra .L715
.L1397:
    bra .L719
.L715:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1398
    bra .L716
.L1398:
    bra .L719
.L716:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2492[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2500[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2500[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2492[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1399
    bra .L717
.L1399:
    bra .L719
.L717:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2492[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2500[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5908[sp]
    ldu.l t1, 2508[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2492[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5912[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5912[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2500[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5916[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2508[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5920[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L719:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1400
    bra .L720
.L1400:
    bra .L726
.L720:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1401
    bra .L721
.L1401:
    bra .L726
.L721:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1402
    bra .L722
.L1402:
    bra .L726
.L722:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1403
    bra .L723
.L1403:
    bra .L726
.L723:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2516[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2524[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2524[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2516[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1404
    bra .L724
.L1404:
    bra .L726
.L724:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2516[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2524[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5936[sp]
    ldu.l t1, 2532[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2516[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5940[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5940[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2524[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5944[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2532[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5948[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L726:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1405
    bra .L727
.L1405:
    bra .L733
.L727:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1406
    bra .L728
.L1406:
    bra .L733
.L728:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1407
    bra .L729
.L1407:
    bra .L733
.L729:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1408
    bra .L730
.L1408:
    bra .L733
.L730:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2540[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2548[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2548[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2540[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1409
    bra .L731
.L1409:
    bra .L733
.L731:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2540[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2548[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5964[sp]
    ldu.l t1, 2556[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2540[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5968[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5968[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2548[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 5972[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2556[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 5976[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L733:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1410
    bra .L734
.L1410:
    bra .L740
.L734:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1411
    bra .L735
.L1411:
    bra .L740
.L735:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1412
    bra .L736
.L1412:
    bra .L740
.L736:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1413
    bra .L737
.L1413:
    bra .L740
.L737:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2564[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2572[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2572[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2564[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1414
    bra .L738
.L1414:
    bra .L740
.L738:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2564[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2572[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 5992[sp]
    ldu.l t1, 2580[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2564[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 5996[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 5996[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2572[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6000[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2580[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6004[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L740:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1415
    bra .L741
.L1415:
    bra .L747
.L741:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1416
    bra .L742
.L1416:
    bra .L747
.L742:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1417
    bra .L743
.L1417:
    bra .L747
.L743:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1418
    bra .L744
.L1418:
    bra .L747
.L744:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2588[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2596[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2596[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2588[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1419
    bra .L745
.L1419:
    bra .L747
.L745:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2588[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2596[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6020[sp]
    ldu.l t1, 2604[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2588[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6024[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6024[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2596[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6028[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2604[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6032[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L747:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1420
    bra .L748
.L1420:
    bra .L754
.L748:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1421
    bra .L749
.L1421:
    bra .L754
.L749:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1422
    bra .L750
.L1422:
    bra .L754
.L750:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1423
    bra .L751
.L1423:
    bra .L754
.L751:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2612[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2620[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2620[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2612[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1424
    bra .L752
.L1424:
    bra .L754
.L752:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2612[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2620[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6048[sp]
    ldu.l t1, 2628[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2612[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6052[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6052[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2620[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6056[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2628[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6060[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L754:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1425
    bra .L755
.L1425:
    bra .L761
.L755:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1426
    bra .L756
.L1426:
    bra .L761
.L756:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1427
    bra .L757
.L1427:
    bra .L761
.L757:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1428
    bra .L758
.L1428:
    bra .L761
.L758:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2636[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2644[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2644[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2636[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1429
    bra .L759
.L1429:
    bra .L761
.L759:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2636[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2644[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6076[sp]
    ldu.l t1, 2652[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2636[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6080[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6080[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2644[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6084[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2652[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6088[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L761:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1430
    bra .L762
.L1430:
    bra .L768
.L762:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1431
    bra .L763
.L1431:
    bra .L768
.L763:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1432
    bra .L764
.L1432:
    bra .L768
.L764:
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1433
    bra .L765
.L1433:
    bra .L768
.L765:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2660[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2668[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2668[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2660[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1434
    bra .L766
.L1434:
    bra .L768
.L766:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2660[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2668[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6104[sp]
    ldu.l t1, 2676[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2660[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6108[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6108[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2668[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6112[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2676[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6116[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L768:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1435
    bra .L769
.L1435:
    bra .L775
.L769:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1436
    bra .L770
.L1436:
    bra .L775
.L770:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1437
    bra .L771
.L1437:
    bra .L775
.L771:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1438
    bra .L772
.L1438:
    bra .L775
.L772:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2684[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2692[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2692[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2684[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1439
    bra .L773
.L1439:
    bra .L775
.L773:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2684[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2692[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6132[sp]
    ldu.l t1, 2700[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2684[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6136[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6136[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2692[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6140[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2700[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6144[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L775:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1440
    bra .L776
.L1440:
    bra .L782
.L776:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1441
    bra .L777
.L1441:
    bra .L782
.L777:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1442
    bra .L778
.L1442:
    bra .L782
.L778:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1443
    bra .L779
.L1443:
    bra .L782
.L779:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2708[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2716[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2716[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2708[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1444
    bra .L780
.L1444:
    bra .L782
.L780:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2708[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2716[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6160[sp]
    ldu.l t1, 2724[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2708[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6164[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6164[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2716[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6168[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2724[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6172[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L782:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1445
    bra .L783
.L1445:
    bra .L789
.L783:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1446
    bra .L784
.L1446:
    bra .L789
.L784:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1447
    bra .L785
.L1447:
    bra .L789
.L785:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1448
    bra .L786
.L1448:
    bra .L789
.L786:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2732[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2740[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2740[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2732[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1449
    bra .L787
.L1449:
    bra .L789
.L787:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2732[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2740[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6188[sp]
    ldu.l t1, 2748[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2732[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6192[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6192[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2740[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6196[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2748[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6200[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L789:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1450
    bra .L790
.L1450:
    bra .L796
.L790:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1451
    bra .L791
.L1451:
    bra .L796
.L791:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1452
    bra .L792
.L1452:
    bra .L796
.L792:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1453
    bra .L793
.L1453:
    bra .L796
.L793:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2756[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2764[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2764[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2756[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1454
    bra .L794
.L1454:
    bra .L796
.L794:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2756[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2764[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6216[sp]
    ldu.l t1, 2772[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2756[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6220[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6220[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2764[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6224[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2772[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6228[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L796:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1455
    bra .L797
.L1455:
    bra .L803
.L797:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1456
    bra .L798
.L1456:
    bra .L803
.L798:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1457
    bra .L799
.L1457:
    bra .L803
.L799:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1458
    bra .L800
.L1458:
    bra .L803
.L800:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2780[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2788[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2788[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2780[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1459
    bra .L801
.L1459:
    bra .L803
.L801:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2780[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2788[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6244[sp]
    ldu.l t1, 2796[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2780[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6248[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6248[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2788[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6252[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2796[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6256[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L803:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1460
    bra .L804
.L1460:
    bra .L810
.L804:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1461
    bra .L805
.L1461:
    bra .L810
.L805:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1462
    bra .L806
.L1462:
    bra .L810
.L806:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1463
    bra .L807
.L1463:
    bra .L810
.L807:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2804[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2812[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2812[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2804[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1464
    bra .L808
.L1464:
    bra .L810
.L808:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2804[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2812[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6272[sp]
    ldu.l t1, 2820[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2804[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6276[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6276[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2812[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6280[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2820[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6284[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L810:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1465
    bra .L811
.L1465:
    bra .L817
.L811:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1466
    bra .L812
.L1466:
    bra .L817
.L812:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1467
    bra .L813
.L1467:
    bra .L817
.L813:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1468
    bra .L814
.L1468:
    bra .L817
.L814:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2828[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2836[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2836[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2828[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1469
    bra .L815
.L1469:
    bra .L817
.L815:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2828[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2836[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6300[sp]
    ldu.l t1, 2844[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2828[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6304[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6304[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2836[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6308[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2844[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6312[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L817:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1470
    bra .L818
.L1470:
    bra .L824
.L818:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1471
    bra .L819
.L1471:
    bra .L824
.L819:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1472
    bra .L820
.L1472:
    bra .L824
.L820:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1473
    bra .L821
.L1473:
    bra .L824
.L821:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2852[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2860[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2860[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2852[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1474
    bra .L822
.L1474:
    bra .L824
.L822:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2852[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2860[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6328[sp]
    ldu.l t1, 2868[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2852[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6332[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6332[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2860[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6336[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2868[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6340[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L824:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1475
    bra .L825
.L1475:
    bra .L831
.L825:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1476
    bra .L826
.L1476:
    bra .L831
.L826:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1477
    bra .L827
.L1477:
    bra .L831
.L827:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1478
    bra .L828
.L1478:
    bra .L831
.L828:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2876[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2884[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2884[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2876[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1479
    bra .L829
.L1479:
    bra .L831
.L829:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2876[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2884[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6356[sp]
    ldu.l t1, 2892[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2876[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6360[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6360[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2884[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6364[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2892[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6368[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L831:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1480
    bra .L832
.L1480:
    bra .L838
.L832:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1481
    bra .L833
.L1481:
    bra .L838
.L833:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1482
    bra .L834
.L1482:
    bra .L838
.L834:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1483
    bra .L835
.L1483:
    bra .L838
.L835:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2900[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2908[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2908[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2900[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1484
    bra .L836
.L1484:
    bra .L838
.L836:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2900[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2908[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6384[sp]
    ldu.l t1, 2916[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2900[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6388[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6388[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2908[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6392[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2916[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6396[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L838:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1485
    bra .L839
.L1485:
    bra .L845
.L839:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1486
    bra .L840
.L1486:
    bra .L845
.L840:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1487
    bra .L841
.L1487:
    bra .L845
.L841:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1488
    bra .L842
.L1488:
    bra .L845
.L842:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2924[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2932[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2932[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2924[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1489
    bra .L843
.L1489:
    bra .L845
.L843:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2924[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2932[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6412[sp]
    ldu.l t1, 2940[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2924[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6416[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6416[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2932[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6420[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2940[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6424[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L845:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1490
    bra .L846
.L1490:
    bra .L852
.L846:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1491
    bra .L847
.L1491:
    bra .L852
.L847:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1492
    bra .L848
.L1492:
    bra .L852
.L848:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1493
    bra .L849
.L1493:
    bra .L852
.L849:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2948[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2956[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2956[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2948[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1494
    bra .L850
.L1494:
    bra .L852
.L850:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2948[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2956[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6440[sp]
    ldu.l t1, 2964[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2948[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6444[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6444[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2956[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6448[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2964[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6452[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L852:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1495
    bra .L853
.L1495:
    bra .L859
.L853:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1496
    bra .L854
.L1496:
    bra .L859
.L854:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1497
    bra .L855
.L1497:
    bra .L859
.L855:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1498
    bra .L856
.L1498:
    bra .L859
.L856:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2972[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2980[sp]
    st.l t6, 0[t1]
    ldu.l t0, 2980[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2972[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1499
    bra .L857
.L1499:
    bra .L859
.L857:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2972[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2980[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6468[sp]
    ldu.l t1, 2988[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2972[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6472[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6472[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2980[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6476[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 2988[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6480[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L859:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1500
    bra .L860
.L1500:
    bra .L866
.L860:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1501
    bra .L861
.L1501:
    bra .L866
.L861:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1502
    bra .L862
.L1502:
    bra .L866
.L862:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1503
    bra .L863
.L1503:
    bra .L866
.L863:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 2996[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3004[sp]
    st.l t6, 0[t1]
    ldu.l t0, 3004[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 2996[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1504
    bra .L864
.L1504:
    bra .L866
.L864:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 2996[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3004[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6496[sp]
    ldu.l t1, 3012[sp]
    st.l t2, 0[t1]
    ldu.l t0, 2996[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6500[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6500[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3004[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6504[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3012[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6508[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L866:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1505
    bra .L867
.L1505:
    bra .L873
.L867:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1506
    bra .L868
.L1506:
    bra .L873
.L868:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1507
    bra .L869
.L1507:
    bra .L873
.L869:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1508
    bra .L870
.L1508:
    bra .L873
.L870:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3020[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3028[sp]
    st.l t6, 0[t1]
    ldu.l t0, 3028[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3020[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1509
    bra .L871
.L1509:
    bra .L873
.L871:
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 3020[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3028[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6524[sp]
    ldu.l t1, 3036[sp]
    st.l t2, 0[t1]
    ldu.l t0, 3020[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6528[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6528[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3028[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6532[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3036[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6536[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L873:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1510
    bra .L874
.L1510:
    bra .L880
.L874:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1511
    bra .L875
.L1511:
    bra .L880
.L875:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1512
    bra .L876
.L1512:
    bra .L880
.L876:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1513
    bra .L877
.L1513:
    bra .L880
.L877:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3044[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3052[sp]
    st.l t6, 0[t1]
    ldu.l t0, 3052[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3044[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1514
    bra .L878
.L1514:
    bra .L880
.L878:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 3044[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3052[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6552[sp]
    ldu.l t1, 3060[sp]
    st.l t2, 0[t1]
    ldu.l t0, 3044[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6556[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6556[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3052[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6560[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3060[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6564[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L880:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1515
    bra .L881
.L1515:
    bra .L887
.L881:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1516
    bra .L882
.L1516:
    bra .L887
.L882:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1517
    bra .L883
.L1517:
    bra .L887
.L883:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t0
    movei t0, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1518
    bra .L884
.L1518:
    bra .L887
.L884:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3068[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3076[sp]
    st.l t6, 0[t1]
    ldu.l t0, 3076[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3068[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1519
    bra .L885
.L1519:
    bra .L887
.L885:
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 -> t1
    movei t1, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t1, t1, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t1, t1, t5
    st.l t6, 0[t1]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 3068[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3076[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6580[sp]
    ldu.l t1, 3084[sp]
    st.l t2, 0[t1]
    ldu.l t0, 3068[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6584[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6584[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3076[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6588[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3084[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6592[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L887:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    movei t1, 5
    blt t6, t1, .L1520
    bra .L888
.L1520:
    bra .L895
.L888:
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    movei t0, 6
    blt t0, t7, .L1521
    bra .L889
.L1521:
    bra .L895
.L889:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 8 -> t0
    movei t0, (P2_marking_member_0 + 8) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 8) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1522
    bra .L890
.L1522:
    bra .L895
.L890:
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    # P2_marking_member_0 + 4 -> t0
    movei t0, (P2_marking_member_0 + 4) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 4) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    bne t6, t7, .L1523
    bra .L891
.L1523:
    bra .L895
.L891:
    # P2_marking_member_0 + 16 -> t0
    movei t0, (P2_marking_member_0 + 16) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 16) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3092[sp]
    st.l t6, 0[t1]
    # P2_marking_member_0 + 12 -> t0
    movei t0, (P2_marking_member_0 + 12) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_marking_member_0 + 12) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    ldu.l t1, 3100[sp]
    st.l t6, 0[t1]
    ldu.l t0, 3100[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3092[sp]
    ldu.l t7, 0[t0]
    bge t7, t6, .L1524
    bra .L892
.L1524:
    bra .L895
.L892:
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, -4
    st.l t7, 0[t0]
    ldu.l t0, 3092[sp]
    ldu.l t6, 0[t0]
    ldu.l t0, 3100[sp]
    ldu.l t7, 0[t0]
    adds.l t2, t6, t7
    st.l t2, 6608[sp]
    ldu.l t1, 3108[sp]
    st.l t2, 0[t1]
    ldu.l t0, 3092[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    st.l t7, 6612[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    ldu.l t1, 6612[sp]
    movei t0, 2
    lsl t1, t1, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3100[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 1
    st.l t2, 6616[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    ldu.l t0, 3108[sp]
    ldu.l t6, 0[t0]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    add.l t2, t7, 2
    st.l t2, 6620[sp]
    # P3_marking_member_0 -> t7
    movei t7, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t7, t7, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t7, t7, t5
    movei t0, 2
    lsl t1, t2, t0
    adds.l t7, t7, t1
    st.l t6, 0[t7]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t6, 0[t0]
    add.l t7, t6, 3
    smove t1, t0
    st.l t7, 0[t0]
.L895:
    ldu.l t6, 0[s2]
    add.l t7, t6, 1
    st.l t7, 0[s2]
    bra .L17
.L897:
    ldu.l t6, 0[s1]
    add.l t7, t6, 1
    st.l t7, 0[s1]
    bra .L15
.L898:
    movei a0, 0
    ldu.q s0, 0[sp]
    ldu.q s1, 8[sp]
    ldu.q s2, 16[sp]
    ldu.q s3, 24[sp]
    ldu.q s4, 32[sp]
    ldu.q s5, 40[sp]
    ldu.q s6, 48[sp]
    ldu.q s7, 56[sp]
    ldu.q s8, 64[sp]
    ldu.q s9, 72[sp]
    ldu.q s10, 80[sp]
    movei t0, 6624
    adds.l sp, sp, t0
    jump lr
benchmark:
    add.l sp, sp, -8
    movei a0, 1232
    movei a1, 1
    add.l sp, sp, 8
    jump benchmark_body
    add.l sp, sp, 8
    jump lr
verify_benchmark:
    add.l sp, sp, -160
    st.l lr, 0[sp]
    st.q s0, 8[sp]
    st.q s1, 16[sp]
    st.q s2, 24[sp]
    st.q s3, 32[sp]
    st.q s4, 40[sp]
    st.q s5, 48[sp]
    st.q s6, 56[sp]
    st.q s7, 64[sp]
    smove t6, a0
    add.l s0, sp, 80
    add.l t7, sp, 84
    add.l s1, sp, 88
    add.l s2, sp, 92
    add.l s3, sp, 104
    add.l s4, sp, 108
    add.l s5, sp, 128
    add.l s6, sp, 132
    add.l s7, sp, 156
    st.l t6, 84[sp]
    movei t0, 3
    st.l t0, 88[sp]
    smove a0, s2
    smove t0, s2
    movei t1, 0
    movei t2, 12
.L1557:
    beq t2, zero, .L1558
    st.b t1, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L1557
.L1558:
    movei t0, 5
    st.l t0, 0[s3]
    smove a0, s4
    smove t0, s4
    movei t1, 0
    movei t2, 20
.L1559:
    beq t2, zero, .L1560
    st.b t1, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L1559
.L1560:
    st.l zero, 0[s5]
    smove a0, s6
    smove t0, s6
    movei t1, 0
    movei t2, 24
.L1561:
    beq t2, zero, .L1562
    st.b t1, 0[t0]
    add.l t0, t0, 1
    movei t4, 1
    subs.l t2, t2, t4
    bra .L1561
.L1562:
    ldu.l t6, 0[s1]
    # P1_is_marked -> t0
    movei t0, (P1_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P1_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    beq t6, t7, .L1531
    bra .L1533
.L1531:
    ldu.l t6, 0[s3]
    # P2_is_marked -> t0
    movei t0, (P2_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P2_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    beq t6, t7, .L1532
    bra .L1533
.L1532:
    ldu.l t6, 0[s5]
    # P3_is_marked -> t0
    movei t0, (P3_is_marked) >> 16
    movei t4, 16
    lsl t0, t0, t4
    movei t5, (P3_is_marked) & 0xFFFF
    adds.l t0, t0, t5
    ldu.l t7, 0[t0]
    beq t6, t7, .L1565
    bra .L1533
.L1565:
    bra .L1534
.L1533:
    st.l zero, 0[s0]
    bra .L1556
.L1534:
    st.l zero, 0[s7]
.L1535:
    ldu.l t6, 0[s7]
    movei t1, 3
    bge t6, t1, .L1566
    bra .L1536
.L1566:
    bra .L1542
.L1536:
    ldu.l t6, 0[s7]
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, s2, t1
    ldu.l t6, 0[t7]
    ldu.l t7, 0[s7]
    # P1_marking_member_0 -> t8
    movei t8, (P1_marking_member_0) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (P1_marking_member_0) & 0xFFFF
    adds.l t8, t8, t5
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    beq t6, t7, .L1537
    bra .L1539
.L1537:
    ldu.l t6, 0[s7]
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, s4, t1
    ldu.l t6, 0[t7]
    ldu.l t7, 0[s7]
    # P2_marking_member_0 -> t8
    movei t8, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t8, t8, t5
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    beq t6, t7, .L1538
    bra .L1539
.L1538:
    ldu.l t6, 0[s7]
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, s6, t1
    ldu.l t6, 0[t7]
    ldu.l t7, 0[s7]
    # P3_marking_member_0 -> t8
    movei t8, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t8, t8, t5
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    beq t6, t7, .L1569
    bra .L1539
.L1569:
    bra .L1541
.L1539:
    st.l zero, 0[s0]
    bra .L1556
.L1541:
    ldu.l t6, 0[s7]
    add.l t7, t6, 1
    st.l t7, 0[s7]
    bra .L1535
.L1542:
    movei t0, 3
    st.l t0, 0[s7]
.L1543:
    ldu.l t6, 0[s7]
    movei t1, 5
    bge t6, t1, .L1570
    bra .L1544
.L1570:
    bra .L1549
.L1544:
    ldu.l t6, 0[s7]
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, s4, t1
    ldu.l t6, 0[t7]
    ldu.l t7, 0[s7]
    # P2_marking_member_0 -> t8
    movei t8, (P2_marking_member_0) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (P2_marking_member_0) & 0xFFFF
    adds.l t8, t8, t5
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    beq t6, t7, .L1545
    bra .L1546
.L1545:
    ldu.l t6, 0[s7]
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, s6, t1
    ldu.l t6, 0[t7]
    ldu.l t7, 0[s7]
    # P3_marking_member_0 -> t8
    movei t8, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t8, t8, t5
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    beq t6, t7, .L1572
    bra .L1546
.L1572:
    bra .L1548
.L1546:
    st.l zero, 0[s0]
    bra .L1556
.L1548:
    ldu.l t6, 0[s7]
    add.l t7, t6, 1
    st.l t7, 0[s7]
    bra .L1543
.L1549:
    movei t0, 5
    st.l t0, 0[s7]
.L1550:
    ldu.l t6, 0[s7]
    movei t1, 6
    bge t6, t1, .L1573
    bra .L1551
.L1573:
    bra .L1555
.L1551:
    ldu.l t6, 0[s7]
    movei t0, 2
    lsl t1, t6, t0
    adds.l t7, s6, t1
    ldu.l t6, 0[t7]
    ldu.l t7, 0[s7]
    # P3_marking_member_0 -> t8
    movei t8, (P3_marking_member_0) >> 16
    movei t4, 16
    lsl t8, t8, t4
    movei t5, (P3_marking_member_0) & 0xFFFF
    adds.l t8, t8, t5
    lsl t1, t7, t0
    adds.l t8, t8, t1
    ldu.l t7, 0[t8]
    beq t6, t7, .L1574
    bra .L1552
.L1574:
    bra .L1554
.L1552:
    st.l zero, 0[s0]
    bra .L1556
.L1554:
    ldu.l t6, 0[s7]
    add.l t7, t6, 1
    st.l t7, 0[s7]
    bra .L1550
.L1555:
    movei t0, 1
    st.l t0, 0[s0]
.L1556:
    ldu.l a0, 0[s0]
    ldu.l lr, 0[sp]
    ldu.q s0, 8[sp]
    ldu.q s1, 16[sp]
    ldu.q s2, 24[sp]
    ldu.q s3, 32[sp]
    ldu.q s4, 40[sp]
    ldu.q s5, 48[sp]
    ldu.q s6, 56[sp]
    ldu.q s7, 64[sp]
    add.l sp, sp, 160
    jump lr

# ------------------------------------------------------------------
# Donnees globales
# ------------------------------------------------------------------
P1_is_marked:    # 0x2ac58
    .data.b 0x03, 0x00, 0x00, 0x00
P2_is_marked:    # 0x2ac5c
    .data.b 0x05, 0x00, 0x00, 0x00
P3_is_marked:    # 0x2ac60
    .data.b 0x00, 0x00, 0x00, 0x00
P1_marking_member_0:    # 0x2ac64
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
P2_marking_member_0:    # 0x2ac70
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00
P3_marking_member_0:    # 0x2ac84
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .data.b 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
