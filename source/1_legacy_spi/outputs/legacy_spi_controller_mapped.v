/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : V-2023.12-SP2
// Date      : Sun May 31 23:40:37 2026
/////////////////////////////////////////////////////////////


module spi_serializer_fsm ( clk, rst_n, start, cmd, flash_addr, tx_data, 
        spi_busy, rx_data, spi_cs_n, spi_clk, spi_mosi, spi_miso );
  input [7:0] cmd;
  input [31:0] flash_addr;
  input [31:0] tx_data;
  output [31:0] rx_data;
  input clk, rst_n, start, spi_miso;
  output spi_busy, spi_cs_n, spi_clk, spi_mosi;
  wire   n100, n101, n102, n103, n104, n105, n106, n107, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n119, n120, n121,
         n122, n123, n124, n125, n126, n127, n128, n129, n130, n131, n132,
         n133, n134, n135, n136, n137, n139, n140, n141, n142, n143, n144,
         n145, n146, n147, n148, n149, n150, n151, n152, n153, n154, n155,
         n156, n157, n158, n159, n160, n161, n162, n163, n164, n165, n166,
         n167, n168, n169, n170, n171, n172, n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64,
         n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78,
         n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92,
         n93, n94, n95, n96, n97, n98, n138, n173, n174, n175, n176, n177,
         n178, n179, n180, n181, n182, n183, n184, n185, n186, n187, n188,
         n189, n190, n191, n192, n193, n194, n195;
  wire   [1:0] state;
  wire   [4:0] bit_cnt;
  wire   [30:0] shift_tx;

  DFFARX1_RVT bit_cnt_reg_0_ ( .D(n135), .CLK(clk), .RSTB(n194), .Q(bit_cnt[0]), .QN(n186) );
  DFFARX1_RVT state_reg_2_ ( .D(n170), .CLK(clk), .RSTB(n192), .QN(n187) );
  DFFARX1_RVT state_reg_1_ ( .D(n171), .CLK(clk), .RSTB(n193), .Q(state[1]), 
        .QN(n183) );
  DFFARX1_RVT state_reg_0_ ( .D(n172), .CLK(clk), .RSTB(n191), .Q(state[0]), 
        .QN(n185) );
  DFFARX1_RVT bit_cnt_reg_1_ ( .D(n134), .CLK(clk), .RSTB(n192), .Q(bit_cnt[1]), .QN(n184) );
  DFFARX1_RVT bit_cnt_reg_2_ ( .D(n133), .CLK(clk), .RSTB(n193), .Q(bit_cnt[2]), .QN(n189) );
  DFFARX1_RVT bit_cnt_reg_4_ ( .D(n137), .CLK(clk), .RSTB(n194), .Q(bit_cnt[4]), .QN(n188) );
  DFFARX1_RVT bit_cnt_reg_3_ ( .D(n136), .CLK(clk), .RSTB(n190), .Q(bit_cnt[3]) );
  DFFARX1_RVT shift_tx_reg_0_ ( .D(n169), .CLK(clk), .RSTB(n191), .Q(
        shift_tx[0]) );
  DFFARX1_RVT shift_tx_reg_1_ ( .D(n168), .CLK(clk), .RSTB(n192), .Q(
        shift_tx[1]) );
  DFFARX1_RVT shift_tx_reg_2_ ( .D(n167), .CLK(clk), .RSTB(n193), .Q(
        shift_tx[2]) );
  DFFARX1_RVT shift_tx_reg_3_ ( .D(n166), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[3]) );
  DFFARX1_RVT shift_tx_reg_4_ ( .D(n165), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[4]) );
  DFFARX1_RVT shift_tx_reg_5_ ( .D(n164), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[5]) );
  DFFARX1_RVT shift_tx_reg_6_ ( .D(n163), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[6]) );
  DFFARX1_RVT shift_tx_reg_7_ ( .D(n162), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[7]) );
  DFFARX1_RVT shift_tx_reg_8_ ( .D(n161), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[8]) );
  DFFARX1_RVT shift_tx_reg_9_ ( .D(n160), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[9]) );
  DFFARX1_RVT shift_tx_reg_10_ ( .D(n159), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[10]) );
  DFFARX1_RVT shift_tx_reg_11_ ( .D(n158), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[11]) );
  DFFARX1_RVT shift_tx_reg_12_ ( .D(n157), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[12]) );
  DFFARX1_RVT shift_tx_reg_13_ ( .D(n156), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[13]) );
  DFFARX1_RVT shift_tx_reg_14_ ( .D(n155), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[14]) );
  DFFARX1_RVT shift_tx_reg_15_ ( .D(n154), .CLK(clk), .RSTB(n193), .Q(
        shift_tx[15]) );
  DFFARX1_RVT shift_tx_reg_16_ ( .D(n153), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[16]) );
  DFFARX1_RVT shift_tx_reg_17_ ( .D(n152), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[17]) );
  DFFARX1_RVT shift_tx_reg_18_ ( .D(n151), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[18]) );
  DFFARX1_RVT shift_tx_reg_19_ ( .D(n150), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[19]) );
  DFFARX1_RVT shift_tx_reg_20_ ( .D(n149), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[20]) );
  DFFARX1_RVT shift_tx_reg_21_ ( .D(n148), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[21]) );
  DFFARX1_RVT shift_tx_reg_22_ ( .D(n147), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[22]) );
  DFFARX1_RVT shift_tx_reg_23_ ( .D(n146), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[23]) );
  DFFARX1_RVT shift_tx_reg_24_ ( .D(n145), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[24]) );
  DFFARX1_RVT shift_tx_reg_25_ ( .D(n144), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[25]) );
  DFFARX1_RVT shift_tx_reg_26_ ( .D(n143), .CLK(clk), .RSTB(n194), .Q(
        shift_tx[26]) );
  DFFARX1_RVT shift_tx_reg_27_ ( .D(n142), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[27]) );
  DFFARX1_RVT shift_tx_reg_28_ ( .D(n141), .CLK(clk), .RSTB(n190), .Q(
        shift_tx[28]) );
  DFFARX1_RVT shift_tx_reg_29_ ( .D(n140), .CLK(clk), .RSTB(n191), .Q(
        shift_tx[29]) );
  DFFARX1_RVT shift_tx_reg_30_ ( .D(n139), .CLK(clk), .RSTB(n191), .Q(
        shift_tx[30]) );
  DFFARX1_RVT shift_tx_reg_31_ ( .D(n132), .CLK(clk), .RSTB(n191), .Q(spi_mosi) );
  DFFASX1_RVT spi_cs_n_reg ( .D(n195), .CLK(clk), .SETB(n192), .Q(spi_cs_n) );
  DFFARX1_RVT shift_rx_reg_0_ ( .D(n131), .CLK(clk), .RSTB(n191), .Q(
        rx_data[0]) );
  DFFARX1_RVT shift_rx_reg_1_ ( .D(n130), .CLK(clk), .RSTB(n191), .Q(
        rx_data[1]) );
  DFFARX1_RVT shift_rx_reg_2_ ( .D(n129), .CLK(clk), .RSTB(n191), .Q(
        rx_data[2]) );
  DFFARX1_RVT shift_rx_reg_3_ ( .D(n128), .CLK(clk), .RSTB(n191), .Q(
        rx_data[3]) );
  DFFARX1_RVT shift_rx_reg_4_ ( .D(n127), .CLK(clk), .RSTB(n191), .Q(
        rx_data[4]) );
  DFFARX1_RVT shift_rx_reg_5_ ( .D(n126), .CLK(clk), .RSTB(n191), .Q(
        rx_data[5]) );
  DFFARX1_RVT shift_rx_reg_6_ ( .D(n125), .CLK(clk), .RSTB(n191), .Q(
        rx_data[6]) );
  DFFARX1_RVT shift_rx_reg_7_ ( .D(n124), .CLK(clk), .RSTB(n191), .Q(
        rx_data[7]) );
  DFFARX1_RVT shift_rx_reg_8_ ( .D(n123), .CLK(clk), .RSTB(n191), .Q(
        rx_data[8]) );
  DFFARX1_RVT shift_rx_reg_9_ ( .D(n122), .CLK(clk), .RSTB(n194), .Q(
        rx_data[9]) );
  DFFARX1_RVT shift_rx_reg_10_ ( .D(n121), .CLK(clk), .RSTB(n193), .Q(
        rx_data[10]) );
  DFFARX1_RVT shift_rx_reg_11_ ( .D(n120), .CLK(clk), .RSTB(n193), .Q(
        rx_data[11]) );
  DFFARX1_RVT shift_rx_reg_12_ ( .D(n119), .CLK(clk), .RSTB(n193), .Q(
        rx_data[12]) );
  DFFARX1_RVT shift_rx_reg_13_ ( .D(n118), .CLK(clk), .RSTB(n193), .Q(
        rx_data[13]) );
  DFFARX1_RVT shift_rx_reg_14_ ( .D(n117), .CLK(clk), .RSTB(n193), .Q(
        rx_data[14]) );
  DFFARX1_RVT shift_rx_reg_15_ ( .D(n116), .CLK(clk), .RSTB(n193), .Q(
        rx_data[15]) );
  DFFARX1_RVT shift_rx_reg_16_ ( .D(n115), .CLK(clk), .RSTB(n192), .Q(
        rx_data[16]) );
  DFFARX1_RVT shift_rx_reg_17_ ( .D(n114), .CLK(clk), .RSTB(n193), .Q(
        rx_data[17]) );
  DFFARX1_RVT shift_rx_reg_18_ ( .D(n113), .CLK(clk), .RSTB(n192), .Q(
        rx_data[18]) );
  DFFARX1_RVT shift_rx_reg_19_ ( .D(n112), .CLK(clk), .RSTB(n193), .Q(
        rx_data[19]) );
  DFFARX1_RVT shift_rx_reg_20_ ( .D(n111), .CLK(clk), .RSTB(n192), .Q(
        rx_data[20]) );
  DFFARX1_RVT shift_rx_reg_21_ ( .D(n110), .CLK(clk), .RSTB(n193), .Q(
        rx_data[21]) );
  DFFARX1_RVT shift_rx_reg_22_ ( .D(n109), .CLK(clk), .RSTB(n191), .Q(
        rx_data[22]) );
  DFFARX1_RVT shift_rx_reg_23_ ( .D(n108), .CLK(clk), .RSTB(n192), .Q(
        rx_data[23]) );
  DFFARX1_RVT shift_rx_reg_24_ ( .D(n107), .CLK(clk), .RSTB(n192), .Q(
        rx_data[24]) );
  DFFARX1_RVT shift_rx_reg_25_ ( .D(n106), .CLK(clk), .RSTB(n192), .Q(
        rx_data[25]) );
  DFFARX1_RVT shift_rx_reg_26_ ( .D(n105), .CLK(clk), .RSTB(n192), .Q(
        rx_data[26]) );
  DFFARX1_RVT shift_rx_reg_27_ ( .D(n104), .CLK(clk), .RSTB(n192), .Q(
        rx_data[27]) );
  DFFARX1_RVT shift_rx_reg_28_ ( .D(n103), .CLK(clk), .RSTB(n192), .Q(
        rx_data[28]) );
  DFFARX1_RVT shift_rx_reg_29_ ( .D(n102), .CLK(clk), .RSTB(n192), .Q(
        rx_data[29]) );
  DFFARX1_RVT shift_rx_reg_30_ ( .D(n101), .CLK(clk), .RSTB(n192), .Q(
        rx_data[30]) );
  DFFARX1_RVT shift_rx_reg_31_ ( .D(n100), .CLK(clk), .RSTB(n193), .Q(
        rx_data[31]) );
  OA221X1_RVT U176 ( .A1(1'b0), .A2(clk), .A3(state[0]), .A4(state[1]), .A5(
        n187), .Y(spi_clk) );
  INVX0_RVT U3 ( .A(n35), .Y(n1) );
  INVX0_RVT U4 ( .A(n177), .Y(n178) );
  INVX0_RVT U5 ( .A(n177), .Y(n179) );
  INVX0_RVT U6 ( .A(n97), .Y(n173) );
  NBUFFX2_RVT U7 ( .A(rst_n), .Y(n194) );
  NBUFFX2_RVT U8 ( .A(rst_n), .Y(n193) );
  NAND3X0_RVT U9 ( .A1(n183), .A2(n185), .A3(n187), .Y(spi_busy) );
  NAND3X0_RVT U10 ( .A1(start), .A2(n183), .A3(n187), .Y(n2) );
  OA221X1_RVT U11 ( .A1(n183), .A2(n185), .A3(state[1]), .A4(state[0]), .A5(
        n187), .Y(n35) );
  AND2X1_RVT U12 ( .A1(n2), .A2(n1), .Y(n5) );
  NAND2X0_RVT U13 ( .A1(state[1]), .A2(n187), .Y(n3) );
  NOR4X1_RVT U14 ( .A1(bit_cnt[3]), .A2(bit_cnt[1]), .A3(bit_cnt[2]), .A4(
        bit_cnt[0]), .Y(n92) );
  NAND2X0_RVT U15 ( .A1(n92), .A2(n188), .Y(n34) );
  INVX0_RVT U16 ( .A(n34), .Y(n36) );
  OR2X1_RVT U17 ( .A1(n3), .A2(n36), .Y(n4) );
  AND2X1_RVT U18 ( .A1(n5), .A2(n4), .Y(n195) );
  NBUFFX2_RVT U19 ( .A(n194), .Y(n190) );
  NBUFFX2_RVT U20 ( .A(n193), .Y(n191) );
  NBUFFX2_RVT U21 ( .A(n193), .Y(n192) );
  INVX0_RVT U22 ( .A(n195), .Y(n97) );
  NAND2X0_RVT U23 ( .A1(n186), .A2(n97), .Y(n96) );
  INVX0_RVT U24 ( .A(spi_busy), .Y(n6) );
  NAND2X0_RVT U25 ( .A1(start), .A2(n6), .Y(n174) );
  NAND2X0_RVT U26 ( .A1(n195), .A2(bit_cnt[0]), .Y(n7) );
  NAND3X0_RVT U27 ( .A1(n96), .A2(n174), .A3(n7), .Y(n135) );
  INVX0_RVT U28 ( .A(n174), .Y(n94) );
  AOI22X1_RVT U29 ( .A1(n173), .A2(spi_mosi), .A3(n94), .A4(cmd[7]), .Y(n10)
         );
  AND4X1_RVT U30 ( .A1(state[0]), .A2(n36), .A3(n183), .A4(n187), .Y(n80) );
  NBUFFX2_RVT U31 ( .A(n80), .Y(n85) );
  NAND4X0_RVT U32 ( .A1(state[1]), .A2(n36), .A3(n187), .A4(n185), .Y(n32) );
  INVX0_RVT U33 ( .A(n32), .Y(n86) );
  NBUFFX2_RVT U34 ( .A(n86), .Y(n82) );
  AOI22X1_RVT U35 ( .A1(n85), .A2(flash_addr[31]), .A3(n82), .A4(tx_data[31]), 
        .Y(n9) );
  NAND3X0_RVT U36 ( .A1(state[0]), .A2(state[1]), .A3(n187), .Y(n181) );
  INVX0_RVT U37 ( .A(n181), .Y(n177) );
  OA221X1_RVT U38 ( .A1(n177), .A2(n34), .A3(n177), .A4(n35), .A5(n97), .Y(n77) );
  NAND2X0_RVT U39 ( .A1(n77), .A2(shift_tx[30]), .Y(n8) );
  NAND3X0_RVT U40 ( .A1(n10), .A2(n9), .A3(n8), .Y(n132) );
  AOI22X1_RVT U41 ( .A1(n173), .A2(shift_tx[30]), .A3(n94), .A4(cmd[6]), .Y(
        n13) );
  AOI22X1_RVT U42 ( .A1(n85), .A2(flash_addr[30]), .A3(n82), .A4(tx_data[30]), 
        .Y(n12) );
  NAND2X0_RVT U43 ( .A1(n77), .A2(shift_tx[29]), .Y(n11) );
  NAND3X0_RVT U44 ( .A1(n13), .A2(n12), .A3(n11), .Y(n139) );
  AOI22X1_RVT U45 ( .A1(n173), .A2(shift_tx[29]), .A3(n94), .A4(cmd[5]), .Y(
        n16) );
  AOI22X1_RVT U46 ( .A1(n80), .A2(flash_addr[29]), .A3(n86), .A4(tx_data[29]), 
        .Y(n15) );
  NAND2X0_RVT U47 ( .A1(n77), .A2(shift_tx[28]), .Y(n14) );
  NAND3X0_RVT U48 ( .A1(n16), .A2(n15), .A3(n14), .Y(n140) );
  AOI22X1_RVT U49 ( .A1(n173), .A2(shift_tx[28]), .A3(n94), .A4(cmd[4]), .Y(
        n19) );
  AOI22X1_RVT U50 ( .A1(n80), .A2(flash_addr[28]), .A3(n86), .A4(tx_data[28]), 
        .Y(n18) );
  NAND2X0_RVT U51 ( .A1(n77), .A2(shift_tx[27]), .Y(n17) );
  NAND3X0_RVT U52 ( .A1(n19), .A2(n18), .A3(n17), .Y(n141) );
  AOI22X1_RVT U53 ( .A1(n173), .A2(shift_tx[27]), .A3(n94), .A4(cmd[3]), .Y(
        n22) );
  AOI22X1_RVT U54 ( .A1(n80), .A2(flash_addr[27]), .A3(n86), .A4(tx_data[27]), 
        .Y(n21) );
  NAND2X0_RVT U55 ( .A1(n77), .A2(shift_tx[26]), .Y(n20) );
  NAND3X0_RVT U56 ( .A1(n22), .A2(n21), .A3(n20), .Y(n142) );
  AOI22X1_RVT U57 ( .A1(n173), .A2(shift_tx[26]), .A3(n94), .A4(cmd[2]), .Y(
        n25) );
  AOI22X1_RVT U58 ( .A1(n80), .A2(flash_addr[26]), .A3(n86), .A4(tx_data[26]), 
        .Y(n24) );
  NAND2X0_RVT U59 ( .A1(n77), .A2(shift_tx[25]), .Y(n23) );
  NAND3X0_RVT U60 ( .A1(n25), .A2(n24), .A3(n23), .Y(n143) );
  AOI22X1_RVT U61 ( .A1(n173), .A2(shift_tx[25]), .A3(n94), .A4(cmd[1]), .Y(
        n28) );
  AOI22X1_RVT U62 ( .A1(n80), .A2(flash_addr[25]), .A3(n86), .A4(tx_data[25]), 
        .Y(n27) );
  NAND2X0_RVT U63 ( .A1(n77), .A2(shift_tx[24]), .Y(n26) );
  NAND3X0_RVT U64 ( .A1(n28), .A2(n27), .A3(n26), .Y(n144) );
  AOI22X1_RVT U65 ( .A1(n173), .A2(shift_tx[24]), .A3(n94), .A4(cmd[0]), .Y(
        n31) );
  AOI22X1_RVT U66 ( .A1(n85), .A2(flash_addr[24]), .A3(n82), .A4(tx_data[24]), 
        .Y(n30) );
  NAND2X0_RVT U67 ( .A1(n77), .A2(shift_tx[23]), .Y(n29) );
  NAND3X0_RVT U68 ( .A1(n31), .A2(n30), .A3(n29), .Y(n145) );
  NAND3X0_RVT U70 ( .A1(state[0]), .A2(n187), .A3(n34), .Y(n33) );
  NAND3X0_RVT U71 ( .A1(n33), .A2(n32), .A3(n174), .Y(n172) );
  AO222X1_RVT U72 ( .A1(n35), .A2(state[1]), .A3(n35), .A4(n36), .A5(n34), 
        .A6(n177), .Y(n171) );
  AND2X1_RVT U73 ( .A1(n36), .A2(n177), .Y(n170) );
  AO222X1_RVT U74 ( .A1(n173), .A2(shift_tx[0]), .A3(n82), .A4(tx_data[0]), 
        .A5(n80), .A6(flash_addr[0]), .Y(n169) );
  AO22X1_RVT U75 ( .A1(n173), .A2(shift_tx[1]), .A3(n85), .A4(flash_addr[1]), 
        .Y(n38) );
  AO22X1_RVT U76 ( .A1(n77), .A2(shift_tx[0]), .A3(n86), .A4(tx_data[1]), .Y(
        n37) );
  OR2X1_RVT U77 ( .A1(n38), .A2(n37), .Y(n168) );
  AO22X1_RVT U78 ( .A1(n173), .A2(shift_tx[2]), .A3(n85), .A4(flash_addr[2]), 
        .Y(n40) );
  AO22X1_RVT U79 ( .A1(n77), .A2(shift_tx[1]), .A3(n86), .A4(tx_data[2]), .Y(
        n39) );
  OR2X1_RVT U80 ( .A1(n40), .A2(n39), .Y(n167) );
  INVX0_RVT U81 ( .A(n97), .Y(n81) );
  AO22X1_RVT U82 ( .A1(n81), .A2(shift_tx[3]), .A3(n85), .A4(flash_addr[3]), 
        .Y(n42) );
  AO22X1_RVT U83 ( .A1(n77), .A2(shift_tx[2]), .A3(n86), .A4(tx_data[3]), .Y(
        n41) );
  OR2X1_RVT U84 ( .A1(n42), .A2(n41), .Y(n166) );
  AO22X1_RVT U85 ( .A1(n81), .A2(shift_tx[4]), .A3(n85), .A4(flash_addr[4]), 
        .Y(n44) );
  AO22X1_RVT U86 ( .A1(n77), .A2(shift_tx[3]), .A3(n86), .A4(tx_data[4]), .Y(
        n43) );
  OR2X1_RVT U87 ( .A1(n44), .A2(n43), .Y(n165) );
  AO22X1_RVT U88 ( .A1(n81), .A2(shift_tx[5]), .A3(n85), .A4(flash_addr[5]), 
        .Y(n46) );
  AO22X1_RVT U89 ( .A1(n77), .A2(shift_tx[4]), .A3(n82), .A4(tx_data[5]), .Y(
        n45) );
  OR2X1_RVT U90 ( .A1(n46), .A2(n45), .Y(n164) );
  AO22X1_RVT U91 ( .A1(n81), .A2(shift_tx[6]), .A3(n85), .A4(flash_addr[6]), 
        .Y(n48) );
  AO22X1_RVT U92 ( .A1(n77), .A2(shift_tx[5]), .A3(n82), .A4(tx_data[6]), .Y(
        n47) );
  OR2X1_RVT U93 ( .A1(n48), .A2(n47), .Y(n163) );
  AO22X1_RVT U94 ( .A1(n81), .A2(shift_tx[7]), .A3(n85), .A4(flash_addr[7]), 
        .Y(n50) );
  NBUFFX2_RVT U95 ( .A(n77), .Y(n87) );
  AO22X1_RVT U96 ( .A1(n87), .A2(shift_tx[6]), .A3(n86), .A4(tx_data[7]), .Y(
        n49) );
  OR2X1_RVT U97 ( .A1(n50), .A2(n49), .Y(n162) );
  AO22X1_RVT U98 ( .A1(n81), .A2(shift_tx[8]), .A3(n85), .A4(flash_addr[8]), 
        .Y(n52) );
  AO22X1_RVT U99 ( .A1(n87), .A2(shift_tx[7]), .A3(n86), .A4(tx_data[8]), .Y(
        n51) );
  OR2X1_RVT U100 ( .A1(n52), .A2(n51), .Y(n161) );
  AO22X1_RVT U101 ( .A1(n81), .A2(shift_tx[9]), .A3(n85), .A4(flash_addr[9]), 
        .Y(n54) );
  AO22X1_RVT U102 ( .A1(n87), .A2(shift_tx[8]), .A3(n86), .A4(tx_data[9]), .Y(
        n53) );
  OR2X1_RVT U103 ( .A1(n54), .A2(n53), .Y(n160) );
  AO22X1_RVT U104 ( .A1(n81), .A2(shift_tx[10]), .A3(n85), .A4(flash_addr[10]), 
        .Y(n56) );
  AO22X1_RVT U105 ( .A1(n87), .A2(shift_tx[9]), .A3(n86), .A4(tx_data[10]), 
        .Y(n55) );
  OR2X1_RVT U106 ( .A1(n56), .A2(n55), .Y(n159) );
  AO22X1_RVT U107 ( .A1(n81), .A2(shift_tx[11]), .A3(n80), .A4(flash_addr[11]), 
        .Y(n58) );
  AO22X1_RVT U108 ( .A1(n87), .A2(shift_tx[10]), .A3(n86), .A4(tx_data[11]), 
        .Y(n57) );
  OR2X1_RVT U109 ( .A1(n58), .A2(n57), .Y(n158) );
  AO22X1_RVT U110 ( .A1(n81), .A2(shift_tx[12]), .A3(n80), .A4(flash_addr[12]), 
        .Y(n60) );
  AO22X1_RVT U111 ( .A1(n87), .A2(shift_tx[11]), .A3(n82), .A4(tx_data[12]), 
        .Y(n59) );
  OR2X1_RVT U112 ( .A1(n60), .A2(n59), .Y(n157) );
  AO22X1_RVT U113 ( .A1(n81), .A2(shift_tx[13]), .A3(n80), .A4(flash_addr[13]), 
        .Y(n62) );
  AO22X1_RVT U114 ( .A1(n87), .A2(shift_tx[12]), .A3(n82), .A4(tx_data[13]), 
        .Y(n61) );
  OR2X1_RVT U115 ( .A1(n62), .A2(n61), .Y(n156) );
  AO22X1_RVT U116 ( .A1(n81), .A2(shift_tx[14]), .A3(n80), .A4(flash_addr[14]), 
        .Y(n64) );
  AO22X1_RVT U117 ( .A1(n87), .A2(shift_tx[13]), .A3(n82), .A4(tx_data[14]), 
        .Y(n63) );
  OR2X1_RVT U118 ( .A1(n64), .A2(n63), .Y(n155) );
  AO22X1_RVT U119 ( .A1(n81), .A2(shift_tx[15]), .A3(n80), .A4(flash_addr[15]), 
        .Y(n66) );
  AO22X1_RVT U120 ( .A1(n87), .A2(shift_tx[14]), .A3(n82), .A4(tx_data[15]), 
        .Y(n65) );
  OR2X1_RVT U121 ( .A1(n66), .A2(n65), .Y(n154) );
  AO22X1_RVT U122 ( .A1(n81), .A2(shift_tx[16]), .A3(n80), .A4(flash_addr[16]), 
        .Y(n68) );
  AO22X1_RVT U123 ( .A1(n87), .A2(shift_tx[15]), .A3(n82), .A4(tx_data[16]), 
        .Y(n67) );
  OR2X1_RVT U124 ( .A1(n68), .A2(n67), .Y(n153) );
  AO22X1_RVT U125 ( .A1(n173), .A2(shift_tx[17]), .A3(n80), .A4(flash_addr[17]), .Y(n70) );
  AO22X1_RVT U126 ( .A1(n87), .A2(shift_tx[16]), .A3(n82), .A4(tx_data[17]), 
        .Y(n69) );
  OR2X1_RVT U127 ( .A1(n70), .A2(n69), .Y(n152) );
  AO22X1_RVT U128 ( .A1(n81), .A2(shift_tx[18]), .A3(n85), .A4(flash_addr[18]), 
        .Y(n72) );
  AO22X1_RVT U129 ( .A1(n87), .A2(shift_tx[17]), .A3(n82), .A4(tx_data[18]), 
        .Y(n71) );
  OR2X1_RVT U130 ( .A1(n72), .A2(n71), .Y(n151) );
  AO22X1_RVT U131 ( .A1(n173), .A2(shift_tx[19]), .A3(n85), .A4(flash_addr[19]), .Y(n74) );
  AO22X1_RVT U132 ( .A1(n87), .A2(shift_tx[18]), .A3(n82), .A4(tx_data[19]), 
        .Y(n73) );
  OR2X1_RVT U133 ( .A1(n74), .A2(n73), .Y(n150) );
  AO22X1_RVT U134 ( .A1(n173), .A2(shift_tx[20]), .A3(n85), .A4(flash_addr[20]), .Y(n76) );
  AO22X1_RVT U135 ( .A1(n77), .A2(shift_tx[19]), .A3(n82), .A4(tx_data[20]), 
        .Y(n75) );
  OR2X1_RVT U136 ( .A1(n76), .A2(n75), .Y(n149) );
  AO22X1_RVT U137 ( .A1(n81), .A2(shift_tx[21]), .A3(n80), .A4(flash_addr[21]), 
        .Y(n79) );
  AO22X1_RVT U138 ( .A1(n77), .A2(shift_tx[20]), .A3(n82), .A4(tx_data[21]), 
        .Y(n78) );
  OR2X1_RVT U139 ( .A1(n79), .A2(n78), .Y(n148) );
  AO22X1_RVT U140 ( .A1(n81), .A2(shift_tx[22]), .A3(n80), .A4(flash_addr[22]), 
        .Y(n84) );
  AO22X1_RVT U141 ( .A1(n87), .A2(shift_tx[21]), .A3(n82), .A4(tx_data[22]), 
        .Y(n83) );
  OR2X1_RVT U142 ( .A1(n84), .A2(n83), .Y(n147) );
  AO22X1_RVT U143 ( .A1(n173), .A2(shift_tx[23]), .A3(n85), .A4(flash_addr[23]), .Y(n89) );
  AO22X1_RVT U144 ( .A1(n87), .A2(shift_tx[22]), .A3(n86), .A4(tx_data[23]), 
        .Y(n88) );
  OR2X1_RVT U145 ( .A1(n89), .A2(n88), .Y(n146) );
  HADDX1_RVT U146 ( .A0(bit_cnt[4]), .B0(n92), .SO(n90) );
  OA21X1_RVT U147 ( .A1(state[1]), .A2(state[0]), .A3(n97), .Y(n91) );
  AO22X1_RVT U148 ( .A1(bit_cnt[4]), .A2(n195), .A3(n90), .A4(n91), .Y(n137)
         );
  NAND3X0_RVT U149 ( .A1(n184), .A2(n189), .A3(n186), .Y(n138) );
  AO21X1_RVT U150 ( .A1(n91), .A2(n138), .A3(n173), .Y(n93) );
  AO22X1_RVT U151 ( .A1(bit_cnt[3]), .A2(n93), .A3(n92), .A4(n91), .Y(n136) );
  INVX0_RVT U152 ( .A(n96), .Y(n95) );
  AO221X1_RVT U153 ( .A1(bit_cnt[1]), .A2(n96), .A3(n184), .A4(n95), .A5(n94), 
        .Y(n134) );
  AND3X1_RVT U154 ( .A1(n184), .A2(n186), .A3(n97), .Y(n98) );
  OA22X1_RVT U155 ( .A1(n173), .A2(n138), .A3(n98), .A4(n189), .Y(n175) );
  NAND2X0_RVT U156 ( .A1(n175), .A2(n174), .Y(n133) );
  AO22X1_RVT U157 ( .A1(n177), .A2(spi_miso), .A3(n179), .A4(rx_data[0]), .Y(
        n131) );
  NAND4X0_RVT U158 ( .A1(bit_cnt[3]), .A2(bit_cnt[1]), .A3(bit_cnt[2]), .A4(
        bit_cnt[0]), .Y(n176) );
  AO22X1_RVT U159 ( .A1(n188), .A2(n177), .A3(n177), .A4(n176), .Y(n180) );
  NBUFFX2_RVT U160 ( .A(n180), .Y(n182) );
  AO22X1_RVT U161 ( .A1(rx_data[0]), .A2(n182), .A3(rx_data[1]), .A4(n179), 
        .Y(n130) );
  AO22X1_RVT U162 ( .A1(rx_data[1]), .A2(n180), .A3(rx_data[2]), .A4(n179), 
        .Y(n129) );
  AO22X1_RVT U163 ( .A1(rx_data[2]), .A2(n180), .A3(rx_data[3]), .A4(n179), 
        .Y(n128) );
  AO22X1_RVT U164 ( .A1(rx_data[3]), .A2(n180), .A3(rx_data[4]), .A4(n179), 
        .Y(n127) );
  AO22X1_RVT U165 ( .A1(rx_data[4]), .A2(n180), .A3(rx_data[5]), .A4(n179), 
        .Y(n126) );
  AO22X1_RVT U166 ( .A1(rx_data[5]), .A2(n180), .A3(rx_data[6]), .A4(n179), 
        .Y(n125) );
  AO22X1_RVT U167 ( .A1(rx_data[6]), .A2(n180), .A3(rx_data[7]), .A4(n179), 
        .Y(n124) );
  AO22X1_RVT U168 ( .A1(rx_data[7]), .A2(n182), .A3(rx_data[8]), .A4(n178), 
        .Y(n123) );
  AO22X1_RVT U169 ( .A1(rx_data[8]), .A2(n180), .A3(rx_data[9]), .A4(n178), 
        .Y(n122) );
  AO22X1_RVT U170 ( .A1(rx_data[9]), .A2(n180), .A3(rx_data[10]), .A4(n178), 
        .Y(n121) );
  AO22X1_RVT U171 ( .A1(rx_data[10]), .A2(n180), .A3(rx_data[11]), .A4(n178), 
        .Y(n120) );
  AO22X1_RVT U172 ( .A1(rx_data[11]), .A2(n180), .A3(rx_data[12]), .A4(n178), 
        .Y(n119) );
  AO22X1_RVT U173 ( .A1(rx_data[12]), .A2(n182), .A3(rx_data[13]), .A4(n178), 
        .Y(n118) );
  AO22X1_RVT U174 ( .A1(rx_data[13]), .A2(n182), .A3(rx_data[14]), .A4(n178), 
        .Y(n117) );
  AO22X1_RVT U175 ( .A1(rx_data[14]), .A2(n182), .A3(rx_data[15]), .A4(n178), 
        .Y(n116) );
  AO22X1_RVT U177 ( .A1(rx_data[15]), .A2(n182), .A3(rx_data[16]), .A4(n178), 
        .Y(n115) );
  AO22X1_RVT U178 ( .A1(rx_data[16]), .A2(n182), .A3(rx_data[17]), .A4(n178), 
        .Y(n114) );
  AO22X1_RVT U179 ( .A1(rx_data[17]), .A2(n182), .A3(rx_data[18]), .A4(n178), 
        .Y(n113) );
  AO22X1_RVT U180 ( .A1(rx_data[18]), .A2(n182), .A3(rx_data[19]), .A4(n178), 
        .Y(n112) );
  AO22X1_RVT U181 ( .A1(rx_data[19]), .A2(n182), .A3(rx_data[20]), .A4(n178), 
        .Y(n111) );
  AO22X1_RVT U182 ( .A1(rx_data[20]), .A2(n182), .A3(rx_data[21]), .A4(n179), 
        .Y(n110) );
  AO22X1_RVT U183 ( .A1(rx_data[21]), .A2(n182), .A3(rx_data[22]), .A4(n178), 
        .Y(n109) );
  AO22X1_RVT U184 ( .A1(rx_data[22]), .A2(n182), .A3(rx_data[23]), .A4(n179), 
        .Y(n108) );
  AO22X1_RVT U185 ( .A1(rx_data[23]), .A2(n182), .A3(rx_data[24]), .A4(n178), 
        .Y(n107) );
  AO22X1_RVT U186 ( .A1(rx_data[24]), .A2(n180), .A3(rx_data[25]), .A4(n179), 
        .Y(n106) );
  AO22X1_RVT U187 ( .A1(rx_data[25]), .A2(n180), .A3(rx_data[26]), .A4(n179), 
        .Y(n105) );
  AO22X1_RVT U188 ( .A1(rx_data[26]), .A2(n180), .A3(rx_data[27]), .A4(n179), 
        .Y(n104) );
  AO22X1_RVT U189 ( .A1(rx_data[27]), .A2(n180), .A3(rx_data[28]), .A4(n179), 
        .Y(n103) );
  AO22X1_RVT U190 ( .A1(rx_data[28]), .A2(n180), .A3(rx_data[29]), .A4(n179), 
        .Y(n102) );
  AO22X1_RVT U191 ( .A1(rx_data[29]), .A2(n182), .A3(rx_data[30]), .A4(n181), 
        .Y(n101) );
  AO22X1_RVT U192 ( .A1(rx_data[30]), .A2(n182), .A3(rx_data[31]), .A4(n181), 
        .Y(n100) );
endmodule


module ahb_spi_legacy ( HCLK, HRESETn, HSEL, HADDR, HTRANS, HWRITE, HSIZE, 
        HBURST, HPROT, HMASTER, HMASTLOCK, HWDATA, HREADY, HRDATA, HREADYOUT, 
        HRESP, HSPLIT, spi_cs_n, spi_clk, spi_mosi, spi_miso );
  input [31:0] HADDR;
  input [1:0] HTRANS;
  input [2:0] HSIZE;
  input [2:0] HBURST;
  input [3:0] HPROT;
  input [3:0] HMASTER;
  input [31:0] HWDATA;
  output [31:0] HRDATA;
  output [1:0] HRESP;
  output [15:0] HSPLIT;
  input HCLK, HRESETn, HSEL, HWRITE, HMASTLOCK, HREADY, spi_miso;
  output HREADYOUT, spi_cs_n, spi_clk, spi_mosi;
  wire   write_en_reg, valid_trans_reg, ctrl_reg_0_, spi_busy, n28, n30, n31,
         n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45,
         n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59,
         n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73,
         n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87,
         n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115, n116, n117, n118, n119, n120, n121, n122,
         n123, n124, n125, n126, n127, n128, n129, n130, n131, n132, n133,
         n134, n135, n136, n137, n138, n139, n140, n141, n142, n143, n144,
         n145;
  wire   [7:0] addr_reg;
  wire   [7:0] cmd_reg;
  wire   [31:0] flash_addr_reg;
  wire   [31:0] tx_data_reg;
  wire   [31:0] rx_data_wire;
  assign HSPLIT[0] = 1'b0;
  assign HSPLIT[1] = 1'b0;
  assign HSPLIT[2] = 1'b0;
  assign HSPLIT[3] = 1'b0;
  assign HSPLIT[4] = 1'b0;
  assign HSPLIT[5] = 1'b0;
  assign HSPLIT[6] = 1'b0;
  assign HSPLIT[7] = 1'b0;
  assign HSPLIT[8] = 1'b0;
  assign HSPLIT[9] = 1'b0;
  assign HSPLIT[10] = 1'b0;
  assign HSPLIT[11] = 1'b0;
  assign HSPLIT[12] = 1'b0;
  assign HSPLIT[13] = 1'b0;
  assign HSPLIT[14] = 1'b0;
  assign HSPLIT[15] = 1'b0;
  assign HRESP[0] = 1'b0;
  assign HRESP[1] = 1'b0;
  assign HREADYOUT = 1'b1;

  spi_serializer_fsm u_spi_fsm ( .clk(HCLK), .rst_n(HRESETn), .start(
        ctrl_reg_0_), .cmd(cmd_reg), .flash_addr(flash_addr_reg), .tx_data(
        tx_data_reg), .spi_busy(spi_busy), .rx_data(rx_data_wire), .spi_cs_n(
        spi_cs_n), .spi_clk(spi_clk), .spi_mosi(spi_mosi), .spi_miso(spi_miso)
         );
  DFFARX1_RVT valid_trans_reg_reg ( .D(n111), .CLK(HCLK), .RSTB(HRESETn), .Q(
        valid_trans_reg) );
  DFFARX1_RVT addr_reg_reg_7_ ( .D(n110), .CLK(HCLK), .RSTB(HRESETn), .Q(
        addr_reg[7]), .QN(n144) );
  DFFARX1_RVT addr_reg_reg_6_ ( .D(n109), .CLK(HCLK), .RSTB(HRESETn), .Q(
        addr_reg[6]), .QN(n142) );
  DFFARX1_RVT addr_reg_reg_5_ ( .D(n108), .CLK(HCLK), .RSTB(HRESETn), .Q(
        addr_reg[5]) );
  DFFARX1_RVT addr_reg_reg_4_ ( .D(n107), .CLK(HCLK), .RSTB(HRESETn), .Q(
        addr_reg[4]) );
  DFFARX1_RVT addr_reg_reg_3_ ( .D(n106), .CLK(HCLK), .RSTB(HRESETn), .Q(
        addr_reg[3]), .QN(n145) );
  DFFARX1_RVT addr_reg_reg_2_ ( .D(n105), .CLK(HCLK), .RSTB(HRESETn), .Q(
        addr_reg[2]), .QN(n143) );
  DFFARX1_RVT addr_reg_reg_1_ ( .D(n104), .CLK(HCLK), .RSTB(HRESETn), .Q(
        addr_reg[1]) );
  DFFARX1_RVT addr_reg_reg_0_ ( .D(n103), .CLK(HCLK), .RSTB(HRESETn), .Q(
        addr_reg[0]) );
  DFFARX1_RVT write_en_reg_reg ( .D(n102), .CLK(HCLK), .RSTB(HRESETn), .Q(
        write_en_reg) );
  DFFARX1_RVT tx_data_reg_reg_31_ ( .D(n99), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[31]) );
  DFFARX1_RVT tx_data_reg_reg_30_ ( .D(n98), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[30]) );
  DFFARX1_RVT tx_data_reg_reg_29_ ( .D(n97), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[29]) );
  DFFARX1_RVT tx_data_reg_reg_28_ ( .D(n96), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[28]) );
  DFFARX1_RVT tx_data_reg_reg_27_ ( .D(n95), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[27]) );
  DFFARX1_RVT tx_data_reg_reg_26_ ( .D(n94), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[26]) );
  DFFARX1_RVT tx_data_reg_reg_25_ ( .D(n93), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[25]) );
  DFFARX1_RVT tx_data_reg_reg_24_ ( .D(n92), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[24]) );
  DFFARX1_RVT tx_data_reg_reg_23_ ( .D(n91), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[23]) );
  DFFARX1_RVT tx_data_reg_reg_22_ ( .D(n90), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[22]) );
  DFFARX1_RVT tx_data_reg_reg_21_ ( .D(n89), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[21]) );
  DFFARX1_RVT tx_data_reg_reg_20_ ( .D(n88), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[20]) );
  DFFARX1_RVT tx_data_reg_reg_19_ ( .D(n87), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[19]) );
  DFFARX1_RVT tx_data_reg_reg_18_ ( .D(n86), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[18]) );
  DFFARX1_RVT tx_data_reg_reg_17_ ( .D(n85), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[17]) );
  DFFARX1_RVT tx_data_reg_reg_16_ ( .D(n84), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[16]) );
  DFFARX1_RVT tx_data_reg_reg_15_ ( .D(n83), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[15]) );
  DFFARX1_RVT tx_data_reg_reg_14_ ( .D(n82), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[14]) );
  DFFARX1_RVT tx_data_reg_reg_13_ ( .D(n81), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[13]) );
  DFFARX1_RVT tx_data_reg_reg_12_ ( .D(n80), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[12]) );
  DFFARX1_RVT tx_data_reg_reg_11_ ( .D(n79), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[11]) );
  DFFARX1_RVT tx_data_reg_reg_10_ ( .D(n78), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[10]) );
  DFFARX1_RVT tx_data_reg_reg_9_ ( .D(n77), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[9]) );
  DFFARX1_RVT tx_data_reg_reg_8_ ( .D(n76), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[8]) );
  DFFARX1_RVT tx_data_reg_reg_7_ ( .D(n75), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[7]) );
  DFFARX1_RVT tx_data_reg_reg_6_ ( .D(n74), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[6]) );
  DFFARX1_RVT tx_data_reg_reg_5_ ( .D(n73), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[5]) );
  DFFARX1_RVT tx_data_reg_reg_4_ ( .D(n72), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[4]) );
  DFFARX1_RVT tx_data_reg_reg_3_ ( .D(n71), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[3]) );
  DFFARX1_RVT tx_data_reg_reg_2_ ( .D(n70), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[2]) );
  DFFARX1_RVT tx_data_reg_reg_1_ ( .D(n69), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[1]) );
  DFFARX1_RVT tx_data_reg_reg_0_ ( .D(n100), .CLK(HCLK), .RSTB(HRESETn), .Q(
        tx_data_reg[0]) );
  DFFARX1_RVT ctrl_reg_reg_0_ ( .D(n101), .CLK(HCLK), .RSTB(HRESETn), .Q(
        ctrl_reg_0_) );
  DFFARX1_RVT cmd_reg_reg_7_ ( .D(n68), .CLK(HCLK), .RSTB(HRESETn), .Q(
        cmd_reg[7]) );
  DFFARX1_RVT cmd_reg_reg_6_ ( .D(n67), .CLK(HCLK), .RSTB(HRESETn), .Q(
        cmd_reg[6]) );
  DFFARX1_RVT cmd_reg_reg_5_ ( .D(n66), .CLK(HCLK), .RSTB(HRESETn), .Q(
        cmd_reg[5]) );
  DFFARX1_RVT cmd_reg_reg_4_ ( .D(n65), .CLK(HCLK), .RSTB(HRESETn), .Q(
        cmd_reg[4]) );
  DFFARX1_RVT cmd_reg_reg_3_ ( .D(n64), .CLK(HCLK), .RSTB(HRESETn), .Q(
        cmd_reg[3]) );
  DFFARX1_RVT cmd_reg_reg_2_ ( .D(n63), .CLK(HCLK), .RSTB(HRESETn), .Q(
        cmd_reg[2]) );
  DFFARX1_RVT cmd_reg_reg_1_ ( .D(n62), .CLK(HCLK), .RSTB(HRESETn), .Q(
        cmd_reg[1]) );
  DFFARX1_RVT cmd_reg_reg_0_ ( .D(n61), .CLK(HCLK), .RSTB(HRESETn), .Q(
        cmd_reg[0]) );
  DFFARX1_RVT flash_addr_reg_reg_31_ ( .D(n60), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[31]) );
  DFFARX1_RVT flash_addr_reg_reg_30_ ( .D(n59), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[30]) );
  DFFARX1_RVT flash_addr_reg_reg_29_ ( .D(n58), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[29]) );
  DFFARX1_RVT flash_addr_reg_reg_28_ ( .D(n57), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[28]) );
  DFFARX1_RVT flash_addr_reg_reg_27_ ( .D(n56), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[27]) );
  DFFARX1_RVT flash_addr_reg_reg_26_ ( .D(n55), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[26]) );
  DFFARX1_RVT flash_addr_reg_reg_25_ ( .D(n54), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[25]) );
  DFFARX1_RVT flash_addr_reg_reg_24_ ( .D(n53), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[24]) );
  DFFARX1_RVT flash_addr_reg_reg_23_ ( .D(n52), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[23]) );
  DFFARX1_RVT flash_addr_reg_reg_22_ ( .D(n51), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[22]) );
  DFFARX1_RVT flash_addr_reg_reg_21_ ( .D(n50), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[21]) );
  DFFARX1_RVT flash_addr_reg_reg_20_ ( .D(n49), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[20]) );
  DFFARX1_RVT flash_addr_reg_reg_19_ ( .D(n48), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[19]) );
  DFFARX1_RVT flash_addr_reg_reg_18_ ( .D(n47), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[18]) );
  DFFARX1_RVT flash_addr_reg_reg_17_ ( .D(n46), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[17]) );
  DFFARX1_RVT flash_addr_reg_reg_16_ ( .D(n45), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[16]) );
  DFFARX1_RVT flash_addr_reg_reg_15_ ( .D(n44), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[15]) );
  DFFARX1_RVT flash_addr_reg_reg_14_ ( .D(n43), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[14]) );
  DFFARX1_RVT flash_addr_reg_reg_13_ ( .D(n42), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[13]) );
  DFFARX1_RVT flash_addr_reg_reg_12_ ( .D(n41), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[12]) );
  DFFARX1_RVT flash_addr_reg_reg_11_ ( .D(n40), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[11]) );
  DFFARX1_RVT flash_addr_reg_reg_10_ ( .D(n39), .CLK(HCLK), .RSTB(HRESETn), 
        .Q(flash_addr_reg[10]) );
  DFFARX1_RVT flash_addr_reg_reg_9_ ( .D(n38), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[9]) );
  DFFARX1_RVT flash_addr_reg_reg_8_ ( .D(n37), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[8]) );
  DFFARX1_RVT flash_addr_reg_reg_7_ ( .D(n36), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[7]) );
  DFFARX1_RVT flash_addr_reg_reg_6_ ( .D(n35), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[6]) );
  DFFARX1_RVT flash_addr_reg_reg_5_ ( .D(n34), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[5]) );
  DFFARX1_RVT flash_addr_reg_reg_4_ ( .D(n33), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[4]) );
  DFFARX1_RVT flash_addr_reg_reg_3_ ( .D(n32), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[3]) );
  DFFARX1_RVT flash_addr_reg_reg_2_ ( .D(n31), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[2]) );
  DFFARX1_RVT flash_addr_reg_reg_1_ ( .D(n30), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[1]) );
  DFFARX1_RVT flash_addr_reg_reg_0_ ( .D(n28), .CLK(HCLK), .RSTB(HRESETn), .Q(
        flash_addr_reg[0]) );
  INVX0_RVT U147 ( .A(n139), .Y(n138) );
  INVX0_RVT U148 ( .A(n129), .Y(n133) );
  INVX0_RVT U149 ( .A(n133), .Y(n132) );
  AND3X1_RVT U150 ( .A1(addr_reg[3]), .A2(n113), .A3(n143), .Y(n122) );
  AND3X1_RVT U151 ( .A1(addr_reg[2]), .A2(addr_reg[3]), .A3(n113), .Y(n123) );
  NOR4X1_RVT U152 ( .A1(addr_reg[0]), .A2(addr_reg[1]), .A3(addr_reg[4]), .A4(
        addr_reg[5]), .Y(n112) );
  NAND4X0_RVT U153 ( .A1(valid_trans_reg), .A2(n112), .A3(n144), .A4(n142), 
        .Y(n127) );
  NOR2X0_RVT U154 ( .A1(write_en_reg), .A2(n127), .Y(n113) );
  AND2X1_RVT U155 ( .A1(n113), .A2(n145), .Y(n117) );
  AND2X1_RVT U156 ( .A1(addr_reg[2]), .A2(n117), .Y(n114) );
  NBUFFX2_RVT U157 ( .A(n123), .Y(n121) );
  AO222X1_RVT U158 ( .A1(n114), .A2(cmd_reg[6]), .A3(n122), .A4(
        flash_addr_reg[6]), .A5(n121), .A6(rx_data_wire[6]), .Y(HRDATA[6]) );
  AO222X1_RVT U159 ( .A1(n114), .A2(cmd_reg[7]), .A3(n122), .A4(
        flash_addr_reg[7]), .A5(n121), .A6(rx_data_wire[7]), .Y(HRDATA[7]) );
  AO222X1_RVT U160 ( .A1(n114), .A2(cmd_reg[4]), .A3(n122), .A4(
        flash_addr_reg[4]), .A5(n121), .A6(rx_data_wire[4]), .Y(HRDATA[4]) );
  AO222X1_RVT U161 ( .A1(n114), .A2(cmd_reg[5]), .A3(n122), .A4(
        flash_addr_reg[5]), .A5(n121), .A6(rx_data_wire[5]), .Y(HRDATA[5]) );
  NBUFFX2_RVT U162 ( .A(n122), .Y(n120) );
  AO222X1_RVT U163 ( .A1(n114), .A2(cmd_reg[3]), .A3(n120), .A4(
        flash_addr_reg[3]), .A5(n121), .A6(rx_data_wire[3]), .Y(HRDATA[3]) );
  AO222X1_RVT U164 ( .A1(n114), .A2(cmd_reg[2]), .A3(n120), .A4(
        flash_addr_reg[2]), .A5(n121), .A6(rx_data_wire[2]), .Y(HRDATA[2]) );
  AO22X1_RVT U165 ( .A1(n121), .A2(rx_data_wire[1]), .A3(n120), .A4(
        flash_addr_reg[1]), .Y(n116) );
  OA221X1_RVT U166 ( .A1(addr_reg[2]), .A2(spi_busy), .A3(n143), .A4(
        cmd_reg[1]), .A5(n117), .Y(n115) );
  OR2X1_RVT U167 ( .A1(n116), .A2(n115), .Y(HRDATA[1]) );
  AO22X1_RVT U168 ( .A1(n121), .A2(rx_data_wire[0]), .A3(flash_addr_reg[0]), 
        .A4(n120), .Y(n119) );
  OA221X1_RVT U169 ( .A1(addr_reg[2]), .A2(ctrl_reg_0_), .A3(n143), .A4(
        cmd_reg[0]), .A5(n117), .Y(n118) );
  OR2X1_RVT U170 ( .A1(n119), .A2(n118), .Y(HRDATA[0]) );
  AO22X1_RVT U171 ( .A1(n121), .A2(rx_data_wire[8]), .A3(n122), .A4(
        flash_addr_reg[8]), .Y(HRDATA[8]) );
  AO22X1_RVT U172 ( .A1(n121), .A2(rx_data_wire[9]), .A3(n122), .A4(
        flash_addr_reg[9]), .Y(HRDATA[9]) );
  AO22X1_RVT U173 ( .A1(n123), .A2(rx_data_wire[10]), .A3(n122), .A4(
        flash_addr_reg[10]), .Y(HRDATA[10]) );
  AO22X1_RVT U174 ( .A1(n123), .A2(rx_data_wire[11]), .A3(n122), .A4(
        flash_addr_reg[11]), .Y(HRDATA[11]) );
  AO22X1_RVT U175 ( .A1(n123), .A2(rx_data_wire[12]), .A3(n122), .A4(
        flash_addr_reg[12]), .Y(HRDATA[12]) );
  AO22X1_RVT U176 ( .A1(n123), .A2(rx_data_wire[13]), .A3(n122), .A4(
        flash_addr_reg[13]), .Y(HRDATA[13]) );
  AO22X1_RVT U177 ( .A1(n123), .A2(rx_data_wire[14]), .A3(n122), .A4(
        flash_addr_reg[14]), .Y(HRDATA[14]) );
  AO22X1_RVT U178 ( .A1(n123), .A2(rx_data_wire[15]), .A3(n122), .A4(
        flash_addr_reg[15]), .Y(HRDATA[15]) );
  AO22X1_RVT U179 ( .A1(n123), .A2(rx_data_wire[16]), .A3(n122), .A4(
        flash_addr_reg[16]), .Y(HRDATA[16]) );
  AO22X1_RVT U180 ( .A1(n123), .A2(rx_data_wire[17]), .A3(n122), .A4(
        flash_addr_reg[17]), .Y(HRDATA[17]) );
  AO22X1_RVT U181 ( .A1(n123), .A2(rx_data_wire[18]), .A3(n120), .A4(
        flash_addr_reg[18]), .Y(HRDATA[18]) );
  AO22X1_RVT U182 ( .A1(n123), .A2(rx_data_wire[19]), .A3(n120), .A4(
        flash_addr_reg[19]), .Y(HRDATA[19]) );
  AO22X1_RVT U183 ( .A1(n123), .A2(rx_data_wire[20]), .A3(n120), .A4(
        flash_addr_reg[20]), .Y(HRDATA[20]) );
  AO22X1_RVT U184 ( .A1(n123), .A2(rx_data_wire[21]), .A3(n120), .A4(
        flash_addr_reg[21]), .Y(HRDATA[21]) );
  AO22X1_RVT U185 ( .A1(n123), .A2(rx_data_wire[22]), .A3(n120), .A4(
        flash_addr_reg[22]), .Y(HRDATA[22]) );
  AO22X1_RVT U186 ( .A1(n123), .A2(rx_data_wire[23]), .A3(n120), .A4(
        flash_addr_reg[23]), .Y(HRDATA[23]) );
  AO22X1_RVT U187 ( .A1(n123), .A2(rx_data_wire[24]), .A3(n120), .A4(
        flash_addr_reg[24]), .Y(HRDATA[24]) );
  AO22X1_RVT U188 ( .A1(n121), .A2(rx_data_wire[25]), .A3(n120), .A4(
        flash_addr_reg[25]), .Y(HRDATA[25]) );
  AO22X1_RVT U189 ( .A1(n121), .A2(rx_data_wire[26]), .A3(n120), .A4(
        flash_addr_reg[26]), .Y(HRDATA[26]) );
  AO22X1_RVT U190 ( .A1(n121), .A2(rx_data_wire[27]), .A3(n120), .A4(
        flash_addr_reg[27]), .Y(HRDATA[27]) );
  AO22X1_RVT U191 ( .A1(n121), .A2(rx_data_wire[28]), .A3(n120), .A4(
        flash_addr_reg[28]), .Y(HRDATA[28]) );
  AO22X1_RVT U192 ( .A1(n121), .A2(rx_data_wire[29]), .A3(n120), .A4(
        flash_addr_reg[29]), .Y(HRDATA[29]) );
  AO22X1_RVT U193 ( .A1(n121), .A2(rx_data_wire[30]), .A3(n120), .A4(
        flash_addr_reg[30]), .Y(HRDATA[30]) );
  AO22X1_RVT U194 ( .A1(n123), .A2(rx_data_wire[31]), .A3(n122), .A4(
        flash_addr_reg[31]), .Y(HRDATA[31]) );
  INVX0_RVT U196 ( .A(HREADY), .Y(n124) );
  NAND3X0_RVT U197 ( .A1(HREADY), .A2(HSEL), .A3(HTRANS[1]), .Y(n125) );
  INVX0_RVT U198 ( .A(n125), .Y(n126) );
  AO21X1_RVT U199 ( .A1(valid_trans_reg), .A2(n124), .A3(n126), .Y(n111) );
  AO22X1_RVT U200 ( .A1(n126), .A2(HADDR[7]), .A3(n125), .A4(addr_reg[7]), .Y(
        n110) );
  AO22X1_RVT U201 ( .A1(n126), .A2(HADDR[6]), .A3(n125), .A4(addr_reg[6]), .Y(
        n109) );
  AO22X1_RVT U202 ( .A1(n126), .A2(HADDR[5]), .A3(n125), .A4(addr_reg[5]), .Y(
        n108) );
  AO22X1_RVT U203 ( .A1(n126), .A2(HADDR[4]), .A3(n125), .A4(addr_reg[4]), .Y(
        n107) );
  AO22X1_RVT U204 ( .A1(n126), .A2(HADDR[3]), .A3(n125), .A4(addr_reg[3]), .Y(
        n106) );
  AO22X1_RVT U205 ( .A1(n126), .A2(HADDR[2]), .A3(n125), .A4(addr_reg[2]), .Y(
        n105) );
  AO22X1_RVT U206 ( .A1(n126), .A2(HADDR[1]), .A3(n125), .A4(addr_reg[1]), .Y(
        n104) );
  AO22X1_RVT U207 ( .A1(n126), .A2(HADDR[0]), .A3(n125), .A4(addr_reg[0]), .Y(
        n103) );
  AO22X1_RVT U208 ( .A1(n126), .A2(HWRITE), .A3(n125), .A4(write_en_reg), .Y(
        n102) );
  INVX0_RVT U209 ( .A(n127), .Y(n128) );
  AND2X1_RVT U210 ( .A1(n128), .A2(write_en_reg), .Y(n136) );
  AND4X1_RVT U211 ( .A1(n136), .A2(HWDATA[0]), .A3(n143), .A4(n145), .Y(n101)
         );
  NAND3X0_RVT U212 ( .A1(addr_reg[2]), .A2(addr_reg[3]), .A3(n136), .Y(n129)
         );
  INVX0_RVT U213 ( .A(n129), .Y(n131) );
  AO22X1_RVT U214 ( .A1(n131), .A2(HWDATA[0]), .A3(n132), .A4(tx_data_reg[0]), 
        .Y(n100) );
  AO22X1_RVT U215 ( .A1(n131), .A2(HWDATA[31]), .A3(n132), .A4(tx_data_reg[31]), .Y(n99) );
  AO22X1_RVT U216 ( .A1(n131), .A2(HWDATA[30]), .A3(n132), .A4(tx_data_reg[30]), .Y(n98) );
  AO22X1_RVT U217 ( .A1(n131), .A2(HWDATA[29]), .A3(n129), .A4(tx_data_reg[29]), .Y(n97) );
  AO22X1_RVT U218 ( .A1(n131), .A2(HWDATA[28]), .A3(n129), .A4(tx_data_reg[28]), .Y(n96) );
  AO22X1_RVT U219 ( .A1(n131), .A2(HWDATA[27]), .A3(n129), .A4(tx_data_reg[27]), .Y(n95) );
  INVX0_RVT U220 ( .A(n131), .Y(n130) );
  AO22X1_RVT U221 ( .A1(n131), .A2(HWDATA[26]), .A3(n130), .A4(tx_data_reg[26]), .Y(n94) );
  AO22X1_RVT U222 ( .A1(n131), .A2(HWDATA[25]), .A3(n130), .A4(tx_data_reg[25]), .Y(n93) );
  AO22X1_RVT U223 ( .A1(n133), .A2(HWDATA[24]), .A3(n130), .A4(tx_data_reg[24]), .Y(n92) );
  AO22X1_RVT U224 ( .A1(n133), .A2(HWDATA[23]), .A3(n130), .A4(tx_data_reg[23]), .Y(n91) );
  AO22X1_RVT U225 ( .A1(n133), .A2(HWDATA[22]), .A3(n132), .A4(tx_data_reg[22]), .Y(n90) );
  AO22X1_RVT U226 ( .A1(n133), .A2(HWDATA[21]), .A3(n129), .A4(tx_data_reg[21]), .Y(n89) );
  AO22X1_RVT U227 ( .A1(n133), .A2(HWDATA[20]), .A3(n130), .A4(tx_data_reg[20]), .Y(n88) );
  AO22X1_RVT U228 ( .A1(n133), .A2(HWDATA[19]), .A3(n130), .A4(tx_data_reg[19]), .Y(n87) );
  AO22X1_RVT U229 ( .A1(n133), .A2(HWDATA[18]), .A3(n130), .A4(tx_data_reg[18]), .Y(n86) );
  AO22X1_RVT U230 ( .A1(n133), .A2(HWDATA[17]), .A3(n130), .A4(tx_data_reg[17]), .Y(n85) );
  AO22X1_RVT U231 ( .A1(n131), .A2(HWDATA[16]), .A3(n130), .A4(tx_data_reg[16]), .Y(n84) );
  AO22X1_RVT U232 ( .A1(n131), .A2(HWDATA[15]), .A3(n130), .A4(tx_data_reg[15]), .Y(n83) );
  AO22X1_RVT U233 ( .A1(n131), .A2(HWDATA[14]), .A3(n130), .A4(tx_data_reg[14]), .Y(n82) );
  AO22X1_RVT U234 ( .A1(n131), .A2(HWDATA[13]), .A3(n130), .A4(tx_data_reg[13]), .Y(n81) );
  AO22X1_RVT U235 ( .A1(n131), .A2(HWDATA[12]), .A3(n130), .A4(tx_data_reg[12]), .Y(n80) );
  AO22X1_RVT U236 ( .A1(n131), .A2(HWDATA[11]), .A3(n130), .A4(tx_data_reg[11]), .Y(n79) );
  AO22X1_RVT U237 ( .A1(n131), .A2(HWDATA[10]), .A3(n130), .A4(tx_data_reg[10]), .Y(n78) );
  AO22X1_RVT U238 ( .A1(n131), .A2(HWDATA[9]), .A3(n130), .A4(tx_data_reg[9]), 
        .Y(n77) );
  AO22X1_RVT U239 ( .A1(n133), .A2(HWDATA[8]), .A3(n132), .A4(tx_data_reg[8]), 
        .Y(n76) );
  AO22X1_RVT U240 ( .A1(n133), .A2(HWDATA[7]), .A3(n132), .A4(tx_data_reg[7]), 
        .Y(n75) );
  AO22X1_RVT U241 ( .A1(n133), .A2(HWDATA[6]), .A3(n132), .A4(tx_data_reg[6]), 
        .Y(n74) );
  AO22X1_RVT U242 ( .A1(n133), .A2(HWDATA[5]), .A3(n132), .A4(tx_data_reg[5]), 
        .Y(n73) );
  AO22X1_RVT U243 ( .A1(n133), .A2(HWDATA[4]), .A3(n132), .A4(tx_data_reg[4]), 
        .Y(n72) );
  AO22X1_RVT U244 ( .A1(n133), .A2(HWDATA[3]), .A3(n132), .A4(tx_data_reg[3]), 
        .Y(n71) );
  AO22X1_RVT U245 ( .A1(n133), .A2(HWDATA[2]), .A3(n132), .A4(tx_data_reg[2]), 
        .Y(n70) );
  AO22X1_RVT U246 ( .A1(n133), .A2(HWDATA[1]), .A3(n132), .A4(tx_data_reg[1]), 
        .Y(n69) );
  NAND3X0_RVT U247 ( .A1(addr_reg[2]), .A2(n136), .A3(n145), .Y(n134) );
  INVX0_RVT U248 ( .A(n134), .Y(n135) );
  AO22X1_RVT U249 ( .A1(n135), .A2(HWDATA[7]), .A3(n134), .A4(cmd_reg[7]), .Y(
        n68) );
  AO22X1_RVT U250 ( .A1(n135), .A2(HWDATA[6]), .A3(n134), .A4(cmd_reg[6]), .Y(
        n67) );
  AO22X1_RVT U251 ( .A1(n135), .A2(HWDATA[5]), .A3(n134), .A4(cmd_reg[5]), .Y(
        n66) );
  AO22X1_RVT U252 ( .A1(n135), .A2(HWDATA[4]), .A3(n134), .A4(cmd_reg[4]), .Y(
        n65) );
  AO22X1_RVT U253 ( .A1(n135), .A2(HWDATA[3]), .A3(n134), .A4(cmd_reg[3]), .Y(
        n64) );
  AO22X1_RVT U254 ( .A1(n135), .A2(HWDATA[2]), .A3(n134), .A4(cmd_reg[2]), .Y(
        n63) );
  AO22X1_RVT U255 ( .A1(n135), .A2(HWDATA[1]), .A3(n134), .A4(cmd_reg[1]), .Y(
        n62) );
  AO22X1_RVT U256 ( .A1(n135), .A2(HWDATA[0]), .A3(n134), .A4(cmd_reg[0]), .Y(
        n61) );
  NAND3X0_RVT U257 ( .A1(addr_reg[3]), .A2(n136), .A3(n143), .Y(n137) );
  INVX0_RVT U258 ( .A(n137), .Y(n141) );
  INVX0_RVT U259 ( .A(n141), .Y(n140) );
  AO22X1_RVT U260 ( .A1(n141), .A2(HWDATA[31]), .A3(n140), .A4(
        flash_addr_reg[31]), .Y(n60) );
  AO22X1_RVT U261 ( .A1(n141), .A2(HWDATA[30]), .A3(n140), .A4(
        flash_addr_reg[30]), .Y(n59) );
  AO22X1_RVT U262 ( .A1(n141), .A2(HWDATA[29]), .A3(n137), .A4(
        flash_addr_reg[29]), .Y(n58) );
  AO22X1_RVT U263 ( .A1(n141), .A2(HWDATA[28]), .A3(n137), .A4(
        flash_addr_reg[28]), .Y(n57) );
  INVX0_RVT U264 ( .A(n137), .Y(n139) );
  AO22X1_RVT U265 ( .A1(n139), .A2(HWDATA[27]), .A3(n137), .A4(
        flash_addr_reg[27]), .Y(n56) );
  AO22X1_RVT U266 ( .A1(n139), .A2(HWDATA[26]), .A3(n137), .A4(
        flash_addr_reg[26]), .Y(n55) );
  AO22X1_RVT U267 ( .A1(n139), .A2(HWDATA[25]), .A3(n138), .A4(
        flash_addr_reg[25]), .Y(n54) );
  AO22X1_RVT U268 ( .A1(n139), .A2(HWDATA[24]), .A3(n138), .A4(
        flash_addr_reg[24]), .Y(n53) );
  AO22X1_RVT U269 ( .A1(n139), .A2(HWDATA[23]), .A3(n138), .A4(
        flash_addr_reg[23]), .Y(n52) );
  AO22X1_RVT U270 ( .A1(n139), .A2(HWDATA[22]), .A3(n138), .A4(
        flash_addr_reg[22]), .Y(n51) );
  AO22X1_RVT U271 ( .A1(n139), .A2(HWDATA[21]), .A3(n140), .A4(
        flash_addr_reg[21]), .Y(n50) );
  AO22X1_RVT U272 ( .A1(n139), .A2(HWDATA[20]), .A3(n137), .A4(
        flash_addr_reg[20]), .Y(n49) );
  AO22X1_RVT U273 ( .A1(n139), .A2(HWDATA[19]), .A3(n138), .A4(
        flash_addr_reg[19]), .Y(n48) );
  AO22X1_RVT U274 ( .A1(n141), .A2(HWDATA[18]), .A3(n138), .A4(
        flash_addr_reg[18]), .Y(n47) );
  AO22X1_RVT U275 ( .A1(n139), .A2(HWDATA[17]), .A3(n138), .A4(
        flash_addr_reg[17]), .Y(n46) );
  AO22X1_RVT U276 ( .A1(n141), .A2(HWDATA[16]), .A3(n138), .A4(
        flash_addr_reg[16]), .Y(n45) );
  AO22X1_RVT U277 ( .A1(n141), .A2(HWDATA[15]), .A3(n138), .A4(
        flash_addr_reg[15]), .Y(n44) );
  AO22X1_RVT U278 ( .A1(n141), .A2(HWDATA[14]), .A3(n138), .A4(
        flash_addr_reg[14]), .Y(n43) );
  AO22X1_RVT U279 ( .A1(n141), .A2(HWDATA[13]), .A3(n138), .A4(
        flash_addr_reg[13]), .Y(n42) );
  AO22X1_RVT U280 ( .A1(n141), .A2(HWDATA[12]), .A3(n138), .A4(
        flash_addr_reg[12]), .Y(n41) );
  AO22X1_RVT U281 ( .A1(n141), .A2(HWDATA[11]), .A3(n138), .A4(
        flash_addr_reg[11]), .Y(n40) );
  AO22X1_RVT U282 ( .A1(n141), .A2(HWDATA[10]), .A3(n138), .A4(
        flash_addr_reg[10]), .Y(n39) );
  AO22X1_RVT U283 ( .A1(n141), .A2(HWDATA[9]), .A3(n138), .A4(
        flash_addr_reg[9]), .Y(n38) );
  AO22X1_RVT U284 ( .A1(n141), .A2(HWDATA[8]), .A3(n138), .A4(
        flash_addr_reg[8]), .Y(n37) );
  AO22X1_RVT U285 ( .A1(n139), .A2(HWDATA[7]), .A3(n140), .A4(
        flash_addr_reg[7]), .Y(n36) );
  AO22X1_RVT U286 ( .A1(n139), .A2(HWDATA[6]), .A3(n140), .A4(
        flash_addr_reg[6]), .Y(n35) );
  AO22X1_RVT U287 ( .A1(n139), .A2(HWDATA[5]), .A3(n140), .A4(
        flash_addr_reg[5]), .Y(n34) );
  AO22X1_RVT U288 ( .A1(n139), .A2(HWDATA[4]), .A3(n140), .A4(
        flash_addr_reg[4]), .Y(n33) );
  AO22X1_RVT U289 ( .A1(n141), .A2(HWDATA[3]), .A3(n140), .A4(
        flash_addr_reg[3]), .Y(n32) );
  AO22X1_RVT U290 ( .A1(n139), .A2(HWDATA[2]), .A3(n140), .A4(
        flash_addr_reg[2]), .Y(n31) );
  AO22X1_RVT U291 ( .A1(n139), .A2(HWDATA[1]), .A3(n140), .A4(
        flash_addr_reg[1]), .Y(n30) );
  AO22X1_RVT U293 ( .A1(n141), .A2(HWDATA[0]), .A3(n140), .A4(
        flash_addr_reg[0]), .Y(n28) );
endmodule

