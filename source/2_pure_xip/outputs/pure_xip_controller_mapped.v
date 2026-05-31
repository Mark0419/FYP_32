/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : V-2023.12-SP2
// Date      : Mon Jun  1 00:00:32 2026
/////////////////////////////////////////////////////////////


module qspi_pure_xip ( clk, rst_n, start, addr_in, done, qspi_cs_n, qspi_clk, 
        qspi_io_oe, qspi_io_out, rx_data, qspi_io_in );
  input [31:0] addr_in;
  output [3:0] qspi_io_out;
  output [31:0] rx_data;
  input [3:0] qspi_io_in;
  input clk, rst_n, start;
  output done, qspi_cs_n, qspi_clk, qspi_io_oe;
  wire   xip_active, N45, N46, N47, N48, N49, N50, N51, N246, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n119, n120, n121,
         n122, n123, n124, n125, n126, n127, n128, n129, n130, n131, n132,
         n133, n134, n135, n136, n137, n138, n139, n140, n141, n142, n143,
         n144, n145, n146, n147, n148, n149, n150, n151, n152, n153, n154,
         n155, n156, n157, n158, n159, n160, n161, n162, n163, n164, n165,
         n166, n167, n168, n169, n170, n171, n172, n1, n2, n3, n4, n5, n6, n7,
         n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49,
         n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63,
         n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77,
         n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91,
         n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103, n104,
         n105, n106, n107, n173, n174, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186, n187, n188, n189, n190, n191,
         n192, n193, n194, n195, n196, n197;
  wire   [2:0] next;
  wire   [2:0] state;
  wire   [5:0] cnt;
  wire   [31:0] sreg;

  DFFARX1_RVT xip_active_reg ( .D(n172), .CLK(clk), .RSTB(n192), .Q(xip_active) );
  DFFARX1_RVT state_reg_0_ ( .D(next[0]), .CLK(clk), .RSTB(n192), .Q(state[0]), 
        .QN(n187) );
  DFFARX1_RVT cnt_reg_0_ ( .D(N45), .CLK(clk), .RSTB(n192), .Q(cnt[0]), .QN(
        n189) );
  DFFARX1_RVT cnt_reg_1_ ( .D(N46), .CLK(clk), .RSTB(n192), .Q(cnt[1]), .QN(
        n186) );
  DFFARX1_RVT cnt_reg_2_ ( .D(N47), .CLK(clk), .RSTB(n192), .Q(cnt[2]), .QN(
        n188) );
  DFFARX1_RVT cnt_reg_3_ ( .D(N48), .CLK(clk), .RSTB(n192), .Q(cnt[3]), .QN(
        n190) );
  DFFARX1_RVT cnt_reg_4_ ( .D(N49), .CLK(clk), .RSTB(n192), .Q(cnt[4]) );
  DFFARX1_RVT cnt_reg_5_ ( .D(N50), .CLK(clk), .RSTB(n192), .Q(cnt[5]), .QN(
        n191) );
  DFFARX1_RVT state_reg_1_ ( .D(next[1]), .CLK(clk), .RSTB(n192), .Q(state[1]), 
        .QN(n185) );
  DFFARX1_RVT state_reg_2_ ( .D(next[2]), .CLK(clk), .RSTB(n192), .Q(state[2]), 
        .QN(n184) );
  DFFARX1_RVT rx_reg_reg_0_ ( .D(n171), .CLK(clk), .RSTB(n192), .Q(rx_data[0])
         );
  DFFARX1_RVT rx_reg_reg_4_ ( .D(n170), .CLK(clk), .RSTB(n192), .Q(rx_data[4])
         );
  DFFARX1_RVT rx_reg_reg_8_ ( .D(n169), .CLK(clk), .RSTB(n193), .Q(rx_data[8])
         );
  DFFARX1_RVT rx_reg_reg_12_ ( .D(n168), .CLK(clk), .RSTB(n193), .Q(
        rx_data[12]) );
  DFFARX1_RVT rx_reg_reg_16_ ( .D(n167), .CLK(clk), .RSTB(n193), .Q(
        rx_data[16]) );
  DFFARX1_RVT rx_reg_reg_20_ ( .D(n166), .CLK(clk), .RSTB(n193), .Q(
        rx_data[20]) );
  DFFARX1_RVT rx_reg_reg_24_ ( .D(n165), .CLK(clk), .RSTB(n193), .Q(
        rx_data[24]) );
  DFFARX1_RVT rx_reg_reg_28_ ( .D(n164), .CLK(clk), .RSTB(n193), .Q(
        rx_data[28]) );
  DFFARX1_RVT rx_reg_reg_3_ ( .D(n163), .CLK(clk), .RSTB(n193), .Q(rx_data[3])
         );
  DFFARX1_RVT rx_reg_reg_7_ ( .D(n162), .CLK(clk), .RSTB(n193), .Q(rx_data[7])
         );
  DFFARX1_RVT rx_reg_reg_11_ ( .D(n161), .CLK(clk), .RSTB(n193), .Q(
        rx_data[11]) );
  DFFARX1_RVT rx_reg_reg_15_ ( .D(n160), .CLK(clk), .RSTB(n193), .Q(
        rx_data[15]) );
  DFFARX1_RVT rx_reg_reg_19_ ( .D(n159), .CLK(clk), .RSTB(n193), .Q(
        rx_data[19]) );
  DFFARX1_RVT rx_reg_reg_23_ ( .D(n158), .CLK(clk), .RSTB(n193), .Q(
        rx_data[23]) );
  DFFARX1_RVT rx_reg_reg_27_ ( .D(n157), .CLK(clk), .RSTB(n193), .Q(
        rx_data[27]) );
  DFFARX1_RVT rx_reg_reg_31_ ( .D(n156), .CLK(clk), .RSTB(n197), .Q(
        rx_data[31]) );
  DFFARX1_RVT rx_reg_reg_2_ ( .D(n155), .CLK(clk), .RSTB(n197), .Q(rx_data[2])
         );
  DFFARX1_RVT rx_reg_reg_6_ ( .D(n154), .CLK(clk), .RSTB(n197), .Q(rx_data[6])
         );
  DFFARX1_RVT rx_reg_reg_10_ ( .D(n153), .CLK(clk), .RSTB(n197), .Q(
        rx_data[10]) );
  DFFARX1_RVT rx_reg_reg_14_ ( .D(n152), .CLK(clk), .RSTB(n197), .Q(
        rx_data[14]) );
  DFFARX1_RVT rx_reg_reg_18_ ( .D(n151), .CLK(clk), .RSTB(n197), .Q(
        rx_data[18]) );
  DFFARX1_RVT rx_reg_reg_22_ ( .D(n150), .CLK(clk), .RSTB(n197), .Q(
        rx_data[22]) );
  DFFARX1_RVT rx_reg_reg_26_ ( .D(n149), .CLK(clk), .RSTB(n197), .Q(
        rx_data[26]) );
  DFFARX1_RVT rx_reg_reg_30_ ( .D(n148), .CLK(clk), .RSTB(n197), .Q(
        rx_data[30]) );
  DFFARX1_RVT rx_reg_reg_1_ ( .D(n147), .CLK(clk), .RSTB(n197), .Q(rx_data[1])
         );
  DFFARX1_RVT rx_reg_reg_5_ ( .D(n146), .CLK(clk), .RSTB(n197), .Q(rx_data[5])
         );
  DFFARX1_RVT rx_reg_reg_9_ ( .D(n145), .CLK(clk), .RSTB(n197), .Q(rx_data[9])
         );
  DFFARX1_RVT rx_reg_reg_13_ ( .D(n144), .CLK(clk), .RSTB(n193), .Q(
        rx_data[13]) );
  DFFARX1_RVT rx_reg_reg_17_ ( .D(n143), .CLK(clk), .RSTB(n194), .Q(
        rx_data[17]) );
  DFFARX1_RVT rx_reg_reg_21_ ( .D(n142), .CLK(clk), .RSTB(n194), .Q(
        rx_data[21]) );
  DFFARX1_RVT rx_reg_reg_25_ ( .D(n141), .CLK(clk), .RSTB(n194), .Q(
        rx_data[25]) );
  DFFARX1_RVT rx_reg_reg_29_ ( .D(n140), .CLK(clk), .RSTB(n194), .Q(
        rx_data[29]) );
  DFFARX1_RVT sreg_reg_0_ ( .D(n138), .CLK(clk), .RSTB(n194), .Q(sreg[0]) );
  DFFARX1_RVT sreg_reg_1_ ( .D(n137), .CLK(clk), .RSTB(n194), .Q(sreg[1]) );
  DFFARX1_RVT sreg_reg_2_ ( .D(n136), .CLK(clk), .RSTB(n194), .Q(sreg[2]) );
  DFFARX1_RVT sreg_reg_3_ ( .D(n135), .CLK(clk), .RSTB(n194), .Q(sreg[3]) );
  DFFARX1_RVT sreg_reg_4_ ( .D(n134), .CLK(clk), .RSTB(n194), .Q(sreg[4]) );
  DFFARX1_RVT sreg_reg_5_ ( .D(n133), .CLK(clk), .RSTB(n194), .Q(sreg[5]) );
  DFFARX1_RVT sreg_reg_6_ ( .D(n132), .CLK(clk), .RSTB(n194), .Q(sreg[6]) );
  DFFARX1_RVT sreg_reg_7_ ( .D(n131), .CLK(clk), .RSTB(n194), .Q(sreg[7]) );
  DFFARX1_RVT sreg_reg_8_ ( .D(n130), .CLK(clk), .RSTB(n194), .Q(sreg[8]) );
  DFFARX1_RVT sreg_reg_9_ ( .D(n129), .CLK(clk), .RSTB(n196), .Q(sreg[9]) );
  DFFARX1_RVT sreg_reg_10_ ( .D(n128), .CLK(clk), .RSTB(n196), .Q(sreg[10]) );
  DFFARX1_RVT sreg_reg_11_ ( .D(n127), .CLK(clk), .RSTB(n196), .Q(sreg[11]) );
  DFFARX1_RVT sreg_reg_12_ ( .D(n126), .CLK(clk), .RSTB(n196), .Q(sreg[12]) );
  DFFARX1_RVT sreg_reg_13_ ( .D(n125), .CLK(clk), .RSTB(n196), .Q(sreg[13]) );
  DFFARX1_RVT sreg_reg_14_ ( .D(n124), .CLK(clk), .RSTB(n196), .Q(sreg[14]) );
  DFFARX1_RVT sreg_reg_15_ ( .D(n123), .CLK(clk), .RSTB(n196), .Q(sreg[15]) );
  DFFARX1_RVT sreg_reg_16_ ( .D(n122), .CLK(clk), .RSTB(n196), .Q(sreg[16]) );
  DFFARX1_RVT sreg_reg_17_ ( .D(n121), .CLK(clk), .RSTB(n196), .Q(sreg[17]) );
  DFFARX1_RVT sreg_reg_18_ ( .D(n120), .CLK(clk), .RSTB(n195), .Q(sreg[18]) );
  DFFARX1_RVT sreg_reg_19_ ( .D(n119), .CLK(clk), .RSTB(n196), .Q(sreg[19]) );
  DFFARX1_RVT sreg_reg_20_ ( .D(n118), .CLK(clk), .RSTB(n195), .Q(sreg[20]) );
  DFFARX1_RVT sreg_reg_21_ ( .D(n117), .CLK(clk), .RSTB(n196), .Q(sreg[21]) );
  DFFARX1_RVT sreg_reg_22_ ( .D(n116), .CLK(clk), .RSTB(n195), .Q(sreg[22]) );
  DFFARX1_RVT sreg_reg_23_ ( .D(n115), .CLK(clk), .RSTB(n195), .Q(sreg[23]) );
  DFFARX1_RVT sreg_reg_24_ ( .D(n114), .CLK(clk), .RSTB(n195), .Q(sreg[24]) );
  DFFARX1_RVT sreg_reg_25_ ( .D(n113), .CLK(clk), .RSTB(n195), .Q(sreg[25]) );
  DFFARX1_RVT sreg_reg_26_ ( .D(n112), .CLK(clk), .RSTB(n195), .Q(sreg[26]) );
  DFFARX1_RVT sreg_reg_27_ ( .D(n111), .CLK(clk), .RSTB(n195), .Q(sreg[27]) );
  DFFARX1_RVT sreg_reg_28_ ( .D(n110), .CLK(clk), .RSTB(n195), .Q(sreg[28]) );
  DFFARX1_RVT sreg_reg_29_ ( .D(n109), .CLK(clk), .RSTB(n195), .Q(sreg[29]) );
  DFFARX1_RVT sreg_reg_30_ ( .D(n139), .CLK(clk), .RSTB(n195), .Q(sreg[30]) );
  DFFARX1_RVT sreg_reg_31_ ( .D(n108), .CLK(clk), .RSTB(n195), .Q(sreg[31]) );
  DFFASX1_RVT qspi_cs_n_reg ( .D(N51), .CLK(clk), .SETB(n192), .Q(qspi_cs_n)
         );
  INVX1_RVT I_45 ( .A(clk), .Y(N246) );
  OA221X2_RVT U3 ( .A1(n46), .A2(n45), .A3(n46), .A4(xip_active), .A5(n182), 
        .Y(n104) );
  INVX0_RVT U4 ( .A(n182), .Y(n175) );
  AO221X2_RVT U5 ( .A1(n88), .A2(state[0]), .A3(n88), .A4(n41), .A5(n33), .Y(
        n102) );
  AND4X2_RVT U6 ( .A1(state[0]), .A2(n184), .A3(n185), .A4(n41), .Y(n103) );
  INVX0_RVT U7 ( .A(n30), .Y(n31) );
  INVX0_RVT U8 ( .A(n30), .Y(n28) );
  INVX0_RVT U9 ( .A(n27), .Y(n30) );
  OA21X1_RVT U10 ( .A1(state[1]), .A2(state[0]), .A3(n184), .Y(qspi_io_oe) );
  INVX0_RVT U11 ( .A(n87), .Y(n41) );
  INVX0_RVT U12 ( .A(n39), .Y(n45) );
  INVX0_RVT U13 ( .A(next[2]), .Y(n12) );
  INVX0_RVT U14 ( .A(n25), .Y(n26) );
  INVX0_RVT U15 ( .A(n36), .Y(n21) );
  AOI221X1_RVT U16 ( .A1(next[1]), .A2(n12), .A3(n11), .A4(next[2]), .A5(
        next[0]), .Y(N51) );
  INVX0_RVT U17 ( .A(n11), .Y(next[1]) );
  AND2X1_RVT U18 ( .A1(n88), .A2(sreg[29]), .Y(qspi_io_out[1]) );
  AND3X1_RVT U19 ( .A1(state[1]), .A2(state[2]), .A3(n187), .Y(done) );
  OA221X1_RVT U20 ( .A1(qspi_io_oe), .A2(state[2]), .A3(qspi_io_oe), .A4(n185), 
        .A5(N246), .Y(qspi_clk) );
  NBUFFX2_RVT U21 ( .A(rst_n), .Y(n197) );
  NBUFFX2_RVT U22 ( .A(rst_n), .Y(n196) );
  NAND2X0_RVT U23 ( .A1(state[1]), .A2(n184), .Y(n35) );
  INVX0_RVT U24 ( .A(n35), .Y(n88) );
  NOR3X0_RVT U25 ( .A1(cnt[4]), .A2(cnt[5]), .A3(cnt[3]), .Y(n1) );
  AND3X1_RVT U26 ( .A1(cnt[0]), .A2(n1), .A3(n188), .Y(n7) );
  AND3X1_RVT U27 ( .A1(state[0]), .A2(n7), .A3(n186), .Y(n2) );
  AO22X1_RVT U28 ( .A1(state[2]), .A2(n185), .A3(n88), .A4(n2), .Y(next[2]) );
  INVX0_RVT U29 ( .A(n2), .Y(n4) );
  NAND3X0_RVT U30 ( .A1(cnt[1]), .A2(cnt[0]), .A3(cnt[2]), .Y(n22) );
  NOR4X1_RVT U31 ( .A1(cnt[5]), .A2(cnt[4]), .A3(cnt[3]), .A4(n22), .Y(n87) );
  NAND2X0_RVT U32 ( .A1(n187), .A2(n41), .Y(n3) );
  NAND3X0_RVT U33 ( .A1(n88), .A2(n4), .A3(n3), .Y(n9) );
  NAND3X0_RVT U34 ( .A1(state[0]), .A2(n87), .A3(n185), .Y(n44) );
  NAND3X0_RVT U35 ( .A1(n184), .A2(n185), .A3(n187), .Y(n39) );
  NAND3X0_RVT U36 ( .A1(xip_active), .A2(n45), .A3(start), .Y(n5) );
  AND3X1_RVT U37 ( .A1(n9), .A2(n44), .A3(n5), .Y(n14) );
  OA21X1_RVT U38 ( .A1(n35), .A2(state[0]), .A3(n14), .Y(n11) );
  NAND2X0_RVT U39 ( .A1(n45), .A2(start), .Y(n37) );
  NAND2X0_RVT U40 ( .A1(state[0]), .A2(n185), .Y(n6) );
  OA22X1_RVT U41 ( .A1(xip_active), .A2(n37), .A3(n87), .A4(n6), .Y(n10) );
  NAND3X0_RVT U42 ( .A1(state[2]), .A2(n185), .A3(n187), .Y(n34) );
  INVX0_RVT U43 ( .A(n34), .Y(n33) );
  NAND3X0_RVT U44 ( .A1(cnt[1]), .A2(n7), .A3(n33), .Y(n8) );
  NAND3X0_RVT U45 ( .A1(n10), .A2(n9), .A3(n8), .Y(next[0]) );
  AND2X1_RVT U46 ( .A1(n88), .A2(sreg[30]), .Y(qspi_io_out[2]) );
  AND2X1_RVT U47 ( .A1(n88), .A2(sreg[31]), .Y(qspi_io_out[3]) );
  NBUFFX2_RVT U48 ( .A(n197), .Y(n192) );
  NBUFFX2_RVT U49 ( .A(n197), .Y(n193) );
  NBUFFX2_RVT U50 ( .A(n196), .Y(n194) );
  NBUFFX2_RVT U51 ( .A(n196), .Y(n195) );
  INVX0_RVT U52 ( .A(n22), .Y(n23) );
  NAND3X0_RVT U53 ( .A1(n23), .A2(cnt[4]), .A3(cnt[3]), .Y(n25) );
  NAND2X0_RVT U54 ( .A1(n187), .A2(next[0]), .Y(n13) );
  OA221X1_RVT U55 ( .A1(state[1]), .A2(n14), .A3(n185), .A4(next[1]), .A5(n13), 
        .Y(n24) );
  AND2X1_RVT U56 ( .A1(n25), .A2(n24), .Y(n17) );
  AND2X1_RVT U57 ( .A1(cnt[1]), .A2(cnt[0]), .Y(n18) );
  AND3X1_RVT U58 ( .A1(n18), .A2(cnt[2]), .A3(cnt[3]), .Y(n15) );
  OR2X1_RVT U59 ( .A1(n15), .A2(cnt[4]), .Y(n16) );
  AND2X1_RVT U60 ( .A1(n17), .A2(n16), .Y(N49) );
  AND2X1_RVT U61 ( .A1(n22), .A2(n24), .Y(n20) );
  OR2X1_RVT U62 ( .A1(cnt[2]), .A2(n18), .Y(n19) );
  AND2X1_RVT U63 ( .A1(n20), .A2(n19), .Y(N47) );
  NAND3X0_RVT U64 ( .A1(state[0]), .A2(n184), .A3(n185), .Y(n36) );
  AO22X1_RVT U65 ( .A1(n88), .A2(sreg[28]), .A3(n21), .A4(sreg[31]), .Y(
        qspi_io_out[0]) );
  AND2X1_RVT U66 ( .A1(n24), .A2(n189), .Y(N45) );
  OA221X1_RVT U67 ( .A1(cnt[1]), .A2(cnt[0]), .A3(n186), .A4(n189), .A5(n24), 
        .Y(N46) );
  OA221X1_RVT U68 ( .A1(n23), .A2(cnt[3]), .A3(n22), .A4(n190), .A5(n24), .Y(
        N48) );
  OA221X1_RVT U69 ( .A1(cnt[5]), .A2(n26), .A3(n191), .A4(n25), .A5(n24), .Y(
        N50) );
  NAND3X0_RVT U70 ( .A1(state[2]), .A2(state[0]), .A3(n185), .Y(n27) );
  AO21X1_RVT U71 ( .A1(n87), .A2(n30), .A3(xip_active), .Y(n172) );
  INVX0_RVT U72 ( .A(n27), .Y(n29) );
  AO22X1_RVT U73 ( .A1(n29), .A2(qspi_io_in[0]), .A3(n27), .A4(rx_data[0]), 
        .Y(n171) );
  AO22X1_RVT U74 ( .A1(n29), .A2(rx_data[0]), .A3(n27), .A4(rx_data[4]), .Y(
        n170) );
  AO22X1_RVT U75 ( .A1(n29), .A2(rx_data[4]), .A3(n27), .A4(rx_data[8]), .Y(
        n169) );
  AO22X1_RVT U76 ( .A1(n29), .A2(rx_data[8]), .A3(n27), .A4(rx_data[12]), .Y(
        n168) );
  INVX0_RVT U77 ( .A(n27), .Y(n32) );
  AO22X1_RVT U78 ( .A1(n32), .A2(rx_data[12]), .A3(n27), .A4(rx_data[16]), .Y(
        n167) );
  AO22X1_RVT U79 ( .A1(n32), .A2(rx_data[16]), .A3(n27), .A4(rx_data[20]), .Y(
        n166) );
  AO22X1_RVT U80 ( .A1(n32), .A2(rx_data[20]), .A3(n31), .A4(rx_data[24]), .Y(
        n165) );
  AO22X1_RVT U81 ( .A1(n32), .A2(rx_data[24]), .A3(n31), .A4(rx_data[28]), .Y(
        n164) );
  AO22X1_RVT U82 ( .A1(n32), .A2(qspi_io_in[3]), .A3(n31), .A4(rx_data[3]), 
        .Y(n163) );
  AO22X1_RVT U83 ( .A1(n32), .A2(rx_data[3]), .A3(n31), .A4(rx_data[7]), .Y(
        n162) );
  AO22X1_RVT U84 ( .A1(n32), .A2(rx_data[7]), .A3(n28), .A4(rx_data[11]), .Y(
        n161) );
  AO22X1_RVT U85 ( .A1(n30), .A2(rx_data[11]), .A3(n31), .A4(rx_data[15]), .Y(
        n160) );
  AO22X1_RVT U86 ( .A1(n32), .A2(rx_data[15]), .A3(n28), .A4(rx_data[19]), .Y(
        n159) );
  AO22X1_RVT U87 ( .A1(n32), .A2(rx_data[19]), .A3(n28), .A4(rx_data[23]), .Y(
        n158) );
  AO22X1_RVT U88 ( .A1(n32), .A2(rx_data[23]), .A3(n28), .A4(rx_data[27]), .Y(
        n157) );
  AO22X1_RVT U89 ( .A1(n32), .A2(rx_data[27]), .A3(n28), .A4(rx_data[31]), .Y(
        n156) );
  AO22X1_RVT U90 ( .A1(n32), .A2(qspi_io_in[2]), .A3(n28), .A4(rx_data[2]), 
        .Y(n155) );
  AO22X1_RVT U91 ( .A1(n29), .A2(rx_data[2]), .A3(n28), .A4(rx_data[6]), .Y(
        n154) );
  AO22X1_RVT U92 ( .A1(n29), .A2(rx_data[6]), .A3(n28), .A4(rx_data[10]), .Y(
        n153) );
  AO22X1_RVT U93 ( .A1(n29), .A2(rx_data[10]), .A3(n28), .A4(rx_data[14]), .Y(
        n152) );
  AO22X1_RVT U94 ( .A1(n29), .A2(rx_data[14]), .A3(n28), .A4(rx_data[18]), .Y(
        n151) );
  AO22X1_RVT U95 ( .A1(n29), .A2(rx_data[18]), .A3(n28), .A4(rx_data[22]), .Y(
        n150) );
  AO22X1_RVT U96 ( .A1(n29), .A2(rx_data[22]), .A3(n28), .A4(rx_data[26]), .Y(
        n149) );
  AO22X1_RVT U97 ( .A1(n29), .A2(rx_data[26]), .A3(n28), .A4(rx_data[30]), .Y(
        n148) );
  AO22X1_RVT U98 ( .A1(n29), .A2(qspi_io_in[1]), .A3(n31), .A4(rx_data[1]), 
        .Y(n147) );
  AO22X1_RVT U99 ( .A1(n29), .A2(rx_data[1]), .A3(n31), .A4(rx_data[5]), .Y(
        n146) );
  AO22X1_RVT U100 ( .A1(n30), .A2(rx_data[5]), .A3(n31), .A4(rx_data[9]), .Y(
        n145) );
  AO22X1_RVT U101 ( .A1(n30), .A2(rx_data[9]), .A3(n31), .A4(rx_data[13]), .Y(
        n144) );
  AO22X1_RVT U102 ( .A1(n30), .A2(rx_data[13]), .A3(n31), .A4(rx_data[17]), 
        .Y(n143) );
  AO22X1_RVT U103 ( .A1(n30), .A2(rx_data[17]), .A3(n31), .A4(rx_data[21]), 
        .Y(n142) );
  AO22X1_RVT U104 ( .A1(n32), .A2(rx_data[21]), .A3(n31), .A4(rx_data[25]), 
        .Y(n141) );
  AO22X1_RVT U105 ( .A1(n32), .A2(rx_data[25]), .A3(n31), .A4(rx_data[29]), 
        .Y(n140) );
  NAND2X0_RVT U106 ( .A1(n35), .A2(n34), .Y(n177) );
  INVX0_RVT U107 ( .A(n177), .Y(n38) );
  NAND3X0_RVT U108 ( .A1(n38), .A2(n37), .A3(n36), .Y(n182) );
  OR2X1_RVT U109 ( .A1(n182), .A2(sreg[30]), .Y(n43) );
  OR2X1_RVT U110 ( .A1(n39), .A2(xip_active), .Y(n99) );
  NAND2X0_RVT U111 ( .A1(n39), .A2(n44), .Y(n176) );
  NAND2X0_RVT U112 ( .A1(addr_in[30]), .A2(n176), .Y(n40) );
  NAND3X0_RVT U113 ( .A1(n99), .A2(n40), .A3(n182), .Y(n42) );
  AO222X1_RVT U114 ( .A1(n102), .A2(sreg[26]), .A3(n43), .A4(n42), .A5(
        sreg[29]), .A6(n103), .Y(n139) );
  INVX0_RVT U115 ( .A(n44), .Y(n46) );
  AO22X1_RVT U116 ( .A1(n175), .A2(sreg[0]), .A3(n104), .A4(addr_in[0]), .Y(
        n138) );
  AO222X1_RVT U117 ( .A1(n175), .A2(sreg[1]), .A3(n104), .A4(addr_in[1]), .A5(
        n103), .A6(sreg[0]), .Y(n137) );
  AO222X1_RVT U118 ( .A1(n175), .A2(sreg[2]), .A3(n104), .A4(addr_in[2]), .A5(
        n103), .A6(sreg[1]), .Y(n136) );
  AO222X1_RVT U119 ( .A1(n175), .A2(sreg[3]), .A3(n104), .A4(addr_in[3]), .A5(
        sreg[2]), .A6(n103), .Y(n135) );
  AO22X1_RVT U120 ( .A1(n103), .A2(sreg[3]), .A3(sreg[0]), .A4(n102), .Y(n48)
         );
  AO22X1_RVT U121 ( .A1(n175), .A2(sreg[4]), .A3(n104), .A4(addr_in[4]), .Y(
        n47) );
  OR2X1_RVT U122 ( .A1(n48), .A2(n47), .Y(n134) );
  AO22X1_RVT U123 ( .A1(n103), .A2(sreg[4]), .A3(sreg[1]), .A4(n102), .Y(n50)
         );
  NBUFFX2_RVT U124 ( .A(n175), .Y(n183) );
  AO22X1_RVT U125 ( .A1(n183), .A2(sreg[5]), .A3(n104), .A4(addr_in[5]), .Y(
        n49) );
  OR2X1_RVT U126 ( .A1(n50), .A2(n49), .Y(n133) );
  AO22X1_RVT U127 ( .A1(n103), .A2(sreg[5]), .A3(sreg[2]), .A4(n102), .Y(n52)
         );
  AO22X1_RVT U128 ( .A1(n183), .A2(sreg[6]), .A3(n104), .A4(addr_in[6]), .Y(
        n51) );
  OR2X1_RVT U129 ( .A1(n52), .A2(n51), .Y(n132) );
  AO22X1_RVT U130 ( .A1(n103), .A2(sreg[6]), .A3(sreg[3]), .A4(n102), .Y(n54)
         );
  AO22X1_RVT U131 ( .A1(n183), .A2(sreg[7]), .A3(n104), .A4(addr_in[7]), .Y(
        n53) );
  OR2X1_RVT U132 ( .A1(n54), .A2(n53), .Y(n131) );
  AO22X1_RVT U133 ( .A1(n103), .A2(sreg[7]), .A3(sreg[4]), .A4(n102), .Y(n56)
         );
  AO22X1_RVT U134 ( .A1(n183), .A2(sreg[8]), .A3(n104), .A4(addr_in[8]), .Y(
        n55) );
  OR2X1_RVT U135 ( .A1(n56), .A2(n55), .Y(n130) );
  AO22X1_RVT U136 ( .A1(n103), .A2(sreg[8]), .A3(sreg[5]), .A4(n102), .Y(n58)
         );
  AO22X1_RVT U137 ( .A1(n183), .A2(sreg[9]), .A3(n104), .A4(addr_in[9]), .Y(
        n57) );
  OR2X1_RVT U138 ( .A1(n58), .A2(n57), .Y(n129) );
  AO22X1_RVT U139 ( .A1(n103), .A2(sreg[9]), .A3(sreg[6]), .A4(n102), .Y(n60)
         );
  AO22X1_RVT U140 ( .A1(n183), .A2(sreg[10]), .A3(n104), .A4(addr_in[10]), .Y(
        n59) );
  OR2X1_RVT U141 ( .A1(n60), .A2(n59), .Y(n128) );
  AO22X1_RVT U142 ( .A1(n103), .A2(sreg[10]), .A3(sreg[7]), .A4(n102), .Y(n62)
         );
  AO22X1_RVT U143 ( .A1(n183), .A2(sreg[11]), .A3(n104), .A4(addr_in[11]), .Y(
        n61) );
  OR2X1_RVT U144 ( .A1(n62), .A2(n61), .Y(n127) );
  AO22X1_RVT U145 ( .A1(n103), .A2(sreg[11]), .A3(sreg[8]), .A4(n102), .Y(n64)
         );
  AO22X1_RVT U146 ( .A1(n183), .A2(sreg[12]), .A3(n104), .A4(addr_in[12]), .Y(
        n63) );
  OR2X1_RVT U147 ( .A1(n64), .A2(n63), .Y(n126) );
  AO22X1_RVT U148 ( .A1(n103), .A2(sreg[12]), .A3(sreg[9]), .A4(n102), .Y(n66)
         );
  AO22X1_RVT U149 ( .A1(n183), .A2(sreg[13]), .A3(n104), .A4(addr_in[13]), .Y(
        n65) );
  OR2X1_RVT U150 ( .A1(n66), .A2(n65), .Y(n125) );
  AO22X1_RVT U151 ( .A1(n103), .A2(sreg[13]), .A3(sreg[10]), .A4(n102), .Y(n68) );
  AO22X1_RVT U152 ( .A1(n183), .A2(sreg[14]), .A3(n104), .A4(addr_in[14]), .Y(
        n67) );
  OR2X1_RVT U153 ( .A1(n68), .A2(n67), .Y(n124) );
  AO22X1_RVT U154 ( .A1(n103), .A2(sreg[14]), .A3(sreg[11]), .A4(n102), .Y(n70) );
  AO22X1_RVT U155 ( .A1(n183), .A2(sreg[15]), .A3(n104), .A4(addr_in[15]), .Y(
        n69) );
  OR2X1_RVT U156 ( .A1(n70), .A2(n69), .Y(n123) );
  AO22X1_RVT U157 ( .A1(n103), .A2(sreg[15]), .A3(sreg[12]), .A4(n102), .Y(n72) );
  AO22X1_RVT U158 ( .A1(n183), .A2(sreg[16]), .A3(n104), .A4(addr_in[16]), .Y(
        n71) );
  OR2X1_RVT U159 ( .A1(n72), .A2(n71), .Y(n122) );
  AO22X1_RVT U160 ( .A1(n103), .A2(sreg[16]), .A3(sreg[13]), .A4(n102), .Y(n74) );
  AO22X1_RVT U161 ( .A1(n183), .A2(sreg[17]), .A3(n104), .A4(addr_in[17]), .Y(
        n73) );
  OR2X1_RVT U162 ( .A1(n74), .A2(n73), .Y(n121) );
  AO22X1_RVT U163 ( .A1(n103), .A2(sreg[17]), .A3(sreg[14]), .A4(n102), .Y(n76) );
  AO22X1_RVT U164 ( .A1(n183), .A2(sreg[18]), .A3(n104), .A4(addr_in[18]), .Y(
        n75) );
  OR2X1_RVT U165 ( .A1(n76), .A2(n75), .Y(n120) );
  AO22X1_RVT U166 ( .A1(n103), .A2(sreg[18]), .A3(sreg[15]), .A4(n102), .Y(n78) );
  AO22X1_RVT U167 ( .A1(n183), .A2(sreg[19]), .A3(n104), .A4(addr_in[19]), .Y(
        n77) );
  OR2X1_RVT U168 ( .A1(n78), .A2(n77), .Y(n119) );
  AO22X1_RVT U169 ( .A1(n103), .A2(sreg[19]), .A3(sreg[16]), .A4(n102), .Y(n80) );
  AO22X1_RVT U170 ( .A1(n183), .A2(sreg[20]), .A3(n104), .A4(addr_in[20]), .Y(
        n79) );
  OR2X1_RVT U171 ( .A1(n80), .A2(n79), .Y(n118) );
  AO22X1_RVT U172 ( .A1(n103), .A2(sreg[20]), .A3(sreg[17]), .A4(n102), .Y(n82) );
  AO22X1_RVT U173 ( .A1(n175), .A2(sreg[21]), .A3(n104), .A4(addr_in[21]), .Y(
        n81) );
  OR2X1_RVT U174 ( .A1(n82), .A2(n81), .Y(n117) );
  AO22X1_RVT U175 ( .A1(n103), .A2(sreg[21]), .A3(sreg[18]), .A4(n102), .Y(n84) );
  AO22X1_RVT U176 ( .A1(n175), .A2(sreg[22]), .A3(n104), .A4(addr_in[22]), .Y(
        n83) );
  OR2X1_RVT U177 ( .A1(n84), .A2(n83), .Y(n116) );
  AO22X1_RVT U178 ( .A1(sreg[22]), .A2(n103), .A3(sreg[19]), .A4(n102), .Y(n86) );
  AO22X1_RVT U179 ( .A1(n175), .A2(sreg[23]), .A3(n104), .A4(addr_in[23]), .Y(
        n85) );
  OR2X1_RVT U180 ( .A1(n86), .A2(n85), .Y(n115) );
  AOI22X1_RVT U181 ( .A1(n103), .A2(sreg[23]), .A3(n104), .A4(addr_in[24]), 
        .Y(n91) );
  NAND3X0_RVT U182 ( .A1(n88), .A2(n87), .A3(n187), .Y(n94) );
  NAND2X0_RVT U183 ( .A1(n175), .A2(sreg[24]), .Y(n90) );
  NAND2X0_RVT U184 ( .A1(sreg[20]), .A2(n177), .Y(n89) );
  NAND4X0_RVT U185 ( .A1(n91), .A2(n94), .A3(n90), .A4(n89), .Y(n114) );
  AO22X1_RVT U186 ( .A1(n103), .A2(sreg[24]), .A3(sreg[21]), .A4(n102), .Y(n93) );
  AO22X1_RVT U187 ( .A1(n175), .A2(sreg[25]), .A3(n104), .A4(addr_in[25]), .Y(
        n92) );
  OR2X1_RVT U188 ( .A1(n93), .A2(n92), .Y(n113) );
  AOI22X1_RVT U189 ( .A1(sreg[25]), .A2(n103), .A3(addr_in[26]), .A4(n176), 
        .Y(n96) );
  AND2X1_RVT U190 ( .A1(n94), .A2(n99), .Y(n179) );
  NAND2X0_RVT U191 ( .A1(sreg[22]), .A2(n177), .Y(n95) );
  NAND3X0_RVT U192 ( .A1(n96), .A2(n179), .A3(n95), .Y(n97) );
  AO22X1_RVT U193 ( .A1(n175), .A2(sreg[26]), .A3(n182), .A4(n97), .Y(n112) );
  NAND2X0_RVT U194 ( .A1(addr_in[27]), .A2(n176), .Y(n98) );
  NAND3X0_RVT U195 ( .A1(n99), .A2(n98), .A3(n182), .Y(n101) );
  OR2X1_RVT U196 ( .A1(n182), .A2(sreg[27]), .Y(n100) );
  AO222X1_RVT U197 ( .A1(n102), .A2(sreg[23]), .A3(n101), .A4(n100), .A5(
        sreg[26]), .A6(n103), .Y(n111) );
  AO22X1_RVT U198 ( .A1(n103), .A2(sreg[27]), .A3(sreg[24]), .A4(n102), .Y(
        n106) );
  AO22X1_RVT U199 ( .A1(n183), .A2(sreg[28]), .A3(n104), .A4(addr_in[28]), .Y(
        n105) );
  OR2X1_RVT U200 ( .A1(n106), .A2(n105), .Y(n110) );
  AOI22X1_RVT U201 ( .A1(sreg[28]), .A2(n103), .A3(addr_in[29]), .A4(n176), 
        .Y(n173) );
  NAND2X0_RVT U202 ( .A1(sreg[25]), .A2(n177), .Y(n107) );
  NAND3X0_RVT U203 ( .A1(n173), .A2(n179), .A3(n107), .Y(n174) );
  AO22X1_RVT U204 ( .A1(n175), .A2(sreg[29]), .A3(n182), .A4(n174), .Y(n109)
         );
  AOI22X1_RVT U205 ( .A1(sreg[30]), .A2(n103), .A3(addr_in[31]), .A4(n176), 
        .Y(n180) );
  NAND2X0_RVT U206 ( .A1(sreg[27]), .A2(n177), .Y(n178) );
  NAND3X0_RVT U207 ( .A1(n180), .A2(n179), .A3(n178), .Y(n181) );
  AO22X1_RVT U208 ( .A1(n183), .A2(sreg[31]), .A3(n182), .A4(n181), .Y(n108)
         );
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
  wire   fsm_done, pending, fsm_start, n5, n6, n7, n8, n9, n10, n11, n12, n13,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27,
         n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41,
         n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69,
         n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80;
  wire   [31:0] a_reg;
  wire   [31:0] fsm_rx;
  assign HRESP[0] = 1'b0;
  assign HRESP[1] = 1'b0;

  qspi_pure_xip u_core ( .clk(HCLK), .rst_n(HRESETn), .start(fsm_start), 
        .addr_in(a_reg), .done(fsm_done), .qspi_cs_n(qspi_cs_n), .qspi_clk(
        qspi_clk), .qspi_io_oe(qspi_data_oen), .qspi_io_out(qspi_data_out), 
        .rx_data(fsm_rx), .qspi_io_in(qspi_data_in) );
  DFFARX1_RVT a_reg_reg_31_ ( .D(n68), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[31]) );
  DFFARX1_RVT a_reg_reg_30_ ( .D(n67), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[30]) );
  DFFARX1_RVT a_reg_reg_29_ ( .D(n66), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[29]) );
  DFFARX1_RVT a_reg_reg_28_ ( .D(n65), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[28]) );
  DFFARX1_RVT a_reg_reg_27_ ( .D(n64), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[27]) );
  DFFARX1_RVT a_reg_reg_26_ ( .D(n63), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[26]) );
  DFFARX1_RVT a_reg_reg_25_ ( .D(n62), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[25]) );
  DFFARX1_RVT a_reg_reg_24_ ( .D(n61), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[24]) );
  DFFARX1_RVT a_reg_reg_23_ ( .D(n60), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[23]) );
  DFFARX1_RVT a_reg_reg_22_ ( .D(n59), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[22]) );
  DFFARX1_RVT a_reg_reg_21_ ( .D(n58), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[21]) );
  DFFARX1_RVT a_reg_reg_20_ ( .D(n57), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[20]) );
  DFFARX1_RVT a_reg_reg_19_ ( .D(n56), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[19]) );
  DFFARX1_RVT a_reg_reg_18_ ( .D(n55), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[18]) );
  DFFARX1_RVT a_reg_reg_17_ ( .D(n54), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[17]) );
  DFFARX1_RVT a_reg_reg_16_ ( .D(n53), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[16]) );
  DFFARX1_RVT a_reg_reg_15_ ( .D(n52), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[15]) );
  DFFARX1_RVT a_reg_reg_14_ ( .D(n51), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[14]) );
  DFFARX1_RVT a_reg_reg_13_ ( .D(n50), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[13]) );
  DFFARX1_RVT a_reg_reg_12_ ( .D(n49), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[12]) );
  DFFARX1_RVT a_reg_reg_11_ ( .D(n48), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[11]) );
  DFFARX1_RVT a_reg_reg_10_ ( .D(n47), .CLK(HCLK), .RSTB(HRESETn), .Q(
        a_reg[10]) );
  DFFARX1_RVT a_reg_reg_9_ ( .D(n46), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[9])
         );
  DFFARX1_RVT a_reg_reg_8_ ( .D(n45), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[8])
         );
  DFFARX1_RVT a_reg_reg_7_ ( .D(n44), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[7])
         );
  DFFARX1_RVT a_reg_reg_6_ ( .D(n43), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[6])
         );
  DFFARX1_RVT a_reg_reg_5_ ( .D(n42), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[5])
         );
  DFFARX1_RVT a_reg_reg_4_ ( .D(n41), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[4])
         );
  DFFARX1_RVT a_reg_reg_3_ ( .D(n40), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[3])
         );
  DFFARX1_RVT a_reg_reg_2_ ( .D(n39), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[2])
         );
  DFFARX1_RVT a_reg_reg_1_ ( .D(n38), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[1])
         );
  DFFARX1_RVT a_reg_reg_0_ ( .D(n69), .CLK(HCLK), .RSTB(HRESETn), .Q(a_reg[0])
         );
  DFFARX1_RVT fsm_start_reg ( .D(n70), .CLK(HCLK), .RSTB(HRESETn), .Q(
        fsm_start) );
  DFFARX1_RVT fsm_done_q_reg ( .D(n80), .CLK(HCLK), .RSTB(HRESETn), .QN(n79)
         );
  DFFARX1_RVT pending_reg ( .D(n37), .CLK(HCLK), .RSTB(HRESETn), .Q(pending)
         );
  DFFARX1_RVT ahb_rdata_reg_reg_0_ ( .D(n36), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[0]) );
  DFFARX1_RVT ahb_rdata_reg_reg_31_ ( .D(n35), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[31]) );
  DFFARX1_RVT ahb_rdata_reg_reg_30_ ( .D(n34), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[30]) );
  DFFARX1_RVT ahb_rdata_reg_reg_29_ ( .D(n33), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[29]) );
  DFFARX1_RVT ahb_rdata_reg_reg_28_ ( .D(n32), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[28]) );
  DFFARX1_RVT ahb_rdata_reg_reg_27_ ( .D(n31), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[27]) );
  DFFARX1_RVT ahb_rdata_reg_reg_26_ ( .D(n30), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[26]) );
  DFFARX1_RVT ahb_rdata_reg_reg_25_ ( .D(n29), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[25]) );
  DFFARX1_RVT ahb_rdata_reg_reg_24_ ( .D(n28), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[24]) );
  DFFARX1_RVT ahb_rdata_reg_reg_23_ ( .D(n27), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[23]) );
  DFFARX1_RVT ahb_rdata_reg_reg_22_ ( .D(n26), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[22]) );
  DFFARX1_RVT ahb_rdata_reg_reg_21_ ( .D(n25), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[21]) );
  DFFARX1_RVT ahb_rdata_reg_reg_20_ ( .D(n24), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[20]) );
  DFFARX1_RVT ahb_rdata_reg_reg_19_ ( .D(n23), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[19]) );
  DFFARX1_RVT ahb_rdata_reg_reg_18_ ( .D(n22), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[18]) );
  DFFARX1_RVT ahb_rdata_reg_reg_17_ ( .D(n21), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[17]) );
  DFFARX1_RVT ahb_rdata_reg_reg_16_ ( .D(n20), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[16]) );
  DFFARX1_RVT ahb_rdata_reg_reg_15_ ( .D(n19), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[15]) );
  DFFARX1_RVT ahb_rdata_reg_reg_14_ ( .D(n18), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[14]) );
  DFFARX1_RVT ahb_rdata_reg_reg_13_ ( .D(n17), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[13]) );
  DFFARX1_RVT ahb_rdata_reg_reg_12_ ( .D(n16), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[12]) );
  DFFARX1_RVT ahb_rdata_reg_reg_11_ ( .D(n15), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[11]) );
  DFFARX1_RVT ahb_rdata_reg_reg_10_ ( .D(n14), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[10]) );
  DFFARX1_RVT ahb_rdata_reg_reg_9_ ( .D(n13), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[9]) );
  DFFARX1_RVT ahb_rdata_reg_reg_8_ ( .D(n12), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[8]) );
  DFFARX1_RVT ahb_rdata_reg_reg_7_ ( .D(n11), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[7]) );
  DFFARX1_RVT ahb_rdata_reg_reg_6_ ( .D(n10), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[6]) );
  DFFARX1_RVT ahb_rdata_reg_reg_5_ ( .D(n9), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[5]) );
  DFFARX1_RVT ahb_rdata_reg_reg_4_ ( .D(n8), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[4]) );
  DFFARX1_RVT ahb_rdata_reg_reg_3_ ( .D(n7), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[3]) );
  DFFARX1_RVT ahb_rdata_reg_reg_2_ ( .D(n6), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[2]) );
  DFFARX1_RVT ahb_rdata_reg_reg_1_ ( .D(n5), .CLK(HCLK), .RSTB(HRESETn), .Q(
        HRDATA[1]) );
  INVX0_RVT U74 ( .A(n75), .Y(n80) );
  INVX0_RVT U75 ( .A(fsm_done), .Y(n78) );
  INVX0_RVT U76 ( .A(n72), .Y(n74) );
  INVX2_RVT U77 ( .A(n71), .Y(n70) );
  INVX0_RVT U78 ( .A(n72), .Y(n73) );
  NAND3X0_RVT U79 ( .A1(HTRANS[1]), .A2(HSEL), .A3(HREADY), .Y(n71) );
  INVX0_RVT U80 ( .A(fsm_done), .Y(n75) );
  INVX0_RVT U82 ( .A(n71), .Y(n72) );
  AO22X1_RVT U83 ( .A1(n70), .A2(HADDR[0]), .A3(n73), .A4(a_reg[0]), .Y(n69)
         );
  AO22X1_RVT U84 ( .A1(n70), .A2(HADDR[31]), .A3(n74), .A4(a_reg[31]), .Y(n68)
         );
  AO22X1_RVT U85 ( .A1(n70), .A2(HADDR[30]), .A3(n73), .A4(a_reg[30]), .Y(n67)
         );
  AO22X1_RVT U86 ( .A1(n70), .A2(HADDR[29]), .A3(n71), .A4(a_reg[29]), .Y(n66)
         );
  AO22X1_RVT U87 ( .A1(n70), .A2(HADDR[28]), .A3(n71), .A4(a_reg[28]), .Y(n65)
         );
  AO22X1_RVT U88 ( .A1(n70), .A2(HADDR[27]), .A3(n71), .A4(a_reg[27]), .Y(n64)
         );
  AO22X1_RVT U89 ( .A1(n70), .A2(HADDR[26]), .A3(n74), .A4(a_reg[26]), .Y(n63)
         );
  AO22X1_RVT U90 ( .A1(n70), .A2(HADDR[25]), .A3(n74), .A4(a_reg[25]), .Y(n62)
         );
  AO22X1_RVT U91 ( .A1(n70), .A2(HADDR[24]), .A3(n74), .A4(a_reg[24]), .Y(n61)
         );
  AO22X1_RVT U92 ( .A1(n70), .A2(HADDR[23]), .A3(n74), .A4(a_reg[23]), .Y(n60)
         );
  AO22X1_RVT U93 ( .A1(n70), .A2(HADDR[22]), .A3(n73), .A4(a_reg[22]), .Y(n59)
         );
  AO22X1_RVT U94 ( .A1(n70), .A2(HADDR[21]), .A3(n74), .A4(a_reg[21]), .Y(n58)
         );
  AO22X1_RVT U95 ( .A1(n70), .A2(HADDR[20]), .A3(n73), .A4(a_reg[20]), .Y(n57)
         );
  AO22X1_RVT U96 ( .A1(n70), .A2(HADDR[19]), .A3(n73), .A4(a_reg[19]), .Y(n56)
         );
  AO22X1_RVT U97 ( .A1(n70), .A2(HADDR[18]), .A3(n73), .A4(a_reg[18]), .Y(n55)
         );
  AO22X1_RVT U98 ( .A1(n70), .A2(HADDR[17]), .A3(n73), .A4(a_reg[17]), .Y(n54)
         );
  AO22X1_RVT U99 ( .A1(n70), .A2(HADDR[16]), .A3(n73), .A4(a_reg[16]), .Y(n53)
         );
  AO22X1_RVT U100 ( .A1(n70), .A2(HADDR[15]), .A3(n73), .A4(a_reg[15]), .Y(n52) );
  AO22X1_RVT U101 ( .A1(n70), .A2(HADDR[14]), .A3(n73), .A4(a_reg[14]), .Y(n51) );
  AO22X1_RVT U102 ( .A1(n72), .A2(HADDR[13]), .A3(n73), .A4(a_reg[13]), .Y(n50) );
  AO22X1_RVT U103 ( .A1(n72), .A2(HADDR[12]), .A3(n73), .A4(a_reg[12]), .Y(n49) );
  AO22X1_RVT U104 ( .A1(n72), .A2(HADDR[11]), .A3(n73), .A4(a_reg[11]), .Y(n48) );
  AO22X1_RVT U105 ( .A1(n70), .A2(HADDR[10]), .A3(n73), .A4(a_reg[10]), .Y(n47) );
  AO22X1_RVT U106 ( .A1(n70), .A2(HADDR[9]), .A3(n73), .A4(a_reg[9]), .Y(n46)
         );
  AO22X1_RVT U107 ( .A1(n70), .A2(HADDR[8]), .A3(n74), .A4(a_reg[8]), .Y(n45)
         );
  AO22X1_RVT U108 ( .A1(n70), .A2(HADDR[7]), .A3(n74), .A4(a_reg[7]), .Y(n44)
         );
  AO22X1_RVT U109 ( .A1(n70), .A2(HADDR[6]), .A3(n74), .A4(a_reg[6]), .Y(n43)
         );
  AO22X1_RVT U110 ( .A1(n70), .A2(HADDR[5]), .A3(n74), .A4(a_reg[5]), .Y(n42)
         );
  AO22X1_RVT U111 ( .A1(n70), .A2(HADDR[4]), .A3(n74), .A4(a_reg[4]), .Y(n41)
         );
  AO22X1_RVT U112 ( .A1(n70), .A2(HADDR[3]), .A3(n74), .A4(a_reg[3]), .Y(n40)
         );
  AO22X1_RVT U113 ( .A1(n70), .A2(HADDR[2]), .A3(n74), .A4(a_reg[2]), .Y(n39)
         );
  AO22X1_RVT U114 ( .A1(n70), .A2(HADDR[1]), .A3(n74), .A4(a_reg[1]), .Y(n38)
         );
  NAND2X0_RVT U115 ( .A1(pending), .A2(n79), .Y(HREADYOUT) );
  NAND2X0_RVT U116 ( .A1(n74), .A2(HREADYOUT), .Y(n37) );
  AO22X1_RVT U117 ( .A1(n80), .A2(fsm_rx[0]), .A3(n75), .A4(HRDATA[0]), .Y(n36) );
  AO22X1_RVT U118 ( .A1(fsm_done), .A2(fsm_rx[31]), .A3(n75), .A4(HRDATA[31]), 
        .Y(n35) );
  AO22X1_RVT U119 ( .A1(fsm_done), .A2(fsm_rx[30]), .A3(n75), .A4(HRDATA[30]), 
        .Y(n34) );
  AO22X1_RVT U120 ( .A1(fsm_done), .A2(fsm_rx[29]), .A3(n75), .A4(HRDATA[29]), 
        .Y(n33) );
  INVX0_RVT U121 ( .A(n75), .Y(n77) );
  AO22X1_RVT U122 ( .A1(n77), .A2(fsm_rx[28]), .A3(n75), .A4(HRDATA[28]), .Y(
        n32) );
  AO22X1_RVT U123 ( .A1(n77), .A2(fsm_rx[27]), .A3(n75), .A4(HRDATA[27]), .Y(
        n31) );
  AO22X1_RVT U124 ( .A1(n77), .A2(fsm_rx[26]), .A3(n78), .A4(HRDATA[26]), .Y(
        n30) );
  AO22X1_RVT U125 ( .A1(n77), .A2(fsm_rx[25]), .A3(n78), .A4(HRDATA[25]), .Y(
        n29) );
  AO22X1_RVT U126 ( .A1(n77), .A2(fsm_rx[24]), .A3(n78), .A4(HRDATA[24]), .Y(
        n28) );
  AO22X1_RVT U127 ( .A1(n77), .A2(fsm_rx[23]), .A3(n78), .A4(HRDATA[23]), .Y(
        n27) );
  AO22X1_RVT U128 ( .A1(n77), .A2(fsm_rx[22]), .A3(n78), .A4(HRDATA[22]), .Y(
        n26) );
  INVX0_RVT U129 ( .A(fsm_done), .Y(n76) );
  AO22X1_RVT U130 ( .A1(n77), .A2(fsm_rx[21]), .A3(n76), .A4(HRDATA[21]), .Y(
        n25) );
  AO22X1_RVT U131 ( .A1(n77), .A2(fsm_rx[20]), .A3(n76), .A4(HRDATA[20]), .Y(
        n24) );
  AO22X1_RVT U132 ( .A1(n77), .A2(fsm_rx[19]), .A3(n76), .A4(HRDATA[19]), .Y(
        n23) );
  AO22X1_RVT U133 ( .A1(n77), .A2(fsm_rx[18]), .A3(n76), .A4(HRDATA[18]), .Y(
        n22) );
  AO22X1_RVT U134 ( .A1(n77), .A2(fsm_rx[17]), .A3(n76), .A4(HRDATA[17]), .Y(
        n21) );
  AO22X1_RVT U135 ( .A1(n77), .A2(fsm_rx[16]), .A3(n76), .A4(HRDATA[16]), .Y(
        n20) );
  AO22X1_RVT U136 ( .A1(n77), .A2(fsm_rx[15]), .A3(n76), .A4(HRDATA[15]), .Y(
        n19) );
  AO22X1_RVT U137 ( .A1(n80), .A2(fsm_rx[14]), .A3(n76), .A4(HRDATA[14]), .Y(
        n18) );
  AO22X1_RVT U138 ( .A1(n80), .A2(fsm_rx[13]), .A3(n76), .A4(HRDATA[13]), .Y(
        n17) );
  AO22X1_RVT U139 ( .A1(n80), .A2(fsm_rx[12]), .A3(n76), .A4(HRDATA[12]), .Y(
        n16) );
  AO22X1_RVT U140 ( .A1(n80), .A2(fsm_rx[11]), .A3(n76), .A4(HRDATA[11]), .Y(
        n15) );
  AO22X1_RVT U141 ( .A1(n80), .A2(fsm_rx[10]), .A3(n76), .A4(HRDATA[10]), .Y(
        n14) );
  AO22X1_RVT U142 ( .A1(n80), .A2(fsm_rx[9]), .A3(n76), .A4(HRDATA[9]), .Y(n13) );
  AO22X1_RVT U143 ( .A1(n77), .A2(fsm_rx[8]), .A3(n78), .A4(HRDATA[8]), .Y(n12) );
  AO22X1_RVT U144 ( .A1(n80), .A2(fsm_rx[7]), .A3(n78), .A4(HRDATA[7]), .Y(n11) );
  AO22X1_RVT U145 ( .A1(n80), .A2(fsm_rx[6]), .A3(n78), .A4(HRDATA[6]), .Y(n10) );
  AO22X1_RVT U146 ( .A1(n80), .A2(fsm_rx[5]), .A3(n78), .A4(HRDATA[5]), .Y(n9)
         );
  AO22X1_RVT U147 ( .A1(n80), .A2(fsm_rx[4]), .A3(n78), .A4(HRDATA[4]), .Y(n8)
         );
  AO22X1_RVT U148 ( .A1(n80), .A2(fsm_rx[3]), .A3(n78), .A4(HRDATA[3]), .Y(n7)
         );
  AO22X1_RVT U149 ( .A1(n80), .A2(fsm_rx[2]), .A3(n78), .A4(HRDATA[2]), .Y(n6)
         );
  AO22X1_RVT U150 ( .A1(n80), .A2(fsm_rx[1]), .A3(n78), .A4(HRDATA[1]), .Y(n5)
         );
endmodule

