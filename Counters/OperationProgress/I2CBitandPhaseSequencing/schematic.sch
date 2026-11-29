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
module new I2CController work:I2CController:NOFILE -nosplit
load symbol RTL_MUX65 work MUX pin I0 input.left pin I1 input.left pin I2 input.left pin O output.right pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_MUX2 work MUX pin I0 input.left pin I1 input.left pin O output.right pin S input.bot fillcolor 1
load symbol RTL_MUX24 work MUX pin I0 input.left pin I1 input.left pin I2 input.left pin I3 input.left pin O output.right pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_MUX20 work MUX pin I0 input.left pin I1 input.left pin I2 input.left pin I3 input.left pin I4 input.left pin I5 input.left pin I6 input.left pin I7 input.left pin I8 input.left pin O output.right pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_REG_SYNC__BREG_2 work GEN pin C input.clk.left pin CE input.left pin D input.left pin Q output.right pin RST input.top fillcolor 1
load symbol RTL_INV work INV pin I0 input pin O output fillcolor 1
load symbol RTL_MUX57 work MUX pin I0 input.left pin I1 input.left pin O output.right pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_SUB work RTL(-) pin I1 input.left pinBus I0 input.left [2:0] pinBus O output.right [2:0] fillcolor 1
load symbol RTL_MUX26 work MUX pinBus I0 input.left [2:0] pinBus I1 input.left [2:0] pinBus I2 input.left [2:0] pinBus I3 input.left [2:0] pinBus I4 input.left [2:0] pinBus O output.right [2:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_ROM1 work GEN pin O output.right pinBus A input.left [2:0] fillcolor 1
load symbol RTL_ROM2 work GEN pin O output.right pinBus A input.left [3:0] fillcolor 1
load symbol RTL_ADD work RTL(+) pin I1 input.left pinBus I0 input.left [7:0] pinBus O output.right [7:0] fillcolor 1
load symbol RTL_OR work OR pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_EQ work RTL(=) pin O output.right pinBus I0 input.left [3:0] pinBus I1 input.left [3:0] fillcolor 1
load symbol RTL_EQ1 work RTL(=) pin O output.right pinBus I0 input.left [7:0] pinBus I1 input.left [7:0] fillcolor 1
load symbol RTL_MUX4 work MUX pin S input.bot pinBus I0 input.left [2:0] pinBus I1 input.left [2:0] pinBus O output.right [2:0] fillcolor 1
load symbol RTL_MUX3 work MUX pinBus I0 input.left [3:0] pinBus I1 input.left [3:0] pinBus I2 input.left [3:0] pinBus I3 input.left [3:0] pinBus I4 input.left [3:0] pinBus I5 input.left [3:0] pinBus I6 input.left [3:0] pinBus I7 input.left [3:0] pinBus I8 input.left [3:0] pinBus O output.right [3:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_REG_SYNC__BREG_1 work GEN pin C input.clk.left pin D input.left pin Q output.right pin RST input.top fillcolor 1
load symbol RTL_MUX19 work MUX pinBus I0 input.left [1:0] pinBus I1 input.left [1:0] pinBus I2 input.left [1:0] pinBus I3 input.left [1:0] pinBus O output.right [1:0] pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_MUX18 work MUX pinBus I0 input.left [1:0] pinBus I1 input.left [1:0] pinBus I2 input.left [1:0] pinBus I3 input.left [1:0] pinBus I4 input.left [1:0] pinBus I5 input.left [1:0] pinBus I6 input.left [1:0] pinBus I7 input.left [1:0] pinBus O output.right [1:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_MUX46 work MUX pin I0 input.left pin I1 input.left pin O output.right pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_MUX36 work MUX pin I0 input.left pin I1 input.left pin I2 input.left pin O output.right pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_REG_SYNC__BREG_6 work GEN pin C input.clk.left pin CE input.left pin D input.left pin Q output.right pin SET input.bot fillcolor 1
load symbol RTL_TRISTATE0 work BUFIF1 pin I input pin O output pin OE input.bot fillcolor 1
load symbol RTL_BSEL work GEN pin O output.right pinBus I input.left [7:0] pinBus S input.top [2:0] fillcolor 1
load symbol RTL_MUX21 work MUX pinBus I0 input.left [7:0] pinBus I1 input.left [7:0] pinBus O output.right [7:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_REG_SYNC__BREG_2 work[7:0]sswws GEN pin C input.clk.left pin CE input.left pinBus D input.left [7:0] pinBus Q output.right [7:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 8
load symbol RTL_REG_SYNC__BREG_2 work[1:0]sswws GEN pin C input.clk.left pin CE input.left pinBus D input.left [1:0] pinBus Q output.right [1:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 2
load symbol RTL_REG_SYNC__BREG_2 work[3:0]sswws GEN pin C input.clk.left pin CE input.left pinBus D input.left [3:0] pinBus Q output.right [3:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 4
load symbol RTL_REG_SYNC__BREG_2 work[2:0]sswws GEN pin C input.clk.left pin CE input.left pinBus D input.left [2:0] pinBus Q output.right [2:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 3
load symbol RTL_REG_SYNC__BREG_1 work[7:0]swws GEN pin C input.clk.left pinBus D input.left [7:0] pinBus Q output.right [7:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 8
load port AcknowledgeError output -pg 1 -lvl 28 -x 9020 -y 1860
load port Busy output -pg 1 -lvl 28 -x 9020 -y 2300
load port Done output -pg 1 -lvl 28 -x 9020 -y 2170
load port SCL output -pg 1 -lvl 28 -x 9020 -y 770
load port SDA inout -pg 1 -lvl 28 -x 9020 -y 910
load port Start input -pg 1 -lvl 0 -x 0 -y 2170
load port clk input -pg 1 -lvl 0 -x 0 -y 2200
load port reset input -pg 1 -lvl 0 -x 0 -y 1990
load portBus DataIn input [7:0] -attr @name DataIn[7:0] -pg 1 -lvl 0 -x 0 -y 2480
load portBus SlaveAddress input [6:0] -attr @name SlaveAddress[6:0] -pg 1 -lvl 0 -x 0 -y 2510
load inst AcknowledgeError_i RTL_MUX65 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0011 -pinAttr I2 @attr S=4'b0101 -pinBusAttr S @name S[3:0] -pg 1 -lvl 26 -x 8540 -y 1630
load inst AcknowledgeError_i__0 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 1780
load inst AcknowledgeError_i__1 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 24 -x 7810 -y 1750
load inst AcknowledgeError_i__2 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 25 -x 8170 -y 1760
load inst AcknowledgeError_i__3 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b0 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 1960
load inst AcknowledgeError_i__4 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 24 -x 7810 -y 1930
load inst AcknowledgeError_i__5 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 25 -x 8170 -y 1880
load inst AcknowledgeError_i__6 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 26 -x 8540 -y 1860
load inst AcknowledgeError_reg RTL_REG_SYNC__BREG_2 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 27 -x 8790 -y 1860
load inst AddressAcknowledged0_i RTL_INV work -attr @cell(#1c1f28) RTL_INV -pg 1 -lvl 20 -x 5990 -y 1660
load inst AddressAcknowledged_i RTL_MUX57 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0011 -pinBusAttr S @name S[3:0] -pg 1 -lvl 21 -x 6440 -y 1320
load inst AddressAcknowledged_i__0 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 19 -x 5650 -y 1510
load inst AddressAcknowledged_i__1 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 20 -x 5990 -y 1520
load inst AddressAcknowledged_i__2 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 21 -x 6440 -y 1540
load inst AddressAcknowledged_reg RTL_REG_SYNC__BREG_2 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 22 -x 6780 -y 1610
load inst BitCounter0_i RTL_SUB work -attr @cell(#1c1f28) RTL_SUB -pinBusAttr I0 @name I0[2:0] -pinBusAttr O @name O[2:0] -pg 1 -lvl 3 -x 640 -y 2060
load inst BitCounter_i RTL_MUX26 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[2:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr S=4'b0001 -pinBusAttr I2 @name I2[2:0] -pinBusAttr I2 @attr S=4'b0010 -pinBusAttr I3 @name I3[2:0] -pinBusAttr I3 @attr S=4'b0011 -pinBusAttr I4 @name I4[2:0] -pinBusAttr I4 @attr S=4'b0100 -pinBusAttr O @name O[2:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 4 -x 990 -y 2030
load inst BitCounter_i__0 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 2 -x 320 -y 1710
load inst BitCounter_i__1 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 3 -x 640 -y 1660
load inst BitCounter_i__2 RTL_ROM1 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[2:0] -pg 1 -lvl 1 -x 60 -y 1920
load inst BitCounter_i__3 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 2 -x 320 -y 1890
load inst BitCounter_i__4 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 3 -x 640 -y 1780
load inst BitCounter_i__5 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 2 -x 320 -y 2070
load inst BitCounter_i__6 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 3 -x 640 -y 1900
load inst BitCounter_i__7 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 4 -x 990 -y 1780
load inst Busy_i RTL_MUX65 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0111 -pinAttr I2 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 26 -x 8540 -y 2080
load inst Busy_i__0 RTL_ROM2 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 26 -x 8540 -y 2300
load inst Busy_reg RTL_REG_SYNC__BREG_2 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 27 -x 8790 -y 2300
load inst ClockCounter0_i RTL_ADD work -attr @cell(#1c1f28) RTL_ADD -pinBusAttr I0 @name I0[7:0] -pinBusAttr O @name O[7:0] -pg 1 -lvl 14 -x 4010 -y 2120
load inst ClockCounter1_i RTL_OR work -attr @cell(#1c1f28) RTL_OR -pg 1 -lvl 12 -x 3470 -y 2090
load inst ClockCounter2_i RTL_EQ work -attr @cell(#1c1f28) RTL_EQ -pinBusAttr I0 @name I0[3:0] -pinBusAttr I1 @name I1[3:0] -pg 1 -lvl 11 -x 3240 -y 2080
load inst ClockCounter2_i__0 RTL_EQ work -attr @cell(#1c1f28) RTL_EQ -pinBusAttr I0 @name I0[3:0] -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr V=B\"0111\" -pg 1 -lvl 11 -x 3240 -y 1980
load inst ClockCounter_i RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 13 -x 3750 -y 2110
load inst ClockCounter_i__0 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 14 -x 4010 -y 2220
load inst ClockEnable_i RTL_EQ1 work -attr @cell(#1c1f28) RTL_EQ -pinBusAttr I0 @name I0[7:0] -pinBusAttr I1 @name I1[7:0] -pinBusAttr I1 @attr V=B\"11111001\" -pg 1 -lvl 16 -x 4670 -y 2140
load inst CurrentState_i RTL_MUX4 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[2:0] -pinBusAttr I0 @attr V=B\"100\",\ S=1'b1 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr V=B\"110\",\ S=default -pinBusAttr O @name O[2:0] -pg 1 -lvl 8 -x 2160 -y 2290
load inst CurrentState_i__0 RTL_MUX3 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[3:0] -pinBusAttr I0 @attr V=B\"0001\",\ S=4'b0000 -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr V=B\"0010\",\ S=4'b0001 -pinBusAttr I2 @name I2[3:0] -pinBusAttr I2 @attr V=B\"0011\",\ S=4'b0010 -pinBusAttr I3 @name I3[3:0] -pinBusAttr I3 @attr S=4'b0011 -pinBusAttr I4 @name I4[3:0] -pinBusAttr I4 @attr V=B\"0101\",\ S=4'b0100 -pinBusAttr I5 @name I5[3:0] -pinBusAttr I5 @attr V=B\"0110\",\ S=4'b0101 -pinBusAttr I6 @name I6[3:0] -pinBusAttr I6 @attr V=B\"0111\",\ S=4'b0110 -pinBusAttr I7 @name I7[3:0] -pinBusAttr I7 @attr S=4'b0111 -pinBusAttr I8 @name I8[3:0] -pinBusAttr I8 @attr S=default -pinBusAttr O @name O[3:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 9 -x 2660 -y 1810
load inst CurrentState_i__1 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 7 -x 1770 -y 1350
load inst CurrentState_i__10 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 8 -x 2160 -y 1850
load inst CurrentState_i__11 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 7 -x 1770 -y 2110
load inst CurrentState_i__12 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 8 -x 2160 -y 2030
load inst CurrentState_i__13 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 7 -x 1770 -y 2360
load inst CurrentState_i__14 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 8 -x 2160 -y 2150
load inst CurrentState_i__15 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 9 -x 2660 -y 2120
load inst CurrentState_i__2 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 8 -x 2160 -y 1430
load inst CurrentState_i__3 RTL_ROM1 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[2:0] -pg 1 -lvl 6 -x 1480 -y 1670
load inst CurrentState_i__4 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 7 -x 1770 -y 1510
load inst CurrentState_i__5 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 8 -x 2160 -y 1570
load inst CurrentState_i__6 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 7 -x 1770 -y 1720
load inst CurrentState_i__7 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 8 -x 2160 -y 1730
load inst CurrentState_i__8 RTL_ROM1 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[2:0] -pg 1 -lvl 6 -x 1480 -y 1910
load inst CurrentState_i__9 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 7 -x 1770 -y 1880
load inst DataAcknowledged_i RTL_MUX57 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0101 -pinBusAttr S @name S[3:0] -pg 1 -lvl 21 -x 6440 -y 2040
load inst DataAcknowledged_i__0 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 19 -x 5650 -y 1840
load inst DataAcknowledged_i__1 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 20 -x 5990 -y 1850
load inst DataAcknowledged_i__2 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 21 -x 6440 -y 1850
load inst DataAcknowledged_reg RTL_REG_SYNC__BREG_2 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 22 -x 6780 -y 2020
load inst DataRegister_i RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 19 -x 5650 -y 2100
load inst Done_i RTL_ROM2 work -attr @cell(#1c1f28) RTL_ROM -pinBusAttr A @name A[3:0] -pg 1 -lvl 26 -x 8540 -y 2210
load inst Done_reg RTL_REG_SYNC__BREG_1 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 27 -x 8790 -y 2170
load inst PhaseCounter_i RTL_MUX19 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[1:0] -pinBusAttr I0 @attr V=B\"01\",\ S=2'b00 -pinBusAttr I1 @name I1[1:0] -pinBusAttr I1 @attr V=B\"10\",\ S=2'b01 -pinBusAttr I2 @name I2[1:0] -pinBusAttr I2 @attr S=2'b10 -pinBusAttr I3 @name I3[1:0] -pinBusAttr I3 @attr S=2'b11 -pinBusAttr O @name O[1:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 16 -x 4670 -y 1850
load inst PhaseCounter_i__0 RTL_MUX18 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[1:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[1:0] -pinBusAttr I1 @attr S=4'b0001 -pinBusAttr I2 @name I2[1:0] -pinBusAttr I2 @attr S=4'b0010 -pinBusAttr I3 @name I3[1:0] -pinBusAttr I3 @attr S=4'b0011 -pinBusAttr I4 @name I4[1:0] -pinBusAttr I4 @attr S=4'b0100 -pinBusAttr I5 @name I5[1:0] -pinBusAttr I5 @attr S=4'b0101 -pinBusAttr I6 @name I6[1:0] -pinBusAttr I6 @attr S=4'b0110 -pinBusAttr I7 @name I7[1:0] -pinBusAttr I7 @attr S=default -pinBusAttr O @name O[1:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 17 -x 5000 -y 1780
load inst PhaseCounter_i__1 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 17 -x 5000 -y 2080
load inst SCL0_i RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 26 -x 8540 -y 810
load inst SCLRelease_i RTL_MUX46 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b10 -pinBusAttr S @name S[1:0] -pg 1 -lvl 23 -x 7260 -y 1620
load inst SCLRelease_i__0 RTL_MUX36 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 23 -x 7260 -y 80
load inst SCLRelease_i__1 RTL_MUX46 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinBusAttr S @name S[1:0] -pg 1 -lvl 23 -x 7260 -y 210
load inst SCLRelease_i__2 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 24 -x 7810 -y 510
load inst SCLRelease_i__3 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 22 -x 6780 -y 280
load inst SCLRelease_i__4 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 330
load inst SCLRelease_i__5 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 22 -x 6780 -y 440
load inst SCLRelease_i__6 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 450
load inst SCLRelease_i__7 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 22 -x 6780 -y 600
load inst SCLRelease_i__8 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 570
load inst SCLRelease_i__9 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 24 -x 7810 -y 770
load inst SCLRelease_reg RTL_REG_SYNC__BREG_6 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 25 -x 8170 -y 870
load inst SCL__0 RTL_TRISTATE0 work -attr @cell(#1c1f28) RTL_TRISTATE -pg 1 -lvl 27 -x 8790 -y 770
load inst SDA0 RTL_TRISTATE0 work -attr @cell(#1c1f28) RTL_TRISTATE -pg 1 -lvl 27 -x 8790 -y 910
load inst SDA1_i RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 26 -x 8540 -y 950
load inst SDARelease0_i RTL_BSEL work -attr @cell(#1c1f28) RTL_BSEL -pinBusAttr I @name I[7:0] -pinBusAttr S @name S[2:0] -pg 1 -lvl 23 -x 7260 -y 1490
load inst SDARelease_i RTL_MUX46 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinBusAttr S @name S[1:0] -pg 1 -lvl 23 -x 7260 -y 1330
load inst SDARelease_i__0 RTL_MUX46 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b10 -pinBusAttr S @name S[1:0] -pg 1 -lvl 23 -x 7260 -y 710
load inst SDARelease_i__1 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 24 -x 7810 -y 1030
load inst SDARelease_i__10 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 24 -x 7810 -y 1290
load inst SDARelease_i__2 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 22 -x 6780 -y 760
load inst SDARelease_i__3 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 830
load inst SDARelease_i__4 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 22 -x 6780 -y 920
load inst SDARelease_i__5 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 950
load inst SDARelease_i__6 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 22 -x 6780 -y 1080
load inst SDARelease_i__7 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 1070
load inst SDARelease_i__8 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 22 -x 6780 -y 1240
load inst SDARelease_i__9 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 23 -x 7260 -y 1190
load inst SDARelease_reg RTL_REG_SYNC__BREG_6 work -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 25 -x 8170 -y 1010
load inst ShiftRegister_i RTL_MUX21 work -attr @cell(#1c1f28) RTL_MUX -pinBusAttr I0 @name I0[7:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[7:0] -pinBusAttr I1 @attr S=4'b0011 -pinBusAttr O @name O[7:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 21 -x 6440 -y 2210
load inst ShiftRegister_i__0 RTL_MUX24 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=2'b00 -pinAttr I1 @attr S=2'b01 -pinAttr I2 @attr S=2'b10 -pinAttr I3 @attr S=2'b11 -pinBusAttr S @name S[1:0] -pg 1 -lvl 19 -x 5650 -y 2380
load inst ShiftRegister_i__1 RTL_MUX2 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 20 -x 5990 -y 2390
load inst ShiftRegister_i__2 RTL_MUX20 work -attr @cell(#1c1f28) RTL_MUX -pinAttr I0 @attr S=4'b0000 -pinAttr I1 @attr S=4'b0001 -pinAttr I2 @attr S=4'b0010 -pinAttr I3 @attr S=4'b0011 -pinAttr I4 @attr S=4'b0100 -pinAttr I5 @attr S=4'b0101 -pinAttr I6 @attr S=4'b0110 -pinAttr I7 @attr S=4'b0111 -pinAttr I8 @attr S=default -pinBusAttr S @name S[3:0] -pg 1 -lvl 21 -x 6440 -y 2450
load inst ShiftRegister_reg[7:0] RTL_REG_SYNC__BREG_2 work[7:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 22 -x 6780 -y 2190
load inst PhaseCounter_reg[1:0] RTL_REG_SYNC__BREG_2 work[1:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 18 -x 5250 -y 2020
load inst DataRegister_reg[7:0] RTL_REG_SYNC__BREG_2 work[7:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 20 -x 5990 -y 2160
load inst CurrentState_reg[3:0] RTL_REG_SYNC__BREG_2 work[3:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 10 -x 2870 -y 2120
load inst BitCounter_reg[2:0] RTL_REG_SYNC__BREG_2 work[2:0]sswws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 5 -x 1240 -y 2080
load inst ClockCounter_reg[7:0] RTL_REG_SYNC__BREG_1 work[7:0]swws -attr @cell(#1c1f28) RTL_REG_SYNC -pg 1 -lvl 15 -x 4260 -y 2130
load net <const0> -ground -pin AcknowledgeError_i I0 -pin AcknowledgeError_i__0 I0 -pin AcknowledgeError_i__1 I0 -pin AcknowledgeError_i__1 I1 -pin AcknowledgeError_i__1 I2 -pin AcknowledgeError_i__2 I1 -pin AcknowledgeError_i__3 I1 -pin AcknowledgeError_i__4 I0 -pin AcknowledgeError_i__4 I1 -pin AcknowledgeError_i__4 I2 -pin AcknowledgeError_i__5 I1 -pin AcknowledgeError_i__6 I1 -pin AcknowledgeError_i__6 I2 -pin AcknowledgeError_i__6 I4 -pin AcknowledgeError_i__6 I6 -pin AcknowledgeError_i__6 I7 -pin AcknowledgeError_i__6 I8 -pin AddressAcknowledged_i I0 -pin AddressAcknowledged_i__0 I0 -pin AddressAcknowledged_i__0 I1 -pin AddressAcknowledged_i__0 I3 -pin AddressAcknowledged_i__1 I1 -pin AddressAcknowledged_i__2 I1 -pin AddressAcknowledged_i__2 I2 -pin AddressAcknowledged_i__2 I4 -pin AddressAcknowledged_i__2 I5 -pin AddressAcknowledged_i__2 I6 -pin AddressAcknowledged_i__2 I7 -pin AddressAcknowledged_i__2 I8 -pin BitCounter_i__0 I0 -pin BitCounter_i__0 I1 -pin BitCounter_i__0 I2 -pin BitCounter_i__1 I1 -pin BitCounter_i__3 I0 -pin BitCounter_i__3 I1 -pin BitCounter_i__3 I2 -pin BitCounter_i__4 I1 -pin BitCounter_i__5 I0 -pin BitCounter_i__5 I1 -pin BitCounter_i__5 I2 -pin BitCounter_i__6 I1 -pin BitCounter_i__7 I5 -pin BitCounter_i__7 I6 -pin BitCounter_i__7 I7 -pin BitCounter_i__7 I8 -pin Busy_i I1 -pin Busy_i I2 -pin ClockCounter2_i I1[3] -pin ClockCounter2_i I1[2] -pin ClockCounter2_i I1[1] -pin ClockCounter2_i I1[0] -pin ClockCounter2_i__0 I1[3] -pin ClockEnable_i I1[2] -pin ClockEnable_i I1[1] -pin CurrentState_i I0[1] -pin CurrentState_i I0[0] -pin CurrentState_i I1[0] -pin CurrentState_i__0 I0[3] -pin CurrentState_i__0 I0[2] -pin CurrentState_i__0 I0[1] -pin CurrentState_i__0 I1[3] -pin CurrentState_i__0 I1[2] -pin CurrentState_i__0 I1[0] -pin CurrentState_i__0 I2[3] -pin CurrentState_i__0 I2[2] -pin CurrentState_i__0 I3[3] -pin CurrentState_i__0 I4[3] -pin CurrentState_i__0 I4[1] -pin CurrentState_i__0 I5[3] -pin CurrentState_i__0 I5[0] -pin CurrentState_i__0 I6[3] -pin CurrentState_i__0 I7[3] -pin CurrentState_i__0 I7[2] -pin CurrentState_i__0 I7[1] -pin CurrentState_i__0 I7[0] -pin CurrentState_i__0 I8[3] -pin CurrentState_i__0 I8[2] -pin CurrentState_i__0 I8[1] -pin CurrentState_i__0 I8[0] -pin CurrentState_i__1 I0 -pin CurrentState_i__1 I1 -pin CurrentState_i__1 I2 -pin CurrentState_i__10 I1 -pin CurrentState_i__11 I0 -pin CurrentState_i__11 I1 -pin CurrentState_i__11 I2 -pin CurrentState_i__12 I1 -pin CurrentState_i__13 I0 -pin CurrentState_i__13 I1 -pin CurrentState_i__13 I2 -pin CurrentState_i__14 I1 -pin CurrentState_i__2 I1 -pin CurrentState_i__4 I0 -pin CurrentState_i__4 I1 -pin CurrentState_i__4 I2 -pin CurrentState_i__5 I1 -pin CurrentState_i__6 I0 -pin CurrentState_i__6 I1 -pin CurrentState_i__6 I2 -pin CurrentState_i__7 I1 -pin CurrentState_i__9 I0 -pin CurrentState_i__9 I1 -pin CurrentState_i__9 I2 -pin DataAcknowledged_i I0 -pin DataAcknowledged_i__0 I0 -pin DataAcknowledged_i__0 I1 -pin DataAcknowledged_i__0 I3 -pin DataAcknowledged_i__1 I1 -pin DataAcknowledged_i__2 I1 -pin DataAcknowledged_i__2 I2 -pin DataAcknowledged_i__2 I3 -pin DataAcknowledged_i__2 I4 -pin DataAcknowledged_i__2 I6 -pin DataAcknowledged_i__2 I7 -pin DataAcknowledged_i__2 I8 -pin DataRegister_i I1 -pin DataRegister_i I2 -pin DataRegister_i I3 -pin DataRegister_i I4 -pin DataRegister_i I5 -pin DataRegister_i I6 -pin DataRegister_i I7 -pin DataRegister_i I8 -pin PhaseCounter_i I0[1] -pin PhaseCounter_i I1[0] -pin PhaseCounter_i I3[1] -pin PhaseCounter_i I3[0] -pin PhaseCounter_i__0 I0[1] -pin PhaseCounter_i__0 I0[0] -pin PhaseCounter_i__0 I7[1] -pin PhaseCounter_i__0 I7[0] -pin PhaseCounter_i__1 I7 -pin SCL0_i I0 -pin SCLRelease_i I1 -pin SCLRelease_i__0 I0 -pin SCLRelease_i__0 I2 -pin SCLRelease_i__1 I0 -pin SCLRelease_i__3 I1 -pin SCLRelease_i__3 I3 -pin SCLRelease_i__4 I1 -pin SCLRelease_i__5 I2 -pin SCLRelease_i__6 I1 -pin SCLRelease_i__7 I2 -pin SCLRelease_i__7 I3 -pin SCLRelease_i__8 I1 -pin SCL__0 I -pin SDA0 I -pin SDA1_i I0 -pin SDARelease_i I1 -pin SDARelease_i__0 I0 -pin SDARelease_i__2 I2 -pin SDARelease_i__2 I3 -pin SDARelease_i__3 I1 -pin SDARelease_i__4 I1 -pin SDARelease_i__4 I2 -pin SDARelease_i__4 I3 -pin SDARelease_i__5 I1 -pin SDARelease_i__6 I1 -pin SDARelease_i__6 I2 -pin SDARelease_i__6 I3 -pin SDARelease_i__7 I1 -pin SDARelease_i__8 I1 -pin SDARelease_i__8 I3 -pin SDARelease_i__9 I1 -pin ShiftRegister_i I0[0] -pin ShiftRegister_i__0 I0 -pin ShiftRegister_i__0 I1 -pin ShiftRegister_i__0 I2 -pin ShiftRegister_i__1 I1 -pin ShiftRegister_i__2 I1 -pin ShiftRegister_i__2 I2 -pin ShiftRegister_i__2 I4 -pin ShiftRegister_i__2 I5 -pin ShiftRegister_i__2 I6 -pin ShiftRegister_i__2 I7 -pin ShiftRegister_i__2 I8
load net <const1> -power -pin AcknowledgeError_i__0 I1 -pin AcknowledgeError_i__3 I0 -pin AddressAcknowledged_i__0 I2 -pin BitCounter0_i I1 -pin BitCounter_i__0 I3 -pin ClockCounter0_i I1 -pin ClockCounter2_i__0 I1[2] -pin ClockCounter2_i__0 I1[1] -pin ClockCounter2_i__0 I1[0] -pin ClockCounter_i I0 -pin ClockCounter_i__0 I0 -pin ClockEnable_i I1[7] -pin ClockEnable_i I1[6] -pin ClockEnable_i I1[5] -pin ClockEnable_i I1[4] -pin ClockEnable_i I1[3] -pin ClockEnable_i I1[0] -pin CurrentState_i I0[2] -pin CurrentState_i I1[2] -pin CurrentState_i I1[1] -pin CurrentState_i__0 I0[0] -pin CurrentState_i__0 I1[1] -pin CurrentState_i__0 I2[1] -pin CurrentState_i__0 I2[0] -pin CurrentState_i__0 I4[2] -pin CurrentState_i__0 I4[0] -pin CurrentState_i__0 I5[2] -pin CurrentState_i__0 I5[1] -pin CurrentState_i__0 I6[2] -pin CurrentState_i__0 I6[1] -pin CurrentState_i__0 I6[0] -pin CurrentState_i__1 I3 -pin CurrentState_i__11 I3 -pin CurrentState_i__13 I3 -pin CurrentState_i__15 I7 -pin CurrentState_i__15 I8 -pin CurrentState_i__6 I3 -pin DataAcknowledged_i__0 I2 -pin PhaseCounter_i I0[0] -pin PhaseCounter_i I1[1] -pin PhaseCounter_i I2[1] -pin PhaseCounter_i I2[0] -pin PhaseCounter_i__1 I0 -pin PhaseCounter_i__1 I8 -pin SCL0_i I1 -pin SCLRelease_i I0 -pin SCLRelease_i__0 I1 -pin SCLRelease_i__1 I1 -pin SCLRelease_i__2 I0 -pin SCLRelease_i__2 I7 -pin SCLRelease_i__2 I8 -pin SCLRelease_i__3 I0 -pin SCLRelease_i__3 I2 -pin SCLRelease_i__5 I0 -pin SCLRelease_i__5 I1 -pin SCLRelease_i__5 I3 -pin SCLRelease_i__7 I0 -pin SCLRelease_i__7 I1 -pin SCLRelease_i__9 I0 -pin SCLRelease_i__9 I7 -pin SCLRelease_i__9 I8 -pin SDA1_i I1 -pin SDARelease_i I0 -pin SDARelease_i__0 I1 -pin SDARelease_i__1 I0 -pin SDARelease_i__1 I7 -pin SDARelease_i__1 I8 -pin SDARelease_i__10 I0 -pin SDARelease_i__10 I7 -pin SDARelease_i__10 I8 -pin SDARelease_i__2 I0 -pin SDARelease_i__2 I1 -pin SDARelease_i__4 I0 -pin SDARelease_i__6 I0 -pin SDARelease_i__8 I0 -pin SDARelease_i__8 I2
load net AcknowledgeError -port AcknowledgeError -pin AcknowledgeError_reg Q
netloc AcknowledgeError 1 27 1 NJ 1860
load net AcknowledgeError_i__0_n_0 -pin AcknowledgeError_i__0 O -pin AcknowledgeError_i__1 I3
netloc AcknowledgeError_i__0_n_0 1 23 1 N 1780
load net AcknowledgeError_i__1_n_0 -pin AcknowledgeError_i__1 O -pin AcknowledgeError_i__2 I0
netloc AcknowledgeError_i__1_n_0 1 24 1 N 1750
load net AcknowledgeError_i__2_n_0 -pin AcknowledgeError_i__2 O -pin AcknowledgeError_i__6 I3
netloc AcknowledgeError_i__2_n_0 1 25 1 8330 1760n
load net AcknowledgeError_i__3_n_0 -pin AcknowledgeError_i__3 O -pin AcknowledgeError_i__4 I3
netloc AcknowledgeError_i__3_n_0 1 23 1 N 1960
load net AcknowledgeError_i__4_n_0 -pin AcknowledgeError_i__4 O -pin AcknowledgeError_i__5 I0
netloc AcknowledgeError_i__4_n_0 1 24 1 7930 1870n
load net AcknowledgeError_i__5_n_0 -pin AcknowledgeError_i__5 O -pin AcknowledgeError_i__6 I5
netloc AcknowledgeError_i__5_n_0 1 25 1 N 1880
load net AcknowledgeError_i__6_n_0 -pin AcknowledgeError_i__6 O -pin AcknowledgeError_reg CE
netloc AcknowledgeError_i__6_n_0 1 26 1 N 1860
load net AcknowledgeError_i_n_0 -pin AcknowledgeError_i O -pin AcknowledgeError_reg D
netloc AcknowledgeError_i_n_0 1 26 1 8740 1630n
load net AddressAcknowledged -pin AcknowledgeError_i__0 S -pin AddressAcknowledged_reg Q -pin BitCounter_i I3[2] -pin BitCounter_i I3[1] -pin BitCounter_i I3[0] -pin BitCounter_i__5 I3 -pin CurrentState_i S -pin ShiftRegister_i__0 I3
netloc AddressAcknowledged 1 1 22 200 2220 NJ 2220 800 2240 NJ 2240 NJ 2240 NJ 2240 1950J 2350N 2280 2400 NJ 2400 NJ 2400 NJ 2400 NJ 2400 NJ 2400 NJ 2400 NJ 2400 NJ 2400 NJ 2400 5520 2300 NJ 2300 NJ 2300 NJ 2300 7020
load net AddressAcknowledged0 -pin AddressAcknowledged0_i O -pin AddressAcknowledged_i I1 -pin DataAcknowledged_i I1
netloc AddressAcknowledged0 1 20 1 6190 1330n
load net AddressAcknowledged__0 -pin AddressAcknowledged_i O -pin AddressAcknowledged_reg D
netloc AddressAcknowledged__0 1 21 1 6620 1320n
load net AddressAcknowledged_i__0_n_0 -pin AddressAcknowledged_i__0 O -pin AddressAcknowledged_i__1 I0
netloc AddressAcknowledged_i__0_n_0 1 19 1 N 1510
load net AddressAcknowledged_i__1_n_0 -pin AddressAcknowledged_i__1 O -pin AddressAcknowledged_i__2 I3
netloc AddressAcknowledged_i__1_n_0 1 20 1 N 1520
load net AddressAcknowledged_i__2_n_0 -pin AddressAcknowledged_i__2 O -pin AddressAcknowledged_reg CE
netloc AddressAcknowledged_i__2_n_0 1 21 1 6580 1540n
load net BitCounter0[0] -attr @rip(#1c1f28) O[0] -pin BitCounter0_i O[0] -pin BitCounter_i I2[0] -pin BitCounter_i I4[0]
load net BitCounter0[1] -attr @rip(#1c1f28) O[1] -pin BitCounter0_i O[1] -pin BitCounter_i I2[1] -pin BitCounter_i I4[1]
load net BitCounter0[2] -attr @rip(#1c1f28) O[2] -pin BitCounter0_i O[2] -pin BitCounter_i I2[2] -pin BitCounter_i I4[2]
load net BitCounter0_out -pin BitCounter_i__7 O -pin BitCounter_reg[2:0] CE
netloc BitCounter0_out 1 4 1 1170 1780n
load net BitCounter[0] -attr @rip(#1c1f28) 0 -pin BitCounter0_i I0[0] -pin BitCounter_i__2 A[0] -pin BitCounter_reg[2:0] Q[0] -pin CurrentState_i__3 A[0] -pin CurrentState_i__8 A[0] -pin SDARelease0_i S[0]
load net BitCounter[1] -attr @rip(#1c1f28) 1 -pin BitCounter0_i I0[1] -pin BitCounter_i__2 A[1] -pin BitCounter_reg[2:0] Q[1] -pin CurrentState_i__3 A[1] -pin CurrentState_i__8 A[1] -pin SDARelease0_i S[1]
load net BitCounter[2] -attr @rip(#1c1f28) 2 -pin BitCounter0_i I0[2] -pin BitCounter_i__2 A[2] -pin BitCounter_reg[2:0] Q[2] -pin CurrentState_i__3 A[2] -pin CurrentState_i__8 A[2] -pin SDARelease0_i S[2]
load net BitCounter__0[0] -attr @rip(#1c1f28) O[0] -pin BitCounter_i O[0] -pin BitCounter_reg[2:0] D[0]
load net BitCounter__0[1] -attr @rip(#1c1f28) O[1] -pin BitCounter_i O[1] -pin BitCounter_reg[2:0] D[1]
load net BitCounter__0[2] -attr @rip(#1c1f28) O[2] -pin BitCounter_i O[2] -pin BitCounter_reg[2:0] D[2]
load net BitCounter_i__0_n_0 -pin BitCounter_i__0 O -pin BitCounter_i__1 I0
netloc BitCounter_i__0_n_0 1 2 1 480 1650n
load net BitCounter_i__1_n_0 -pin BitCounter_i__1 O -pin BitCounter_i__7 I1
netloc BitCounter_i__1_n_0 1 3 1 860 1660n
load net BitCounter_i__2_n_0 -pin BitCounter_i__2 O -pin BitCounter_i__3 I3
netloc BitCounter_i__2_n_0 1 1 1 NJ 1920
load net BitCounter_i__3_n_0 -pin BitCounter_i__3 O -pin BitCounter_i__4 I0
netloc BitCounter_i__3_n_0 1 2 1 480 1770n
load net BitCounter_i__4_n_0 -pin BitCounter_i__4 O -pin BitCounter_i__7 I2 -pin BitCounter_i__7 I4
netloc BitCounter_i__4_n_0 1 3 1 800 1740n
load net BitCounter_i__5_n_0 -pin BitCounter_i__5 O -pin BitCounter_i__6 I0
netloc BitCounter_i__5_n_0 1 2 1 500 1890n
load net BitCounter_i__6_n_0 -pin BitCounter_i__6 O -pin BitCounter_i__7 I3
netloc BitCounter_i__6_n_0 1 3 1 780 1760n
load net Busy -port Busy -pin Busy_reg Q
netloc Busy 1 27 1 NJ 2300
load net Busy_i__0_n_0 -pin Busy_i__0 O -pin Busy_reg CE
netloc Busy_i__0_n_0 1 26 1 NJ 2300
load net Busy_i_n_0 -pin Busy_i O -pin Busy_reg D
netloc Busy_i_n_0 1 26 1 8660 2080n
load net ClockCounter0[0] -attr @rip(#1c1f28) O[0] -pin ClockCounter0_i O[0] -pin ClockCounter_reg[7:0] D[0]
load net ClockCounter0[1] -attr @rip(#1c1f28) O[1] -pin ClockCounter0_i O[1] -pin ClockCounter_reg[7:0] D[1]
load net ClockCounter0[2] -attr @rip(#1c1f28) O[2] -pin ClockCounter0_i O[2] -pin ClockCounter_reg[7:0] D[2]
load net ClockCounter0[3] -attr @rip(#1c1f28) O[3] -pin ClockCounter0_i O[3] -pin ClockCounter_reg[7:0] D[3]
load net ClockCounter0[4] -attr @rip(#1c1f28) O[4] -pin ClockCounter0_i O[4] -pin ClockCounter_reg[7:0] D[4]
load net ClockCounter0[5] -attr @rip(#1c1f28) O[5] -pin ClockCounter0_i O[5] -pin ClockCounter_reg[7:0] D[5]
load net ClockCounter0[6] -attr @rip(#1c1f28) O[6] -pin ClockCounter0_i O[6] -pin ClockCounter_reg[7:0] D[6]
load net ClockCounter0[7] -attr @rip(#1c1f28) O[7] -pin ClockCounter0_i O[7] -pin ClockCounter_reg[7:0] D[7]
load net ClockCounter1 -pin ClockCounter1_i O -pin ClockCounter_i S
netloc ClockCounter1 1 12 1 3610 2090n
load net ClockCounter2 -pin ClockCounter1_i I0 -pin ClockCounter2_i O
netloc ClockCounter2 1 11 1 NJ 2080
load net ClockCounter2_i__0_n_0 -pin ClockCounter1_i I1 -pin ClockCounter2_i__0 O
netloc ClockCounter2_i__0_n_0 1 11 1 3420 1980n
load net ClockCounter[0] -attr @rip(#1c1f28) 0 -pin ClockCounter0_i I0[0] -pin ClockCounter_reg[7:0] Q[0] -pin ClockEnable_i I0[0]
load net ClockCounter[1] -attr @rip(#1c1f28) 1 -pin ClockCounter0_i I0[1] -pin ClockCounter_reg[7:0] Q[1] -pin ClockEnable_i I0[1]
load net ClockCounter[2] -attr @rip(#1c1f28) 2 -pin ClockCounter0_i I0[2] -pin ClockCounter_reg[7:0] Q[2] -pin ClockEnable_i I0[2]
load net ClockCounter[3] -attr @rip(#1c1f28) 3 -pin ClockCounter0_i I0[3] -pin ClockCounter_reg[7:0] Q[3] -pin ClockEnable_i I0[3]
load net ClockCounter[4] -attr @rip(#1c1f28) 4 -pin ClockCounter0_i I0[4] -pin ClockCounter_reg[7:0] Q[4] -pin ClockEnable_i I0[4]
load net ClockCounter[5] -attr @rip(#1c1f28) 5 -pin ClockCounter0_i I0[5] -pin ClockCounter_reg[7:0] Q[5] -pin ClockEnable_i I0[5]
load net ClockCounter[6] -attr @rip(#1c1f28) 6 -pin ClockCounter0_i I0[6] -pin ClockCounter_reg[7:0] Q[6] -pin ClockEnable_i I0[6]
load net ClockCounter[7] -attr @rip(#1c1f28) 7 -pin ClockCounter0_i I0[7] -pin ClockCounter_reg[7:0] Q[7] -pin ClockEnable_i I0[7]
load net ClockCounter__0 -pin ClockCounter_i__0 O -pin ClockCounter_reg[7:0] RST
netloc ClockCounter__0 1 14 1 4170 2070n
load net ClockCounter_i_n_0 -pin ClockCounter_i O -pin ClockCounter_i__0 I1
netloc ClockCounter_i_n_0 1 13 1 3870 2110n
load net ClockEnable -pin AcknowledgeError_i I1 -pin AcknowledgeError_i I2 -pin AcknowledgeError_i__2 S -pin AcknowledgeError_i__5 S -pin AddressAcknowledged_i__1 S -pin BitCounter_i I1[2] -pin BitCounter_i I1[1] -pin BitCounter_i I1[0] -pin BitCounter_i__1 S -pin BitCounter_i__4 S -pin BitCounter_i__6 S -pin ClockCounter_i I1 -pin ClockEnable_i O -pin CurrentState_i__10 S -pin CurrentState_i__12 S -pin CurrentState_i__14 S -pin CurrentState_i__2 S -pin CurrentState_i__5 S -pin CurrentState_i__7 S -pin DataAcknowledged_i__1 S -pin PhaseCounter_i__1 I1 -pin PhaseCounter_i__1 I2 -pin PhaseCounter_i__1 I3 -pin PhaseCounter_i__1 I4 -pin PhaseCounter_i__1 I5 -pin PhaseCounter_i__1 I6 -pin SCLRelease_i__4 S -pin SCLRelease_i__6 S -pin SCLRelease_i__8 S -pin SDARelease_i__1 I3 -pin SDARelease_i__1 I5 -pin SDARelease_i__3 S -pin SDARelease_i__5 S -pin SDARelease_i__7 S -pin SDARelease_i__9 S -pin ShiftRegister_i__1 S
netloc ClockEnable 1 3 23 820 2220 NJ 2220 NJ 2220 NJ 2220 1910 1910N 2300J 1620 NJ 1620 NJ 1620 NJ 1620 3630 2010 NJ 2010 NJ 2010 NJ 2010 4830 2260 NJ 2260 5460J 2280 5810 1580N 6210 1410 NJ 1410 7040 390N 7540 1520 7950 1820N 8370
load net CurrentState0_out[0] -attr @rip(#1c1f28) O[0] -pin CurrentState_i__0 O[0] -pin CurrentState_reg[3:0] D[0]
load net CurrentState0_out[1] -attr @rip(#1c1f28) O[1] -pin CurrentState_i__0 O[1] -pin CurrentState_reg[3:0] D[1]
load net CurrentState0_out[2] -attr @rip(#1c1f28) O[2] -pin CurrentState_i__0 O[2] -pin CurrentState_reg[3:0] D[2]
load net CurrentState0_out[3] -attr @rip(#1c1f28) O[3] -pin CurrentState_i__0 O[3] -pin CurrentState_reg[3:0] D[3]
load net CurrentState[0] -attr @rip(#1c1f28) 0 -pin AcknowledgeError_i S[0] -pin AcknowledgeError_i__6 S[0] -pin AddressAcknowledged_i S[0] -pin AddressAcknowledged_i__2 S[0] -pin BitCounter_i S[0] -pin BitCounter_i__7 S[0] -pin Busy_i S[0] -pin Busy_i__0 A[0] -pin ClockCounter2_i I0[0] -pin ClockCounter2_i__0 I0[0] -pin CurrentState_i__0 S[0] -pin CurrentState_i__15 S[0] -pin CurrentState_reg[3:0] Q[0] -pin DataAcknowledged_i S[0] -pin DataAcknowledged_i__2 S[0] -pin DataRegister_i S[0] -pin Done_i A[0] -pin PhaseCounter_i__0 S[0] -pin PhaseCounter_i__1 S[0] -pin SCLRelease_i__2 S[0] -pin SCLRelease_i__9 S[0] -pin SDARelease_i__1 S[0] -pin SDARelease_i__10 S[0] -pin ShiftRegister_i S[0] -pin ShiftRegister_i__2 S[0]
load net CurrentState[1] -attr @rip(#1c1f28) 1 -pin AcknowledgeError_i S[1] -pin AcknowledgeError_i__6 S[1] -pin AddressAcknowledged_i S[1] -pin AddressAcknowledged_i__2 S[1] -pin BitCounter_i S[1] -pin BitCounter_i__7 S[1] -pin Busy_i S[1] -pin Busy_i__0 A[1] -pin ClockCounter2_i I0[1] -pin ClockCounter2_i__0 I0[1] -pin CurrentState_i__0 S[1] -pin CurrentState_i__15 S[1] -pin CurrentState_reg[3:0] Q[1] -pin DataAcknowledged_i S[1] -pin DataAcknowledged_i__2 S[1] -pin DataRegister_i S[1] -pin Done_i A[1] -pin PhaseCounter_i__0 S[1] -pin PhaseCounter_i__1 S[1] -pin SCLRelease_i__2 S[1] -pin SCLRelease_i__9 S[1] -pin SDARelease_i__1 S[1] -pin SDARelease_i__10 S[1] -pin ShiftRegister_i S[1] -pin ShiftRegister_i__2 S[1]
load net CurrentState[2] -attr @rip(#1c1f28) 2 -pin AcknowledgeError_i S[2] -pin AcknowledgeError_i__6 S[2] -pin AddressAcknowledged_i S[2] -pin AddressAcknowledged_i__2 S[2] -pin BitCounter_i S[2] -pin BitCounter_i__7 S[2] -pin Busy_i S[2] -pin Busy_i__0 A[2] -pin ClockCounter2_i I0[2] -pin ClockCounter2_i__0 I0[2] -pin CurrentState_i__0 S[2] -pin CurrentState_i__15 S[2] -pin CurrentState_reg[3:0] Q[2] -pin DataAcknowledged_i S[2] -pin DataAcknowledged_i__2 S[2] -pin DataRegister_i S[2] -pin Done_i A[2] -pin PhaseCounter_i__0 S[2] -pin PhaseCounter_i__1 S[2] -pin SCLRelease_i__2 S[2] -pin SCLRelease_i__9 S[2] -pin SDARelease_i__1 S[2] -pin SDARelease_i__10 S[2] -pin ShiftRegister_i S[2] -pin ShiftRegister_i__2 S[2]
load net CurrentState[3] -attr @rip(#1c1f28) 3 -pin AcknowledgeError_i S[3] -pin AcknowledgeError_i__6 S[3] -pin AddressAcknowledged_i S[3] -pin AddressAcknowledged_i__2 S[3] -pin BitCounter_i S[3] -pin BitCounter_i__7 S[3] -pin Busy_i S[3] -pin Busy_i__0 A[3] -pin ClockCounter2_i I0[3] -pin ClockCounter2_i__0 I0[3] -pin CurrentState_i__0 S[3] -pin CurrentState_i__15 S[3] -pin CurrentState_reg[3:0] Q[3] -pin DataAcknowledged_i S[3] -pin DataAcknowledged_i__2 S[3] -pin DataRegister_i S[3] -pin Done_i A[3] -pin PhaseCounter_i__0 S[3] -pin PhaseCounter_i__1 S[3] -pin SCLRelease_i__2 S[3] -pin SCLRelease_i__9 S[3] -pin SDARelease_i__1 S[3] -pin SDARelease_i__10 S[3] -pin ShiftRegister_i S[3] -pin ShiftRegister_i__2 S[3]
load net CurrentState__0[0] -attr @rip(#1c1f28) O[0] -pin CurrentState_i O[0] -pin CurrentState_i__0 I3[0]
load net CurrentState__0[1] -attr @rip(#1c1f28) O[1] -pin CurrentState_i O[1] -pin CurrentState_i__0 I3[1]
load net CurrentState__0[2] -attr @rip(#1c1f28) O[2] -pin CurrentState_i O[2] -pin CurrentState_i__0 I3[2]
load net CurrentState_i__10_n_0 -pin CurrentState_i__10 O -pin CurrentState_i__15 I4
netloc CurrentState_i__10_n_0 1 8 1 2320 1850n
load net CurrentState_i__11_n_0 -pin CurrentState_i__11 O -pin CurrentState_i__12 I0
netloc CurrentState_i__11_n_0 1 7 1 1950 2020n
load net CurrentState_i__12_n_0 -pin CurrentState_i__12 O -pin CurrentState_i__15 I5
netloc CurrentState_i__12_n_0 1 8 1 2300 2030n
load net CurrentState_i__13_n_0 -pin CurrentState_i__13 O -pin CurrentState_i__14 I0
netloc CurrentState_i__13_n_0 1 7 1 1930 2140n
load net CurrentState_i__14_n_0 -pin CurrentState_i__14 O -pin CurrentState_i__15 I6
netloc CurrentState_i__14_n_0 1 8 1 2280 2150n
load net CurrentState_i__15_n_0 -pin CurrentState_i__15 O -pin CurrentState_reg[3:0] CE
netloc CurrentState_i__15_n_0 1 9 1 N 2120
load net CurrentState_i__1_n_0 -pin CurrentState_i__1 O -pin CurrentState_i__2 I0
netloc CurrentState_i__1_n_0 1 7 1 1970 1350n
load net CurrentState_i__2_n_0 -pin CurrentState_i__15 I1 -pin CurrentState_i__2 O
netloc CurrentState_i__2_n_0 1 8 1 2440 1430n
load net CurrentState_i__3_n_0 -pin CurrentState_i__3 O -pin CurrentState_i__4 I3
netloc CurrentState_i__3_n_0 1 6 1 1630 1540n
load net CurrentState_i__4_n_0 -pin CurrentState_i__4 O -pin CurrentState_i__5 I0
netloc CurrentState_i__4_n_0 1 7 1 1930 1510n
load net CurrentState_i__5_n_0 -pin CurrentState_i__15 I2 -pin CurrentState_i__5 O
netloc CurrentState_i__5_n_0 1 8 1 2400 1570n
load net CurrentState_i__6_n_0 -pin CurrentState_i__6 O -pin CurrentState_i__7 I0
netloc CurrentState_i__6_n_0 1 7 1 N 1720
load net CurrentState_i__7_n_0 -pin CurrentState_i__15 I3 -pin CurrentState_i__7 O
netloc CurrentState_i__7_n_0 1 8 1 2360 1730n
load net CurrentState_i__8_n_0 -pin CurrentState_i__8 O -pin CurrentState_i__9 I3
netloc CurrentState_i__8_n_0 1 6 1 N 1910
load net CurrentState_i__9_n_0 -pin CurrentState_i__10 I0 -pin CurrentState_i__9 O
netloc CurrentState_i__9_n_0 1 7 1 1890 1840n
load net DataAcknowledged -pin AcknowledgeError_i__3 S -pin DataAcknowledged_reg Q
netloc DataAcknowledged 1 22 1 N 2020
load net DataAcknowledged__0 -pin DataAcknowledged_i O -pin DataAcknowledged_reg D
netloc DataAcknowledged__0 1 21 1 N 2040
load net DataAcknowledged_i__0_n_0 -pin DataAcknowledged_i__0 O -pin DataAcknowledged_i__1 I0
netloc DataAcknowledged_i__0_n_0 1 19 1 NJ 1840
load net DataAcknowledged_i__1_n_0 -pin DataAcknowledged_i__1 O -pin DataAcknowledged_i__2 I5
netloc DataAcknowledged_i__1_n_0 1 20 1 6290 1850n
load net DataAcknowledged_i__2_n_0 -pin DataAcknowledged_i__2 O -pin DataAcknowledged_reg CE
netloc DataAcknowledged_i__2_n_0 1 21 1 6580 1850n
load net DataIn[0] -attr @rip(#1c1f28) DataIn[0] -port DataIn[0] -pin DataRegister_reg[7:0] D[0]
load net DataIn[1] -attr @rip(#1c1f28) DataIn[1] -port DataIn[1] -pin DataRegister_reg[7:0] D[1]
load net DataIn[2] -attr @rip(#1c1f28) DataIn[2] -port DataIn[2] -pin DataRegister_reg[7:0] D[2]
load net DataIn[3] -attr @rip(#1c1f28) DataIn[3] -port DataIn[3] -pin DataRegister_reg[7:0] D[3]
load net DataIn[4] -attr @rip(#1c1f28) DataIn[4] -port DataIn[4] -pin DataRegister_reg[7:0] D[4]
load net DataIn[5] -attr @rip(#1c1f28) DataIn[5] -port DataIn[5] -pin DataRegister_reg[7:0] D[5]
load net DataIn[6] -attr @rip(#1c1f28) DataIn[6] -port DataIn[6] -pin DataRegister_reg[7:0] D[6]
load net DataIn[7] -attr @rip(#1c1f28) DataIn[7] -port DataIn[7] -pin DataRegister_reg[7:0] D[7]
load net DataRegister[0] -attr @rip(#1c1f28) 0 -pin DataRegister_reg[7:0] Q[0] -pin ShiftRegister_i I1[0]
load net DataRegister[1] -attr @rip(#1c1f28) 1 -pin DataRegister_reg[7:0] Q[1] -pin ShiftRegister_i I1[1]
load net DataRegister[2] -attr @rip(#1c1f28) 2 -pin DataRegister_reg[7:0] Q[2] -pin ShiftRegister_i I1[2]
load net DataRegister[3] -attr @rip(#1c1f28) 3 -pin DataRegister_reg[7:0] Q[3] -pin ShiftRegister_i I1[3]
load net DataRegister[4] -attr @rip(#1c1f28) 4 -pin DataRegister_reg[7:0] Q[4] -pin ShiftRegister_i I1[4]
load net DataRegister[5] -attr @rip(#1c1f28) 5 -pin DataRegister_reg[7:0] Q[5] -pin ShiftRegister_i I1[5]
load net DataRegister[6] -attr @rip(#1c1f28) 6 -pin DataRegister_reg[7:0] Q[6] -pin ShiftRegister_i I1[6]
load net DataRegister[7] -attr @rip(#1c1f28) 7 -pin DataRegister_reg[7:0] Q[7] -pin ShiftRegister_i I1[7]
load net DataRegister__0 -pin DataRegister_i O -pin DataRegister_reg[7:0] CE
netloc DataRegister__0 1 19 1 5790 2100n
load net Done -port Done -pin Done_reg Q
netloc Done 1 27 1 NJ 2170
load net Done_i_n_0 -pin Done_i O -pin Done_reg D
netloc Done_i_n_0 1 26 1 8700J 2180n
load net PhaseCounter0_out[0] -attr @rip(#1c1f28) O[0] -pin PhaseCounter_i__0 O[0] -pin PhaseCounter_reg[1:0] D[0]
load net PhaseCounter0_out[1] -attr @rip(#1c1f28) O[1] -pin PhaseCounter_i__0 O[1] -pin PhaseCounter_reg[1:0] D[1]
load net PhaseCounter[0] -attr @rip(#1c1f28) 0 -pin AcknowledgeError_i__1 S[0] -pin AcknowledgeError_i__4 S[0] -pin AddressAcknowledged_i__0 S[0] -pin BitCounter_i__0 S[0] -pin BitCounter_i__3 S[0] -pin BitCounter_i__5 S[0] -pin CurrentState_i__1 S[0] -pin CurrentState_i__11 S[0] -pin CurrentState_i__13 S[0] -pin CurrentState_i__4 S[0] -pin CurrentState_i__6 S[0] -pin CurrentState_i__9 S[0] -pin DataAcknowledged_i__0 S[0] -pin PhaseCounter_i S[0] -pin PhaseCounter_reg[1:0] Q[0] -pin SCLRelease_i S[0] -pin SCLRelease_i__0 S[0] -pin SCLRelease_i__1 S[0] -pin SCLRelease_i__3 S[0] -pin SCLRelease_i__5 S[0] -pin SCLRelease_i__7 S[0] -pin SDARelease_i S[0] -pin SDARelease_i__0 S[0] -pin SDARelease_i__2 S[0] -pin SDARelease_i__4 S[0] -pin SDARelease_i__6 S[0] -pin SDARelease_i__8 S[0] -pin ShiftRegister_i__0 S[0]
load net PhaseCounter[1] -attr @rip(#1c1f28) 1 -pin AcknowledgeError_i__1 S[1] -pin AcknowledgeError_i__4 S[1] -pin AddressAcknowledged_i__0 S[1] -pin BitCounter_i__0 S[1] -pin BitCounter_i__3 S[1] -pin BitCounter_i__5 S[1] -pin CurrentState_i__1 S[1] -pin CurrentState_i__11 S[1] -pin CurrentState_i__13 S[1] -pin CurrentState_i__4 S[1] -pin CurrentState_i__6 S[1] -pin CurrentState_i__9 S[1] -pin DataAcknowledged_i__0 S[1] -pin PhaseCounter_i S[1] -pin PhaseCounter_reg[1:0] Q[1] -pin SCLRelease_i S[1] -pin SCLRelease_i__0 S[1] -pin SCLRelease_i__1 S[1] -pin SCLRelease_i__3 S[1] -pin SCLRelease_i__5 S[1] -pin SCLRelease_i__7 S[1] -pin SDARelease_i S[1] -pin SDARelease_i__0 S[1] -pin SDARelease_i__2 S[1] -pin SDARelease_i__4 S[1] -pin SDARelease_i__6 S[1] -pin SDARelease_i__8 S[1] -pin ShiftRegister_i__0 S[1]
load net PhaseCounter__0[0] -attr @rip(#1c1f28) O[0] -pin PhaseCounter_i O[0] -pin PhaseCounter_i__0 I1[0] -pin PhaseCounter_i__0 I2[0] -pin PhaseCounter_i__0 I3[0] -pin PhaseCounter_i__0 I4[0] -pin PhaseCounter_i__0 I5[0] -pin PhaseCounter_i__0 I6[0]
load net PhaseCounter__0[1] -attr @rip(#1c1f28) O[1] -pin PhaseCounter_i O[1] -pin PhaseCounter_i__0 I1[1] -pin PhaseCounter_i__0 I2[1] -pin PhaseCounter_i__0 I3[1] -pin PhaseCounter_i__0 I4[1] -pin PhaseCounter_i__0 I5[1] -pin PhaseCounter_i__0 I6[1]
load net PhaseCounter_i__1_n_0 -pin PhaseCounter_i__1 O -pin PhaseCounter_reg[1:0] CE
netloc PhaseCounter_i__1_n_0 1 17 1 5180 2020n
load net SCL -port SCL -pin SCL__0 O
netloc SCL 1 27 1 NJ 770
load net SCL0 -pin SCL0_i O -pin SCL__0 OE
netloc SCL0 1 26 1 NJ 810
load net SCLRelease -pin SCL0_i S -pin SCLRelease_reg Q
netloc SCLRelease 1 25 1 NJ 870
load net SCLRelease__0 -pin SCLRelease_i__2 O -pin SCLRelease_reg D
netloc SCLRelease__0 1 24 1 8070 510n
load net SCLRelease_i__0_n_0 -pin SCLRelease_i__0 O -pin SCLRelease_i__2 I2 -pin SCLRelease_i__2 I3 -pin SCLRelease_i__2 I4 -pin SCLRelease_i__2 I5
netloc SCLRelease_i__0_n_0 1 23 1 7680 80n
load net SCLRelease_i__1_n_0 -pin SCLRelease_i__1 O -pin SCLRelease_i__2 I6
netloc SCLRelease_i__1_n_0 1 23 1 7660 210n
load net SCLRelease_i__3_n_0 -pin SCLRelease_i__3 O -pin SCLRelease_i__4 I0
netloc SCLRelease_i__3_n_0 1 22 1 7020 280n
load net SCLRelease_i__4_n_0 -pin SCLRelease_i__4 O -pin SCLRelease_i__9 I1
netloc SCLRelease_i__4_n_0 1 23 1 7640 330n
load net SCLRelease_i__5_n_0 -pin SCLRelease_i__5 O -pin SCLRelease_i__6 I0
netloc SCLRelease_i__5_n_0 1 22 1 N 440
load net SCLRelease_i__6_n_0 -pin SCLRelease_i__6 O -pin SCLRelease_i__9 I2 -pin SCLRelease_i__9 I3 -pin SCLRelease_i__9 I4 -pin SCLRelease_i__9 I5
netloc SCLRelease_i__6_n_0 1 23 1 7420 450n
load net SCLRelease_i__7_n_0 -pin SCLRelease_i__7 O -pin SCLRelease_i__8 I0
netloc SCLRelease_i__7_n_0 1 22 1 7020 560n
load net SCLRelease_i__8_n_0 -pin SCLRelease_i__8 O -pin SCLRelease_i__9 I6
netloc SCLRelease_i__8_n_0 1 23 1 7620 570n
load net SCLRelease_i__9_n_0 -pin SCLRelease_i__9 O -pin SCLRelease_reg CE
netloc SCLRelease_i__9_n_0 1 24 1 8050 770n
load net SCLRelease_i_n_0 -pin SCLRelease_i O -pin SCLRelease_i__2 I1
netloc SCLRelease_i_n_0 1 23 1 7500 450n
load net SDA -pin AddressAcknowledged0_i I0 -port SDA -pin SDA0 O
netloc SDA 1 19 9 5890 1700 NJ 1700 NJ 1700 NJ 1700 7700J 1670 NJ 1670 8330J 1560 NJ 1560 9000
load net SDA1 -pin SDA0 OE -pin SDA1_i O
netloc SDA1 1 26 1 NJ 950
load net SDARelease -pin SDA1_i S -pin SDARelease_reg Q
netloc SDARelease 1 25 1 NJ 1010
load net SDARelease0 -pin SDARelease0_i O -pin SDARelease_i__1 I2 -pin SDARelease_i__1 I4
netloc SDARelease0 1 23 1 7560 990n
load net SDARelease__0 -pin SDARelease_i__1 O -pin SDARelease_reg D
netloc SDARelease__0 1 24 1 N 1030
load net SDARelease_i__0_n_0 -pin SDARelease_i__0 O -pin SDARelease_i__1 I6
netloc SDARelease_i__0_n_0 1 23 1 7580 710n
load net SDARelease_i__10_n_0 -pin SDARelease_i__10 O -pin SDARelease_reg CE
netloc SDARelease_i__10_n_0 1 24 1 7990 1010n
load net SDARelease_i__2_n_0 -pin SDARelease_i__2 O -pin SDARelease_i__3 I0
netloc SDARelease_i__2_n_0 1 22 1 7020 760n
load net SDARelease_i__3_n_0 -pin SDARelease_i__10 I1 -pin SDARelease_i__3 O
netloc SDARelease_i__3_n_0 1 23 1 7520 830n
load net SDARelease_i__4_n_0 -pin SDARelease_i__4 O -pin SDARelease_i__5 I0
netloc SDARelease_i__4_n_0 1 22 1 7060 920n
load net SDARelease_i__5_n_0 -pin SDARelease_i__10 I2 -pin SDARelease_i__10 I4 -pin SDARelease_i__5 O
netloc SDARelease_i__5_n_0 1 23 1 7480 950n
load net SDARelease_i__6_n_0 -pin SDARelease_i__6 O -pin SDARelease_i__7 I0
netloc SDARelease_i__6_n_0 1 22 1 7060 1060n
load net SDARelease_i__7_n_0 -pin SDARelease_i__10 I3 -pin SDARelease_i__10 I5 -pin SDARelease_i__7 O
netloc SDARelease_i__7_n_0 1 23 1 7460 1070n
load net SDARelease_i__8_n_0 -pin SDARelease_i__8 O -pin SDARelease_i__9 I0
netloc SDARelease_i__8_n_0 1 22 1 7020 1180n
load net SDARelease_i__9_n_0 -pin SDARelease_i__10 I6 -pin SDARelease_i__9 O
netloc SDARelease_i__9_n_0 1 23 1 7440 1190n
load net SDARelease_i_n_0 -pin SDARelease_i O -pin SDARelease_i__1 I1
netloc SDARelease_i_n_0 1 23 1 7420J 970n
load net ShiftRegister[0] -attr @rip(#1c1f28) 0 -pin SDARelease0_i I[0] -pin ShiftRegister_reg[7:0] Q[0]
load net ShiftRegister[1] -attr @rip(#1c1f28) 1 -pin SDARelease0_i I[1] -pin ShiftRegister_reg[7:0] Q[1]
load net ShiftRegister[2] -attr @rip(#1c1f28) 2 -pin SDARelease0_i I[2] -pin ShiftRegister_reg[7:0] Q[2]
load net ShiftRegister[3] -attr @rip(#1c1f28) 3 -pin SDARelease0_i I[3] -pin ShiftRegister_reg[7:0] Q[3]
load net ShiftRegister[4] -attr @rip(#1c1f28) 4 -pin SDARelease0_i I[4] -pin ShiftRegister_reg[7:0] Q[4]
load net ShiftRegister[5] -attr @rip(#1c1f28) 5 -pin SDARelease0_i I[5] -pin ShiftRegister_reg[7:0] Q[5]
load net ShiftRegister[6] -attr @rip(#1c1f28) 6 -pin SDARelease0_i I[6] -pin ShiftRegister_reg[7:0] Q[6]
load net ShiftRegister[7] -attr @rip(#1c1f28) 7 -pin SDARelease0_i I[7] -pin ShiftRegister_reg[7:0] Q[7]
load net ShiftRegister__0[0] -attr @rip(#1c1f28) O[0] -pin ShiftRegister_i O[0] -pin ShiftRegister_reg[7:0] D[0]
load net ShiftRegister__0[1] -attr @rip(#1c1f28) O[1] -pin ShiftRegister_i O[1] -pin ShiftRegister_reg[7:0] D[1]
load net ShiftRegister__0[2] -attr @rip(#1c1f28) O[2] -pin ShiftRegister_i O[2] -pin ShiftRegister_reg[7:0] D[2]
load net ShiftRegister__0[3] -attr @rip(#1c1f28) O[3] -pin ShiftRegister_i O[3] -pin ShiftRegister_reg[7:0] D[3]
load net ShiftRegister__0[4] -attr @rip(#1c1f28) O[4] -pin ShiftRegister_i O[4] -pin ShiftRegister_reg[7:0] D[4]
load net ShiftRegister__0[5] -attr @rip(#1c1f28) O[5] -pin ShiftRegister_i O[5] -pin ShiftRegister_reg[7:0] D[5]
load net ShiftRegister__0[6] -attr @rip(#1c1f28) O[6] -pin ShiftRegister_i O[6] -pin ShiftRegister_reg[7:0] D[6]
load net ShiftRegister__0[7] -attr @rip(#1c1f28) O[7] -pin ShiftRegister_i O[7] -pin ShiftRegister_reg[7:0] D[7]
load net ShiftRegister_i__0_n_0 -pin ShiftRegister_i__0 O -pin ShiftRegister_i__1 I0
netloc ShiftRegister_i__0_n_0 1 19 1 N 2380
load net ShiftRegister_i__1_n_0 -pin ShiftRegister_i__1 O -pin ShiftRegister_i__2 I3
netloc ShiftRegister_i__1_n_0 1 20 1 6190 2390n
load net ShiftRegister_i__2_n_0 -pin ShiftRegister_i__2 O -pin ShiftRegister_reg[7:0] CE
netloc ShiftRegister_i__2_n_0 1 21 1 6680 2190n
load net SlaveAddress[0] -attr @rip(#1c1f28) SlaveAddress[0] -pin ShiftRegister_i I0[1] -port SlaveAddress[0]
load net SlaveAddress[1] -attr @rip(#1c1f28) SlaveAddress[1] -pin ShiftRegister_i I0[2] -port SlaveAddress[1]
load net SlaveAddress[2] -attr @rip(#1c1f28) SlaveAddress[2] -pin ShiftRegister_i I0[3] -port SlaveAddress[2]
load net SlaveAddress[3] -attr @rip(#1c1f28) SlaveAddress[3] -pin ShiftRegister_i I0[4] -port SlaveAddress[3]
load net SlaveAddress[4] -attr @rip(#1c1f28) SlaveAddress[4] -pin ShiftRegister_i I0[5] -port SlaveAddress[4]
load net SlaveAddress[5] -attr @rip(#1c1f28) SlaveAddress[5] -pin ShiftRegister_i I0[6] -port SlaveAddress[5]
load net SlaveAddress[6] -attr @rip(#1c1f28) SlaveAddress[6] -pin ShiftRegister_i I0[7] -port SlaveAddress[6]
load net Start -pin AcknowledgeError_i__6 I0 -pin AddressAcknowledged_i__2 I0 -pin BitCounter_i I0[2] -pin BitCounter_i I0[1] -pin BitCounter_i I0[0] -pin BitCounter_i__7 I0 -pin Busy_i I0 -pin CurrentState_i__15 I0 -pin DataAcknowledged_i__2 I0 -pin DataRegister_i I0 -pin ShiftRegister_i__2 I0 -port Start
netloc Start 1 0 26 NJ 2170 180J 2180 NJ 2180 840 2470 NJ 2470 NJ 2470 NJ 2470 NJ 2470 2380 2320 NJ 2320 NJ 2320 NJ 2320 NJ 2320 NJ 2320 NJ 2320 NJ 2320 NJ 2320 NJ 2320 5500 2260 NJ 2260 6230 2320 NJ 2320 NJ 2320 NJ 2320 NJ 2320 8410
load net clk -pin AcknowledgeError_reg C -pin AddressAcknowledged_reg C -pin BitCounter_reg[2:0] C -pin Busy_reg C -pin ClockCounter_reg[7:0] C -pin CurrentState_reg[3:0] C -pin DataAcknowledged_reg C -pin DataRegister_reg[7:0] C -pin Done_reg C -pin PhaseCounter_reg[1:0] C -pin SCLRelease_reg C -pin SDARelease_reg C -pin ShiftRegister_reg[7:0] C -port clk
netloc clk 1 0 27 NJ 2200 NJ 2200 NJ 2200 NJ 2200 1190 2260 NJ 2260 NJ 2260 1890J 2380 NJ 2380 2820 2300 NJ 2300 NJ 2300 NJ 2300 NJ 2300 4210 2240 NJ 2240 NJ 2240 5160 2120 5460J 1970 5850 2240 6270J 2150 6680 1870 NJ 1870 7560J 1850 8030 2010 NJ 2010 8720
load net reset -pin AcknowledgeError_reg RST -pin AddressAcknowledged_reg RST -pin BitCounter_reg[2:0] RST -pin Busy_reg RST -pin ClockCounter_i__0 S -pin CurrentState_reg[3:0] RST -pin DataAcknowledged_reg RST -pin DataRegister_reg[7:0] RST -pin Done_reg RST -pin PhaseCounter_reg[1:0] RST -pin SCLRelease_reg SET -pin SDARelease_reg SET -pin ShiftRegister_reg[7:0] RST -port reset
netloc reset 1 0 27 NJ 1990 NJ 1990 440J 2110 780J 2140 1150J 2010N NJ 2010 NJ 2010 1930J 1970 NJ 1970 2780 2050N 3070 2280 NJ 2280 NJ 2280 NJ 2280N NJ 2280 NJ 2280 NJ 2280 5140 1950N NJ 1950 5890 2090N 6210J 2130 6600 1540N N 1540 NJ 1540 7970 940N 8390 1730 8680
load netBundle @DataIn 8 DataIn[7] DataIn[6] DataIn[5] DataIn[4] DataIn[3] DataIn[2] DataIn[1] DataIn[0] -autobundled
netbloc @DataIn 1 0 20 NJ 2480 NJ 2480 NJ 2480 780J 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 NJ 2490 5870J
load netBundle @SlaveAddress 7 SlaveAddress[6] SlaveAddress[5] SlaveAddress[4] SlaveAddress[3] SlaveAddress[2] SlaveAddress[1] SlaveAddress[0] -autobundled
netbloc @SlaveAddress 1 0 21 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 NJ 2510 6290J
load netBundle @BitCounter0 3 BitCounter0[2] BitCounter0[1] BitCounter0[0] -autobundled
netbloc @BitCounter0 1 3 1 780 2030n
load netBundle @BitCounter__0 3 BitCounter__0[2] BitCounter__0[1] BitCounter__0[0] -autobundled
netbloc @BitCounter__0 1 4 1 1130 2030n
load netBundle @ClockCounter0 8 ClockCounter0[7] ClockCounter0[6] ClockCounter0[5] ClockCounter0[4] ClockCounter0[3] ClockCounter0[2] ClockCounter0[1] ClockCounter0[0] -autobundled
netbloc @ClockCounter0 1 14 1 4190J 2120n
load netBundle @CurrentState__0 3 CurrentState__0[2] CurrentState__0[1] CurrentState__0[0] -autobundled
netbloc @CurrentState__0 1 8 1 2340 1790n
load netBundle @CurrentState0_out 4 CurrentState0_out[3] CurrentState0_out[2] CurrentState0_out[1] CurrentState0_out[0] -autobundled
netbloc @CurrentState0_out 1 9 1 2800 1810n
load netBundle @PhaseCounter__0 2 PhaseCounter__0[1] PhaseCounter__0[0] -autobundled
netbloc @PhaseCounter__0 1 16 1 4810 1730n
load netBundle @PhaseCounter0_out 2 PhaseCounter0_out[1] PhaseCounter0_out[0] -autobundled
netbloc @PhaseCounter0_out 1 17 1 5200 1780n
load netBundle @ShiftRegister__0 8 ShiftRegister__0[7] ShiftRegister__0[6] ShiftRegister__0[5] ShiftRegister__0[4] ShiftRegister__0[3] ShiftRegister__0[2] ShiftRegister__0[1] ShiftRegister__0[0] -autobundled
netbloc @ShiftRegister__0 1 21 1 N 2210
load netBundle @ShiftRegister 8 ShiftRegister[7] ShiftRegister[6] ShiftRegister[5] ShiftRegister[4] ShiftRegister[3] ShiftRegister[2] ShiftRegister[1] ShiftRegister[0] -autobundled
netbloc @ShiftRegister 1 22 1 7120 1490n
load netBundle @PhaseCounter 2 PhaseCounter[1] PhaseCounter[0] -autobundled
netbloc @PhaseCounter 1 2 22 460 2160 NJ 2160 NJ 2160 NJ 2160 1610 1430N 1950J 1510 2420J 1640 NJ 1640 NJ 1640 NJ 1640 NJ 1640 NJ 1640 NJ 1640 4470 1930N NJ 1930 NJ 1930 5480 1590N 5790 1260 NJ 1260 6640 360N 7080 1680N 7420
load netBundle @DataRegister 8 DataRegister[7] DataRegister[6] DataRegister[5] DataRegister[4] DataRegister[3] DataRegister[2] DataRegister[1] DataRegister[0] -autobundled
netbloc @DataRegister 1 20 1 6210 2160n
load netBundle @CurrentState 4 CurrentState[3] CurrentState[2] CurrentState[1] CurrentState[0] -autobundled
netbloc @CurrentState 1 4 22 1110 1990 NJ 1990 NJ 1990 1890J 1950 2420 1940N NJ 1940 3090 2030 NJ 2030 NJ 2030 NJ 2030 NJ 2030 NJ 2030 4810 1900N 5120J 2100 5520 2230N 5830 2280 6250 1380N 6680 1390 7060J 1420 7600 640N 8010J 1100 8350
load netBundle @BitCounter 3 BitCounter[2] BitCounter[1] BitCounter[0] -autobundled
netbloc @BitCounter 1 0 23 20 1810 NJ 1810 520 1990 780J 1940 NJ 1940 1430 1620 NJ 1620 1890J 1660 NJ 1660 NJ 1660 NJ 1660 NJ 1660 NJ 1660 NJ 1660 NJ 1660 NJ 1660 NJ 1660 NJ 1660 NJ 1660 5850J 1720 NJ 1720 NJ 1720 7100
load netBundle @ClockCounter 8 ClockCounter[7] ClockCounter[6] ClockCounter[5] ClockCounter[4] ClockCounter[3] ClockCounter[2] ClockCounter[1] ClockCounter[0] -autobundled
netbloc @ClockCounter 1 13 3 3890 2050 NJ 2050 4470
levelinfo -pg 1 0 60 320 640 990 1240 1480 1770 2160 2660 2870 3240 3470 3750 4010 4260 4670 5000 5250 5650 5990 6440 6780 7260 7810 8170 8540 8790 9020
pagesize -pg 1 -db -bbox -sgen -160 0 9190 2610
show
fullfit
#
# initialize ictrl to current module I2CController work:I2CController:NOFILE
ictrl init topinfo |
