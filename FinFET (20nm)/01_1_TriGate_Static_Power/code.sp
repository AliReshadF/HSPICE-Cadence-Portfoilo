FINfet

.option abstol=1e-6 reltol=1e-6 post ingold dcon=1

.protect
.include '20IGfet.pm'
.include '20IGfetTG.pm'
.unprotect
.global gnd
.param vddval=0.9

***********************************************************************
*Circuit
***********************************************************************
***********************************************************************
Xn1	out	Anot	Anot	Vaa	   nFinFETtg		num = 1
Xn2	Vaa	A		A		gnd	   nFinFETtg		num = 1
Xn3	out	B		B		Vaa	   nFinFETtg		num = 1
Xn4	Vaa	Bnot	Bnot	gnd	   nFinFETtg		num = 1

Xp5	out	Anot	Anot	Vbb	   pFinFETtg		num = 1
Xp6	vbb	A		A		vdd	   pFinFETtg		num = 1
Xp7	out	Bnot	Bnot	Vbb	   pFinFETtg		num = 1
Xp8	vbb	B		B		vdd	   pFinFETtg		num = 1
Cload out 0 1f
***********************************************************************


***********************************************************************


*** Voltage ***

Vdd Vdd 0 Vddval 

Vina A 0 dc A
Vinb B 0 dc B
Vina2 Anot 0 dc Anot
Vinb2 Bnot 0 dc Bnot

.DATA d1 	A B Anot Bnot
+			0 0 1	 1
+			0 1 1	 0
+			1 0 0	 1
+			1 1 0	 0
.ENDDATA


.dc DATA=d1

.measure DC i1 FIND I(vdd) at = 1
.measure DC i2 FIND I(vdd) at = 2
.measure DC i3 FIND I(vdd) at = 3
.measure DC i4 FIND I(vdd) at = 4

.measure DC power1 param = ('i1*vddval')
.measure DC power2 param = ('i2*vddval')
.measure DC power3 param = ('i3*vddval')
.measure DC power4 param = ('i4*vddval')

.measure DC Avg_Static_power param = ('(power1+power2+power3+power4)/4')

.end
