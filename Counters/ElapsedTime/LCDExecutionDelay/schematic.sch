# File saved with Nlview 7.8.0 2024-04-26 e1825d835c VDI=44 GEI=38 GUI=JA:24.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #575d6c
property boxcolor1 #575d6c
property boxcolor2 #000000
property boxinstcolor #1c1f28
property boxpincolor #1c1f28
property buscolor #009633
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #e5c7ff
property fillcolor2 #cde5ff
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 18
property maxzoom 7.5
property netcolor #8bc34a
property objecthighlight0 #fe00f6
property objecthighlight1 #ffea00
property objecthighlight2 #84e413
property objecthighlight3 #1661ff
property objecthighlight4 #d9b7ff
property objecthighlight5 #ffa358
property objecthighlight6 #ff2b2b
property objecthighlight7 #00e0ff
property objecthighlight8 #c0ca33
property objecthighlight9 #b16eff
property objecthighlight10 #46a466
property objecthighlight11 #caff78
property objecthighlight12 #ab47bc
property objecthighlight13 #b4602c
property objecthighlight14 #c20f8c
property objecthighlight15 #00ffaa
property objecthighlight16 #ff9fe4
property objecthighlight17 #ff8019
property objecthighlight18 #26b3ff
property objecthighlight19 #e5551c
property overlaycolor #8bc34a
property pbuscolor #000000
property pbusnamecolor #1c1f28
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #1c1f28
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #1c1f28
property rubberbandfontsize 20
property selectattr 0
property selectionappearance 2
property selectioncolor #396cef
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new TextDisplayInterface work:TextDisplayInterface:NOFILE -nosplit
load symbol RTL_MUX45 work MUX pin I0 input.left pin I1 input.left pin I2 input.left pin O output.right pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_ROM6 work GEN pin O output.right pinBus A input.left [3:0] fillcolor 1
load symbol RTL_REG_SYNC__BREG_1 work GEN pin C input.clk.left pin CE input.left pin D input.left pin Q output.right pin RST input.top fillcolor 1
load symbol RTL_MUX29 work MUX pin I0 input.left pin I1 input.left pin O output.right pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_MUX52 work MUX pin I0 input.left pin I1 input.left pin O output.right pin S input.bot fillcolor 1
load symbol RTL_MUX24 work MUX pin I0 input.left pin I1 input.left pin I2 input.left pin I3 input.left pin I4 input.left pin I5 input.left pin I6 input.left pin I7 input.left pin I8 input.left pin I9 input.left pin O output.right pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_ROM0 work GEN pinBus A input.left [3:0] pinBus O output.right [7:0] fillcolor 1
load symbol RTL_MUX7 work MUX pinBus I0 input.left [7:0] pinBus I1 input.left [7:0] pinBus O output.right [7:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_GEQ work RTL(>=) pin O output.right pinBus I0 input.left [20:0] pinBus I1 input.left [20:0] fillcolor 1
load symbol RTL_SUB work RTL(-) pin I1 input.left pinBus I0 input.left [20:0] pinBus O output.right [20:0] fillcolor 1
load symbol RTL_MUX0 work MUX pin S input.bot pinBus I0 input.left [2:0] pinBus I1 input.left [2:0] pinBus O output.right [2:0] fillcolor 1
load symbol RTL_MUX1 work MUX pin S input.bot pinBus I0 input.left [3:0] pinBus I1 input.left [3:0] pinBus O output.right [3:0] fillcolor 1
load symbol RTL_MUX2 work MUX pinBus I0 input.left [2:0] pinBus I1 input.left [2:0] pinBus O output.right [2:0] pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_ROM work GEN pinBus A input.left [3:0] pinBus O output.right [2:0] fillcolor 1
load symbol RTL_MUX work MUX pinBus I0 input.left [3:0] pinBus I1 input.left [3:0] pinBus I2 input.left [3:0] pinBus I3 input.left [3:0] pinBus I4 input.left [3:0] pinBus I5 input.left [2:0] pinBus I6 input.left [3:0] pinBus I7 input.left [3:0] pinBus I8 input.left [3:0] pinBus I9 input.left [3:0] pinBus O output.right [3:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_ADD work RTL(+) pin I1 input.left pinBus I0 input.left [20:0] pinBus O output.right [20:0] fillcolor 1
load symbol RTL_MUX34 work MUX pin S input.bot pinBus I0 input.left [20:0] pinBus I1 input.left [20:0] pinBus O output.right [20:0] fillcolor 1
load symbol RTL_MUX33 work MUX pinBus I0 input.left [20:0] pinBus I1 input.left [20:0] pinBus I2 input.left [20:0] pinBus O output.right [20:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_MUX23 work MUX pin I0 input.left pin I1 input.left pin O output.right pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_AND work AND pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_INV work INV pin I0 input pin O output fillcolor 1
load symbol RTL_EQ work RTL(=) pin O output.right pinBus I0 input.left [7:0] pinBus I1 input.left [7:0] fillcolor 1
load symbol RTL_ROM8 work GEN pinBus A input.left [3:0] pinBus O output.right [18:0] fillcolor 1
load symbol RTL_MUX40 work MUX pin S input.bot pinBus I0 input.left [17:0] pinBus I1 input.left [17:0] pinBus O output.right [17:0] fillcolor 1
load symbol RTL_MUX39 work MUX pin S input.bot pinBus I0 input.left [18:0] pinBus I1 input.left [17:0] pinBus O output.right [18:0] fillcolor 1
load symbol RTL_MUX38 work MUX pinBus I0 input.left [20:0] pinBus I1 input.left [20:0] pinBus O output.right [20:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_REG_SYNC__BREG_10 work GEN pin C input.clk.left pin D input.left pin Q output.right pin RST input.top fillcolor 1
load symbol RTL_EQ0 work RTL(=) pin O output.right pinBus I0 input.left [1:0] pinBus I1 input.left [1:0] fillcolor 1
load symbol RTL_ROM5 work GEN pinBus A input.left [3:0] pinBus O output.right [3:0] fillcolor 1
load symbol RTL_MUX25 work MUX pinBus I0 input.left [3:0] pinBus I1 input.left [3:0] pinBus O output.right [3:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_MUX15 work MUX pinBus I0 input.left [3:0] pinBus I1 input.left [3:0] pinBus I2 input.left [3:0] pinBus O output.right [3:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_MUX22 work MUX pin I1 input.left pinBus I0 input.left [1:0] pinBus O output.right [1:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_REG_SYNC__BREG_1 work[1:0]sswws GEN pin C input.clk.left pin CE input.left pinBus D input.left [1:0] pinBus Q output.right [1:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 2
load symbol RTL_REG_SYNC__BREG_1 work[3:0]sswws GEN pin C input.clk.left pin CE input.left pinBus D input.left [3:0] pinBus Q output.right [3:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 4
load symbol RTL_REG_SYNC__BREG_1 work[7:0]sswws GEN pin C input.clk.left pin CE input.left pinBus D input.left [7:0] pinBus Q output.right [7:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 8
load symbol RTL_REG_SYNC__BREG_1 work[20:0]sswws GEN pin C input.clk.left pin CE input.left pinBus D input.left [20:0] pinBus Q output.right [20:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 21
load port Busy output -pg 1 -lvl 28 -x 10190 -y 690
load port Done output -pg 1 -lvl 28 -x 10190 -y 1030
load port Error output -pg 1 -lvl 28 -x 10190 -y 390
load port I2CAcknowledgeError input -pg 1 -lvl 0 -x 0 -y 190
load port I2CBusy input -pg 1 -lvl 0 -x 0 -y 230
load port I2CDone input -pg 1 -lvl 0 -x 0 -y 580
load port I2CStart output -pg 1 -lvl 28 -x 10190 -y 1150
load port Initialize input -pg 1 -lvl 0 -x 0 -y 1020
load port RS input -pg 1 -lvl 0 -x 0 -y 960
load port Start input -pg 1 -lvl 0 -x 0 -y 1390
load port clk input -pg 1 -lvl 0 -x 0 -y 990
load port reset input -pg 1 -lvl 0 -x 0 -y 1140
load portBus DataIn input [7:0] -attr @name DataIn[7:0] -pg 1 -lvl 0 -x 0 -y 610
load portBus I2CData output [7:0] -attr @name I2CData[7:0] -pg 1 -lvl 28 -x 10190 -y 870
load portBus I2CSlaveAddress output [6:0] -attr @name I2CSlaveAddress[6:0] -pg 1 -lvl 28 -x 10190 -y 650
load inst Busy_i RTL_MUX45 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0111 -pinAttr I2 @attr S=4'b1000 -pinBusAttr S @name S[3:0] -pg 1 -lvl 26 -x 9620 -y 800
load inst Busy_i__0 RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 26 -x 9620 -y 690
load inst Busy_reg RTL_REG_SYNC__BREG_1 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 27 -x 9990 -y 690
load inst CommandRS_i RTL_MUX29 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0101 -pinBusAttr S @name S[3:0] -pg 1 -lvl 13 -x 3620 -y 1080
load inst CommandRS_i__0 RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 10 -x 2590 -y 440
load inst CommandRS_i__1 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 11 -x 2870 -y 450
load inst CommandRS_i__2 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 12 -x 3200 -y 420
load inst CommandRS_i__3 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 13 -x 3620 -y 370
load inst CommandRS_reg RTL_REG_SYNC__BREG_1 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 14 -x 4110 -y 1280
load inst CommandRegister_i RTL_ROM0 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pinBusAttr O @name O[7:0] -pg 1 -lvl 12 -x 3200 -y 660
load inst CommandRegister_i__0 RTL_MUX7 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[7:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[7:0] -pinBusAttr I1 @attr S=4'b0101 -pinBusAttr O @name O[7:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 13 -x 3620 -y 640
load inst CommandRegister_i__1 RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 10 -x 2590 -y 1220
load inst CommandRegister_i__2 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 11 -x 2870 -y 900
load inst CommandRegister_i__3 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 12 -x 3200 -y 910
load inst CommandRegister_i__4 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 13 -x 3620 -y 880
load inst CurrentState0_i RTL_GEQ work -attr @cell(#1c1f28) RTL_GEQ -pinBusAttr I0 @name I0[20:0] -pinBusAttr I1 @name I1[20:0] -pg 1 -lvl 22 -x 7910 -y 1280
load inst CurrentState1_i RTL_SUB work -attr @cell(#1c1f28) RTL_SUB -pinBusAttr I0 @name I0[20:0] -pinBusAttr O @name O[20:0] -pg 1 -lvl 21 -x 7330 -y 1290
load inst CurrentState_i RTL_MUX0 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[2:0] -pinBusAttr I0 @attr V=B\"101\",\ S=1'b1 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr V=B\"001\",\ S=default -pinBusAttr O @name O[2:0] -pg 1 -lvl 22 -x 7910 -y 250
load inst CurrentState_i__0 RTL_MUX1 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[3:0] -pinBusAttr I0 @attr V=B\"1000\",\ S=1'b1 -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr V=B\"0110\",\ S=default -pinBusAttr O @name O[3:0] -pg 1 -lvl 22 -x 7910 -y 130
load inst CurrentState_i__1 RTL_MUX0 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[2:0] -pinBusAttr I0 @attr V=B\"001\",\ S=1'b1 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr V=B\"101\",\ S=default -pinBusAttr O @name O[2:0] -pg 1 -lvl 21 -x 7330 -y 690
load inst CurrentState_i__2 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[2:0] -pinBusAttr I0 @attr V=B\"001\",\ S=2'b00 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[2:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 22 -x 7910 -y 650
load inst CurrentState_i__3 RTL_ROM work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pinBusAttr O @name O[2:0] -pg 1 -lvl 21 -x 7330 -y 810
load inst CurrentState_i__4 RTL_MUX0 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[2:0] -pinBusAttr I0 @attr S=1'b1 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[2:0] -pg 1 -lvl 22 -x 7910 -y 780
load inst CurrentState_i__5 RTL_MUX work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[3:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr V=B\"0010\",\ S=4'b0001 -pinBusAttr I2 @name I2[3:0] -pinBusAttr I2 @attr V=B\"0011\",\ S=4'b0010 -pinBusAttr I3 @name I3[3:0] -pinBusAttr I3 @attr V=B\"0100\",\ S=4'b0011 -pinBusAttr I4 @name I4[3:0] -pinBusAttr I4 @attr S=4'b0100 -pinBusAttr I5 @name I5[2:0] -pinBusAttr I5 @attr S=4'b0110 -pinBusAttr I6 @name I6[3:0] -pinBusAttr I6 @attr S=4'b0101 -pinBusAttr I7 @name I7[3:0] -pinBusAttr I7 @attr S=4'b0111 -pinBusAttr I8 @name I8[3:0] -pinBusAttr I8 @attr S=4'b1000 -pinBusAttr I9 @name I9[3:0] -pinBusAttr I9 @attr S=default -pinBusAttr O @name O[3:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 23 -x 8440 -y 320
load inst CurrentState_i__6 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b0 -pinAttr I1 @attr S=default -pg 1 -lvl 22 -x 7910 -y 940
load inst CurrentState_i__7 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 23 -x 8440 -y 960
load inst DelayCounter0_i RTL_ADD work -attr @cell(#1c1f28) RTL_ADD -pinBusAttr I0 @name I0[20:0] -pinBusAttr O @name O[20:0] -pg 1 -lvl 18 -x 5850 -y 1010
load inst DelayCounter_i RTL_MUX34 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[20:0] -pinBusAttr I0 @attr S=1'b1 -pinBusAttr I1 @name I1[20:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[20:0] -pg 1 -lvl 19 -x 6290 -y 1000
load inst DelayCounter_i__0 RTL_MUX33 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[20:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[20:0] -pinBusAttr I1 @attr S=4'b0110 -pinBusAttr I2 @name I2[20:0] -pinBusAttr I2 @attr S=4'b0101 -pinBusAttr O @name O[20:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 20 -x 6750 -y 930
load inst DelayCounter_i__1 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 18 -x 5850 -y 1110
load inst DelayCounter_i__2 RTL_MUX23 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=default -pinBusAttr S @name S[1:0] -pg 1 -lvl 19 -x 6290 -y 1140
load inst DelayCounter_i__3 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 20 -x 6750 -y 1250
load inst DelayTarget1_i RTL_AND work -attr @cell(#1c1f28) RTL_AND -pg 1 -lvl 16 -x 5000 -y 1120
load inst DelayTarget2_i RTL_INV work -attr @cell(#1c1f28) RTL_INV -pg 1 -lvl 15 -x 4680 -y 1110
load inst DelayTarget2_i__0 RTL_EQ work -attr @cell(#1c1f28) RTL_EQ -pinBusAttr I0 @name I0[7:0] -pinBusAttr I1 @name I1[7:0] -pinBusAttr I1 @attr V=B\"00000001\" -pg 1 -lvl 15 -x 4680 -y 1200
load inst DelayTarget_i RTL_ROM8 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pinBusAttr O @name O[18:0] -pg 1 -lvl 17 -x 5500 -y 620
load inst DelayTarget_i__0 RTL_MUX40 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[17:0] -pinBusAttr I0 @attr V=X\"30D40\",\ S=1'b1 -pinBusAttr I1 @name I1[17:0] -pinBusAttr I1 @attr V=X\"01388\",\ S=default -pinBusAttr O @name O[17:0] -pg 1 -lvl 17 -x 5500 -y 800
load inst DelayTarget_i__1 RTL_MUX39 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[18:0] -pinBusAttr I0 @attr S=1'b1 -pinBusAttr I1 @name I1[17:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[18:0] -pg 1 -lvl 18 -x 5850 -y 620
load inst DelayTarget_i__2 RTL_MUX38 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[20:0] -pinBusAttr I0 @attr V=X\"1E8480\",\ S=4'b0000 -pinBusAttr I1 @name I1[20:0] -pinBusAttr I1 @attr S=4'b0110 -pinBusAttr O @name O[20:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 19 -x 6290 -y 800
load inst DelayTarget_i__3 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 18 -x 5850 -y 830
load inst DelayTarget_i__4 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 17 -x 5500 -y 1150
load inst DelayTarget_i__5 RTL_MUX23 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=default -pinBusAttr S @name S[1:0] -pg 1 -lvl 18 -x 5850 -y 1230
load inst DelayTarget_i__6 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 19 -x 6290 -y 1580
load inst Done_i RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 26 -x 9620 -y 1040
load inst Done_reg RTL_REG_SYNC__BREG_10 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 27 -x 9990 -y 1030
load inst Error_i RTL_MUX29 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0100 -pinBusAttr S @name S[3:0] -pg 1 -lvl 26 -x 9620 -y 410
load inst Error_i__0 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 25 -x 9290 -y 410
load inst Error_i__1 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 26 -x 9620 -y 210
load inst Error_reg RTL_REG_SYNC__BREG_1 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 27 -x 9990 -y 390
load inst I2CData0_i RTL_EQ0 work -attr @cell(#1c1f28) RTL_EQ -pinBusAttr I0 @name I0[1:0] -pinBusAttr I1 @name I1[1:0] -pg 1 -lvl 14 -x 4110 -y 1400
load inst I2CData_i RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 26 -x 9620 -y 950
load inst I2CStart_i RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b0 -pinAttr I1 @attr S=default -pg 1 -lvl 25 -x 9290 -y 1060
load inst I2CStart_i__0 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 26 -x 9620 -y 1230
load inst I2CStart_reg RTL_REG_SYNC__BREG_10 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 27 -x 9990 -y 1150
load inst InitializationActive_i RTL_MUX29 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0101 -pinBusAttr S @name S[3:0] -pg 1 -lvl 4 -x 830 -y 1050
load inst InitializationActive_i__0 RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 1 -x 80 -y 1210
load inst InitializationActive_i__1 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 2 -x 320 -y 1220
load inst InitializationActive_i__2 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 3 -x 560 -y 1300
load inst InitializationActive_i__3 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 4 -x 830 -y 1480
load inst InitializationActive_reg RTL_REG_SYNC__BREG_1 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 5 -x 1090 -y 1050
load inst InitializationStep_i RTL_ROM5 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pinBusAttr O @name O[3:0] -pg 1 -lvl 7 -x 1740 -y 1270
load inst InitializationStep_i__0 RTL_MUX25 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[3:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr S=4'b0101 -pinBusAttr O @name O[3:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 8 -x 2090 -y 1260
load inst InitializationStep_i__1 RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 5 -x 1090 -y 1170
load inst InitializationStep_i__2 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 6 -x 1460 -y 1130
load inst InitializationStep_i__3 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 7 -x 1740 -y 1130
load inst InitializationStep_i__4 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 8 -x 2090 -y 1460
load inst LowerNibblePending_i RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 14 -x 4110 -y 480
load inst LowerNibblePending_i__0 RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 14 -x 4110 -y 350
load inst LowerNibblePending_i__1 RTL_MUX45 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0110 -pinAttr I2 @attr S=4'b0101 -pinBusAttr S @name S[3:0] -pg 1 -lvl 15 -x 4680 -y 620
load inst LowerNibblePending_i__2 RTL_MUX23 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=default -pinBusAttr S @name S[1:0] -pg 1 -lvl 14 -x 4110 -y 800
load inst LowerNibblePending_i__3 RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 12 -x 3200 -y 90
load inst LowerNibblePending_i__4 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 13 -x 3620 -y 100
load inst LowerNibblePending_i__5 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 14 -x 4110 -y 950
load inst LowerNibblePending_i__6 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 15 -x 4680 -y 900
load inst LowerNibblePending_reg RTL_REG_SYNC__BREG_1 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 16 -x 5000 -y 1350
load inst NibbleRegister_i RTL_ROM5 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pinBusAttr O @name O[3:0] -pg 1 -lvl 24 -x 8800 -y 480
load inst NibbleRegister_i__0 RTL_MUX15 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[3:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr S=4'b0110 -pinBusAttr I2 @name I2[3:0] -pinBusAttr I2 @attr S=4'b0101 -pinBusAttr O @name O[3:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 25 -x 9290 -y 570
load inst NibbleRegister_i__1 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 8440 -y 70
load inst NibbleRegister_i__2 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 24 -x 8800 -y 790
load inst NibbleRegister_i__3 RTL_MUX23 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=default -pinBusAttr S @name S[1:0] -pg 1 -lvl 24 -x 8800 -y 930
load inst NibbleRegister_i__4 RTL_ROM6 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 22 -x 7910 -y 1170
load inst NibbleRegister_i__5 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 8440 -y 1180
load inst NibbleRegister_i__6 RTL_MUX52 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 24 -x 8800 -y 1210
load inst NibbleRegister_i__7 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 25 -x 9290 -y 840
load inst TransferPhase_i RTL_MUX23 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=default -pinBusAttr S @name S[1:0] -pg 1 -lvl 11 -x 2870 -y 1250
load inst TransferPhase_i__0 RTL_MUX22 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I1 @attr S=4'b0110 -pinBusAttr I0 @name I0[1:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr O @name O[1:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 12 -x 3200 -y 1250
load inst TransferPhase_i__1 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0110 -pinAttr I6 @attr S=4'b0101 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=4'b1000 -pinAttr I9 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 12 -x 3200 -y 1500
load inst TransferPhase_reg[1:0] RTL_REG_SYNC__BREG_1 work[1:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 13 -x 3620 -y 1240
load inst NibbleRegister_reg[3:0] RTL_REG_SYNC__BREG_1 work[3:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 26 -x 9620 -y 570
load inst I2CData_reg[7:0] RTL_REG_SYNC__BREG_1 work[7:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 27 -x 9990 -y 870
load inst InitializationStep_reg[3:0] RTL_REG_SYNC__BREG_1 work[3:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 9 -x 2300 -y 1240
load inst DelayTarget_reg[20:0] RTL_REG_SYNC__BREG_1 work[20:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 20 -x 6750 -y 1530
load inst DelayCounter_reg[20:0] RTL_REG_SYNC__BREG_1 work[20:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 21 -x 7330 -y 1140
load inst CurrentState_reg[3:0] RTL_REG_SYNC__BREG_1 work[3:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 24 -x 8800 -y 660
load inst CommandRegister_reg[7:0] RTL_REG_SYNC__BREG_1 work[7:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 14 -x 4110 -y 1130
load net <const0> -ground -pin Busy_i I1 -pin Busy_i I2 -pin CommandRS_i I1 -pin CommandRS_i__1 I1 -pin CommandRS_i__2 I1 -pin CommandRS_i__3 I1 -pin CommandRS_i__3 I2 -pin CommandRS_i__3 I3 -pin CommandRS_i__3 I4 -pin CommandRS_i__3 I5 -pin CommandRS_i__3 I7 -pin CommandRS_i__3 I8 -pin CommandRS_i__3 I9 -pin CommandRegister_i__2 I1 -pin CommandRegister_i__3 I1 -pin CommandRegister_i__4 I1 -pin CommandRegister_i__4 I2 -pin CommandRegister_i__4 I3 -pin CommandRegister_i__4 I4 -pin CommandRegister_i__4 I5 -pin CommandRegister_i__4 I7 -pin CommandRegister_i__4 I8 -pin CommandRegister_i__4 I9 -pin CurrentState_i I0[1] -pin CurrentState_i I1[2] -pin CurrentState_i I1[1] -pin CurrentState_i__0 I0[2] -pin CurrentState_i__0 I0[1] -pin CurrentState_i__0 I0[0] -pin CurrentState_i__0 I1[3] -pin CurrentState_i__0 I1[0] -pin CurrentState_i__1 I0[2] -pin CurrentState_i__1 I0[1] -pin CurrentState_i__1 I1[1] -pin CurrentState_i__2 I0[2] -pin CurrentState_i__2 I0[1] -pin CurrentState_i__5 I0[3] -pin CurrentState_i__5 I1[3] -pin CurrentState_i__5 I1[2] -pin CurrentState_i__5 I1[0] -pin CurrentState_i__5 I2[3] -pin CurrentState_i__5 I2[2] -pin CurrentState_i__5 I3[3] -pin CurrentState_i__5 I3[1] -pin CurrentState_i__5 I3[0] -pin CurrentState_i__5 I6[3] -pin CurrentState_i__5 I7[3] -pin CurrentState_i__5 I7[2] -pin CurrentState_i__5 I7[1] -pin CurrentState_i__5 I7[0] -pin CurrentState_i__5 I8[3] -pin CurrentState_i__5 I8[2] -pin CurrentState_i__5 I8[1] -pin CurrentState_i__5 I8[0] -pin CurrentState_i__5 I9[3] -pin CurrentState_i__5 I9[2] -pin CurrentState_i__5 I9[1] -pin CurrentState_i__5 I9[0] -pin CurrentState_i__6 I1 -pin DelayCounter_i I0[20] -pin DelayCounter_i I0[19] -pin DelayCounter_i I0[18] -pin DelayCounter_i I0[17] -pin DelayCounter_i I0[16] -pin DelayCounter_i I0[15] -pin DelayCounter_i I0[14] -pin DelayCounter_i I0[13] -pin DelayCounter_i I0[12] -pin DelayCounter_i I0[11] -pin DelayCounter_i I0[10] -pin DelayCounter_i I0[9] -pin DelayCounter_i I0[8] -pin DelayCounter_i I0[7] -pin DelayCounter_i I0[6] -pin DelayCounter_i I0[5] -pin DelayCounter_i I0[4] -pin DelayCounter_i I0[3] -pin DelayCounter_i I0[2] -pin DelayCounter_i I0[1] -pin DelayCounter_i I0[0] -pin DelayCounter_i__0 I0[20] -pin DelayCounter_i__0 I0[19] -pin DelayCounter_i__0 I0[18] -pin DelayCounter_i__0 I0[17] -pin DelayCounter_i__0 I0[16] -pin DelayCounter_i__0 I0[15] -pin DelayCounter_i__0 I0[14] -pin DelayCounter_i__0 I0[13] -pin DelayCounter_i__0 I0[12] -pin DelayCounter_i__0 I0[11] -pin DelayCounter_i__0 I0[10] -pin DelayCounter_i__0 I0[9] -pin DelayCounter_i__0 I0[8] -pin DelayCounter_i__0 I0[7] -pin DelayCounter_i__0 I0[6] -pin DelayCounter_i__0 I0[5] -pin DelayCounter_i__0 I0[4] -pin DelayCounter_i__0 I0[3] -pin DelayCounter_i__0 I0[2] -pin DelayCounter_i__0 I0[1] -pin DelayCounter_i__0 I0[0] -pin DelayCounter_i__0 I1[20] -pin DelayCounter_i__0 I1[19] -pin DelayCounter_i__0 I1[18] -pin DelayCounter_i__0 I1[17] -pin DelayCounter_i__0 I1[16] -pin DelayCounter_i__0 I1[15] -pin DelayCounter_i__0 I1[14] -pin DelayCounter_i__0 I1[13] -pin DelayCounter_i__0 I1[12] -pin DelayCounter_i__0 I1[11] -pin DelayCounter_i__0 I1[10] -pin DelayCounter_i__0 I1[9] -pin DelayCounter_i__0 I1[8] -pin DelayCounter_i__0 I1[7] -pin DelayCounter_i__0 I1[6] -pin DelayCounter_i__0 I1[5] -pin DelayCounter_i__0 I1[4] -pin DelayCounter_i__0 I1[3] -pin DelayCounter_i__0 I1[2] -pin DelayCounter_i__0 I1[1] -pin DelayCounter_i__0 I1[0] -pin DelayCounter_i__1 I0 -pin DelayCounter_i__2 I0 -pin DelayCounter_i__3 I1 -pin DelayCounter_i__3 I2 -pin DelayCounter_i__3 I3 -pin DelayCounter_i__3 I4 -pin DelayCounter_i__3 I7 -pin DelayCounter_i__3 I8 -pin DelayCounter_i__3 I9 -pin DelayTarget2_i__0 I1[7] -pin DelayTarget2_i__0 I1[6] -pin DelayTarget2_i__0 I1[5] -pin DelayTarget2_i__0 I1[4] -pin DelayTarget2_i__0 I1[3] -pin DelayTarget2_i__0 I1[2] -pin DelayTarget2_i__0 I1[1] -pin DelayTarget_i__0 I0[15] -pin DelayTarget_i__0 I0[14] -pin DelayTarget_i__0 I0[13] -pin DelayTarget_i__0 I0[12] -pin DelayTarget_i__0 I0[9] -pin DelayTarget_i__0 I0[7] -pin DelayTarget_i__0 I0[5] -pin DelayTarget_i__0 I0[4] -pin DelayTarget_i__0 I0[3] -pin DelayTarget_i__0 I0[2] -pin DelayTarget_i__0 I0[1] -pin DelayTarget_i__0 I0[0] -pin DelayTarget_i__0 I1[17] -pin DelayTarget_i__0 I1[16] -pin DelayTarget_i__0 I1[15] -pin DelayTarget_i__0 I1[14] -pin DelayTarget_i__0 I1[13] -pin DelayTarget_i__0 I1[11] -pin DelayTarget_i__0 I1[10] -pin DelayTarget_i__0 I1[6] -pin DelayTarget_i__0 I1[5] -pin DelayTarget_i__0 I1[4] -pin DelayTarget_i__0 I1[2] -pin DelayTarget_i__0 I1[1] -pin DelayTarget_i__0 I1[0] -pin DelayTarget_i__2 I0[16] -pin DelayTarget_i__2 I0[14] -pin DelayTarget_i__2 I0[13] -pin DelayTarget_i__2 I0[12] -pin DelayTarget_i__2 I0[11] -pin DelayTarget_i__2 I0[9] -pin DelayTarget_i__2 I0[8] -pin DelayTarget_i__2 I0[6] -pin DelayTarget_i__2 I0[5] -pin DelayTarget_i__2 I0[4] -pin DelayTarget_i__2 I0[3] -pin DelayTarget_i__2 I0[2] -pin DelayTarget_i__2 I0[1] -pin DelayTarget_i__2 I0[0] -pin DelayTarget_i__2 I1[20] -pin DelayTarget_i__2 I1[19] -pin DelayTarget_i__3 I1 -pin DelayTarget_i__4 I0 -pin DelayTarget_i__5 I0 -pin DelayTarget_i__6 I1 -pin DelayTarget_i__6 I2 -pin DelayTarget_i__6 I3 -pin DelayTarget_i__6 I4 -pin DelayTarget_i__6 I6 -pin DelayTarget_i__6 I7 -pin DelayTarget_i__6 I8 -pin DelayTarget_i__6 I9 -pin Error_i I0 -pin Error_i__0 I1 -pin Error_i__1 I1 -pin Error_i__1 I2 -pin Error_i__1 I3 -pin Error_i__1 I5 -pin Error_i__1 I6 -pin Error_i__1 I7 -pin Error_i__1 I8 -pin Error_i__1 I9 -pin I2CData0_i I1[1] -pin I2CData0_i I1[0] -pin I2CData_reg[7:0] D[1] -port I2CSlaveAddress[6] -port I2CSlaveAddress[4] -port I2CSlaveAddress[3] -pin I2CStart_i I1 -pin I2CStart_i__0 I0 -pin I2CStart_i__0 I1 -pin I2CStart_i__0 I3 -pin I2CStart_i__0 I4 -pin I2CStart_i__0 I5 -pin I2CStart_i__0 I6 -pin I2CStart_i__0 I7 -pin I2CStart_i__0 I8 -pin I2CStart_i__0 I9 -pin InitializationActive_i I1 -pin InitializationActive_i__1 I1 -pin InitializationActive_i__2 I1 -pin InitializationActive_i__3 I1 -pin InitializationActive_i__3 I2 -pin InitializationActive_i__3 I3 -pin InitializationActive_i__3 I4 -pin InitializationActive_i__3 I5 -pin InitializationActive_i__3 I7 -pin InitializationActive_i__3 I8 -pin InitializationActive_i__3 I9 -pin InitializationStep_i__0 I0[3] -pin InitializationStep_i__0 I0[2] -pin InitializationStep_i__0 I0[1] -pin InitializationStep_i__0 I0[0] -pin InitializationStep_i__2 I1 -pin InitializationStep_i__3 I1 -pin InitializationStep_i__4 I1 -pin InitializationStep_i__4 I2 -pin InitializationStep_i__4 I3 -pin InitializationStep_i__4 I4 -pin InitializationStep_i__4 I5 -pin InitializationStep_i__4 I7 -pin InitializationStep_i__4 I8 -pin InitializationStep_i__4 I9 -pin LowerNibblePending_i I0 -pin LowerNibblePending_i__1 I1 -pin LowerNibblePending_i__2 I0 -pin LowerNibblePending_i__4 I1 -pin LowerNibblePending_i__5 I1 -pin LowerNibblePending_i__6 I1 -pin LowerNibblePending_i__6 I2 -pin LowerNibblePending_i__6 I3 -pin LowerNibblePending_i__6 I4 -pin LowerNibblePending_i__6 I7 -pin LowerNibblePending_i__6 I8 -pin LowerNibblePending_i__6 I9 -pin NibbleRegister_i__1 I0 -pin NibbleRegister_i__2 I1 -pin NibbleRegister_i__3 I0 -pin NibbleRegister_i__5 I1 -pin NibbleRegister_i__6 I1 -pin NibbleRegister_i__7 I1 -pin NibbleRegister_i__7 I2 -pin NibbleRegister_i__7 I3 -pin NibbleRegister_i__7 I4 -pin NibbleRegister_i__7 I7 -pin NibbleRegister_i__7 I8 -pin NibbleRegister_i__7 I9 -pin TransferPhase_i I1 -pin TransferPhase_i__0 I0[1] -pin TransferPhase_i__0 I0[0] -pin TransferPhase_i__1 I1 -pin TransferPhase_i__1 I2 -pin TransferPhase_i__1 I3 -pin TransferPhase_i__1 I4 -pin TransferPhase_i__1 I6 -pin TransferPhase_i__1 I7 -pin TransferPhase_i__1 I8 -pin TransferPhase_i__1 I9
load net <const1> -power -pin CurrentState1_i I1 -pin CurrentState_i I0[2] -pin CurrentState_i I0[0] -pin CurrentState_i I1[0] -pin CurrentState_i__0 I0[3] -pin CurrentState_i__0 I1[2] -pin CurrentState_i__0 I1[1] -pin CurrentState_i__1 I0[0] -pin CurrentState_i__1 I1[2] -pin CurrentState_i__1 I1[0] -pin CurrentState_i__2 I0[0] -pin CurrentState_i__4 I1[2] -pin CurrentState_i__4 I1[1] -pin CurrentState_i__4 I1[0] -pin CurrentState_i__5 I1[1] -pin CurrentState_i__5 I2[1] -pin CurrentState_i__5 I2[0] -pin CurrentState_i__5 I3[2] -pin CurrentState_i__6 I0 -pin CurrentState_i__7 I1 -pin CurrentState_i__7 I5 -pin CurrentState_i__7 I7 -pin CurrentState_i__7 I8 -pin CurrentState_i__7 I9 -pin DelayCounter0_i I1 -pin DelayCounter_i__1 I1 -pin DelayCounter_i__3 I6 -pin DelayTarget2_i__0 I1[0] -pin DelayTarget_i__0 I0[17] -pin DelayTarget_i__0 I0[16] -pin DelayTarget_i__0 I0[11] -pin DelayTarget_i__0 I0[10] -pin DelayTarget_i__0 I0[8] -pin DelayTarget_i__0 I0[6] -pin DelayTarget_i__0 I1[12] -pin DelayTarget_i__0 I1[9] -pin DelayTarget_i__0 I1[8] -pin DelayTarget_i__0 I1[7] -pin DelayTarget_i__0 I1[3] -pin DelayTarget_i__2 I0[20] -pin DelayTarget_i__2 I0[19] -pin DelayTarget_i__2 I0[18] -pin DelayTarget_i__2 I0[17] -pin DelayTarget_i__2 I0[15] -pin DelayTarget_i__2 I0[10] -pin DelayTarget_i__2 I0[7] -pin DelayTarget_i__4 I1 -pin I2CData_reg[7:0] D[3] -port I2CSlaveAddress[5] -port I2CSlaveAddress[2] -port I2CSlaveAddress[1] -port I2CSlaveAddress[0] -pin I2CStart_i I0 -pin LowerNibblePending_i I1 -pin NibbleRegister_i__1 I1 -pin TransferPhase_i I0 -pin TransferPhase_i__1 I5
load net Busy -port Busy -pin Busy_reg Q
netloc Busy 1 27 1 NJ 690
load net Busy_i__0_n_0 -pin Busy_i__0 O -pin Busy_reg CE
netloc Busy_i__0_n_0 1 26 1 N 690
load net Busy_i_n_0 -pin Busy_i O -pin Busy_reg D
netloc Busy_i_n_0 1 26 1 9860 710n
load net CommandRS -pin CommandRS_reg Q -pin DelayTarget2_i I0 -pin I2CData_reg[7:0] D[0]
load net CommandRS__0 -pin CommandRS_i O -pin CommandRS_reg D
netloc CommandRS__0 1 13 1 3830 1080n
load net CommandRS_i__0_n_0 -pin CommandRS_i__0 O -pin CommandRS_i__1 I0
netloc CommandRS_i__0_n_0 1 10 1 NJ 440
load net CommandRS_i__1_n_0 -pin CommandRS_i__1 O -pin CommandRS_i__2 I0
netloc CommandRS_i__1_n_0 1 11 1 2990 410n
load net CommandRS_i__2_n_0 -pin CommandRS_i__2 O -pin CommandRS_i__3 I6
netloc CommandRS_i__2_n_0 1 12 1 3370 400n
load net CommandRS_i__3_n_0 -pin CommandRS_i__3 O -pin CommandRS_reg CE
netloc CommandRS_i__3_n_0 1 13 1 3910 370n
load net CommandRegister[0] -attr @rip(#1c1f28) 0 -pin CommandRegister_reg[7:0] Q[0] -pin DelayTarget2_i__0 I0[0] -pin NibbleRegister_i__0 I1[0]
load net CommandRegister[1] -attr @rip(#1c1f28) 1 -pin CommandRegister_reg[7:0] Q[1] -pin DelayTarget2_i__0 I0[1] -pin NibbleRegister_i__0 I1[1]
load net CommandRegister[2] -attr @rip(#1c1f28) 2 -pin CommandRegister_reg[7:0] Q[2] -pin DelayTarget2_i__0 I0[2] -pin NibbleRegister_i__0 I1[2]
load net CommandRegister[3] -attr @rip(#1c1f28) 3 -pin CommandRegister_reg[7:0] Q[3] -pin DelayTarget2_i__0 I0[3] -pin NibbleRegister_i__0 I1[3]
load net CommandRegister[4] -attr @rip(#1c1f28) 4 -pin CommandRegister_reg[7:0] Q[4] -pin DelayTarget2_i__0 I0[4]
load net CommandRegister[5] -attr @rip(#1c1f28) 5 -pin CommandRegister_reg[7:0] Q[5] -pin DelayTarget2_i__0 I0[5]
load net CommandRegister[6] -attr @rip(#1c1f28) 6 -pin CommandRegister_reg[7:0] Q[6] -pin DelayTarget2_i__0 I0[6]
load net CommandRegister[7] -attr @rip(#1c1f28) 7 -pin CommandRegister_reg[7:0] Q[7] -pin DelayTarget2_i__0 I0[7]
load net CommandRegister__0[0] -attr @rip(#1c1f28) O[0] -pin CommandRegister_i__0 O[0] -pin CommandRegister_reg[7:0] D[0]
load net CommandRegister__0[1] -attr @rip(#1c1f28) O[1] -pin CommandRegister_i__0 O[1] -pin CommandRegister_reg[7:0] D[1]
load net CommandRegister__0[2] -attr @rip(#1c1f28) O[2] -pin CommandRegister_i__0 O[2] -pin CommandRegister_reg[7:0] D[2]
load net CommandRegister__0[3] -attr @rip(#1c1f28) O[3] -pin CommandRegister_i__0 O[3] -pin CommandRegister_reg[7:0] D[3]
load net CommandRegister__0[4] -attr @rip(#1c1f28) O[4] -pin CommandRegister_i__0 O[4] -pin CommandRegister_reg[7:0] D[4]
load net CommandRegister__0[5] -attr @rip(#1c1f28) O[5] -pin CommandRegister_i__0 O[5] -pin CommandRegister_reg[7:0] D[5]
load net CommandRegister__0[6] -attr @rip(#1c1f28) O[6] -pin CommandRegister_i__0 O[6] -pin CommandRegister_reg[7:0] D[6]
load net CommandRegister__0[7] -attr @rip(#1c1f28) O[7] -pin CommandRegister_i__0 O[7] -pin CommandRegister_reg[7:0] D[7]
load net CommandRegister_i__1_n_0 -pin CommandRegister_i__1 O -pin CommandRegister_i__2 I0
netloc CommandRegister_i__1_n_0 1 10 1 2750 890n
load net CommandRegister_i__2_n_0 -pin CommandRegister_i__2 O -pin CommandRegister_i__3 I0
netloc CommandRegister_i__2_n_0 1 11 1 N 900
load net CommandRegister_i__3_n_0 -pin CommandRegister_i__3 O -pin CommandRegister_i__4 I6
netloc CommandRegister_i__3_n_0 1 12 1 N 910
load net CommandRegister_i__4_n_0 -pin CommandRegister_i__4 O -pin CommandRegister_reg[7:0] CE
netloc CommandRegister_i__4_n_0 1 13 1 3870 880n
load net CommandRegister_i_n_0 -attr @rip(#1c1f28) O[7] -pin CommandRegister_i O[7] -pin CommandRegister_i__0 I1[7]
load net CommandRegister_i_n_1 -attr @rip(#1c1f28) O[6] -pin CommandRegister_i O[6] -pin CommandRegister_i__0 I1[6]
load net CommandRegister_i_n_2 -attr @rip(#1c1f28) O[5] -pin CommandRegister_i O[5] -pin CommandRegister_i__0 I1[5]
load net CommandRegister_i_n_3 -attr @rip(#1c1f28) O[4] -pin CommandRegister_i O[4] -pin CommandRegister_i__0 I1[4]
load net CommandRegister_i_n_4 -attr @rip(#1c1f28) O[3] -pin CommandRegister_i O[3] -pin CommandRegister_i__0 I1[3]
load net CommandRegister_i_n_5 -attr @rip(#1c1f28) O[2] -pin CommandRegister_i O[2] -pin CommandRegister_i__0 I1[2]
load net CommandRegister_i_n_6 -attr @rip(#1c1f28) O[1] -pin CommandRegister_i O[1] -pin CommandRegister_i__0 I1[1]
load net CommandRegister_i_n_7 -attr @rip(#1c1f28) O[0] -pin CommandRegister_i O[0] -pin CommandRegister_i__0 I1[0]
load net CurrentState0 -pin CommandRS_i__2 S -pin CommandRegister_i__3 S -pin CurrentState0_i O -pin CurrentState_i__7 I6 -pin DelayCounter_i S -pin InitializationActive_i__2 S -pin InitializationStep_i__3 S -pin LowerNibblePending_i__5 S -pin NibbleRegister_i__6 S
netloc CurrentState0 1 3 21 700J 1320 NJ 1320 NJ 1320 1620 1190N 1920 990 NJ 990 NJ 990 NJ 990 2990 480N 3470 560 3850J 1010N 4430J 1070 NJ 1070 NJ 1070 5640J 920 6070 1060N 6410 1030 NJ 1030 NJ 1030 8120 1270 NJ
load net CurrentState0_out -pin CurrentState_i__7 O -pin CurrentState_reg[3:0] CE
netloc CurrentState0_out 1 23 1 8640 660n
load net CurrentState1[0] -attr @rip(#1c1f28) O[0] -pin CurrentState0_i I1[0] -pin CurrentState1_i O[0]
load net CurrentState1[10] -attr @rip(#1c1f28) O[10] -pin CurrentState0_i I1[10] -pin CurrentState1_i O[10]
load net CurrentState1[11] -attr @rip(#1c1f28) O[11] -pin CurrentState0_i I1[11] -pin CurrentState1_i O[11]
load net CurrentState1[12] -attr @rip(#1c1f28) O[12] -pin CurrentState0_i I1[12] -pin CurrentState1_i O[12]
load net CurrentState1[13] -attr @rip(#1c1f28) O[13] -pin CurrentState0_i I1[13] -pin CurrentState1_i O[13]
load net CurrentState1[14] -attr @rip(#1c1f28) O[14] -pin CurrentState0_i I1[14] -pin CurrentState1_i O[14]
load net CurrentState1[15] -attr @rip(#1c1f28) O[15] -pin CurrentState0_i I1[15] -pin CurrentState1_i O[15]
load net CurrentState1[16] -attr @rip(#1c1f28) O[16] -pin CurrentState0_i I1[16] -pin CurrentState1_i O[16]
load net CurrentState1[17] -attr @rip(#1c1f28) O[17] -pin CurrentState0_i I1[17] -pin CurrentState1_i O[17]
load net CurrentState1[18] -attr @rip(#1c1f28) O[18] -pin CurrentState0_i I1[18] -pin CurrentState1_i O[18]
load net CurrentState1[19] -attr @rip(#1c1f28) O[19] -pin CurrentState0_i I1[19] -pin CurrentState1_i O[19]
load net CurrentState1[1] -attr @rip(#1c1f28) O[1] -pin CurrentState0_i I1[1] -pin CurrentState1_i O[1]
load net CurrentState1[20] -attr @rip(#1c1f28) O[20] -pin CurrentState0_i I1[20] -pin CurrentState1_i O[20]
load net CurrentState1[2] -attr @rip(#1c1f28) O[2] -pin CurrentState0_i I1[2] -pin CurrentState1_i O[2]
load net CurrentState1[3] -attr @rip(#1c1f28) O[3] -pin CurrentState0_i I1[3] -pin CurrentState1_i O[3]
load net CurrentState1[4] -attr @rip(#1c1f28) O[4] -pin CurrentState0_i I1[4] -pin CurrentState1_i O[4]
load net CurrentState1[5] -attr @rip(#1c1f28) O[5] -pin CurrentState0_i I1[5] -pin CurrentState1_i O[5]
load net CurrentState1[6] -attr @rip(#1c1f28) O[6] -pin CurrentState0_i I1[6] -pin CurrentState1_i O[6]
load net CurrentState1[7] -attr @rip(#1c1f28) O[7] -pin CurrentState0_i I1[7] -pin CurrentState1_i O[7]
load net CurrentState1[8] -attr @rip(#1c1f28) O[8] -pin CurrentState0_i I1[8] -pin CurrentState1_i O[8]
load net CurrentState1[9] -attr @rip(#1c1f28) O[9] -pin CurrentState0_i I1[9] -pin CurrentState1_i O[9]
load net CurrentState4_out[0] -attr @rip(#1c1f28) O[0] -pin CurrentState_i__5 O[0] -pin CurrentState_reg[3:0] D[0]
load net CurrentState4_out[1] -attr @rip(#1c1f28) O[1] -pin CurrentState_i__5 O[1] -pin CurrentState_reg[3:0] D[1]
load net CurrentState4_out[2] -attr @rip(#1c1f28) O[2] -pin CurrentState_i__5 O[2] -pin CurrentState_reg[3:0] D[2]
load net CurrentState4_out[3] -attr @rip(#1c1f28) O[3] -pin CurrentState_i__5 O[3] -pin CurrentState_reg[3:0] D[3]
load net CurrentState[0] -attr @rip(#1c1f28) 0 -pin Busy_i S[0] -pin Busy_i__0 A[0] -pin CommandRS_i S[0] -pin CommandRS_i__3 S[0] -pin CommandRegister_i__0 S[0] -pin CommandRegister_i__4 S[0] -pin CurrentState_i__5 S[0] -pin CurrentState_i__7 S[0] -pin CurrentState_reg[3:0] Q[0] -pin DelayCounter_i__0 S[0] -pin DelayCounter_i__3 S[0] -pin DelayTarget_i__2 S[0] -pin DelayTarget_i__6 S[0] -pin Done_i A[0] -pin Error_i S[0] -pin Error_i__1 S[0] -pin I2CData_i A[0] -pin I2CStart_i__0 S[0] -pin InitializationActive_i S[0] -pin InitializationActive_i__3 S[0] -pin InitializationStep_i__0 S[0] -pin InitializationStep_i__4 S[0] -pin LowerNibblePending_i__1 S[0] -pin LowerNibblePending_i__6 S[0] -pin NibbleRegister_i__0 S[0] -pin NibbleRegister_i__7 S[0] -pin TransferPhase_i__0 S[0] -pin TransferPhase_i__1 S[0]
load net CurrentState[1] -attr @rip(#1c1f28) 1 -pin Busy_i S[1] -pin Busy_i__0 A[1] -pin CommandRS_i S[1] -pin CommandRS_i__3 S[1] -pin CommandRegister_i__0 S[1] -pin CommandRegister_i__4 S[1] -pin CurrentState_i__5 S[1] -pin CurrentState_i__7 S[1] -pin CurrentState_reg[3:0] Q[1] -pin DelayCounter_i__0 S[1] -pin DelayCounter_i__3 S[1] -pin DelayTarget_i__2 S[1] -pin DelayTarget_i__6 S[1] -pin Done_i A[1] -pin Error_i S[1] -pin Error_i__1 S[1] -pin I2CData_i A[1] -pin I2CStart_i__0 S[1] -pin InitializationActive_i S[1] -pin InitializationActive_i__3 S[1] -pin InitializationStep_i__0 S[1] -pin InitializationStep_i__4 S[1] -pin LowerNibblePending_i__1 S[1] -pin LowerNibblePending_i__6 S[1] -pin NibbleRegister_i__0 S[1] -pin NibbleRegister_i__7 S[1] -pin TransferPhase_i__0 S[1] -pin TransferPhase_i__1 S[1]
load net CurrentState[2] -attr @rip(#1c1f28) 2 -pin Busy_i S[2] -pin Busy_i__0 A[2] -pin CommandRS_i S[2] -pin CommandRS_i__3 S[2] -pin CommandRegister_i__0 S[2] -pin CommandRegister_i__4 S[2] -pin CurrentState_i__5 S[2] -pin CurrentState_i__7 S[2] -pin CurrentState_reg[3:0] Q[2] -pin DelayCounter_i__0 S[2] -pin DelayCounter_i__3 S[2] -pin DelayTarget_i__2 S[2] -pin DelayTarget_i__6 S[2] -pin Done_i A[2] -pin Error_i S[2] -pin Error_i__1 S[2] -pin I2CData_i A[2] -pin I2CStart_i__0 S[2] -pin InitializationActive_i S[2] -pin InitializationActive_i__3 S[2] -pin InitializationStep_i__0 S[2] -pin InitializationStep_i__4 S[2] -pin LowerNibblePending_i__1 S[2] -pin LowerNibblePending_i__6 S[2] -pin NibbleRegister_i__0 S[2] -pin NibbleRegister_i__7 S[2] -pin TransferPhase_i__0 S[2] -pin TransferPhase_i__1 S[2]
load net CurrentState[3] -attr @rip(#1c1f28) 3 -pin Busy_i S[3] -pin Busy_i__0 A[3] -pin CommandRS_i S[3] -pin CommandRS_i__3 S[3] -pin CommandRegister_i__0 S[3] -pin CommandRegister_i__4 S[3] -pin CurrentState_i__5 S[3] -pin CurrentState_i__7 S[3] -pin CurrentState_reg[3:0] Q[3] -pin DelayCounter_i__0 S[3] -pin DelayCounter_i__3 S[3] -pin DelayTarget_i__2 S[3] -pin DelayTarget_i__6 S[3] -pin Done_i A[3] -pin Error_i S[3] -pin Error_i__1 S[3] -pin I2CData_i A[3] -pin I2CStart_i__0 S[3] -pin InitializationActive_i S[3] -pin InitializationActive_i__3 S[3] -pin InitializationStep_i__0 S[3] -pin InitializationStep_i__4 S[3] -pin LowerNibblePending_i__1 S[3] -pin LowerNibblePending_i__6 S[3] -pin NibbleRegister_i__0 S[3] -pin NibbleRegister_i__7 S[3] -pin TransferPhase_i__0 S[3] -pin TransferPhase_i__1 S[3]
load net CurrentState_i__0_n_0 -attr @rip(#1c1f28) O[3] -pin CurrentState_i__0 O[3] -pin CurrentState_i__5 I4[3]
load net CurrentState_i__0_n_1 -attr @rip(#1c1f28) O[2] -pin CurrentState_i__0 O[2] -pin CurrentState_i__5 I4[2]
load net CurrentState_i__0_n_2 -attr @rip(#1c1f28) O[1] -pin CurrentState_i__0 O[1] -pin CurrentState_i__5 I4[1]
load net CurrentState_i__0_n_3 -attr @rip(#1c1f28) O[0] -pin CurrentState_i__0 O[0] -pin CurrentState_i__5 I4[0]
load net CurrentState_i__1_n_0 -attr @rip(#1c1f28) O[2] -pin CurrentState_i__1 O[2] -pin CurrentState_i__2 I1[2]
load net CurrentState_i__1_n_1 -attr @rip(#1c1f28) O[1] -pin CurrentState_i__1 O[1] -pin CurrentState_i__2 I1[1]
load net CurrentState_i__1_n_2 -attr @rip(#1c1f28) O[0] -pin CurrentState_i__1 O[0] -pin CurrentState_i__2 I1[0]
load net CurrentState_i__2_n_0 -attr @rip(#1c1f28) O[2] -pin CurrentState_i__2 O[2] -pin CurrentState_i__5 I5[2]
load net CurrentState_i__2_n_1 -attr @rip(#1c1f28) O[1] -pin CurrentState_i__2 O[1] -pin CurrentState_i__5 I5[1]
load net CurrentState_i__2_n_2 -attr @rip(#1c1f28) O[0] -pin CurrentState_i__2 O[0] -pin CurrentState_i__5 I5[0]
load net CurrentState_i__3_n_0 -attr @rip(#1c1f28) O[2] -pin CurrentState_i__3 O[2] -pin CurrentState_i__4 I0[2]
load net CurrentState_i__3_n_1 -attr @rip(#1c1f28) O[1] -pin CurrentState_i__3 O[1] -pin CurrentState_i__4 I0[1]
load net CurrentState_i__3_n_2 -attr @rip(#1c1f28) O[0] -pin CurrentState_i__3 O[0] -pin CurrentState_i__4 I0[0]
load net CurrentState_i__6_n_0 -pin CurrentState_i__6 O -pin CurrentState_i__7 I2
netloc CurrentState_i__6_n_0 1 22 1 8060 910n
load net DataIn[0] -attr @rip(#1c1f28) DataIn[0] -pin CommandRegister_i__0 I0[0] -port DataIn[0]
load net DataIn[1] -attr @rip(#1c1f28) DataIn[1] -pin CommandRegister_i__0 I0[1] -port DataIn[1]
load net DataIn[2] -attr @rip(#1c1f28) DataIn[2] -pin CommandRegister_i__0 I0[2] -port DataIn[2]
load net DataIn[3] -attr @rip(#1c1f28) DataIn[3] -pin CommandRegister_i__0 I0[3] -port DataIn[3]
load net DataIn[4] -attr @rip(#1c1f28) DataIn[4] -pin CommandRegister_i__0 I0[4] -port DataIn[4] -pin NibbleRegister_i__0 I0[0]
load net DataIn[5] -attr @rip(#1c1f28) DataIn[5] -pin CommandRegister_i__0 I0[5] -port DataIn[5] -pin NibbleRegister_i__0 I0[1]
load net DataIn[6] -attr @rip(#1c1f28) DataIn[6] -pin CommandRegister_i__0 I0[6] -port DataIn[6] -pin NibbleRegister_i__0 I0[2]
load net DataIn[7] -attr @rip(#1c1f28) DataIn[7] -pin CommandRegister_i__0 I0[7] -port DataIn[7] -pin NibbleRegister_i__0 I0[3]
load net DelayCounter0[0] -attr @rip(#1c1f28) O[0] -pin DelayCounter0_i O[0] -pin DelayCounter_i I1[0]
load net DelayCounter0[10] -attr @rip(#1c1f28) O[10] -pin DelayCounter0_i O[10] -pin DelayCounter_i I1[10]
load net DelayCounter0[11] -attr @rip(#1c1f28) O[11] -pin DelayCounter0_i O[11] -pin DelayCounter_i I1[11]
load net DelayCounter0[12] -attr @rip(#1c1f28) O[12] -pin DelayCounter0_i O[12] -pin DelayCounter_i I1[12]
load net DelayCounter0[13] -attr @rip(#1c1f28) O[13] -pin DelayCounter0_i O[13] -pin DelayCounter_i I1[13]
load net DelayCounter0[14] -attr @rip(#1c1f28) O[14] -pin DelayCounter0_i O[14] -pin DelayCounter_i I1[14]
load net DelayCounter0[15] -attr @rip(#1c1f28) O[15] -pin DelayCounter0_i O[15] -pin DelayCounter_i I1[15]
load net DelayCounter0[16] -attr @rip(#1c1f28) O[16] -pin DelayCounter0_i O[16] -pin DelayCounter_i I1[16]
load net DelayCounter0[17] -attr @rip(#1c1f28) O[17] -pin DelayCounter0_i O[17] -pin DelayCounter_i I1[17]
load net DelayCounter0[18] -attr @rip(#1c1f28) O[18] -pin DelayCounter0_i O[18] -pin DelayCounter_i I1[18]
load net DelayCounter0[19] -attr @rip(#1c1f28) O[19] -pin DelayCounter0_i O[19] -pin DelayCounter_i I1[19]
load net DelayCounter0[1] -attr @rip(#1c1f28) O[1] -pin DelayCounter0_i O[1] -pin DelayCounter_i I1[1]
load net DelayCounter0[20] -attr @rip(#1c1f28) O[20] -pin DelayCounter0_i O[20] -pin DelayCounter_i I1[20]
load net DelayCounter0[2] -attr @rip(#1c1f28) O[2] -pin DelayCounter0_i O[2] -pin DelayCounter_i I1[2]
load net DelayCounter0[3] -attr @rip(#1c1f28) O[3] -pin DelayCounter0_i O[3] -pin DelayCounter_i I1[3]
load net DelayCounter0[4] -attr @rip(#1c1f28) O[4] -pin DelayCounter0_i O[4] -pin DelayCounter_i I1[4]
load net DelayCounter0[5] -attr @rip(#1c1f28) O[5] -pin DelayCounter0_i O[5] -pin DelayCounter_i I1[5]
load net DelayCounter0[6] -attr @rip(#1c1f28) O[6] -pin DelayCounter0_i O[6] -pin DelayCounter_i I1[6]
load net DelayCounter0[7] -attr @rip(#1c1f28) O[7] -pin DelayCounter0_i O[7] -pin DelayCounter_i I1[7]
load net DelayCounter0[8] -attr @rip(#1c1f28) O[8] -pin DelayCounter0_i O[8] -pin DelayCounter_i I1[8]
load net DelayCounter0[9] -attr @rip(#1c1f28) O[9] -pin DelayCounter0_i O[9] -pin DelayCounter_i I1[9]
load net DelayCounter[0] -attr @rip(#1c1f28) 0 -pin CurrentState0_i I0[0] -pin DelayCounter0_i I0[0] -pin DelayCounter_reg[20:0] Q[0]
load net DelayCounter[10] -attr @rip(#1c1f28) 10 -pin CurrentState0_i I0[10] -pin DelayCounter0_i I0[10] -pin DelayCounter_reg[20:0] Q[10]
load net DelayCounter[11] -attr @rip(#1c1f28) 11 -pin CurrentState0_i I0[11] -pin DelayCounter0_i I0[11] -pin DelayCounter_reg[20:0] Q[11]
load net DelayCounter[12] -attr @rip(#1c1f28) 12 -pin CurrentState0_i I0[12] -pin DelayCounter0_i I0[12] -pin DelayCounter_reg[20:0] Q[12]
load net DelayCounter[13] -attr @rip(#1c1f28) 13 -pin CurrentState0_i I0[13] -pin DelayCounter0_i I0[13] -pin DelayCounter_reg[20:0] Q[13]
load net DelayCounter[14] -attr @rip(#1c1f28) 14 -pin CurrentState0_i I0[14] -pin DelayCounter0_i I0[14] -pin DelayCounter_reg[20:0] Q[14]
load net DelayCounter[15] -attr @rip(#1c1f28) 15 -pin CurrentState0_i I0[15] -pin DelayCounter0_i I0[15] -pin DelayCounter_reg[20:0] Q[15]
load net DelayCounter[16] -attr @rip(#1c1f28) 16 -pin CurrentState0_i I0[16] -pin DelayCounter0_i I0[16] -pin DelayCounter_reg[20:0] Q[16]
load net DelayCounter[17] -attr @rip(#1c1f28) 17 -pin CurrentState0_i I0[17] -pin DelayCounter0_i I0[17] -pin DelayCounter_reg[20:0] Q[17]
load net DelayCounter[18] -attr @rip(#1c1f28) 18 -pin CurrentState0_i I0[18] -pin DelayCounter0_i I0[18] -pin DelayCounter_reg[20:0] Q[18]
load net DelayCounter[19] -attr @rip(#1c1f28) 19 -pin CurrentState0_i I0[19] -pin DelayCounter0_i I0[19] -pin DelayCounter_reg[20:0] Q[19]
load net DelayCounter[1] -attr @rip(#1c1f28) 1 -pin CurrentState0_i I0[1] -pin DelayCounter0_i I0[1] -pin DelayCounter_reg[20:0] Q[1]
load net DelayCounter[20] -attr @rip(#1c1f28) 20 -pin CurrentState0_i I0[20] -pin DelayCounter0_i I0[20] -pin DelayCounter_reg[20:0] Q[20]
load net DelayCounter[2] -attr @rip(#1c1f28) 2 -pin CurrentState0_i I0[2] -pin DelayCounter0_i I0[2] -pin DelayCounter_reg[20:0] Q[2]
load net DelayCounter[3] -attr @rip(#1c1f28) 3 -pin CurrentState0_i I0[3] -pin DelayCounter0_i I0[3] -pin DelayCounter_reg[20:0] Q[3]
load net DelayCounter[4] -attr @rip(#1c1f28) 4 -pin CurrentState0_i I0[4] -pin DelayCounter0_i I0[4] -pin DelayCounter_reg[20:0] Q[4]
load net DelayCounter[5] -attr @rip(#1c1f28) 5 -pin CurrentState0_i I0[5] -pin DelayCounter0_i I0[5] -pin DelayCounter_reg[20:0] Q[5]
load net DelayCounter[6] -attr @rip(#1c1f28) 6 -pin CurrentState0_i I0[6] -pin DelayCounter0_i I0[6] -pin DelayCounter_reg[20:0] Q[6]
load net DelayCounter[7] -attr @rip(#1c1f28) 7 -pin CurrentState0_i I0[7] -pin DelayCounter0_i I0[7] -pin DelayCounter_reg[20:0] Q[7]
load net DelayCounter[8] -attr @rip(#1c1f28) 8 -pin CurrentState0_i I0[8] -pin DelayCounter0_i I0[8] -pin DelayCounter_reg[20:0] Q[8]
load net DelayCounter[9] -attr @rip(#1c1f28) 9 -pin CurrentState0_i I0[9] -pin DelayCounter0_i I0[9] -pin DelayCounter_reg[20:0] Q[9]
load net DelayCounter__0[0] -attr @rip(#1c1f28) O[0] -pin DelayCounter_i__0 O[0] -pin DelayCounter_reg[20:0] D[0]
load net DelayCounter__0[10] -attr @rip(#1c1f28) O[10] -pin DelayCounter_i__0 O[10] -pin DelayCounter_reg[20:0] D[10]
load net DelayCounter__0[11] -attr @rip(#1c1f28) O[11] -pin DelayCounter_i__0 O[11] -pin DelayCounter_reg[20:0] D[11]
load net DelayCounter__0[12] -attr @rip(#1c1f28) O[12] -pin DelayCounter_i__0 O[12] -pin DelayCounter_reg[20:0] D[12]
load net DelayCounter__0[13] -attr @rip(#1c1f28) O[13] -pin DelayCounter_i__0 O[13] -pin DelayCounter_reg[20:0] D[13]
load net DelayCounter__0[14] -attr @rip(#1c1f28) O[14] -pin DelayCounter_i__0 O[14] -pin DelayCounter_reg[20:0] D[14]
load net DelayCounter__0[15] -attr @rip(#1c1f28) O[15] -pin DelayCounter_i__0 O[15] -pin DelayCounter_reg[20:0] D[15]
load net DelayCounter__0[16] -attr @rip(#1c1f28) O[16] -pin DelayCounter_i__0 O[16] -pin DelayCounter_reg[20:0] D[16]
load net DelayCounter__0[17] -attr @rip(#1c1f28) O[17] -pin DelayCounter_i__0 O[17] -pin DelayCounter_reg[20:0] D[17]
load net DelayCounter__0[18] -attr @rip(#1c1f28) O[18] -pin DelayCounter_i__0 O[18] -pin DelayCounter_reg[20:0] D[18]
load net DelayCounter__0[19] -attr @rip(#1c1f28) O[19] -pin DelayCounter_i__0 O[19] -pin DelayCounter_reg[20:0] D[19]
load net DelayCounter__0[1] -attr @rip(#1c1f28) O[1] -pin DelayCounter_i__0 O[1] -pin DelayCounter_reg[20:0] D[1]
load net DelayCounter__0[20] -attr @rip(#1c1f28) O[20] -pin DelayCounter_i__0 O[20] -pin DelayCounter_reg[20:0] D[20]
load net DelayCounter__0[2] -attr @rip(#1c1f28) O[2] -pin DelayCounter_i__0 O[2] -pin DelayCounter_reg[20:0] D[2]
load net DelayCounter__0[3] -attr @rip(#1c1f28) O[3] -pin DelayCounter_i__0 O[3] -pin DelayCounter_reg[20:0] D[3]
load net DelayCounter__0[4] -attr @rip(#1c1f28) O[4] -pin DelayCounter_i__0 O[4] -pin DelayCounter_reg[20:0] D[4]
load net DelayCounter__0[5] -attr @rip(#1c1f28) O[5] -pin DelayCounter_i__0 O[5] -pin DelayCounter_reg[20:0] D[5]
load net DelayCounter__0[6] -attr @rip(#1c1f28) O[6] -pin DelayCounter_i__0 O[6] -pin DelayCounter_reg[20:0] D[6]
load net DelayCounter__0[7] -attr @rip(#1c1f28) O[7] -pin DelayCounter_i__0 O[7] -pin DelayCounter_reg[20:0] D[7]
load net DelayCounter__0[8] -attr @rip(#1c1f28) O[8] -pin DelayCounter_i__0 O[8] -pin DelayCounter_reg[20:0] D[8]
load net DelayCounter__0[9] -attr @rip(#1c1f28) O[9] -pin DelayCounter_i__0 O[9] -pin DelayCounter_reg[20:0] D[9]
load net DelayCounter_i__1_n_0 -pin DelayCounter_i__1 O -pin DelayCounter_i__2 I1
netloc DelayCounter_i__1_n_0 1 18 1 6010 1110n
load net DelayCounter_i__2_n_0 -pin DelayCounter_i__2 O -pin DelayCounter_i__3 I5
netloc DelayCounter_i__2_n_0 1 19 1 6490 1140n
load net DelayCounter_i__3_n_0 -pin DelayCounter_i__3 O -pin DelayCounter_reg[20:0] CE
netloc DelayCounter_i__3_n_0 1 20 1 7080 1140n
load net DelayCounter_i_n_0 -attr @rip(#1c1f28) O[20] -pin DelayCounter_i O[20] -pin DelayCounter_i__0 I2[20]
load net DelayCounter_i_n_1 -attr @rip(#1c1f28) O[19] -pin DelayCounter_i O[19] -pin DelayCounter_i__0 I2[19]
load net DelayCounter_i_n_10 -attr @rip(#1c1f28) O[10] -pin DelayCounter_i O[10] -pin DelayCounter_i__0 I2[10]
load net DelayCounter_i_n_11 -attr @rip(#1c1f28) O[9] -pin DelayCounter_i O[9] -pin DelayCounter_i__0 I2[9]
load net DelayCounter_i_n_12 -attr @rip(#1c1f28) O[8] -pin DelayCounter_i O[8] -pin DelayCounter_i__0 I2[8]
load net DelayCounter_i_n_13 -attr @rip(#1c1f28) O[7] -pin DelayCounter_i O[7] -pin DelayCounter_i__0 I2[7]
load net DelayCounter_i_n_14 -attr @rip(#1c1f28) O[6] -pin DelayCounter_i O[6] -pin DelayCounter_i__0 I2[6]
load net DelayCounter_i_n_15 -attr @rip(#1c1f28) O[5] -pin DelayCounter_i O[5] -pin DelayCounter_i__0 I2[5]
load net DelayCounter_i_n_16 -attr @rip(#1c1f28) O[4] -pin DelayCounter_i O[4] -pin DelayCounter_i__0 I2[4]
load net DelayCounter_i_n_17 -attr @rip(#1c1f28) O[3] -pin DelayCounter_i O[3] -pin DelayCounter_i__0 I2[3]
load net DelayCounter_i_n_18 -attr @rip(#1c1f28) O[2] -pin DelayCounter_i O[2] -pin DelayCounter_i__0 I2[2]
load net DelayCounter_i_n_19 -attr @rip(#1c1f28) O[1] -pin DelayCounter_i O[1] -pin DelayCounter_i__0 I2[1]
load net DelayCounter_i_n_2 -attr @rip(#1c1f28) O[18] -pin DelayCounter_i O[18] -pin DelayCounter_i__0 I2[18]
load net DelayCounter_i_n_20 -attr @rip(#1c1f28) O[0] -pin DelayCounter_i O[0] -pin DelayCounter_i__0 I2[0]
load net DelayCounter_i_n_3 -attr @rip(#1c1f28) O[17] -pin DelayCounter_i O[17] -pin DelayCounter_i__0 I2[17]
load net DelayCounter_i_n_4 -attr @rip(#1c1f28) O[16] -pin DelayCounter_i O[16] -pin DelayCounter_i__0 I2[16]
load net DelayCounter_i_n_5 -attr @rip(#1c1f28) O[15] -pin DelayCounter_i O[15] -pin DelayCounter_i__0 I2[15]
load net DelayCounter_i_n_6 -attr @rip(#1c1f28) O[14] -pin DelayCounter_i O[14] -pin DelayCounter_i__0 I2[14]
load net DelayCounter_i_n_7 -attr @rip(#1c1f28) O[13] -pin DelayCounter_i O[13] -pin DelayCounter_i__0 I2[13]
load net DelayCounter_i_n_8 -attr @rip(#1c1f28) O[12] -pin DelayCounter_i O[12] -pin DelayCounter_i__0 I2[12]
load net DelayCounter_i_n_9 -attr @rip(#1c1f28) O[11] -pin DelayCounter_i O[11] -pin DelayCounter_i__0 I2[11]
load net DelayTarget1 -pin DelayTarget1_i O -pin DelayTarget_i__0 S
netloc DelayTarget1 1 16 1 5270 860n
load net DelayTarget2 -pin DelayTarget1_i I0 -pin DelayTarget2_i O
netloc DelayTarget2 1 15 1 NJ 1110
load net DelayTarget2_i__0_n_0 -pin DelayTarget1_i I1 -pin DelayTarget2_i__0 O
netloc DelayTarget2_i__0_n_0 1 15 1 4850J 1130n
load net DelayTarget[0] -attr @rip(#1c1f28) 0 -pin CurrentState1_i I0[0] -pin DelayTarget_reg[20:0] Q[0]
load net DelayTarget[10] -attr @rip(#1c1f28) 10 -pin CurrentState1_i I0[10] -pin DelayTarget_reg[20:0] Q[10]
load net DelayTarget[11] -attr @rip(#1c1f28) 11 -pin CurrentState1_i I0[11] -pin DelayTarget_reg[20:0] Q[11]
load net DelayTarget[12] -attr @rip(#1c1f28) 12 -pin CurrentState1_i I0[12] -pin DelayTarget_reg[20:0] Q[12]
load net DelayTarget[13] -attr @rip(#1c1f28) 13 -pin CurrentState1_i I0[13] -pin DelayTarget_reg[20:0] Q[13]
load net DelayTarget[14] -attr @rip(#1c1f28) 14 -pin CurrentState1_i I0[14] -pin DelayTarget_reg[20:0] Q[14]
load net DelayTarget[15] -attr @rip(#1c1f28) 15 -pin CurrentState1_i I0[15] -pin DelayTarget_reg[20:0] Q[15]
load net DelayTarget[16] -attr @rip(#1c1f28) 16 -pin CurrentState1_i I0[16] -pin DelayTarget_reg[20:0] Q[16]
load net DelayTarget[17] -attr @rip(#1c1f28) 17 -pin CurrentState1_i I0[17] -pin DelayTarget_reg[20:0] Q[17]
load net DelayTarget[18] -attr @rip(#1c1f28) 18 -pin CurrentState1_i I0[18] -pin DelayTarget_reg[20:0] Q[18]
load net DelayTarget[19] -attr @rip(#1c1f28) 19 -pin CurrentState1_i I0[19] -pin DelayTarget_reg[20:0] Q[19]
load net DelayTarget[1] -attr @rip(#1c1f28) 1 -pin CurrentState1_i I0[1] -pin DelayTarget_reg[20:0] Q[1]
load net DelayTarget[20] -attr @rip(#1c1f28) 20 -pin CurrentState1_i I0[20] -pin DelayTarget_reg[20:0] Q[20]
load net DelayTarget[2] -attr @rip(#1c1f28) 2 -pin CurrentState1_i I0[2] -pin DelayTarget_reg[20:0] Q[2]
load net DelayTarget[3] -attr @rip(#1c1f28) 3 -pin CurrentState1_i I0[3] -pin DelayTarget_reg[20:0] Q[3]
load net DelayTarget[4] -attr @rip(#1c1f28) 4 -pin CurrentState1_i I0[4] -pin DelayTarget_reg[20:0] Q[4]
load net DelayTarget[5] -attr @rip(#1c1f28) 5 -pin CurrentState1_i I0[5] -pin DelayTarget_reg[20:0] Q[5]
load net DelayTarget[6] -attr @rip(#1c1f28) 6 -pin CurrentState1_i I0[6] -pin DelayTarget_reg[20:0] Q[6]
load net DelayTarget[7] -attr @rip(#1c1f28) 7 -pin CurrentState1_i I0[7] -pin DelayTarget_reg[20:0] Q[7]
load net DelayTarget[8] -attr @rip(#1c1f28) 8 -pin CurrentState1_i I0[8] -pin DelayTarget_reg[20:0] Q[8]
load net DelayTarget[9] -attr @rip(#1c1f28) 9 -pin CurrentState1_i I0[9] -pin DelayTarget_reg[20:0] Q[9]
load net DelayTarget__0[0] -attr @rip(#1c1f28) O[0] -pin DelayTarget_i__2 O[0] -pin DelayTarget_reg[20:0] D[0]
load net DelayTarget__0[10] -attr @rip(#1c1f28) O[10] -pin DelayTarget_i__2 O[10] -pin DelayTarget_reg[20:0] D[10]
load net DelayTarget__0[11] -attr @rip(#1c1f28) O[11] -pin DelayTarget_i__2 O[11] -pin DelayTarget_reg[20:0] D[11]
load net DelayTarget__0[12] -attr @rip(#1c1f28) O[12] -pin DelayTarget_i__2 O[12] -pin DelayTarget_reg[20:0] D[12]
load net DelayTarget__0[13] -attr @rip(#1c1f28) O[13] -pin DelayTarget_i__2 O[13] -pin DelayTarget_reg[20:0] D[13]
load net DelayTarget__0[14] -attr @rip(#1c1f28) O[14] -pin DelayTarget_i__2 O[14] -pin DelayTarget_reg[20:0] D[14]
load net DelayTarget__0[15] -attr @rip(#1c1f28) O[15] -pin DelayTarget_i__2 O[15] -pin DelayTarget_reg[20:0] D[15]
load net DelayTarget__0[16] -attr @rip(#1c1f28) O[16] -pin DelayTarget_i__2 O[16] -pin DelayTarget_reg[20:0] D[16]
load net DelayTarget__0[17] -attr @rip(#1c1f28) O[17] -pin DelayTarget_i__2 O[17] -pin DelayTarget_reg[20:0] D[17]
load net DelayTarget__0[18] -attr @rip(#1c1f28) O[18] -pin DelayTarget_i__2 O[18] -pin DelayTarget_reg[20:0] D[18]
load net DelayTarget__0[19] -attr @rip(#1c1f28) O[19] -pin DelayTarget_i__2 O[19] -pin DelayTarget_reg[20:0] D[19]
load net DelayTarget__0[1] -attr @rip(#1c1f28) O[1] -pin DelayTarget_i__2 O[1] -pin DelayTarget_reg[20:0] D[1]
load net DelayTarget__0[20] -attr @rip(#1c1f28) O[20] -pin DelayTarget_i__2 O[20] -pin DelayTarget_reg[20:0] D[20]
load net DelayTarget__0[2] -attr @rip(#1c1f28) O[2] -pin DelayTarget_i__2 O[2] -pin DelayTarget_reg[20:0] D[2]
load net DelayTarget__0[3] -attr @rip(#1c1f28) O[3] -pin DelayTarget_i__2 O[3] -pin DelayTarget_reg[20:0] D[3]
load net DelayTarget__0[4] -attr @rip(#1c1f28) O[4] -pin DelayTarget_i__2 O[4] -pin DelayTarget_reg[20:0] D[4]
load net DelayTarget__0[5] -attr @rip(#1c1f28) O[5] -pin DelayTarget_i__2 O[5] -pin DelayTarget_reg[20:0] D[5]
load net DelayTarget__0[6] -attr @rip(#1c1f28) O[6] -pin DelayTarget_i__2 O[6] -pin DelayTarget_reg[20:0] D[6]
load net DelayTarget__0[7] -attr @rip(#1c1f28) O[7] -pin DelayTarget_i__2 O[7] -pin DelayTarget_reg[20:0] D[7]
load net DelayTarget__0[8] -attr @rip(#1c1f28) O[8] -pin DelayTarget_i__2 O[8] -pin DelayTarget_reg[20:0] D[8]
load net DelayTarget__0[9] -attr @rip(#1c1f28) O[9] -pin DelayTarget_i__2 O[9] -pin DelayTarget_reg[20:0] D[9]
load net DelayTarget_i__0_n_0 -attr @rip(#1c1f28) O[17] -pin DelayTarget_i__0 O[17] -pin DelayTarget_i__1 I1[17]
load net DelayTarget_i__0_n_1 -attr @rip(#1c1f28) O[16] -pin DelayTarget_i__0 O[16] -pin DelayTarget_i__1 I1[16]
load net DelayTarget_i__0_n_10 -attr @rip(#1c1f28) O[7] -pin DelayTarget_i__0 O[7] -pin DelayTarget_i__1 I1[7]
load net DelayTarget_i__0_n_11 -attr @rip(#1c1f28) O[6] -pin DelayTarget_i__0 O[6] -pin DelayTarget_i__1 I1[6]
load net DelayTarget_i__0_n_12 -attr @rip(#1c1f28) O[5] -pin DelayTarget_i__0 O[5] -pin DelayTarget_i__1 I1[5]
load net DelayTarget_i__0_n_13 -attr @rip(#1c1f28) O[4] -pin DelayTarget_i__0 O[4] -pin DelayTarget_i__1 I1[4]
load net DelayTarget_i__0_n_14 -attr @rip(#1c1f28) O[3] -pin DelayTarget_i__0 O[3] -pin DelayTarget_i__1 I1[3]
load net DelayTarget_i__0_n_15 -attr @rip(#1c1f28) O[2] -pin DelayTarget_i__0 O[2] -pin DelayTarget_i__1 I1[2]
load net DelayTarget_i__0_n_16 -attr @rip(#1c1f28) O[1] -pin DelayTarget_i__0 O[1] -pin DelayTarget_i__1 I1[1]
load net DelayTarget_i__0_n_17 -attr @rip(#1c1f28) O[0] -pin DelayTarget_i__0 O[0] -pin DelayTarget_i__1 I1[0]
load net DelayTarget_i__0_n_2 -attr @rip(#1c1f28) O[15] -pin DelayTarget_i__0 O[15] -pin DelayTarget_i__1 I1[15]
load net DelayTarget_i__0_n_3 -attr @rip(#1c1f28) O[14] -pin DelayTarget_i__0 O[14] -pin DelayTarget_i__1 I1[14]
load net DelayTarget_i__0_n_4 -attr @rip(#1c1f28) O[13] -pin DelayTarget_i__0 O[13] -pin DelayTarget_i__1 I1[13]
load net DelayTarget_i__0_n_5 -attr @rip(#1c1f28) O[12] -pin DelayTarget_i__0 O[12] -pin DelayTarget_i__1 I1[12]
load net DelayTarget_i__0_n_6 -attr @rip(#1c1f28) O[11] -pin DelayTarget_i__0 O[11] -pin DelayTarget_i__1 I1[11]
load net DelayTarget_i__0_n_7 -attr @rip(#1c1f28) O[10] -pin DelayTarget_i__0 O[10] -pin DelayTarget_i__1 I1[10]
load net DelayTarget_i__0_n_8 -attr @rip(#1c1f28) O[9] -pin DelayTarget_i__0 O[9] -pin DelayTarget_i__1 I1[9]
load net DelayTarget_i__0_n_9 -attr @rip(#1c1f28) O[8] -pin DelayTarget_i__0 O[8] -pin DelayTarget_i__1 I1[8]
load net DelayTarget_i__1_n_0 -attr @rip(#1c1f28) O[18] -pin DelayTarget_i__1 O[18] -pin DelayTarget_i__2 I1[18]
load net DelayTarget_i__1_n_1 -attr @rip(#1c1f28) O[17] -pin DelayTarget_i__1 O[17] -pin DelayTarget_i__2 I1[17]
load net DelayTarget_i__1_n_10 -attr @rip(#1c1f28) O[8] -pin DelayTarget_i__1 O[8] -pin DelayTarget_i__2 I1[8]
load net DelayTarget_i__1_n_11 -attr @rip(#1c1f28) O[7] -pin DelayTarget_i__1 O[7] -pin DelayTarget_i__2 I1[7]
load net DelayTarget_i__1_n_12 -attr @rip(#1c1f28) O[6] -pin DelayTarget_i__1 O[6] -pin DelayTarget_i__2 I1[6]
load net DelayTarget_i__1_n_13 -attr @rip(#1c1f28) O[5] -pin DelayTarget_i__1 O[5] -pin DelayTarget_i__2 I1[5]
load net DelayTarget_i__1_n_14 -attr @rip(#1c1f28) O[4] -pin DelayTarget_i__1 O[4] -pin DelayTarget_i__2 I1[4]
load net DelayTarget_i__1_n_15 -attr @rip(#1c1f28) O[3] -pin DelayTarget_i__1 O[3] -pin DelayTarget_i__2 I1[3]
load net DelayTarget_i__1_n_16 -attr @rip(#1c1f28) O[2] -pin DelayTarget_i__1 O[2] -pin DelayTarget_i__2 I1[2]
load net DelayTarget_i__1_n_17 -attr @rip(#1c1f28) O[1] -pin DelayTarget_i__1 O[1] -pin DelayTarget_i__2 I1[1]
load net DelayTarget_i__1_n_18 -attr @rip(#1c1f28) O[0] -pin DelayTarget_i__1 O[0] -pin DelayTarget_i__2 I1[0]
load net DelayTarget_i__1_n_2 -attr @rip(#1c1f28) O[16] -pin DelayTarget_i__1 O[16] -pin DelayTarget_i__2 I1[16]
load net DelayTarget_i__1_n_3 -attr @rip(#1c1f28) O[15] -pin DelayTarget_i__1 O[15] -pin DelayTarget_i__2 I1[15]
load net DelayTarget_i__1_n_4 -attr @rip(#1c1f28) O[14] -pin DelayTarget_i__1 O[14] -pin DelayTarget_i__2 I1[14]
load net DelayTarget_i__1_n_5 -attr @rip(#1c1f28) O[13] -pin DelayTarget_i__1 O[13] -pin DelayTarget_i__2 I1[13]
load net DelayTarget_i__1_n_6 -attr @rip(#1c1f28) O[12] -pin DelayTarget_i__1 O[12] -pin DelayTarget_i__2 I1[12]
load net DelayTarget_i__1_n_7 -attr @rip(#1c1f28) O[11] -pin DelayTarget_i__1 O[11] -pin DelayTarget_i__2 I1[11]
load net DelayTarget_i__1_n_8 -attr @rip(#1c1f28) O[10] -pin DelayTarget_i__1 O[10] -pin DelayTarget_i__2 I1[10]
load net DelayTarget_i__1_n_9 -attr @rip(#1c1f28) O[9] -pin DelayTarget_i__1 O[9] -pin DelayTarget_i__2 I1[9]
load net DelayTarget_i__3_n_0 -pin DelayTarget_i__3 O -pin DelayTarget_i__6 I0
netloc DelayTarget_i__3_n_0 1 18 1 6050 830n
load net DelayTarget_i__4_n_0 -pin DelayTarget_i__4 O -pin DelayTarget_i__5 I1
netloc DelayTarget_i__4_n_0 1 17 1 5640 1150n
load net DelayTarget_i__5_n_0 -pin DelayTarget_i__5 O -pin DelayTarget_i__6 I5
netloc DelayTarget_i__5_n_0 1 18 1 6010 1230n
load net DelayTarget_i__6_n_0 -pin DelayTarget_i__6 O -pin DelayTarget_reg[20:0] CE
netloc DelayTarget_i__6_n_0 1 19 1 6610 1530n
load net DelayTarget_i_n_0 -attr @rip(#1c1f28) O[18] -pin DelayTarget_i O[18] -pin DelayTarget_i__1 I0[18]
load net DelayTarget_i_n_1 -attr @rip(#1c1f28) O[17] -pin DelayTarget_i O[17] -pin DelayTarget_i__1 I0[17]
load net DelayTarget_i_n_10 -attr @rip(#1c1f28) O[8] -pin DelayTarget_i O[8] -pin DelayTarget_i__1 I0[8]
load net DelayTarget_i_n_11 -attr @rip(#1c1f28) O[7] -pin DelayTarget_i O[7] -pin DelayTarget_i__1 I0[7]
load net DelayTarget_i_n_12 -attr @rip(#1c1f28) O[6] -pin DelayTarget_i O[6] -pin DelayTarget_i__1 I0[6]
load net DelayTarget_i_n_13 -attr @rip(#1c1f28) O[5] -pin DelayTarget_i O[5] -pin DelayTarget_i__1 I0[5]
load net DelayTarget_i_n_14 -attr @rip(#1c1f28) O[4] -pin DelayTarget_i O[4] -pin DelayTarget_i__1 I0[4]
load net DelayTarget_i_n_15 -attr @rip(#1c1f28) O[3] -pin DelayTarget_i O[3] -pin DelayTarget_i__1 I0[3]
load net DelayTarget_i_n_16 -attr @rip(#1c1f28) O[2] -pin DelayTarget_i O[2] -pin DelayTarget_i__1 I0[2]
load net DelayTarget_i_n_17 -attr @rip(#1c1f28) O[1] -pin DelayTarget_i O[1] -pin DelayTarget_i__1 I0[1]
load net DelayTarget_i_n_18 -attr @rip(#1c1f28) O[0] -pin DelayTarget_i O[0] -pin DelayTarget_i__1 I0[0]
load net DelayTarget_i_n_2 -attr @rip(#1c1f28) O[16] -pin DelayTarget_i O[16] -pin DelayTarget_i__1 I0[16]
load net DelayTarget_i_n_3 -attr @rip(#1c1f28) O[15] -pin DelayTarget_i O[15] -pin DelayTarget_i__1 I0[15]
load net DelayTarget_i_n_4 -attr @rip(#1c1f28) O[14] -pin DelayTarget_i O[14] -pin DelayTarget_i__1 I0[14]
load net DelayTarget_i_n_5 -attr @rip(#1c1f28) O[13] -pin DelayTarget_i O[13] -pin DelayTarget_i__1 I0[13]
load net DelayTarget_i_n_6 -attr @rip(#1c1f28) O[12] -pin DelayTarget_i O[12] -pin DelayTarget_i__1 I0[12]
load net DelayTarget_i_n_7 -attr @rip(#1c1f28) O[11] -pin DelayTarget_i O[11] -pin DelayTarget_i__1 I0[11]
load net DelayTarget_i_n_8 -attr @rip(#1c1f28) O[10] -pin DelayTarget_i O[10] -pin DelayTarget_i__1 I0[10]
load net DelayTarget_i_n_9 -attr @rip(#1c1f28) O[9] -pin DelayTarget_i O[9] -pin DelayTarget_i__1 I0[9]
load net Done -port Done -pin Done_reg Q
netloc Done 1 27 1 NJ 1030
load net Done_i_n_0 -pin Done_i O -pin Done_reg D
netloc Done_i_n_0 1 26 1 N 1040
load net Error -port Error -pin Error_reg Q
netloc Error 1 27 1 N 390
load net Error_i__0_n_0 -pin Error_i__0 O -pin Error_i__1 I4
netloc Error_i__0_n_0 1 25 1 9430 200n
load net Error_i__1_n_0 -pin Error_i__1 O -pin Error_reg CE
netloc Error_i__1_n_0 1 26 1 9940 210n
load net Error_i_n_0 -pin Error_i O -pin Error_reg D
netloc Error_i_n_0 1 26 1 N 410
load net I2CAcknowledgeError -pin CurrentState_i__0 S -pin Error_i I1 -pin Error_i__0 I0 -port I2CAcknowledgeError
netloc I2CAcknowledgeError 1 0 26 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190 NJ 190N 8060J 160 NJ 160 9020 350 9450J
load net I2CBusy -pin CurrentState_i__6 S -pin CurrentState_i__7 I3 -port I2CBusy -pin I2CStart_i S
netloc I2CBusy 1 0 25 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 NJ 230 7670J 1000N 8100 1120 8680J 870 9000J
load net I2CData0 -pin I2CData0_i O -pin I2CData_reg[7:0] D[2]
load net I2CData[0] -attr @rip(#1c1f28) 0 -port I2CData[0] -pin I2CData_reg[7:0] Q[0]
load net I2CData[1] -attr @rip(#1c1f28) 1 -port I2CData[1] -pin I2CData_reg[7:0] Q[1]
load net I2CData[2] -attr @rip(#1c1f28) 2 -port I2CData[2] -pin I2CData_reg[7:0] Q[2]
load net I2CData[3] -attr @rip(#1c1f28) 3 -port I2CData[3] -pin I2CData_reg[7:0] Q[3]
load net I2CData[4] -attr @rip(#1c1f28) 4 -port I2CData[4] -pin I2CData_reg[7:0] Q[4]
load net I2CData[5] -attr @rip(#1c1f28) 5 -port I2CData[5] -pin I2CData_reg[7:0] Q[5]
load net I2CData[6] -attr @rip(#1c1f28) 6 -port I2CData[6] -pin I2CData_reg[7:0] Q[6]
load net I2CData[7] -attr @rip(#1c1f28) 7 -port I2CData[7] -pin I2CData_reg[7:0] Q[7]
load net I2CData_i_n_0 -pin I2CData_i O -pin I2CData_reg[7:0] CE
netloc I2CData_i_n_0 1 26 1 9900 870n
load net I2CDone -pin CurrentState_i__7 I4 -pin Error_i__0 S -port I2CDone
netloc I2CDone 1 0 25 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 NJ 580 3890J 570 4350J 510 NJ 510 NJ 510 NJ 510 NJ 510 NJ 510 NJ 510 7570J 530 8200 570 NJ 570 9040
load net I2CStart -port I2CStart -pin I2CStart_reg Q
netloc I2CStart 1 27 1 NJ 1150
load net I2CStart_i__0_n_0 -pin I2CStart_i__0 O -pin I2CStart_reg D
netloc I2CStart_i__0_n_0 1 26 1 9860 1160n
load net I2CStart_i_n_0 -pin I2CStart_i O -pin I2CStart_i__0 I2
netloc I2CStart_i_n_0 1 25 1 9410 1060n
load net InitializationActive -pin CommandRS_i__1 S -pin CommandRegister_i__2 S -pin CurrentState_i__4 S -pin DelayTarget_i__1 S -pin InitializationActive_i__1 S -pin InitializationActive_reg Q -pin InitializationStep_i__2 S -pin LowerNibblePending_i__4 S -pin NibbleRegister_i__5 S
netloc InitializationActive 1 2 21 440J 1240 NJ 1240 NJ 1240 1300 1190N 1600 970 NJ 970 NJ 970 NJ 970 2730 510N NJ 510 3350 160N 3950 590 4410J 550 NJ 550 NJ 550 5680J 680N 6090 610 NJ 610 NJ 610 7650J 840N 8160
load net InitializationActive1_out -pin InitializationActive_i__3 O -pin InitializationActive_reg CE
netloc InitializationActive1_out 1 4 1 1030 1050n
load net InitializationActive__0 -pin InitializationActive_i O -pin InitializationActive_reg D
netloc InitializationActive__0 1 4 1 970 1050n
load net InitializationActive_i__0_n_0 -pin InitializationActive_i__0 O -pin InitializationActive_i__1 I0
netloc InitializationActive_i__0_n_0 1 1 1 NJ 1210
load net InitializationActive_i__1_n_0 -pin InitializationActive_i__1 O -pin InitializationActive_i__2 I0
netloc InitializationActive_i__1_n_0 1 2 1 460 1220n
load net InitializationActive_i__2_n_0 -pin InitializationActive_i__2 O -pin InitializationActive_i__3 I6
netloc InitializationActive_i__2_n_0 1 3 1 680 1300n
load net InitializationStep0_out[0] -attr @rip(#1c1f28) O[0] -pin InitializationStep_i__0 O[0] -pin InitializationStep_reg[3:0] D[0]
load net InitializationStep0_out[1] -attr @rip(#1c1f28) O[1] -pin InitializationStep_i__0 O[1] -pin InitializationStep_reg[3:0] D[1]
load net InitializationStep0_out[2] -attr @rip(#1c1f28) O[2] -pin InitializationStep_i__0 O[2] -pin InitializationStep_reg[3:0] D[2]
load net InitializationStep0_out[3] -attr @rip(#1c1f28) O[3] -pin InitializationStep_i__0 O[3] -pin InitializationStep_reg[3:0] D[3]
load net InitializationStep1_out -pin InitializationStep_i__4 O -pin InitializationStep_reg[3:0] CE
netloc InitializationStep1_out 1 8 1 2250 1240n
load net InitializationStep[0] -attr @rip(#1c1f28) 0 -pin CommandRS_i__0 A[0] -pin CommandRegister_i A[0] -pin CommandRegister_i__1 A[0] -pin CurrentState_i__3 A[0] -pin DelayTarget_i A[0] -pin InitializationActive_i__0 A[0] -pin InitializationStep_i A[0] -pin InitializationStep_i__1 A[0] -pin InitializationStep_reg[3:0] Q[0] -pin LowerNibblePending_i__0 A[0] -pin LowerNibblePending_i__3 A[0] -pin NibbleRegister_i A[0] -pin NibbleRegister_i__4 A[0]
load net InitializationStep[1] -attr @rip(#1c1f28) 1 -pin CommandRS_i__0 A[1] -pin CommandRegister_i A[1] -pin CommandRegister_i__1 A[1] -pin CurrentState_i__3 A[1] -pin DelayTarget_i A[1] -pin InitializationActive_i__0 A[1] -pin InitializationStep_i A[1] -pin InitializationStep_i__1 A[1] -pin InitializationStep_reg[3:0] Q[1] -pin LowerNibblePending_i__0 A[1] -pin LowerNibblePending_i__3 A[1] -pin NibbleRegister_i A[1] -pin NibbleRegister_i__4 A[1]
load net InitializationStep[2] -attr @rip(#1c1f28) 2 -pin CommandRS_i__0 A[2] -pin CommandRegister_i A[2] -pin CommandRegister_i__1 A[2] -pin CurrentState_i__3 A[2] -pin DelayTarget_i A[2] -pin InitializationActive_i__0 A[2] -pin InitializationStep_i A[2] -pin InitializationStep_i__1 A[2] -pin InitializationStep_reg[3:0] Q[2] -pin LowerNibblePending_i__0 A[2] -pin LowerNibblePending_i__3 A[2] -pin NibbleRegister_i A[2] -pin NibbleRegister_i__4 A[2]
load net InitializationStep[3] -attr @rip(#1c1f28) 3 -pin CommandRS_i__0 A[3] -pin CommandRegister_i A[3] -pin CommandRegister_i__1 A[3] -pin CurrentState_i__3 A[3] -pin DelayTarget_i A[3] -pin InitializationActive_i__0 A[3] -pin InitializationStep_i A[3] -pin InitializationStep_i__1 A[3] -pin InitializationStep_reg[3:0] Q[3] -pin LowerNibblePending_i__0 A[3] -pin LowerNibblePending_i__3 A[3] -pin NibbleRegister_i A[3] -pin NibbleRegister_i__4 A[3]
load net InitializationStep__0[0] -attr @rip(#1c1f28) O[0] -pin InitializationStep_i O[0] -pin InitializationStep_i__0 I1[0]
load net InitializationStep__0[1] -attr @rip(#1c1f28) O[1] -pin InitializationStep_i O[1] -pin InitializationStep_i__0 I1[1]
load net InitializationStep__0[2] -attr @rip(#1c1f28) O[2] -pin InitializationStep_i O[2] -pin InitializationStep_i__0 I1[2]
load net InitializationStep__0[3] -attr @rip(#1c1f28) O[3] -pin InitializationStep_i O[3] -pin InitializationStep_i__0 I1[3]
load net InitializationStep_i__1_n_0 -pin InitializationStep_i__1 O -pin InitializationStep_i__2 I0
netloc InitializationStep_i__1_n_0 1 5 1 1340J 1120n
load net InitializationStep_i__2_n_0 -pin InitializationStep_i__2 O -pin InitializationStep_i__3 I0
netloc InitializationStep_i__2_n_0 1 6 1 1620 1120n
load net InitializationStep_i__3_n_0 -pin InitializationStep_i__3 O -pin InitializationStep_i__4 I6
netloc InitializationStep_i__3_n_0 1 7 1 1940 1130n
load net Initialize -pin CurrentState_i S -pin DelayTarget_i__3 I0 -pin InitializationActive_i I0 -port Initialize -pin LowerNibblePending_i S -pin NibbleRegister_i__1 S
netloc Initialize 1 0 23 NJ 1020 NJ 1020 NJ 1020 720 540 NJ 540 NJ 540 NJ 540 NJ 540 NJ 540 NJ 540 NJ 540 NJ 540 NJ 540 NJ 540N 4390 530 NJ 530 NJ 530 5720 530 NJ 530 NJ 530 NJ 530 7550 310N 8100
load net LowerNibblePending -pin CurrentState_i__1 S -pin DelayCounter_i__1 S -pin DelayTarget_i__4 S -pin LowerNibblePending_i__2 I1 -pin LowerNibblePending_reg Q -pin NibbleRegister_i__3 I1
netloc LowerNibblePending 1 13 11 3990 890 4450J 740 NJ 740 5250 1210N 5680 1170N 6070 1080 6530J 1070 7040J 750N 7630 860 8220J 800 8560J
load net LowerNibblePending0_out -pin LowerNibblePending_i__2 O -pin LowerNibblePending_i__6 I5
netloc LowerNibblePending0_out 1 14 1 4410 800n
load net LowerNibblePending1_out -pin LowerNibblePending_i__6 O -pin LowerNibblePending_reg CE
netloc LowerNibblePending1_out 1 15 1 4890 900n
load net LowerNibblePending__0 -pin LowerNibblePending_i__1 O -pin LowerNibblePending_reg D
netloc LowerNibblePending__0 1 15 1 4930 620n
load net LowerNibblePending_i__0_n_0 -pin LowerNibblePending_i__0 O -pin LowerNibblePending_i__1 I2
netloc LowerNibblePending_i__0_n_0 1 14 1 4490 350n
load net LowerNibblePending_i__3_n_0 -pin LowerNibblePending_i__3 O -pin LowerNibblePending_i__4 I0
netloc LowerNibblePending_i__3_n_0 1 12 1 NJ 90
load net LowerNibblePending_i__4_n_0 -pin LowerNibblePending_i__4 O -pin LowerNibblePending_i__5 I0
netloc LowerNibblePending_i__4_n_0 1 13 1 3970 100n
load net LowerNibblePending_i__5_n_0 -pin LowerNibblePending_i__5 O -pin LowerNibblePending_i__6 I6
netloc LowerNibblePending_i__5_n_0 1 14 1 4510 930n
load net LowerNibblePending_i_n_0 -pin LowerNibblePending_i O -pin LowerNibblePending_i__1 I0
netloc LowerNibblePending_i_n_0 1 14 1 4430 480n
load net NibbleRegister2_out[0] -attr @rip(#1c1f28) O[0] -pin NibbleRegister_i__0 O[0] -pin NibbleRegister_reg[3:0] D[0]
load net NibbleRegister2_out[1] -attr @rip(#1c1f28) O[1] -pin NibbleRegister_i__0 O[1] -pin NibbleRegister_reg[3:0] D[1]
load net NibbleRegister2_out[2] -attr @rip(#1c1f28) O[2] -pin NibbleRegister_i__0 O[2] -pin NibbleRegister_reg[3:0] D[2]
load net NibbleRegister2_out[3] -attr @rip(#1c1f28) O[3] -pin NibbleRegister_i__0 O[3] -pin NibbleRegister_reg[3:0] D[3]
load net NibbleRegister[0] -pin I2CData_reg[7:0] D[4] -pin NibbleRegister_reg[3:0] Q[0]
load net NibbleRegister[1] -pin I2CData_reg[7:0] D[5] -pin NibbleRegister_reg[3:0] Q[1]
load net NibbleRegister[2] -pin I2CData_reg[7:0] D[6] -pin NibbleRegister_reg[3:0] Q[2]
load net NibbleRegister[3] -pin I2CData_reg[7:0] D[7] -pin NibbleRegister_reg[3:0] Q[3]
load net NibbleRegister__0[0] -attr @rip(#1c1f28) O[0] -pin NibbleRegister_i O[0] -pin NibbleRegister_i__0 I2[0]
load net NibbleRegister__0[1] -attr @rip(#1c1f28) O[1] -pin NibbleRegister_i O[1] -pin NibbleRegister_i__0 I2[1]
load net NibbleRegister__0[2] -attr @rip(#1c1f28) O[2] -pin NibbleRegister_i O[2] -pin NibbleRegister_i__0 I2[2]
load net NibbleRegister__0[3] -attr @rip(#1c1f28) O[3] -pin NibbleRegister_i O[3] -pin NibbleRegister_i__0 I2[3]
load net NibbleRegister_i__1_n_0 -pin NibbleRegister_i__1 O -pin NibbleRegister_i__2 I0
netloc NibbleRegister_i__1_n_0 1 23 1 8700 70n
load net NibbleRegister_i__2_n_0 -pin NibbleRegister_i__2 O -pin NibbleRegister_i__7 I0
netloc NibbleRegister_i__2_n_0 1 24 1 9100 750n
load net NibbleRegister_i__3_n_0 -pin NibbleRegister_i__3 O -pin NibbleRegister_i__7 I5
netloc NibbleRegister_i__3_n_0 1 24 1 9100 850n
load net NibbleRegister_i__4_n_0 -pin NibbleRegister_i__4 O -pin NibbleRegister_i__5 I0
netloc NibbleRegister_i__4_n_0 1 22 1 NJ 1170
load net NibbleRegister_i__5_n_0 -pin NibbleRegister_i__5 O -pin NibbleRegister_i__6 I0
netloc NibbleRegister_i__5_n_0 1 23 1 8560 1180n
load net NibbleRegister_i__6_n_0 -pin NibbleRegister_i__6 O -pin NibbleRegister_i__7 I6
netloc NibbleRegister_i__6_n_0 1 24 1 9120 870n
load net NibbleRegister_i__7_n_0 -pin NibbleRegister_i__7 O -pin NibbleRegister_reg[3:0] CE
netloc NibbleRegister_i__7_n_0 1 25 1 9450 570n
load net RS -pin CommandRS_i I0 -port RS
netloc RS 1 0 13 NJ 960 NJ 960 NJ 960 NJ 960 NJ 960 NJ 960 1580J 990 1900J 1010 NJ 1010 NJ 1010 NJ 1010 2990J 1020 3350J
load net Start -pin Busy_i I0 -pin CommandRS_i__3 I0 -pin CommandRegister_i__4 I0 -pin CurrentState_i__7 I0 -pin DelayCounter_i__3 I0 -pin DelayTarget_i__3 S -pin Error_i__1 I0 -pin InitializationActive_i__3 I0 -pin InitializationStep_i__4 I0 -pin LowerNibblePending_i__6 I0 -pin NibbleRegister_i__2 S -port Start -pin TransferPhase_i__1 I0
netloc Start 1 0 26 NJ 1390 NJ 1390 NJ 1390 720 1340 NJ 1340 NJ 1340 NJ 1340 1900 1630 NJ 1630 NJ 1630 NJ 1630 3010 1000 3390 740 NJ 740 4430 760 NJ 760 5230J 890 NJ 890N NJ 890 6570 860 6960J 880 NJ 880 8240 760 8600J 850N 9080J 700 9470
load net TransferPhase0_out[0] -attr @rip(#1c1f28) O[0] -pin TransferPhase_i__0 O[0] -pin TransferPhase_reg[1:0] D[0]
load net TransferPhase0_out[1] -attr @rip(#1c1f28) O[1] -pin TransferPhase_i__0 O[1] -pin TransferPhase_reg[1:0] D[1]
load net TransferPhase[0] -attr @rip(#1c1f28) 0 -pin CurrentState_i__2 S[0] -pin DelayCounter_i__2 S[0] -pin DelayTarget_i__5 S[0] -pin I2CData0_i I0[0] -pin LowerNibblePending_i__2 S[0] -pin NibbleRegister_i__3 S[0] -pin TransferPhase_i S[0] -pin TransferPhase_reg[1:0] Q[0]
load net TransferPhase[1] -attr @rip(#1c1f28) 1 -pin CurrentState_i__2 S[1] -pin DelayCounter_i__2 S[1] -pin DelayTarget_i__5 S[1] -pin I2CData0_i I0[1] -pin LowerNibblePending_i__2 S[1] -pin NibbleRegister_i__3 S[1] -pin TransferPhase_i S[1] -pin TransferPhase_reg[1:0] Q[1]
load net TransferPhase__0[0] -pin TransferPhase_i O -pin TransferPhase_i__0 I1
netloc TransferPhase__0[0] 1 11 1 3030 1240n
load net TransferPhase_i__1_n_0 -pin TransferPhase_i__1 O -pin TransferPhase_reg[1:0] CE
netloc TransferPhase_i__1_n_0 1 12 1 3490 1240n
load net clk -pin Busy_reg C -pin CommandRS_reg C -pin CommandRegister_reg[7:0] C -pin CurrentState_reg[3:0] C -pin DelayCounter_reg[20:0] C -pin DelayTarget_reg[20:0] C -pin Done_reg C -pin Error_reg C -pin I2CData_reg[7:0] C -pin I2CStart_reg C -pin InitializationActive_reg C -pin InitializationStep_reg[3:0] C -pin LowerNibblePending_reg C -pin NibbleRegister_reg[3:0] C -pin TransferPhase_reg[1:0] C -port clk
netloc clk 1 0 27 NJ 990 NJ 990 NJ 990 NJ 990 990 1120 1320J 1070 NJ 1070 NJ 1070 2230 1130 NJ 1130 NJ 1130 NJ 1130 3390 1320 3970 1350 NJ 1350 4870 1440 NJ 1440 NJ 1440 NJ 1440 6610 1440 7120 1340 NJ 1340 NJ 1340 8660 1150 NJ 1150 9430 900 9840
load net p_0_in[0] -attr @rip(#1c1f28) O[0] -pin CurrentState_i__4 O[0] -pin CurrentState_i__5 I6[0]
load net p_0_in[1] -attr @rip(#1c1f28) O[1] -pin CurrentState_i__4 O[1] -pin CurrentState_i__5 I6[1]
load net p_0_in[2] -attr @rip(#1c1f28) O[2] -pin CurrentState_i__4 O[2] -pin CurrentState_i__5 I6[2]
load net p_3_in[0] -attr @rip(#1c1f28) O[0] -pin CurrentState_i O[0] -pin CurrentState_i__5 I0[0]
load net p_3_in[1] -attr @rip(#1c1f28) O[1] -pin CurrentState_i O[1] -pin CurrentState_i__5 I0[1]
load net p_3_in[2] -attr @rip(#1c1f28) O[2] -pin CurrentState_i O[2] -pin CurrentState_i__5 I0[2]
load net reset -pin Busy_reg RST -pin CommandRS_reg RST -pin CommandRegister_reg[7:0] RST -pin CurrentState_reg[3:0] RST -pin DelayCounter_reg[20:0] RST -pin DelayTarget_reg[20:0] RST -pin Done_reg RST -pin Error_reg RST -pin I2CData_reg[7:0] RST -pin I2CStart_reg RST -pin InitializationActive_reg RST -pin InitializationStep_reg[3:0] RST -pin LowerNibblePending_reg RST -pin NibbleRegister_reg[3:0] RST -pin TransferPhase_reg[1:0] RST -port reset
netloc reset 1 0 27 NJ 1140 NJ 1140 NJ 1140 NJ 1140 1010J 980N 1300J 1010 NJ 1010 1880J 1030 2250 1170N NJ 1170 NJ 1170 NJ 1170 N 1170N 4010 1210N 4370 1290 4950J 1280N NJ 1280 5640J 1320 NJ 1320 6410 1460N 7100 1070N 7570J 1220 8140J 1290 8620 590N 9000 500 NJ 500N 9920
load netBundle @DataIn 8 DataIn[7] DataIn[6] DataIn[5] DataIn[4] DataIn[3] DataIn[2] DataIn[1] DataIn[0] -autobundled
netbloc @DataIn 1 0 25 NJ 610 NJ 610 NJ 610 NJ 610 NJ 610 NJ 610 NJ 610 NJ 610 NJ 610 NJ 610 NJ 610 NJ 610 3430 720 NJ 720 NJ 720 4890J 700 NJ 700 NJ 700 6030J 580 NJ 580 7000J 550 NJ 550 NJ 550 NJ 550 9140
load netBundle @I2CData 8 I2CData[7] I2CData[6] I2CData[5] I2CData[4] I2CData[3] I2CData[2] I2CData[1] I2CData[0] -autobundled
netbloc @I2CData 1 27 1 NJ 870
load netBundle @CommandRegister_i_n_ 8 CommandRegister_i_n_0 CommandRegister_i_n_1 CommandRegister_i_n_2 CommandRegister_i_n_3 CommandRegister_i_n_4 CommandRegister_i_n_5 CommandRegister_i_n_6 CommandRegister_i_n_7 -autobundled
netbloc @CommandRegister_i_n_ 1 12 1 3410J 650n
load netBundle @CommandRegister__0 8 CommandRegister__0[7] CommandRegister__0[6] CommandRegister__0[5] CommandRegister__0[4] CommandRegister__0[3] CommandRegister__0[2] CommandRegister__0[1] CommandRegister__0[0] -autobundled
netbloc @CommandRegister__0 1 13 1 3890 640n
load netBundle @CurrentState1 21 CurrentState1[20] CurrentState1[19] CurrentState1[18] CurrentState1[17] CurrentState1[16] CurrentState1[15] CurrentState1[14] CurrentState1[13] CurrentState1[12] CurrentState1[11] CurrentState1[10] CurrentState1[9] CurrentState1[8] CurrentState1[7] CurrentState1[6] CurrentState1[5] CurrentState1[4] CurrentState1[3] CurrentState1[2] CurrentState1[1] CurrentState1[0] -autobundled
netbloc @CurrentState1 1 21 1 NJ 1290
load netBundle @p_3_in 3 p_3_in[2] p_3_in[1] p_3_in[0] -autobundled
netbloc @p_3_in 1 22 1 8180 230n
load netBundle @CurrentState_i__0_n_ 4 CurrentState_i__0_n_0 CurrentState_i__0_n_1 CurrentState_i__0_n_2 CurrentState_i__0_n_3 -autobundled
netbloc @CurrentState_i__0_n_ 1 22 1 8080 130n
load netBundle @CurrentState_i__1_n_ 3 CurrentState_i__1_n_0 CurrentState_i__1_n_1 CurrentState_i__1_n_2 -autobundled
netbloc @CurrentState_i__1_n_ 1 21 1 7550 660n
load netBundle @CurrentState_i__2_n_ 3 CurrentState_i__2_n_0 CurrentState_i__2_n_1 CurrentState_i__2_n_2 -autobundled
netbloc @CurrentState_i__2_n_ 1 22 1 8060 330n
load netBundle @CurrentState_i__3_n_ 3 CurrentState_i__3_n_0 CurrentState_i__3_n_1 CurrentState_i__3_n_2 -autobundled
netbloc @CurrentState_i__3_n_ 1 21 1 7690 770n
load netBundle @p_0_in 3 p_0_in[2] p_0_in[1] p_0_in[0] -autobundled
netbloc @p_0_in 1 22 1 8100 350n
load netBundle @CurrentState4_out 4 CurrentState4_out[3] CurrentState4_out[2] CurrentState4_out[1] CurrentState4_out[0] -autobundled
netbloc @CurrentState4_out 1 23 1 8680 320n
load netBundle @DelayCounter0 21 DelayCounter0[20] DelayCounter0[19] DelayCounter0[18] DelayCounter0[17] DelayCounter0[16] DelayCounter0[15] DelayCounter0[14] DelayCounter0[13] DelayCounter0[12] DelayCounter0[11] DelayCounter0[10] DelayCounter0[9] DelayCounter0[8] DelayCounter0[7] DelayCounter0[6] DelayCounter0[5] DelayCounter0[4] DelayCounter0[3] DelayCounter0[2] DelayCounter0[1] DelayCounter0[0] -autobundled
netbloc @DelayCounter0 1 18 1 NJ 1010
load netBundle @DelayCounter_i_n_ 21 DelayCounter_i_n_0 DelayCounter_i_n_1 DelayCounter_i_n_2 DelayCounter_i_n_3 DelayCounter_i_n_4 DelayCounter_i_n_5 DelayCounter_i_n_6 DelayCounter_i_n_7 DelayCounter_i_n_8 DelayCounter_i_n_9 DelayCounter_i_n_10 DelayCounter_i_n_11 DelayCounter_i_n_12 DelayCounter_i_n_13 DelayCounter_i_n_14 DelayCounter_i_n_15 DelayCounter_i_n_16 DelayCounter_i_n_17 DelayCounter_i_n_18 DelayCounter_i_n_19 DelayCounter_i_n_20 -autobundled
netbloc @DelayCounter_i_n_ 1 19 1 6450 950n
load netBundle @DelayCounter__0 21 DelayCounter__0[20] DelayCounter__0[19] DelayCounter__0[18] DelayCounter__0[17] DelayCounter__0[16] DelayCounter__0[15] DelayCounter__0[14] DelayCounter__0[13] DelayCounter__0[12] DelayCounter__0[11] DelayCounter__0[10] DelayCounter__0[9] DelayCounter__0[8] DelayCounter__0[7] DelayCounter__0[6] DelayCounter__0[5] DelayCounter__0[4] DelayCounter__0[3] DelayCounter__0[2] DelayCounter__0[1] DelayCounter__0[0] -autobundled
netbloc @DelayCounter__0 1 20 1 7060 930n
load netBundle @DelayTarget_i_n_ 19 DelayTarget_i_n_0 DelayTarget_i_n_1 DelayTarget_i_n_2 DelayTarget_i_n_3 DelayTarget_i_n_4 DelayTarget_i_n_5 DelayTarget_i_n_6 DelayTarget_i_n_7 DelayTarget_i_n_8 DelayTarget_i_n_9 DelayTarget_i_n_10 DelayTarget_i_n_11 DelayTarget_i_n_12 DelayTarget_i_n_13 DelayTarget_i_n_14 DelayTarget_i_n_15 DelayTarget_i_n_16 DelayTarget_i_n_17 DelayTarget_i_n_18 -autobundled
netbloc @DelayTarget_i_n_ 1 17 1 5640J 610n
load netBundle @DelayTarget_i__0_n_ 18 DelayTarget_i__0_n_0 DelayTarget_i__0_n_1 DelayTarget_i__0_n_2 DelayTarget_i__0_n_3 DelayTarget_i__0_n_4 DelayTarget_i__0_n_5 DelayTarget_i__0_n_6 DelayTarget_i__0_n_7 DelayTarget_i__0_n_8 DelayTarget_i__0_n_9 DelayTarget_i__0_n_10 DelayTarget_i__0_n_11 DelayTarget_i__0_n_12 DelayTarget_i__0_n_13 DelayTarget_i__0_n_14 DelayTarget_i__0_n_15 DelayTarget_i__0_n_16 DelayTarget_i__0_n_17 -autobundled
netbloc @DelayTarget_i__0_n_ 1 17 1 5660 630n
load netBundle @DelayTarget_i__1_n_ 19 DelayTarget_i__1_n_0 DelayTarget_i__1_n_1 DelayTarget_i__1_n_2 DelayTarget_i__1_n_3 DelayTarget_i__1_n_4 DelayTarget_i__1_n_5 DelayTarget_i__1_n_6 DelayTarget_i__1_n_7 DelayTarget_i__1_n_8 DelayTarget_i__1_n_9 DelayTarget_i__1_n_10 DelayTarget_i__1_n_11 DelayTarget_i__1_n_12 DelayTarget_i__1_n_13 DelayTarget_i__1_n_14 DelayTarget_i__1_n_15 DelayTarget_i__1_n_16 DelayTarget_i__1_n_17 DelayTarget_i__1_n_18 -autobundled
netbloc @DelayTarget_i__1_n_ 1 18 1 6050 620n
load netBundle @DelayTarget__0 21 DelayTarget__0[20] DelayTarget__0[19] DelayTarget__0[18] DelayTarget__0[17] DelayTarget__0[16] DelayTarget__0[15] DelayTarget__0[14] DelayTarget__0[13] DelayTarget__0[12] DelayTarget__0[11] DelayTarget__0[10] DelayTarget__0[9] DelayTarget__0[8] DelayTarget__0[7] DelayTarget__0[6] DelayTarget__0[5] DelayTarget__0[4] DelayTarget__0[3] DelayTarget__0[2] DelayTarget__0[1] DelayTarget__0[0] -autobundled
netbloc @DelayTarget__0 1 19 1 6470 800n
load netBundle @InitializationStep__0 4 InitializationStep__0[3] InitializationStep__0[2] InitializationStep__0[1] InitializationStep__0[0] -autobundled
netbloc @InitializationStep__0 1 7 1 NJ 1270
load netBundle @InitializationStep0_out 4 InitializationStep0_out[3] InitializationStep0_out[2] InitializationStep0_out[1] InitializationStep0_out[0] -autobundled
netbloc @InitializationStep0_out 1 8 1 N 1260
load netBundle @NibbleRegister__0 4 NibbleRegister__0[3] NibbleRegister__0[2] NibbleRegister__0[1] NibbleRegister__0[0] -autobundled
netbloc @NibbleRegister__0 1 24 1 9020J 480n
load netBundle @NibbleRegister2_out 4 NibbleRegister2_out[3] NibbleRegister2_out[2] NibbleRegister2_out[1] NibbleRegister2_out[0] -autobundled
netbloc @NibbleRegister2_out 1 25 1 9410 570n
load netBundle @TransferPhase0_out 2 TransferPhase0_out[1] TransferPhase0_out[0] -autobundled
netbloc @TransferPhase0_out 1 12 1 3350 1250n
load netBundle @TransferPhase 2 TransferPhase[1] TransferPhase[0] -autobundled
netbloc @TransferPhase 1 11 13 2990 1340 NJ 1340 3930 860N 4390 1270 4910J 1260 NJ 1260 5680J 1290N 6070 1200N 6550 1090 6960J 1220 7550J 710N 8160 780 8580J
load netBundle @NibbleRegister 4 NibbleRegister[3] NibbleRegister[2] NibbleRegister[1] NibbleRegister[0] -autobundled
netbloc @NibbleRegister 1 26 1 9880 570n
load netBundle @InitializationStep 4 InitializationStep[3] InitializationStep[2] InitializationStep[1] InitializationStep[0] -autobundled
netbloc @InitializationStep 1 0 24 20 1160 NJ 1160 NJ 1160 NJ 1160 950 1220 NJ 1220 1580 1220 1960J 1200 2210J 1150 2530 390 NJ 390 3010 210 NJ 210 3930 400 NJ 400 NJ 400 5250 570 5700J 560 NJ 560 NJ 560 6980 860 7610 510 NJ 510 8620J
load netBundle @DelayTarget 21 DelayTarget[20] DelayTarget[19] DelayTarget[18] DelayTarget[17] DelayTarget[16] DelayTarget[15] DelayTarget[14] DelayTarget[13] DelayTarget[12] DelayTarget[11] DelayTarget[10] DelayTarget[9] DelayTarget[8] DelayTarget[7] DelayTarget[6] DelayTarget[5] DelayTarget[4] DelayTarget[3] DelayTarget[2] DelayTarget[1] DelayTarget[0] -autobundled
netbloc @DelayTarget 1 20 1 7160 1300n
load netBundle @DelayCounter 21 DelayCounter[20] DelayCounter[19] DelayCounter[18] DelayCounter[17] DelayCounter[16] DelayCounter[15] DelayCounter[14] DelayCounter[13] DelayCounter[12] DelayCounter[11] DelayCounter[10] DelayCounter[9] DelayCounter[8] DelayCounter[7] DelayCounter[6] DelayCounter[5] DelayCounter[4] DelayCounter[3] DelayCounter[2] DelayCounter[1] DelayCounter[0] -autobundled
netbloc @DelayCounter 1 17 5 5660 940 NJ 940 6430J 1050 NJ 1050 7590
load netBundle @CurrentState 4 CurrentState[3] CurrentState[2] CurrentState[1] CurrentState[0] -autobundled
netbloc @CurrentState 1 4 22 970 1360 NJ 1360 NJ 1360 1880 1320N 2210 1340 NJ 1340 NJ 1340 3030 1310N 3450 1140N 3850 1040 4490 690N 4850 720 NJ 720 NJ 720 6030 860N 6510 1000N 7020 570 NJ 570 8180 460N 8660 530 9060 640N 9490
load netBundle @CommandRegister 8 CommandRegister[7] CommandRegister[6] CommandRegister[5] CommandRegister[4] CommandRegister[3] CommandRegister[2] CommandRegister[1] CommandRegister[0] -autobundled
netbloc @CommandRegister 1 14 11 4470 490 NJ 490 NJ 490 NJ 490 NJ 490 NJ 490 NJ 490 NJ 490 NJ 490 8580J 430 9080J
load netBundle @I2CData,CommandRS 2 I2CData0 CommandRS -autobundled
netbloc @I2CData,CommandRS 1 14 13 4350 1330 4850J 1420 NJ 1420 NJ 1420 NJ 1420 NJ 1420 7140J 1360 NJ 1360 NJ 1360 NJ 1360 NJ 1360 9450J 1090 9880
levelinfo -pg 1 0 80 320 560 830 1090 1460 1740 2090 2300 2590 2870 3200 3620 4110 4680 5000 5500 5850 6290 6750 7330 7910 8440 8800 9290 9620 9990 10190
pagesize -pg 1 -db -bbox -sgen -190 0 10370 1750
show
fullfit
#
# initialize ictrl to current module TextDisplayInterface work:TextDisplayInterface:NOFILE
ictrl init topinfo |
