/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : V-2023.12-SP2
// Date      : Mon Jun  1 00:04:41 2026
/////////////////////////////////////////////////////////////


module qspi_fsm ( clk, rst_n, start, write_op, addr_in, tx_data, tx_empty, 
        done, tx_pop, qspi_cs_n, qspi_clk, qspi_io_oe, qspi_io_out, rx_data, 
        qspi_io_in );
  input [31:0] addr_in;
  input [31:0] tx_data;
  output [3:0] qspi_io_out;
  output [31:0] rx_data;
  input [3:0] qspi_io_in;
  input clk, rst_n, start, write_op, tx_empty;
  output done, tx_pop, qspi_cs_n, qspi_clk, qspi_io_oe;
  wire   xip_active, N64, N65, N66, N67, N68, N69, N70, N368, n215, n217, n218,
         n219, n220, n221, n222, n223, n224, n225, n226, n227, n228, n229,
         n230, n231, n232, n233, n234, n235, n236, n237, n238, n239, n240,
         n241, n242, n243, n244, n245, n246, n247, n248, n249, n250, n251,
         n252, n253, n254, n255, n256, n257, n258, n259, n260, n261, n262,
         n263, n264, n265, n266, n267, n268, n269, n270, n271, n272, n273,
         n274, n275, n276, n277, n278, n279, n280, n281, n282, n283, n284,
         n285, n286, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27,
         n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41,
         n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69,
         n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83,
         n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97,
         n98, n99, n100, n101, n102, n103, n104, n105, n106, n107, n108, n109,
         n110, n111, n112, n113, n114, n115, n116, n117, n118, n119, n120,
         n121, n122, n123, n124, n125, n126, n127, n128, n129, n130, n131,
         n132, n133, n134, n135, n136, n137, n138, n139, n140, n141, n142,
         n143, n144, n145, n146, n147, n148, n149, n150, n151, n152, n153,
         n154, n155, n156, n157, n158, n159, n160, n161, n162, n163, n164,
         n165, n166, n167, n168, n169, n170, n171, n172, n173, n174, n175,
         n176, n177, n178, n179, n180, n181, n182, n183, n184, n185, n186,
         n187, n188, n189, n190, n191, n192, n193, n194, n195, n196, n197,
         n198, n199, n200, n201, n202, n203, n204, n205, n206, n207, n208,
         n209, n210, n211, n212, n213;
  wire   [3:0] state;
  wire   [5:0] cnt;
  wire   [3:0] next;
  wire   [31:0] sreg;
  wire   [5:0] cmd_latched;

  DFFARX1_RVT xip_active_reg ( .D(n286), .CLK(clk), .RSTB(n1), .Q(xip_active)
         );
  DFFARX1_RVT cnt_reg_0_ ( .D(N64), .CLK(clk), .RSTB(n197), .Q(cnt[0]), .QN(
        n211) );
  DFFARX1_RVT cnt_reg_1_ ( .D(N65), .CLK(clk), .RSTB(n1), .Q(cnt[1]), .QN(n204) );
  DFFARX1_RVT cnt_reg_2_ ( .D(N66), .CLK(clk), .RSTB(n2), .Q(cnt[2]), .QN(n212) );
  DFFARX1_RVT cnt_reg_3_ ( .D(N67), .CLK(clk), .RSTB(n197), .Q(cnt[3]), .QN(
        n210) );
  DFFARX1_RVT cnt_reg_4_ ( .D(N68), .CLK(clk), .RSTB(n197), .Q(cnt[4]), .QN(
        n203) );
  DFFARX1_RVT cnt_reg_5_ ( .D(N69), .CLK(clk), .RSTB(n197), .Q(cnt[5]), .QN(
        n201) );
  DFFARX1_RVT cmd_latched_reg_1_ ( .D(n285), .CLK(clk), .RSTB(n198), .Q(
        cmd_latched[1]) );
  DFFARX1_RVT cmd_latched_reg_3_ ( .D(n282), .CLK(clk), .RSTB(n1), .Q(
        cmd_latched[3]), .QN(n205) );
  DFFARX1_RVT cmd_latched_reg_5_ ( .D(n280), .CLK(clk), .RSTB(n199), .Q(
        cmd_latched[5]), .QN(n206) );
  DFFARX1_RVT cmd_latched_reg_2_ ( .D(n283), .CLK(clk), .RSTB(n2), .Q(
        cmd_latched[2]), .QN(n208) );
  DFFARX1_RVT cmd_latched_reg_4_ ( .D(n281), .CLK(clk), .RSTB(n1), .Q(
        cmd_latched[4]) );
  DFFARX1_RVT cmd_latched_reg_0_ ( .D(n284), .CLK(clk), .RSTB(n199), .Q(
        cmd_latched[0]), .QN(n207) );
  DFFARX1_RVT rx_reg_reg_0_ ( .D(n279), .CLK(clk), .RSTB(n1), .Q(rx_data[0])
         );
  DFFARX1_RVT rx_reg_reg_4_ ( .D(n278), .CLK(clk), .RSTB(n1), .Q(rx_data[4])
         );
  DFFARX1_RVT rx_reg_reg_8_ ( .D(n277), .CLK(clk), .RSTB(n199), .Q(rx_data[8])
         );
  DFFARX1_RVT rx_reg_reg_12_ ( .D(n276), .CLK(clk), .RSTB(n199), .Q(
        rx_data[12]) );
  DFFARX1_RVT rx_reg_reg_16_ ( .D(n275), .CLK(clk), .RSTB(n1), .Q(rx_data[16])
         );
  DFFARX1_RVT rx_reg_reg_20_ ( .D(n274), .CLK(clk), .RSTB(n1), .Q(rx_data[20])
         );
  DFFARX1_RVT rx_reg_reg_24_ ( .D(n273), .CLK(clk), .RSTB(n1), .Q(rx_data[24])
         );
  DFFARX1_RVT rx_reg_reg_28_ ( .D(n272), .CLK(clk), .RSTB(n1), .Q(rx_data[28])
         );
  DFFARX1_RVT rx_reg_reg_3_ ( .D(n271), .CLK(clk), .RSTB(n197), .Q(rx_data[3])
         );
  DFFARX1_RVT rx_reg_reg_7_ ( .D(n270), .CLK(clk), .RSTB(n197), .Q(rx_data[7])
         );
  DFFARX1_RVT rx_reg_reg_11_ ( .D(n269), .CLK(clk), .RSTB(n197), .Q(
        rx_data[11]) );
  DFFARX1_RVT rx_reg_reg_15_ ( .D(n268), .CLK(clk), .RSTB(n197), .Q(
        rx_data[15]) );
  DFFARX1_RVT rx_reg_reg_19_ ( .D(n267), .CLK(clk), .RSTB(n197), .Q(
        rx_data[19]) );
  DFFARX1_RVT rx_reg_reg_23_ ( .D(n266), .CLK(clk), .RSTB(n197), .Q(
        rx_data[23]) );
  DFFARX1_RVT rx_reg_reg_27_ ( .D(n265), .CLK(clk), .RSTB(n197), .Q(
        rx_data[27]) );
  DFFARX1_RVT rx_reg_reg_31_ ( .D(n264), .CLK(clk), .RSTB(n197), .Q(
        rx_data[31]) );
  DFFARX1_RVT rx_reg_reg_2_ ( .D(n263), .CLK(clk), .RSTB(n197), .Q(rx_data[2])
         );
  DFFARX1_RVT rx_reg_reg_6_ ( .D(n262), .CLK(clk), .RSTB(n197), .Q(rx_data[6])
         );
  DFFARX1_RVT rx_reg_reg_10_ ( .D(n261), .CLK(clk), .RSTB(n197), .Q(
        rx_data[10]) );
  DFFARX1_RVT rx_reg_reg_14_ ( .D(n260), .CLK(clk), .RSTB(n197), .Q(
        rx_data[14]) );
  DFFARX1_RVT rx_reg_reg_18_ ( .D(n259), .CLK(clk), .RSTB(n1), .Q(rx_data[18])
         );
  DFFARX1_RVT rx_reg_reg_22_ ( .D(n258), .CLK(clk), .RSTB(n1), .Q(rx_data[22])
         );
  DFFARX1_RVT rx_reg_reg_26_ ( .D(n257), .CLK(clk), .RSTB(n2), .Q(rx_data[26])
         );
  DFFARX1_RVT rx_reg_reg_30_ ( .D(n256), .CLK(clk), .RSTB(n1), .Q(rx_data[30])
         );
  DFFARX1_RVT rx_reg_reg_1_ ( .D(n255), .CLK(clk), .RSTB(n199), .Q(rx_data[1])
         );
  DFFARX1_RVT rx_reg_reg_5_ ( .D(n254), .CLK(clk), .RSTB(n199), .Q(rx_data[5])
         );
  DFFARX1_RVT rx_reg_reg_9_ ( .D(n253), .CLK(clk), .RSTB(n2), .Q(rx_data[9])
         );
  DFFARX1_RVT rx_reg_reg_13_ ( .D(n252), .CLK(clk), .RSTB(n1), .Q(rx_data[13])
         );
  DFFARX1_RVT rx_reg_reg_17_ ( .D(n251), .CLK(clk), .RSTB(n1), .Q(rx_data[17])
         );
  DFFARX1_RVT rx_reg_reg_21_ ( .D(n250), .CLK(clk), .RSTB(n199), .Q(
        rx_data[21]) );
  DFFARX1_RVT rx_reg_reg_25_ ( .D(n249), .CLK(clk), .RSTB(n2), .Q(rx_data[25])
         );
  DFFARX1_RVT rx_reg_reg_29_ ( .D(n248), .CLK(clk), .RSTB(n199), .Q(
        rx_data[29]) );
  DFFARX1_RVT sreg_reg_0_ ( .D(n247), .CLK(clk), .RSTB(n198), .Q(sreg[0]) );
  DFFARX1_RVT sreg_reg_1_ ( .D(n215), .CLK(clk), .RSTB(n198), .Q(sreg[1]) );
  DFFARX1_RVT sreg_reg_2_ ( .D(n217), .CLK(clk), .RSTB(n2), .Q(sreg[2]) );
  DFFARX1_RVT sreg_reg_3_ ( .D(n218), .CLK(clk), .RSTB(n199), .Q(sreg[3]) );
  DFFARX1_RVT sreg_reg_4_ ( .D(n219), .CLK(clk), .RSTB(n198), .Q(sreg[4]) );
  DFFARX1_RVT sreg_reg_5_ ( .D(n220), .CLK(clk), .RSTB(n199), .Q(sreg[5]) );
  DFFARX1_RVT sreg_reg_6_ ( .D(n221), .CLK(clk), .RSTB(n198), .Q(sreg[6]) );
  DFFARX1_RVT sreg_reg_7_ ( .D(n222), .CLK(clk), .RSTB(n199), .Q(sreg[7]) );
  DFFARX1_RVT sreg_reg_8_ ( .D(n223), .CLK(clk), .RSTB(n198), .Q(sreg[8]) );
  DFFARX1_RVT sreg_reg_9_ ( .D(n224), .CLK(clk), .RSTB(n199), .Q(sreg[9]) );
  DFFARX1_RVT sreg_reg_10_ ( .D(n225), .CLK(clk), .RSTB(n197), .Q(sreg[10]) );
  DFFARX1_RVT sreg_reg_11_ ( .D(n226), .CLK(clk), .RSTB(n199), .Q(sreg[11]) );
  DFFARX1_RVT sreg_reg_12_ ( .D(n227), .CLK(clk), .RSTB(n197), .Q(sreg[12]) );
  DFFARX1_RVT sreg_reg_13_ ( .D(n228), .CLK(clk), .RSTB(n198), .Q(sreg[13]) );
  DFFARX1_RVT sreg_reg_14_ ( .D(n229), .CLK(clk), .RSTB(n197), .Q(sreg[14]) );
  DFFARX1_RVT sreg_reg_15_ ( .D(n230), .CLK(clk), .RSTB(n198), .Q(sreg[15]) );
  DFFARX1_RVT sreg_reg_16_ ( .D(n231), .CLK(clk), .RSTB(n1), .Q(sreg[16]) );
  DFFARX1_RVT sreg_reg_17_ ( .D(n232), .CLK(clk), .RSTB(n198), .Q(sreg[17]) );
  DFFARX1_RVT sreg_reg_18_ ( .D(n233), .CLK(clk), .RSTB(n2), .Q(sreg[18]) );
  DFFARX1_RVT sreg_reg_19_ ( .D(n234), .CLK(clk), .RSTB(n198), .Q(sreg[19]) );
  DFFARX1_RVT sreg_reg_20_ ( .D(n235), .CLK(clk), .RSTB(n2), .Q(sreg[20]) );
  DFFARX1_RVT sreg_reg_21_ ( .D(n236), .CLK(clk), .RSTB(n198), .Q(sreg[21]) );
  DFFARX1_RVT sreg_reg_22_ ( .D(n237), .CLK(clk), .RSTB(n2), .Q(sreg[22]) );
  DFFARX1_RVT sreg_reg_23_ ( .D(n238), .CLK(clk), .RSTB(n198), .Q(sreg[23]) );
  DFFARX1_RVT sreg_reg_24_ ( .D(n239), .CLK(clk), .RSTB(n2), .Q(sreg[24]) );
  DFFARX1_RVT sreg_reg_25_ ( .D(n240), .CLK(clk), .RSTB(n198), .Q(sreg[25]) );
  DFFARX1_RVT sreg_reg_26_ ( .D(n241), .CLK(clk), .RSTB(n198), .Q(sreg[26]) );
  DFFARX1_RVT sreg_reg_27_ ( .D(n242), .CLK(clk), .RSTB(n198), .Q(sreg[27]) );
  DFFARX1_RVT sreg_reg_28_ ( .D(n243), .CLK(clk), .RSTB(n197), .Q(sreg[28]) );
  DFFARX1_RVT sreg_reg_29_ ( .D(n244), .CLK(clk), .RSTB(n197), .Q(sreg[29]) );
  DFFARX1_RVT sreg_reg_30_ ( .D(n245), .CLK(clk), .RSTB(n199), .Q(sreg[30]) );
  DFFARX1_RVT sreg_reg_31_ ( .D(n246), .CLK(clk), .RSTB(n197), .Q(sreg[31]) );
  DFFASX1_RVT qspi_cs_n_reg ( .D(N70), .CLK(clk), .SETB(n199), .Q(qspi_cs_n)
         );
  DFFARX1_RVT state_reg_0_ ( .D(next[0]), .CLK(clk), .RSTB(n197), .Q(state[0]), 
        .QN(n209) );
  DFFARX1_RVT state_reg_1_ ( .D(next[1]), .CLK(clk), .RSTB(n2), .Q(state[1]), 
        .QN(n202) );
  DFFARX1_RVT state_reg_3_ ( .D(next[3]), .CLK(clk), .RSTB(n199), .Q(state[3]), 
        .QN(n213) );
  DFFARX1_RVT state_reg_2_ ( .D(next[2]), .CLK(clk), .RSTB(n198), .Q(state[2]), 
        .QN(n200) );
  INVX1_RVT I_78 ( .A(clk), .Y(N368) );
  NBUFFX2_RVT U3 ( .A(n2), .Y(n198) );
  NBUFFX4_RVT U4 ( .A(n2), .Y(n197) );
  NOR2X0_RVT U5 ( .A1(n85), .A2(n60), .Y(n77) );
  NBUFFX2_RVT U6 ( .A(rst_n), .Y(n2) );
  AO221X1_RVT U7 ( .A1(n25), .A2(n212), .A3(n25), .A4(n24), .A5(state[3]), .Y(
        n82) );
  NBUFFX2_RVT U8 ( .A(rst_n), .Y(n1) );
  NBUFFX2_RVT U9 ( .A(n2), .Y(n199) );
  AND4X1_RVT U10 ( .A1(state[3]), .A2(state[0]), .A3(n202), .A4(n200), .Y(done) );
  AND2X1_RVT U11 ( .A1(state[0]), .A2(state[2]), .Y(n4) );
  AND3X1_RVT U12 ( .A1(n203), .A2(n201), .A3(n210), .Y(n23) );
  NAND4X0_RVT U13 ( .A1(cnt[0]), .A2(n23), .A3(cnt[2]), .A4(cnt[1]), .Y(n61)
         );
  NOR3X0_RVT U14 ( .A1(cmd_latched[4]), .A2(cmd_latched[1]), .A3(n206), .Y(n13) );
  NAND4X0_RVT U15 ( .A1(cmd_latched[3]), .A2(cmd_latched[2]), .A3(n13), .A4(
        n207), .Y(n85) );
  NAND4X0_RVT U16 ( .A1(state[1]), .A2(state[0]), .A3(state[2]), .A4(n213), 
        .Y(n60) );
  INVX0_RVT U17 ( .A(n77), .Y(n76) );
  INVX0_RVT U18 ( .A(write_op), .Y(n91) );
  NAND3X0_RVT U19 ( .A1(n202), .A2(n209), .A3(n200), .Y(n5) );
  INVX0_RVT U20 ( .A(n5), .Y(n127) );
  NAND3X0_RVT U21 ( .A1(n127), .A2(start), .A3(n213), .Y(n45) );
  OA22X1_RVT U22 ( .A1(n61), .A2(n76), .A3(n91), .A4(n45), .Y(n3) );
  MUX21X1_RVT U23 ( .A1(n4), .A2(xip_active), .S0(n3), .Y(n286) );
  NAND4X0_RVT U24 ( .A1(state[1]), .A2(state[2]), .A3(n209), .A4(n213), .Y(n18) );
  AO221X1_RVT U25 ( .A1(n18), .A2(n213), .A3(n18), .A4(n5), .A5(cnt[3]), .Y(n8) );
  AND3X1_RVT U26 ( .A1(state[1]), .A2(n209), .A3(n200), .Y(n133) );
  NAND3X0_RVT U27 ( .A1(cnt[3]), .A2(n133), .A3(n213), .Y(n7) );
  NAND4X0_RVT U28 ( .A1(cnt[1]), .A2(n203), .A3(n201), .A4(n212), .Y(n6) );
  AO221X1_RVT U29 ( .A1(cnt[0]), .A2(n8), .A3(n211), .A4(n7), .A5(n6), .Y(n10)
         );
  NAND3X0_RVT U30 ( .A1(state[0]), .A2(n213), .A3(n200), .Y(n44) );
  INVX0_RVT U31 ( .A(n61), .Y(n89) );
  AO21X1_RVT U32 ( .A1(n44), .A2(n60), .A3(n89), .Y(n9) );
  AND2X1_RVT U33 ( .A1(n10), .A2(n9), .Y(n12) );
  NAND2X0_RVT U34 ( .A1(xip_active), .A2(n91), .Y(n118) );
  INVX0_RVT U35 ( .A(n118), .Y(n86) );
  OR2X1_RVT U36 ( .A1(n45), .A2(n86), .Y(n11) );
  AND2X1_RVT U37 ( .A1(n12), .A2(n11), .Y(n16) );
  AND4X1_RVT U38 ( .A1(n89), .A2(state[2]), .A3(n202), .A4(n209), .Y(n136) );
  NAND4X0_RVT U39 ( .A1(cmd_latched[0]), .A2(n13), .A3(n205), .A4(n208), .Y(
        n59) );
  NAND3X0_RVT U40 ( .A1(n136), .A2(n213), .A3(n59), .Y(n46) );
  NBUFFX2_RVT U41 ( .A(n77), .Y(n80) );
  INVX0_RVT U42 ( .A(n80), .Y(n78) );
  NAND4X0_RVT U43 ( .A1(state[0]), .A2(state[2]), .A3(n202), .A4(n213), .Y(n42) );
  INVX0_RVT U44 ( .A(n42), .Y(n14) );
  NAND4X0_RVT U45 ( .A1(n23), .A2(cnt[0]), .A3(n212), .A4(n204), .Y(n43) );
  NAND2X0_RVT U46 ( .A1(n14), .A2(n43), .Y(n15) );
  NAND4X0_RVT U47 ( .A1(n16), .A2(n46), .A3(n78), .A4(n15), .Y(next[0]) );
  NAND3X0_RVT U48 ( .A1(state[2]), .A2(n202), .A3(n213), .Y(n22) );
  OA221X1_RVT U49 ( .A1(n89), .A2(n60), .A3(n89), .A4(n22), .A5(n46), .Y(n19)
         );
  INVX0_RVT U50 ( .A(n44), .Y(n67) );
  NAND3X0_RVT U51 ( .A1(state[1]), .A2(n89), .A3(n67), .Y(n17) );
  AND4X1_RVT U52 ( .A1(n19), .A2(n42), .A3(n18), .A4(n17), .Y(n20) );
  OA21X1_RVT U53 ( .A1(n45), .A2(n118), .A3(n20), .Y(n64) );
  INVX0_RVT U54 ( .A(n64), .Y(next[2]) );
  NAND3X0_RVT U55 ( .A1(state[0]), .A2(n213), .A3(n85), .Y(n21) );
  NAND3X0_RVT U56 ( .A1(n44), .A2(n22), .A3(n21), .Y(qspi_io_oe) );
  AND2X1_RVT U57 ( .A1(n44), .A2(qspi_io_oe), .Y(n66) );
  AND2X1_RVT U58 ( .A1(sreg[31]), .A2(n66), .Y(qspi_io_out[3]) );
  AND2X1_RVT U59 ( .A1(sreg[30]), .A2(n66), .Y(qspi_io_out[2]) );
  AND2X1_RVT U60 ( .A1(sreg[29]), .A2(n66), .Y(qspi_io_out[1]) );
  INVX0_RVT U61 ( .A(n45), .Y(n74) );
  NAND2X0_RVT U62 ( .A1(n74), .A2(n91), .Y(n29) );
  NAND2X0_RVT U63 ( .A1(n127), .A2(start), .Y(n25) );
  NAND4X0_RVT U64 ( .A1(n23), .A2(n133), .A3(n211), .A4(n204), .Y(n24) );
  INVX0_RVT U65 ( .A(n82), .Y(n26) );
  AND2X1_RVT U66 ( .A1(n133), .A2(n26), .Y(n73) );
  INVX0_RVT U67 ( .A(n73), .Y(n28) );
  NAND2X0_RVT U68 ( .A1(cmd_latched[5]), .A2(n82), .Y(n27) );
  NAND3X0_RVT U69 ( .A1(n29), .A2(n28), .A3(n27), .Y(n280) );
  NAND4X0_RVT U70 ( .A1(tx_data[21]), .A2(tx_data[22]), .A3(tx_data[23]), .A4(
        tx_data[24]), .Y(n33) );
  NAND4X0_RVT U71 ( .A1(tx_data[17]), .A2(tx_data[18]), .A3(tx_data[19]), .A4(
        tx_data[20]), .Y(n32) );
  NAND4X0_RVT U72 ( .A1(tx_data[29]), .A2(tx_data[28]), .A3(tx_data[27]), .A4(
        tx_data[0]), .Y(n31) );
  NAND4X0_RVT U73 ( .A1(tx_data[31]), .A2(tx_data[30]), .A3(tx_data[26]), .A4(
        tx_data[25]), .Y(n30) );
  NOR4X1_RVT U74 ( .A1(n33), .A2(n32), .A3(n31), .A4(n30), .Y(n39) );
  NAND4X0_RVT U75 ( .A1(tx_data[5]), .A2(tx_data[6]), .A3(tx_data[7]), .A4(
        tx_data[8]), .Y(n37) );
  NAND4X0_RVT U76 ( .A1(tx_data[1]), .A2(tx_data[2]), .A3(tx_data[3]), .A4(
        tx_data[4]), .Y(n36) );
  NAND4X0_RVT U77 ( .A1(tx_data[13]), .A2(tx_data[14]), .A3(tx_data[15]), .A4(
        tx_data[16]), .Y(n35) );
  NAND4X0_RVT U78 ( .A1(tx_data[9]), .A2(tx_data[10]), .A3(tx_data[11]), .A4(
        tx_data[12]), .Y(n34) );
  NOR4X1_RVT U79 ( .A1(n37), .A2(n36), .A3(n35), .A4(n34), .Y(n38) );
  NAND2X0_RVT U80 ( .A1(n39), .A2(n38), .Y(n107) );
  AND2X1_RVT U81 ( .A1(n73), .A2(n107), .Y(n75) );
  INVX0_RVT U82 ( .A(n75), .Y(n41) );
  NAND2X0_RVT U83 ( .A1(cmd_latched[2]), .A2(n82), .Y(n40) );
  NAND3X0_RVT U84 ( .A1(n41), .A2(n45), .A3(n40), .Y(n283) );
  NAND2X0_RVT U85 ( .A1(n89), .A2(n202), .Y(n88) );
  OA22X1_RVT U86 ( .A1(n88), .A2(n44), .A3(n43), .A4(n42), .Y(n50) );
  INVX0_RVT U87 ( .A(n85), .Y(n135) );
  OR2X1_RVT U88 ( .A1(write_op), .A2(xip_active), .Y(n125) );
  OA22X1_RVT U89 ( .A1(n135), .A2(n46), .A3(n125), .A4(n45), .Y(n49) );
  NAND2X0_RVT U90 ( .A1(n89), .A2(state[0]), .Y(n47) );
  NAND3X0_RVT U91 ( .A1(state[1]), .A2(n213), .A3(n47), .Y(n48) );
  NAND3X0_RVT U92 ( .A1(n50), .A2(n49), .A3(n48), .Y(next[1]) );
  NAND3X0_RVT U93 ( .A1(cnt[0]), .A2(cnt[2]), .A3(cnt[1]), .Y(n68) );
  INVX0_RVT U94 ( .A(n68), .Y(n69) );
  NAND3X0_RVT U95 ( .A1(cnt[4]), .A2(cnt[3]), .A3(n69), .Y(n71) );
  INVX0_RVT U96 ( .A(next[0]), .Y(n65) );
  OA222X1_RVT U97 ( .A1(state[2]), .A2(n64), .A3(n200), .A4(next[2]), .A5(n202), .A6(next[1]), .Y(n51) );
  OA221X1_RVT U98 ( .A1(state[0]), .A2(n65), .A3(n209), .A4(next[0]), .A5(n51), 
        .Y(n70) );
  AND2X1_RVT U99 ( .A1(n71), .A2(n70), .Y(n54) );
  AND2X1_RVT U100 ( .A1(cnt[0]), .A2(cnt[1]), .Y(n55) );
  AND3X1_RVT U101 ( .A1(cnt[3]), .A2(cnt[2]), .A3(n55), .Y(n52) );
  OR2X1_RVT U102 ( .A1(n52), .A2(cnt[4]), .Y(n53) );
  AND2X1_RVT U103 ( .A1(n54), .A2(n53), .Y(N68) );
  AND2X1_RVT U104 ( .A1(n68), .A2(n70), .Y(n57) );
  OR2X1_RVT U105 ( .A1(n55), .A2(cnt[2]), .Y(n56) );
  AND2X1_RVT U106 ( .A1(n57), .A2(n56), .Y(N66) );
  NAND2X0_RVT U107 ( .A1(n136), .A2(n213), .Y(n58) );
  OA22X1_RVT U108 ( .A1(n61), .A2(n60), .A3(n59), .A4(n58), .Y(n63) );
  NAND2X0_RVT U109 ( .A1(state[3]), .A2(n127), .Y(n62) );
  NAND2X0_RVT U110 ( .A1(n63), .A2(n62), .Y(next[3]) );
  OA21X1_RVT U111 ( .A1(n65), .A2(next[3]), .A3(n64), .Y(N70) );
  AO22X1_RVT U112 ( .A1(n67), .A2(sreg[31]), .A3(sreg[28]), .A4(n66), .Y(
        qspi_io_out[0]) );
  NAND2X0_RVT U113 ( .A1(n209), .A2(n200), .Y(n81) );
  AND3X1_RVT U114 ( .A1(N368), .A2(n213), .A3(n81), .Y(qspi_clk) );
  AND2X1_RVT U115 ( .A1(n70), .A2(n211), .Y(N64) );
  OA221X1_RVT U116 ( .A1(cnt[0]), .A2(cnt[1]), .A3(n211), .A4(n204), .A5(n70), 
        .Y(N65) );
  OA221X1_RVT U117 ( .A1(cnt[3]), .A2(n69), .A3(n210), .A4(n68), .A5(n70), .Y(
        N67) );
  INVX0_RVT U118 ( .A(n71), .Y(n72) );
  OA221X1_RVT U119 ( .A1(cnt[5]), .A2(n72), .A3(n201), .A4(n71), .A5(n70), .Y(
        N69) );
  AO22X1_RVT U120 ( .A1(write_op), .A2(n74), .A3(cmd_latched[1]), .A4(n82), 
        .Y(n285) );
  INVX0_RVT U121 ( .A(n107), .Y(n132) );
  AO22X1_RVT U122 ( .A1(cmd_latched[0]), .A2(n82), .A3(n132), .A4(n73), .Y(
        n284) );
  AO22X1_RVT U123 ( .A1(cmd_latched[3]), .A2(n82), .A3(n74), .A4(n91), .Y(n282) );
  AO21X1_RVT U124 ( .A1(cmd_latched[4]), .A2(n82), .A3(n75), .Y(n281) );
  AO22X1_RVT U125 ( .A1(n80), .A2(qspi_io_in[0]), .A3(n76), .A4(rx_data[0]), 
        .Y(n279) );
  AO22X1_RVT U126 ( .A1(n80), .A2(rx_data[0]), .A3(n76), .A4(rx_data[4]), .Y(
        n278) );
  AO22X1_RVT U127 ( .A1(n80), .A2(rx_data[4]), .A3(n76), .A4(rx_data[8]), .Y(
        n277) );
  AO22X1_RVT U128 ( .A1(n80), .A2(rx_data[8]), .A3(n76), .A4(rx_data[12]), .Y(
        n276) );
  AO22X1_RVT U129 ( .A1(n80), .A2(rx_data[12]), .A3(n76), .A4(rx_data[16]), 
        .Y(n275) );
  AO22X1_RVT U130 ( .A1(n80), .A2(rx_data[16]), .A3(n76), .A4(rx_data[20]), 
        .Y(n274) );
  AO22X1_RVT U131 ( .A1(n80), .A2(rx_data[20]), .A3(n76), .A4(rx_data[24]), 
        .Y(n273) );
  INVX0_RVT U132 ( .A(n77), .Y(n79) );
  AO22X1_RVT U133 ( .A1(n80), .A2(rx_data[24]), .A3(n79), .A4(rx_data[28]), 
        .Y(n272) );
  AO22X1_RVT U134 ( .A1(n80), .A2(qspi_io_in[3]), .A3(n79), .A4(rx_data[3]), 
        .Y(n271) );
  AO22X1_RVT U135 ( .A1(n80), .A2(rx_data[3]), .A3(n79), .A4(rx_data[7]), .Y(
        n270) );
  AO22X1_RVT U136 ( .A1(n80), .A2(rx_data[7]), .A3(n79), .A4(rx_data[11]), .Y(
        n269) );
  AO22X1_RVT U137 ( .A1(n80), .A2(rx_data[11]), .A3(n79), .A4(rx_data[15]), 
        .Y(n268) );
  AO22X1_RVT U138 ( .A1(n80), .A2(rx_data[15]), .A3(n79), .A4(rx_data[19]), 
        .Y(n267) );
  AO22X1_RVT U139 ( .A1(n80), .A2(rx_data[19]), .A3(n79), .A4(rx_data[23]), 
        .Y(n266) );
  AO22X1_RVT U140 ( .A1(n80), .A2(rx_data[23]), .A3(n79), .A4(rx_data[27]), 
        .Y(n265) );
  AO22X1_RVT U141 ( .A1(n80), .A2(rx_data[27]), .A3(n79), .A4(rx_data[31]), 
        .Y(n264) );
  AO22X1_RVT U142 ( .A1(n80), .A2(qspi_io_in[2]), .A3(n79), .A4(rx_data[2]), 
        .Y(n263) );
  AO22X1_RVT U143 ( .A1(n80), .A2(rx_data[2]), .A3(n79), .A4(rx_data[6]), .Y(
        n262) );
  AO22X1_RVT U144 ( .A1(n80), .A2(rx_data[6]), .A3(n79), .A4(rx_data[10]), .Y(
        n261) );
  AO22X1_RVT U145 ( .A1(n80), .A2(rx_data[10]), .A3(n78), .A4(rx_data[14]), 
        .Y(n260) );
  AO22X1_RVT U146 ( .A1(n80), .A2(rx_data[14]), .A3(n79), .A4(rx_data[18]), 
        .Y(n259) );
  AO22X1_RVT U147 ( .A1(n80), .A2(rx_data[18]), .A3(n79), .A4(rx_data[22]), 
        .Y(n258) );
  AO22X1_RVT U148 ( .A1(n80), .A2(rx_data[22]), .A3(n76), .A4(rx_data[26]), 
        .Y(n257) );
  AO22X1_RVT U149 ( .A1(n80), .A2(rx_data[26]), .A3(n76), .A4(rx_data[30]), 
        .Y(n256) );
  AO22X1_RVT U150 ( .A1(n80), .A2(qspi_io_in[1]), .A3(n79), .A4(rx_data[1]), 
        .Y(n255) );
  AO22X1_RVT U151 ( .A1(n80), .A2(rx_data[1]), .A3(n76), .A4(rx_data[5]), .Y(
        n254) );
  AO22X1_RVT U152 ( .A1(n80), .A2(rx_data[5]), .A3(n78), .A4(rx_data[9]), .Y(
        n253) );
  AO22X1_RVT U153 ( .A1(n80), .A2(rx_data[9]), .A3(n76), .A4(rx_data[13]), .Y(
        n252) );
  AO22X1_RVT U154 ( .A1(n80), .A2(rx_data[13]), .A3(n78), .A4(rx_data[17]), 
        .Y(n251) );
  AO22X1_RVT U155 ( .A1(n80), .A2(rx_data[17]), .A3(n78), .A4(rx_data[21]), 
        .Y(n250) );
  AO22X1_RVT U156 ( .A1(n80), .A2(rx_data[21]), .A3(n78), .A4(rx_data[25]), 
        .Y(n249) );
  AO22X1_RVT U157 ( .A1(n80), .A2(rx_data[25]), .A3(n79), .A4(rx_data[29]), 
        .Y(n248) );
  AND4X1_RVT U158 ( .A1(state[1]), .A2(state[0]), .A3(state[2]), .A4(n135), 
        .Y(n84) );
  NAND2X0_RVT U159 ( .A1(n213), .A2(n81), .Y(n83) );
  OA21X1_RVT U160 ( .A1(n84), .A2(n83), .A3(n82), .Y(n190) );
  INVX0_RVT U161 ( .A(n190), .Y(n195) );
  INVX0_RVT U162 ( .A(n195), .Y(n183) );
  AND2X1_RVT U163 ( .A1(n136), .A2(n85), .Y(n166) );
  NBUFFX2_RVT U164 ( .A(n166), .Y(n192) );
  AND4X1_RVT U165 ( .A1(n89), .A2(state[1]), .A3(state[0]), .A4(n200), .Y(n126) );
  AO21X1_RVT U166 ( .A1(n86), .A2(n127), .A3(n126), .Y(n188) );
  NBUFFX2_RVT U167 ( .A(n188), .Y(n193) );
  AO22X1_RVT U168 ( .A1(n192), .A2(tx_data[0]), .A3(addr_in[0]), .A4(n193), 
        .Y(n87) );
  AO22X1_RVT U169 ( .A1(n183), .A2(sreg[0]), .A3(n195), .A4(n87), .Y(n247) );
  OA21X1_RVT U170 ( .A1(state[0]), .A2(n88), .A3(state[2]), .Y(n178) );
  AOI22X1_RVT U171 ( .A1(n136), .A2(tx_data[31]), .A3(n178), .A4(sreg[27]), 
        .Y(n93) );
  NAND2X0_RVT U172 ( .A1(state[1]), .A2(n89), .Y(n90) );
  AND3X1_RVT U173 ( .A1(state[0]), .A2(n200), .A3(n90), .Y(n182) );
  NBUFFX2_RVT U174 ( .A(n182), .Y(n191) );
  AO21X1_RVT U175 ( .A1(n127), .A2(n91), .A3(n126), .Y(n116) );
  AOI22X1_RVT U176 ( .A1(sreg[30]), .A2(n191), .A3(addr_in[31]), .A4(n116), 
        .Y(n92) );
  NAND2X0_RVT U177 ( .A1(n135), .A2(n136), .Y(n100) );
  INVX0_RVT U178 ( .A(n125), .Y(n95) );
  NAND2X0_RVT U179 ( .A1(n95), .A2(n127), .Y(n113) );
  NAND4X0_RVT U180 ( .A1(n93), .A2(n92), .A3(n100), .A4(n113), .Y(n94) );
  AO22X1_RVT U181 ( .A1(n190), .A2(sreg[31]), .A3(n195), .A4(n94), .Y(n246) );
  AOI22X1_RVT U182 ( .A1(n182), .A2(sreg[29]), .A3(n192), .A4(tx_data[30]), 
        .Y(n98) );
  NBUFFX2_RVT U183 ( .A(n178), .Y(n181) );
  AOI22X1_RVT U184 ( .A1(n95), .A2(n127), .A3(n181), .A4(sreg[26]), .Y(n97) );
  NAND2X0_RVT U185 ( .A1(addr_in[30]), .A2(n116), .Y(n96) );
  NAND3X0_RVT U186 ( .A1(n98), .A2(n97), .A3(n96), .Y(n99) );
  AO22X1_RVT U187 ( .A1(n190), .A2(sreg[30]), .A3(n195), .A4(n99), .Y(n245) );
  INVX0_RVT U188 ( .A(n190), .Y(n185) );
  NAND2X0_RVT U189 ( .A1(n185), .A2(n100), .Y(n124) );
  INVX0_RVT U190 ( .A(n133), .Y(n102) );
  NAND2X0_RVT U191 ( .A1(n178), .A2(sreg[25]), .Y(n101) );
  AND3X1_RVT U192 ( .A1(n113), .A2(n102), .A3(n101), .Y(n105) );
  AOI22X1_RVT U193 ( .A1(n136), .A2(tx_data[29]), .A3(n191), .A4(sreg[28]), 
        .Y(n104) );
  NAND2X0_RVT U194 ( .A1(addr_in[29]), .A2(n116), .Y(n103) );
  NAND3X0_RVT U195 ( .A1(n105), .A2(n104), .A3(n103), .Y(n106) );
  OA22X1_RVT U196 ( .A1(sreg[29]), .A2(n185), .A3(n124), .A4(n106), .Y(n244)
         );
  INVX0_RVT U197 ( .A(n190), .Y(n173) );
  NAND2X0_RVT U198 ( .A1(n192), .A2(tx_data[28]), .Y(n109) );
  NAND2X0_RVT U199 ( .A1(n182), .A2(sreg[27]), .Y(n108) );
  NAND2X0_RVT U200 ( .A1(n133), .A2(n107), .Y(n120) );
  NAND3X0_RVT U201 ( .A1(n109), .A2(n108), .A3(n120), .Y(n111) );
  AO22X1_RVT U202 ( .A1(n178), .A2(sreg[24]), .A3(addr_in[28]), .A4(n193), .Y(
        n110) );
  INVX0_RVT U203 ( .A(n195), .Y(n196) );
  AO222X1_RVT U204 ( .A1(n173), .A2(n111), .A3(n185), .A4(n110), .A5(sreg[28]), 
        .A6(n196), .Y(n243) );
  AOI22X1_RVT U205 ( .A1(n191), .A2(sreg[26]), .A3(n192), .A4(tx_data[27]), 
        .Y(n114) );
  NAND2X0_RVT U206 ( .A1(n181), .A2(sreg[23]), .Y(n112) );
  NAND3X0_RVT U207 ( .A1(n114), .A2(n113), .A3(n112), .Y(n115) );
  AO21X1_RVT U208 ( .A1(addr_in[27]), .A2(n116), .A3(n115), .Y(n117) );
  AO22X1_RVT U209 ( .A1(n196), .A2(sreg[27]), .A3(n195), .A4(n117), .Y(n242)
         );
  AOI22X1_RVT U210 ( .A1(n118), .A2(n127), .A3(n178), .A4(sreg[22]), .Y(n122)
         );
  AOI22X1_RVT U211 ( .A1(n136), .A2(tx_data[26]), .A3(n191), .A4(sreg[25]), 
        .Y(n121) );
  OAI21X1_RVT U212 ( .A1(n127), .A2(n126), .A3(addr_in[26]), .Y(n119) );
  NAND4X0_RVT U213 ( .A1(n122), .A2(n121), .A3(n120), .A4(n119), .Y(n123) );
  OA22X1_RVT U214 ( .A1(sreg[26]), .A2(n185), .A3(n124), .A4(n123), .Y(n241)
         );
  OA221X1_RVT U215 ( .A1(n126), .A2(n127), .A3(n126), .A4(n125), .A5(
        addr_in[25]), .Y(n130) );
  AO22X1_RVT U216 ( .A1(write_op), .A2(n127), .A3(n191), .A4(sreg[24]), .Y(
        n129) );
  AO22X1_RVT U217 ( .A1(n178), .A2(sreg[21]), .A3(n192), .A4(tx_data[25]), .Y(
        n128) );
  OR3X1_RVT U218 ( .A1(n130), .A2(n129), .A3(n128), .Y(n131) );
  AO22X1_RVT U219 ( .A1(n196), .A2(sreg[25]), .A3(n195), .A4(n131), .Y(n240)
         );
  INVX0_RVT U220 ( .A(n190), .Y(n160) );
  AO22X1_RVT U221 ( .A1(n191), .A2(sreg[23]), .A3(n181), .A4(sreg[20]), .Y(
        n138) );
  AO22X1_RVT U222 ( .A1(n133), .A2(n132), .A3(addr_in[24]), .A4(n188), .Y(n134) );
  AO221X1_RVT U223 ( .A1(n136), .A2(n135), .A3(n136), .A4(tx_data[24]), .A5(
        n134), .Y(n137) );
  AO222X1_RVT U224 ( .A1(n160), .A2(n138), .A3(n185), .A4(n137), .A5(sreg[24]), 
        .A6(n196), .Y(n239) );
  AO22X1_RVT U225 ( .A1(n191), .A2(sreg[22]), .A3(n181), .A4(sreg[19]), .Y(
        n140) );
  AO22X1_RVT U226 ( .A1(n166), .A2(tx_data[23]), .A3(addr_in[23]), .A4(n193), 
        .Y(n139) );
  AO222X1_RVT U227 ( .A1(n160), .A2(n140), .A3(n185), .A4(n139), .A5(sreg[23]), 
        .A6(n196), .Y(n238) );
  AO22X1_RVT U228 ( .A1(n191), .A2(sreg[21]), .A3(n181), .A4(sreg[18]), .Y(
        n142) );
  AO22X1_RVT U229 ( .A1(n166), .A2(tx_data[22]), .A3(addr_in[22]), .A4(n193), 
        .Y(n141) );
  AO222X1_RVT U230 ( .A1(n160), .A2(n142), .A3(n185), .A4(n141), .A5(sreg[22]), 
        .A6(n196), .Y(n237) );
  AO22X1_RVT U231 ( .A1(n182), .A2(sreg[20]), .A3(n181), .A4(sreg[17]), .Y(
        n144) );
  AO22X1_RVT U232 ( .A1(n166), .A2(tx_data[21]), .A3(addr_in[21]), .A4(n193), 
        .Y(n143) );
  AO222X1_RVT U233 ( .A1(n160), .A2(n144), .A3(n185), .A4(n143), .A5(sreg[21]), 
        .A6(n196), .Y(n236) );
  AO22X1_RVT U234 ( .A1(n182), .A2(sreg[19]), .A3(n181), .A4(sreg[16]), .Y(
        n146) );
  AO22X1_RVT U235 ( .A1(n166), .A2(tx_data[20]), .A3(addr_in[20]), .A4(n193), 
        .Y(n145) );
  AO222X1_RVT U236 ( .A1(n160), .A2(n146), .A3(n160), .A4(n145), .A5(sreg[20]), 
        .A6(n196), .Y(n235) );
  AO22X1_RVT U237 ( .A1(n182), .A2(sreg[18]), .A3(n181), .A4(sreg[15]), .Y(
        n148) );
  AO22X1_RVT U238 ( .A1(n166), .A2(tx_data[19]), .A3(addr_in[19]), .A4(n193), 
        .Y(n147) );
  AO222X1_RVT U239 ( .A1(n173), .A2(n148), .A3(n160), .A4(n147), .A5(sreg[19]), 
        .A6(n196), .Y(n234) );
  AO22X1_RVT U240 ( .A1(n191), .A2(sreg[17]), .A3(n181), .A4(sreg[14]), .Y(
        n150) );
  AO22X1_RVT U241 ( .A1(n166), .A2(tx_data[18]), .A3(addr_in[18]), .A4(n193), 
        .Y(n149) );
  AO222X1_RVT U242 ( .A1(n173), .A2(n150), .A3(n160), .A4(n149), .A5(sreg[18]), 
        .A6(n196), .Y(n233) );
  AO22X1_RVT U243 ( .A1(n191), .A2(sreg[16]), .A3(n181), .A4(sreg[13]), .Y(
        n152) );
  AO22X1_RVT U244 ( .A1(n166), .A2(tx_data[17]), .A3(addr_in[17]), .A4(n193), 
        .Y(n151) );
  AO222X1_RVT U245 ( .A1(n173), .A2(n152), .A3(n160), .A4(n151), .A5(sreg[17]), 
        .A6(n196), .Y(n232) );
  AO22X1_RVT U246 ( .A1(n191), .A2(sreg[15]), .A3(n181), .A4(sreg[12]), .Y(
        n154) );
  AO22X1_RVT U247 ( .A1(n166), .A2(tx_data[16]), .A3(addr_in[16]), .A4(n188), 
        .Y(n153) );
  AO222X1_RVT U248 ( .A1(n173), .A2(n154), .A3(n160), .A4(n153), .A5(sreg[16]), 
        .A6(n183), .Y(n231) );
  AO22X1_RVT U249 ( .A1(n191), .A2(sreg[14]), .A3(n181), .A4(sreg[11]), .Y(
        n156) );
  AO22X1_RVT U250 ( .A1(n166), .A2(tx_data[15]), .A3(addr_in[15]), .A4(n193), 
        .Y(n155) );
  AO222X1_RVT U251 ( .A1(n173), .A2(n156), .A3(n160), .A4(n155), .A5(sreg[15]), 
        .A6(n183), .Y(n230) );
  AO22X1_RVT U252 ( .A1(n182), .A2(sreg[13]), .A3(n178), .A4(sreg[10]), .Y(
        n158) );
  AO22X1_RVT U253 ( .A1(n166), .A2(tx_data[14]), .A3(addr_in[14]), .A4(n188), 
        .Y(n157) );
  AO222X1_RVT U254 ( .A1(n173), .A2(n158), .A3(n160), .A4(n157), .A5(sreg[14]), 
        .A6(n183), .Y(n229) );
  AO22X1_RVT U255 ( .A1(n182), .A2(sreg[12]), .A3(n178), .A4(sreg[9]), .Y(n161) );
  AO22X1_RVT U256 ( .A1(n166), .A2(tx_data[13]), .A3(addr_in[13]), .A4(n188), 
        .Y(n159) );
  AO222X1_RVT U257 ( .A1(n173), .A2(n161), .A3(n160), .A4(n159), .A5(sreg[13]), 
        .A6(n183), .Y(n228) );
  AO22X1_RVT U258 ( .A1(n182), .A2(sreg[11]), .A3(n178), .A4(sreg[8]), .Y(n163) );
  AO22X1_RVT U259 ( .A1(n166), .A2(tx_data[12]), .A3(addr_in[12]), .A4(n188), 
        .Y(n162) );
  AO222X1_RVT U260 ( .A1(n173), .A2(n163), .A3(n185), .A4(n162), .A5(sreg[12]), 
        .A6(n183), .Y(n227) );
  AO22X1_RVT U261 ( .A1(n182), .A2(sreg[10]), .A3(n178), .A4(sreg[7]), .Y(n165) );
  AO22X1_RVT U262 ( .A1(n166), .A2(tx_data[11]), .A3(addr_in[11]), .A4(n188), 
        .Y(n164) );
  AO222X1_RVT U263 ( .A1(n173), .A2(n165), .A3(n185), .A4(n164), .A5(sreg[11]), 
        .A6(n183), .Y(n226) );
  AO22X1_RVT U264 ( .A1(n182), .A2(sreg[9]), .A3(n178), .A4(sreg[6]), .Y(n168)
         );
  AO22X1_RVT U265 ( .A1(n166), .A2(tx_data[10]), .A3(addr_in[10]), .A4(n188), 
        .Y(n167) );
  AO222X1_RVT U266 ( .A1(n173), .A2(n168), .A3(n185), .A4(n167), .A5(sreg[10]), 
        .A6(n183), .Y(n225) );
  AO22X1_RVT U267 ( .A1(n182), .A2(sreg[8]), .A3(n178), .A4(sreg[5]), .Y(n170)
         );
  AO22X1_RVT U268 ( .A1(n192), .A2(tx_data[9]), .A3(addr_in[9]), .A4(n188), 
        .Y(n169) );
  AO222X1_RVT U269 ( .A1(n173), .A2(n170), .A3(n185), .A4(n169), .A5(sreg[9]), 
        .A6(n196), .Y(n224) );
  AO22X1_RVT U270 ( .A1(n182), .A2(sreg[7]), .A3(n178), .A4(sreg[4]), .Y(n172)
         );
  AO22X1_RVT U271 ( .A1(n192), .A2(tx_data[8]), .A3(addr_in[8]), .A4(n188), 
        .Y(n171) );
  AO222X1_RVT U272 ( .A1(n173), .A2(n172), .A3(n185), .A4(n171), .A5(sreg[8]), 
        .A6(n183), .Y(n223) );
  AO22X1_RVT U273 ( .A1(n182), .A2(sreg[6]), .A3(n178), .A4(sreg[3]), .Y(n175)
         );
  AO22X1_RVT U274 ( .A1(n192), .A2(tx_data[7]), .A3(addr_in[7]), .A4(n188), 
        .Y(n174) );
  AO222X1_RVT U275 ( .A1(n195), .A2(n175), .A3(n185), .A4(n174), .A5(sreg[7]), 
        .A6(n183), .Y(n222) );
  AO22X1_RVT U276 ( .A1(n182), .A2(sreg[5]), .A3(n178), .A4(sreg[2]), .Y(n177)
         );
  AO22X1_RVT U277 ( .A1(n192), .A2(tx_data[6]), .A3(addr_in[6]), .A4(n188), 
        .Y(n176) );
  AO222X1_RVT U278 ( .A1(n195), .A2(n177), .A3(n185), .A4(n176), .A5(sreg[6]), 
        .A6(n183), .Y(n221) );
  AO22X1_RVT U279 ( .A1(n182), .A2(sreg[4]), .A3(n178), .A4(sreg[1]), .Y(n180)
         );
  AO22X1_RVT U280 ( .A1(n192), .A2(tx_data[5]), .A3(addr_in[5]), .A4(n188), 
        .Y(n179) );
  AO222X1_RVT U281 ( .A1(n195), .A2(n180), .A3(n185), .A4(n179), .A5(sreg[5]), 
        .A6(n183), .Y(n220) );
  AO22X1_RVT U282 ( .A1(n182), .A2(sreg[3]), .A3(n181), .A4(sreg[0]), .Y(n186)
         );
  AO22X1_RVT U283 ( .A1(n192), .A2(tx_data[4]), .A3(addr_in[4]), .A4(n188), 
        .Y(n184) );
  AO222X1_RVT U284 ( .A1(n195), .A2(n186), .A3(n185), .A4(n184), .A5(sreg[4]), 
        .A6(n183), .Y(n219) );
  AO222X1_RVT U285 ( .A1(n193), .A2(addr_in[3]), .A3(n192), .A4(tx_data[3]), 
        .A5(n191), .A6(sreg[2]), .Y(n187) );
  AO22X1_RVT U286 ( .A1(n190), .A2(sreg[3]), .A3(n195), .A4(n187), .Y(n218) );
  AO222X1_RVT U287 ( .A1(n188), .A2(addr_in[2]), .A3(n192), .A4(tx_data[2]), 
        .A5(n191), .A6(sreg[1]), .Y(n189) );
  AO22X1_RVT U288 ( .A1(n190), .A2(sreg[2]), .A3(n195), .A4(n189), .Y(n217) );
  AO222X1_RVT U289 ( .A1(n193), .A2(addr_in[1]), .A3(n192), .A4(tx_data[1]), 
        .A5(n191), .A6(sreg[0]), .Y(n194) );
  AO22X1_RVT U290 ( .A1(n196), .A2(sreg[1]), .A3(n195), .A4(n194), .Y(n215) );
endmodule


module ahb_wrapper ( HCLK, HRESETn, HSEL, HREADY, HADDR, HWDATA, HTRANS, 
        HWRITE, HRDATA, HREADYOUT, HRESP, qspi_cs_n, qspi_clk, qspi_data_oen, 
        qspi_data_out, qspi_data_in );
  input [31:0] HADDR;
  input [31:0] HWDATA;
  input [1:0] HTRANS;
  output [31:0] HRDATA;
  output [1:0] HRESP;
  output [3:0] qspi_data_out;
  input [3:0] qspi_data_in;
  input HCLK, HRESETn, HSEL, HREADY, HWRITE;
  output HREADYOUT, qspi_cs_n, qspi_clk, qspi_data_oen;
  wire   fsm_done, w_reg, pending, fsm_start, n8, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84,
         n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98,
         n99, n100, n101, n102, n103, n104, n105, n106, n107, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n119, n120, n121,
         n122, n123, n124;
  wire   [31:0] a_reg;
  wire   [31:0] ahb_rdata_reg;
  wire   [31:0] ahb_wdata_reg;
  wire   [31:0] fsm_rx;
  assign HRESP[0] = 1'b0;
  assign HRESP[1] = 1'b0;

  qspi_fsm u_core ( .clk(HCLK), .rst_n(HRESETn), .start(fsm_start), .write_op(
        w_reg), .addr_in(a_reg), .tx_data(ahb_wdata_reg), .tx_empty(1'b0), 
        .done(fsm_done), .qspi_cs_n(qspi_cs_n), .qspi_clk(qspi_clk), 
        .qspi_io_oe(qspi_data_oen), .qspi_io_out(qspi_data_out), .rx_data(
        fsm_rx), .qspi_io_in(qspi_data_in) );
  DFFARX1_RVT a_reg_reg_31_ ( .D(n103), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[31]) );
  DFFARX1_RVT a_reg_reg_30_ ( .D(n102), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[30]) );
  DFFARX1_RVT a_reg_reg_29_ ( .D(n101), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[29]) );
  DFFARX1_RVT a_reg_reg_28_ ( .D(n100), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[28]) );
  DFFARX1_RVT a_reg_reg_27_ ( .D(n99), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[27]) );
  DFFARX1_RVT a_reg_reg_26_ ( .D(n98), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[26]) );
  DFFARX1_RVT a_reg_reg_25_ ( .D(n97), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[25]) );
  DFFARX1_RVT a_reg_reg_24_ ( .D(n96), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[24]) );
  DFFARX1_RVT a_reg_reg_23_ ( .D(n95), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[23]) );
  DFFARX1_RVT a_reg_reg_22_ ( .D(n94), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[22]) );
  DFFARX1_RVT a_reg_reg_21_ ( .D(n93), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[21]) );
  DFFARX1_RVT a_reg_reg_20_ ( .D(n92), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[20]) );
  DFFARX1_RVT a_reg_reg_19_ ( .D(n91), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[19]) );
  DFFARX1_RVT a_reg_reg_18_ ( .D(n90), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[18]) );
  DFFARX1_RVT a_reg_reg_17_ ( .D(n89), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[17]) );
  DFFARX1_RVT a_reg_reg_16_ ( .D(n88), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[16]) );
  DFFARX1_RVT a_reg_reg_15_ ( .D(n87), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[15]) );
  DFFARX1_RVT a_reg_reg_14_ ( .D(n86), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[14]) );
  DFFARX1_RVT a_reg_reg_13_ ( .D(n85), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[13]) );
  DFFARX1_RVT a_reg_reg_12_ ( .D(n84), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[12]) );
  DFFARX1_RVT a_reg_reg_11_ ( .D(n83), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[11]) );
  DFFARX1_RVT a_reg_reg_10_ ( .D(n82), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[10]) );
  DFFARX1_RVT a_reg_reg_9_ ( .D(n81), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[9])
         );
  DFFARX1_RVT a_reg_reg_8_ ( .D(n80), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[8])
         );
  DFFARX1_RVT a_reg_reg_7_ ( .D(n79), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[7])
         );
  DFFARX1_RVT a_reg_reg_6_ ( .D(n78), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[6])
         );
  DFFARX1_RVT a_reg_reg_5_ ( .D(n77), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[5])
         );
  DFFARX1_RVT a_reg_reg_4_ ( .D(n76), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[4])
         );
  DFFARX1_RVT a_reg_reg_3_ ( .D(n75), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[3])
         );
  DFFARX1_RVT a_reg_reg_2_ ( .D(n74), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[2])
         );
  DFFARX1_RVT a_reg_reg_1_ ( .D(n73), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[1])
         );
  DFFARX1_RVT a_reg_reg_0_ ( .D(n105), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[0]) );
  DFFARX1_RVT w_reg_reg ( .D(n104), .CLK(HCLK), .RSTB(HRESETn), .Q(w_reg), 
        .QN(n123) );
  DFFARX1_RVT fsm_start_reg ( .D(n124), .CLK(HCLK), .RSTB(HRESETn), .Q(
        fsm_start) );
  DFFARX1_RVT fsm_done_q_reg ( .D(fsm_done), .CLK(HCLK), .RSTB(HRESETn), .QN(
        n122) );
  DFFARX1_RVT pending_reg ( .D(n72), .CLK(HCLK), .RSTB(HRESETn), .Q(pending)
         );
  DFFARX1_RVT ahb_rdata_reg_reg_31_ ( .D(n71), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[31]) );
  DFFARX1_RVT ahb_rdata_reg_reg_30_ ( .D(n70), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[30]) );
  DFFARX1_RVT ahb_rdata_reg_reg_29_ ( .D(n69), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[29]) );
  DFFARX1_RVT ahb_rdata_reg_reg_28_ ( .D(n68), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[28]) );
  DFFARX1_RVT ahb_rdata_reg_reg_27_ ( .D(n67), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[27]) );
  DFFARX1_RVT ahb_rdata_reg_reg_26_ ( .D(n66), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[26]) );
  DFFARX1_RVT ahb_rdata_reg_reg_25_ ( .D(n65), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[25]) );
  DFFARX1_RVT ahb_rdata_reg_reg_24_ ( .D(n64), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[24]) );
  DFFARX1_RVT ahb_rdata_reg_reg_23_ ( .D(n63), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[23]) );
  DFFARX1_RVT ahb_rdata_reg_reg_22_ ( .D(n62), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[22]) );
  DFFARX1_RVT ahb_rdata_reg_reg_21_ ( .D(n61), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[21]) );
  DFFARX1_RVT ahb_rdata_reg_reg_20_ ( .D(n60), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[20]) );
  DFFARX1_RVT ahb_rdata_reg_reg_19_ ( .D(n59), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[19]) );
  DFFARX1_RVT ahb_rdata_reg_reg_18_ ( .D(n58), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[18]) );
  DFFARX1_RVT ahb_rdata_reg_reg_17_ ( .D(n57), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[17]) );
  DFFARX1_RVT ahb_rdata_reg_reg_16_ ( .D(n56), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[16]) );
  DFFARX1_RVT ahb_rdata_reg_reg_15_ ( .D(n55), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[15]) );
  DFFARX1_RVT ahb_rdata_reg_reg_14_ ( .D(n54), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[14]) );
  DFFARX1_RVT ahb_rdata_reg_reg_13_ ( .D(n53), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[13]) );
  DFFARX1_RVT ahb_rdata_reg_reg_12_ ( .D(n52), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[12]) );
  DFFARX1_RVT ahb_rdata_reg_reg_11_ ( .D(n51), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[11]) );
  DFFARX1_RVT ahb_rdata_reg_reg_10_ ( .D(n50), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[10]) );
  DFFARX1_RVT ahb_rdata_reg_reg_9_ ( .D(n49), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[9]) );
  DFFARX1_RVT ahb_rdata_reg_reg_8_ ( .D(n48), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[8]) );
  DFFARX1_RVT ahb_rdata_reg_reg_7_ ( .D(n47), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[7]) );
  DFFARX1_RVT ahb_rdata_reg_reg_6_ ( .D(n46), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[6]) );
  DFFARX1_RVT ahb_rdata_reg_reg_5_ ( .D(n45), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[5]) );
  DFFARX1_RVT ahb_rdata_reg_reg_4_ ( .D(n44), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[4]) );
  DFFARX1_RVT ahb_rdata_reg_reg_3_ ( .D(n43), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[3]) );
  DFFARX1_RVT ahb_rdata_reg_reg_2_ ( .D(n42), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[2]) );
  DFFARX1_RVT ahb_rdata_reg_reg_1_ ( .D(n41), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[1]) );
  DFFARX1_RVT ahb_rdata_reg_reg_0_ ( .D(n40), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_rdata_reg[0]) );
  DFFARX1_RVT ahb_wdata_reg_reg_0_ ( .D(n39), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[0]) );
  DFFARX1_RVT ahb_wdata_reg_reg_31_ ( .D(n38), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[31]) );
  DFFARX1_RVT ahb_wdata_reg_reg_30_ ( .D(n37), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[30]) );
  DFFARX1_RVT ahb_wdata_reg_reg_29_ ( .D(n36), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[29]) );
  DFFARX1_RVT ahb_wdata_reg_reg_28_ ( .D(n35), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[28]) );
  DFFARX1_RVT ahb_wdata_reg_reg_27_ ( .D(n34), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[27]) );
  DFFARX1_RVT ahb_wdata_reg_reg_26_ ( .D(n33), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[26]) );
  DFFARX1_RVT ahb_wdata_reg_reg_25_ ( .D(n32), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[25]) );
  DFFARX1_RVT ahb_wdata_reg_reg_24_ ( .D(n31), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[24]) );
  DFFARX1_RVT ahb_wdata_reg_reg_23_ ( .D(n30), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[23]) );
  DFFARX1_RVT ahb_wdata_reg_reg_22_ ( .D(n29), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[22]) );
  DFFARX1_RVT ahb_wdata_reg_reg_21_ ( .D(n28), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[21]) );
  DFFARX1_RVT ahb_wdata_reg_reg_20_ ( .D(n27), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[20]) );
  DFFARX1_RVT ahb_wdata_reg_reg_19_ ( .D(n26), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[19]) );
  DFFARX1_RVT ahb_wdata_reg_reg_18_ ( .D(n25), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[18]) );
  DFFARX1_RVT ahb_wdata_reg_reg_17_ ( .D(n24), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[17]) );
  DFFARX1_RVT ahb_wdata_reg_reg_16_ ( .D(n23), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[16]) );
  DFFARX1_RVT ahb_wdata_reg_reg_15_ ( .D(n22), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[15]) );
  DFFARX1_RVT ahb_wdata_reg_reg_14_ ( .D(n21), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[14]) );
  DFFARX1_RVT ahb_wdata_reg_reg_13_ ( .D(n20), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[13]) );
  DFFARX1_RVT ahb_wdata_reg_reg_12_ ( .D(n19), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[12]) );
  DFFARX1_RVT ahb_wdata_reg_reg_11_ ( .D(n18), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[11]) );
  DFFARX1_RVT ahb_wdata_reg_reg_10_ ( .D(n17), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[10]) );
  DFFARX1_RVT ahb_wdata_reg_reg_9_ ( .D(n16), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[9]) );
  DFFARX1_RVT ahb_wdata_reg_reg_8_ ( .D(n15), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[8]) );
  DFFARX1_RVT ahb_wdata_reg_reg_7_ ( .D(n14), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[7]) );
  DFFARX1_RVT ahb_wdata_reg_reg_6_ ( .D(n13), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[6]) );
  DFFARX1_RVT ahb_wdata_reg_reg_5_ ( .D(n12), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[5]) );
  DFFARX1_RVT ahb_wdata_reg_reg_4_ ( .D(n11), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[4]) );
  DFFARX1_RVT ahb_wdata_reg_reg_3_ ( .D(n10), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[3]) );
  DFFARX1_RVT ahb_wdata_reg_reg_2_ ( .D(n9), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[2]) );
  DFFARX1_RVT ahb_wdata_reg_reg_1_ ( .D(n8), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ahb_wdata_reg[1]) );
  NAND2X0_RVT U143 ( .A1(fsm_done), .A2(n123), .Y(n112) );
  NBUFFX2_RVT U144 ( .A(n123), .Y(n106) );
  NAND3X0_RVT U145 ( .A1(HTRANS[1]), .A2(HSEL), .A3(HREADY), .Y(n107) );
  INVX0_RVT U146 ( .A(n107), .Y(n124) );
  AND2X1_RVT U147 ( .A1(ahb_rdata_reg[22]), .A2(n106), .Y(HRDATA[22]) );
  AND2X1_RVT U148 ( .A1(ahb_rdata_reg[19]), .A2(n106), .Y(HRDATA[19]) );
  AND2X1_RVT U149 ( .A1(ahb_rdata_reg[20]), .A2(n106), .Y(HRDATA[20]) );
  AND2X1_RVT U150 ( .A1(ahb_rdata_reg[11]), .A2(n106), .Y(HRDATA[11]) );
  AND2X1_RVT U151 ( .A1(ahb_rdata_reg[12]), .A2(n106), .Y(HRDATA[12]) );
  AND2X1_RVT U152 ( .A1(ahb_rdata_reg[13]), .A2(n106), .Y(HRDATA[13]) );
  AND2X1_RVT U153 ( .A1(ahb_rdata_reg[14]), .A2(n106), .Y(HRDATA[14]) );
  AND2X1_RVT U154 ( .A1(ahb_rdata_reg[15]), .A2(n106), .Y(HRDATA[15]) );
  AND2X1_RVT U155 ( .A1(ahb_rdata_reg[16]), .A2(n106), .Y(HRDATA[16]) );
  AND2X1_RVT U156 ( .A1(ahb_rdata_reg[21]), .A2(n106), .Y(HRDATA[21]) );
  AND2X1_RVT U157 ( .A1(ahb_rdata_reg[18]), .A2(n106), .Y(HRDATA[18]) );
  AND2X1_RVT U158 ( .A1(ahb_rdata_reg[23]), .A2(n106), .Y(HRDATA[23]) );
  AND2X1_RVT U159 ( .A1(ahb_rdata_reg[31]), .A2(n106), .Y(HRDATA[31]) );
  AND2X1_RVT U160 ( .A1(ahb_rdata_reg[26]), .A2(n106), .Y(HRDATA[26]) );
  AND2X1_RVT U161 ( .A1(ahb_rdata_reg[27]), .A2(n106), .Y(HRDATA[27]) );
  AND2X1_RVT U162 ( .A1(ahb_rdata_reg[17]), .A2(n106), .Y(HRDATA[17]) );
  AND2X1_RVT U163 ( .A1(ahb_rdata_reg[29]), .A2(n106), .Y(HRDATA[29]) );
  AND2X1_RVT U164 ( .A1(ahb_rdata_reg[25]), .A2(n106), .Y(HRDATA[25]) );
  AND2X1_RVT U165 ( .A1(ahb_rdata_reg[0]), .A2(n123), .Y(HRDATA[0]) );
  AND2X1_RVT U166 ( .A1(ahb_rdata_reg[1]), .A2(n123), .Y(HRDATA[1]) );
  AND2X1_RVT U167 ( .A1(ahb_rdata_reg[2]), .A2(n123), .Y(HRDATA[2]) );
  AND2X1_RVT U168 ( .A1(ahb_rdata_reg[3]), .A2(n123), .Y(HRDATA[3]) );
  AND2X1_RVT U169 ( .A1(ahb_rdata_reg[4]), .A2(n123), .Y(HRDATA[4]) );
  AND2X1_RVT U170 ( .A1(ahb_rdata_reg[5]), .A2(n123), .Y(HRDATA[5]) );
  AND2X1_RVT U171 ( .A1(ahb_rdata_reg[6]), .A2(n123), .Y(HRDATA[6]) );
  AND2X1_RVT U172 ( .A1(ahb_rdata_reg[7]), .A2(n123), .Y(HRDATA[7]) );
  AND2X1_RVT U173 ( .A1(ahb_rdata_reg[8]), .A2(n123), .Y(HRDATA[8]) );
  AND2X1_RVT U174 ( .A1(ahb_rdata_reg[9]), .A2(n123), .Y(HRDATA[9]) );
  AND2X1_RVT U175 ( .A1(ahb_rdata_reg[10]), .A2(n123), .Y(HRDATA[10]) );
  AND2X1_RVT U176 ( .A1(ahb_rdata_reg[24]), .A2(n123), .Y(HRDATA[24]) );
  AND2X1_RVT U177 ( .A1(ahb_rdata_reg[28]), .A2(n123), .Y(HRDATA[28]) );
  AND2X1_RVT U178 ( .A1(ahb_rdata_reg[30]), .A2(n123), .Y(HRDATA[30]) );
  INVX0_RVT U180 ( .A(n107), .Y(n109) );
  INVX0_RVT U181 ( .A(n109), .Y(n111) );
  AO22X1_RVT U182 ( .A1(n124), .A2(HADDR[0]), .A3(n111), .A4(a_reg[0]), .Y(
        n105) );
  INVX0_RVT U183 ( .A(n109), .Y(n108) );
  AO22X1_RVT U184 ( .A1(n124), .A2(HWRITE), .A3(n108), .A4(w_reg), .Y(n104) );
  AO22X1_RVT U185 ( .A1(n124), .A2(HADDR[31]), .A3(n107), .A4(a_reg[31]), .Y(
        n103) );
  INVX0_RVT U186 ( .A(n107), .Y(n110) );
  AO22X1_RVT U187 ( .A1(n110), .A2(HADDR[30]), .A3(n107), .A4(a_reg[30]), .Y(
        n102) );
  AO22X1_RVT U188 ( .A1(n110), .A2(HADDR[29]), .A3(n107), .A4(a_reg[29]), .Y(
        n101) );
  AO22X1_RVT U189 ( .A1(n110), .A2(HADDR[28]), .A3(n107), .A4(a_reg[28]), .Y(
        n100) );
  AO22X1_RVT U190 ( .A1(n110), .A2(HADDR[27]), .A3(n111), .A4(a_reg[27]), .Y(
        n99) );
  AO22X1_RVT U191 ( .A1(n110), .A2(HADDR[26]), .A3(n111), .A4(a_reg[26]), .Y(
        n98) );
  AO22X1_RVT U192 ( .A1(n110), .A2(HADDR[25]), .A3(n111), .A4(a_reg[25]), .Y(
        n97) );
  AO22X1_RVT U193 ( .A1(n124), .A2(HADDR[24]), .A3(n108), .A4(a_reg[24]), .Y(
        n96) );
  AO22X1_RVT U194 ( .A1(n124), .A2(HADDR[23]), .A3(n111), .A4(a_reg[23]), .Y(
        n95) );
  AO22X1_RVT U195 ( .A1(n124), .A2(HADDR[22]), .A3(n108), .A4(a_reg[22]), .Y(
        n94) );
  AO22X1_RVT U196 ( .A1(n124), .A2(HADDR[21]), .A3(n108), .A4(a_reg[21]), .Y(
        n93) );
  AO22X1_RVT U197 ( .A1(n124), .A2(HADDR[20]), .A3(n108), .A4(a_reg[20]), .Y(
        n92) );
  AO22X1_RVT U198 ( .A1(n124), .A2(HADDR[19]), .A3(n108), .A4(a_reg[19]), .Y(
        n91) );
  AO22X1_RVT U199 ( .A1(n124), .A2(HADDR[18]), .A3(n108), .A4(a_reg[18]), .Y(
        n90) );
  AO22X1_RVT U200 ( .A1(n124), .A2(HADDR[17]), .A3(n108), .A4(a_reg[17]), .Y(
        n89) );
  AO22X1_RVT U201 ( .A1(n124), .A2(HADDR[16]), .A3(n108), .A4(a_reg[16]), .Y(
        n88) );
  AO22X1_RVT U202 ( .A1(n124), .A2(HADDR[15]), .A3(n108), .A4(a_reg[15]), .Y(
        n87) );
  AO22X1_RVT U203 ( .A1(n124), .A2(HADDR[14]), .A3(n108), .A4(a_reg[14]), .Y(
        n86) );
  AO22X1_RVT U204 ( .A1(n109), .A2(HADDR[13]), .A3(n108), .A4(a_reg[13]), .Y(
        n85) );
  AO22X1_RVT U205 ( .A1(n109), .A2(HADDR[12]), .A3(n108), .A4(a_reg[12]), .Y(
        n84) );
  AO22X1_RVT U206 ( .A1(n109), .A2(HADDR[11]), .A3(n108), .A4(a_reg[11]), .Y(
        n83) );
  AO22X1_RVT U207 ( .A1(n109), .A2(HADDR[10]), .A3(n108), .A4(a_reg[10]), .Y(
        n82) );
  AO22X1_RVT U208 ( .A1(n110), .A2(HADDR[9]), .A3(n111), .A4(a_reg[9]), .Y(n81) );
  AO22X1_RVT U209 ( .A1(n110), .A2(HADDR[8]), .A3(n111), .A4(a_reg[8]), .Y(n80) );
  AO22X1_RVT U210 ( .A1(n110), .A2(HADDR[7]), .A3(n111), .A4(a_reg[7]), .Y(n79) );
  AO22X1_RVT U211 ( .A1(n110), .A2(HADDR[6]), .A3(n111), .A4(a_reg[6]), .Y(n78) );
  AO22X1_RVT U212 ( .A1(n110), .A2(HADDR[5]), .A3(n111), .A4(a_reg[5]), .Y(n77) );
  AO22X1_RVT U213 ( .A1(n110), .A2(HADDR[4]), .A3(n111), .A4(a_reg[4]), .Y(n76) );
  AO22X1_RVT U214 ( .A1(n110), .A2(HADDR[3]), .A3(n111), .A4(a_reg[3]), .Y(n75) );
  AO22X1_RVT U215 ( .A1(n110), .A2(HADDR[2]), .A3(n111), .A4(a_reg[2]), .Y(n74) );
  AO22X1_RVT U216 ( .A1(n110), .A2(HADDR[1]), .A3(n111), .A4(a_reg[1]), .Y(n73) );
  NAND2X0_RVT U217 ( .A1(pending), .A2(n122), .Y(HREADYOUT) );
  NAND2X0_RVT U218 ( .A1(n111), .A2(HREADYOUT), .Y(n72) );
  INVX0_RVT U219 ( .A(n112), .Y(n114) );
  AO22X1_RVT U220 ( .A1(n114), .A2(fsm_rx[31]), .A3(n112), .A4(
        ahb_rdata_reg[31]), .Y(n71) );
  AO22X1_RVT U221 ( .A1(n114), .A2(fsm_rx[30]), .A3(n112), .A4(
        ahb_rdata_reg[30]), .Y(n70) );
  AO22X1_RVT U222 ( .A1(n114), .A2(fsm_rx[29]), .A3(n112), .A4(
        ahb_rdata_reg[29]), .Y(n69) );
  AO22X1_RVT U223 ( .A1(n114), .A2(fsm_rx[28]), .A3(n112), .A4(
        ahb_rdata_reg[28]), .Y(n68) );
  INVX0_RVT U224 ( .A(n112), .Y(n116) );
  AO22X1_RVT U225 ( .A1(n116), .A2(fsm_rx[27]), .A3(n112), .A4(
        ahb_rdata_reg[27]), .Y(n67) );
  AO22X1_RVT U226 ( .A1(n116), .A2(fsm_rx[26]), .A3(n112), .A4(
        ahb_rdata_reg[26]), .Y(n66) );
  INVX0_RVT U227 ( .A(n116), .Y(n115) );
  AO22X1_RVT U228 ( .A1(n116), .A2(fsm_rx[25]), .A3(n115), .A4(
        ahb_rdata_reg[25]), .Y(n65) );
  AO22X1_RVT U229 ( .A1(n116), .A2(fsm_rx[24]), .A3(n115), .A4(
        ahb_rdata_reg[24]), .Y(n64) );
  AO22X1_RVT U230 ( .A1(n116), .A2(fsm_rx[23]), .A3(n115), .A4(
        ahb_rdata_reg[23]), .Y(n63) );
  AO22X1_RVT U231 ( .A1(n116), .A2(fsm_rx[22]), .A3(n115), .A4(
        ahb_rdata_reg[22]), .Y(n62) );
  AO22X1_RVT U232 ( .A1(n116), .A2(fsm_rx[21]), .A3(n115), .A4(
        ahb_rdata_reg[21]), .Y(n61) );
  INVX0_RVT U233 ( .A(n114), .Y(n113) );
  AO22X1_RVT U234 ( .A1(n116), .A2(fsm_rx[20]), .A3(n113), .A4(
        ahb_rdata_reg[20]), .Y(n60) );
  AO22X1_RVT U235 ( .A1(n116), .A2(fsm_rx[19]), .A3(n113), .A4(
        ahb_rdata_reg[19]), .Y(n59) );
  AO22X1_RVT U236 ( .A1(n116), .A2(fsm_rx[18]), .A3(n113), .A4(
        ahb_rdata_reg[18]), .Y(n58) );
  AO22X1_RVT U237 ( .A1(n116), .A2(fsm_rx[17]), .A3(n113), .A4(
        ahb_rdata_reg[17]), .Y(n57) );
  AO22X1_RVT U238 ( .A1(n116), .A2(fsm_rx[16]), .A3(n113), .A4(
        ahb_rdata_reg[16]), .Y(n56) );
  AO22X1_RVT U239 ( .A1(n114), .A2(fsm_rx[15]), .A3(n113), .A4(
        ahb_rdata_reg[15]), .Y(n55) );
  AO22X1_RVT U240 ( .A1(n114), .A2(fsm_rx[14]), .A3(n113), .A4(
        ahb_rdata_reg[14]), .Y(n54) );
  AO22X1_RVT U241 ( .A1(n114), .A2(fsm_rx[13]), .A3(n113), .A4(
        ahb_rdata_reg[13]), .Y(n53) );
  AO22X1_RVT U242 ( .A1(n114), .A2(fsm_rx[12]), .A3(n113), .A4(
        ahb_rdata_reg[12]), .Y(n52) );
  AO22X1_RVT U243 ( .A1(n114), .A2(fsm_rx[11]), .A3(n113), .A4(
        ahb_rdata_reg[11]), .Y(n51) );
  AO22X1_RVT U244 ( .A1(n114), .A2(fsm_rx[10]), .A3(n113), .A4(
        ahb_rdata_reg[10]), .Y(n50) );
  AO22X1_RVT U245 ( .A1(n114), .A2(fsm_rx[9]), .A3(n113), .A4(ahb_rdata_reg[9]), .Y(n49) );
  AO22X1_RVT U246 ( .A1(n114), .A2(fsm_rx[8]), .A3(n113), .A4(ahb_rdata_reg[8]), .Y(n48) );
  AO22X1_RVT U247 ( .A1(n116), .A2(fsm_rx[7]), .A3(n115), .A4(ahb_rdata_reg[7]), .Y(n47) );
  AO22X1_RVT U248 ( .A1(n114), .A2(fsm_rx[6]), .A3(n115), .A4(ahb_rdata_reg[6]), .Y(n46) );
  AO22X1_RVT U249 ( .A1(n116), .A2(fsm_rx[5]), .A3(n115), .A4(ahb_rdata_reg[5]), .Y(n45) );
  AO22X1_RVT U250 ( .A1(n114), .A2(fsm_rx[4]), .A3(n115), .A4(ahb_rdata_reg[4]), .Y(n44) );
  AO22X1_RVT U251 ( .A1(n116), .A2(fsm_rx[3]), .A3(n115), .A4(ahb_rdata_reg[3]), .Y(n43) );
  AO22X1_RVT U252 ( .A1(n114), .A2(fsm_rx[2]), .A3(n115), .A4(ahb_rdata_reg[2]), .Y(n42) );
  AO22X1_RVT U253 ( .A1(n114), .A2(fsm_rx[1]), .A3(n115), .A4(ahb_rdata_reg[1]), .Y(n41) );
  AO22X1_RVT U254 ( .A1(n116), .A2(fsm_rx[0]), .A3(n115), .A4(ahb_rdata_reg[0]), .Y(n40) );
  NAND2X0_RVT U255 ( .A1(w_reg), .A2(fsm_start), .Y(n117) );
  INVX0_RVT U256 ( .A(n117), .Y(n119) );
  AO22X1_RVT U257 ( .A1(n119), .A2(HWDATA[0]), .A3(n117), .A4(ahb_wdata_reg[0]), .Y(n39) );
  AO22X1_RVT U258 ( .A1(n119), .A2(HWDATA[31]), .A3(n117), .A4(
        ahb_wdata_reg[31]), .Y(n38) );
  AO22X1_RVT U259 ( .A1(n119), .A2(HWDATA[30]), .A3(n117), .A4(
        ahb_wdata_reg[30]), .Y(n37) );
  AO22X1_RVT U260 ( .A1(n119), .A2(HWDATA[29]), .A3(n117), .A4(
        ahb_wdata_reg[29]), .Y(n36) );
  INVX0_RVT U261 ( .A(n117), .Y(n121) );
  AO22X1_RVT U262 ( .A1(n121), .A2(HWDATA[28]), .A3(n117), .A4(
        ahb_wdata_reg[28]), .Y(n35) );
  AO22X1_RVT U263 ( .A1(n121), .A2(HWDATA[27]), .A3(n117), .A4(
        ahb_wdata_reg[27]), .Y(n34) );
  INVX0_RVT U264 ( .A(n121), .Y(n120) );
  AO22X1_RVT U265 ( .A1(n121), .A2(HWDATA[26]), .A3(n120), .A4(
        ahb_wdata_reg[26]), .Y(n33) );
  AO22X1_RVT U266 ( .A1(n121), .A2(HWDATA[25]), .A3(n120), .A4(
        ahb_wdata_reg[25]), .Y(n32) );
  AO22X1_RVT U267 ( .A1(n121), .A2(HWDATA[24]), .A3(n120), .A4(
        ahb_wdata_reg[24]), .Y(n31) );
  AO22X1_RVT U268 ( .A1(n121), .A2(HWDATA[23]), .A3(n120), .A4(
        ahb_wdata_reg[23]), .Y(n30) );
  AO22X1_RVT U269 ( .A1(n121), .A2(HWDATA[22]), .A3(n120), .A4(
        ahb_wdata_reg[22]), .Y(n29) );
  INVX0_RVT U270 ( .A(n119), .Y(n118) );
  AO22X1_RVT U271 ( .A1(n121), .A2(HWDATA[21]), .A3(n118), .A4(
        ahb_wdata_reg[21]), .Y(n28) );
  AO22X1_RVT U272 ( .A1(n121), .A2(HWDATA[20]), .A3(n118), .A4(
        ahb_wdata_reg[20]), .Y(n27) );
  AO22X1_RVT U273 ( .A1(n121), .A2(HWDATA[19]), .A3(n118), .A4(
        ahb_wdata_reg[19]), .Y(n26) );
  AO22X1_RVT U274 ( .A1(n121), .A2(HWDATA[18]), .A3(n118), .A4(
        ahb_wdata_reg[18]), .Y(n25) );
  AO22X1_RVT U275 ( .A1(n121), .A2(HWDATA[17]), .A3(n118), .A4(
        ahb_wdata_reg[17]), .Y(n24) );
  AO22X1_RVT U276 ( .A1(n119), .A2(HWDATA[16]), .A3(n118), .A4(
        ahb_wdata_reg[16]), .Y(n23) );
  AO22X1_RVT U277 ( .A1(n119), .A2(HWDATA[15]), .A3(n118), .A4(
        ahb_wdata_reg[15]), .Y(n22) );
  AO22X1_RVT U278 ( .A1(n119), .A2(HWDATA[14]), .A3(n118), .A4(
        ahb_wdata_reg[14]), .Y(n21) );
  AO22X1_RVT U279 ( .A1(n119), .A2(HWDATA[13]), .A3(n118), .A4(
        ahb_wdata_reg[13]), .Y(n20) );
  AO22X1_RVT U280 ( .A1(n119), .A2(HWDATA[12]), .A3(n118), .A4(
        ahb_wdata_reg[12]), .Y(n19) );
  AO22X1_RVT U281 ( .A1(n119), .A2(HWDATA[11]), .A3(n118), .A4(
        ahb_wdata_reg[11]), .Y(n18) );
  AO22X1_RVT U282 ( .A1(n119), .A2(HWDATA[10]), .A3(n118), .A4(
        ahb_wdata_reg[10]), .Y(n17) );
  AO22X1_RVT U283 ( .A1(n119), .A2(HWDATA[9]), .A3(n118), .A4(ahb_wdata_reg[9]), .Y(n16) );
  AO22X1_RVT U284 ( .A1(n121), .A2(HWDATA[8]), .A3(n120), .A4(ahb_wdata_reg[8]), .Y(n15) );
  AO22X1_RVT U285 ( .A1(n119), .A2(HWDATA[7]), .A3(n120), .A4(ahb_wdata_reg[7]), .Y(n14) );
  AO22X1_RVT U286 ( .A1(n121), .A2(HWDATA[6]), .A3(n120), .A4(ahb_wdata_reg[6]), .Y(n13) );
  AO22X1_RVT U287 ( .A1(n119), .A2(HWDATA[5]), .A3(n120), .A4(ahb_wdata_reg[5]), .Y(n12) );
  AO22X1_RVT U288 ( .A1(n121), .A2(HWDATA[4]), .A3(n120), .A4(ahb_wdata_reg[4]), .Y(n11) );
  AO22X1_RVT U289 ( .A1(n119), .A2(HWDATA[3]), .A3(n120), .A4(ahb_wdata_reg[3]), .Y(n10) );
  AO22X1_RVT U290 ( .A1(n119), .A2(HWDATA[2]), .A3(n120), .A4(ahb_wdata_reg[2]), .Y(n9) );
  AO22X1_RVT U291 ( .A1(n121), .A2(HWDATA[1]), .A3(n120), .A4(ahb_wdata_reg[1]), .Y(n8) );
endmodule

