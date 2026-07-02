FINfet

.option abstol=1e-6 reltol=1e-6 post ingold dcon=1

.protect
.include '20IGfet.pm'
.include '20IGfetTG.pm'
.unprotect
.global gnd
.param vddval=0.9
.param t_rise = 1p
.param t_fall = 1p
***********************************************************************
*Circuit
***********************************************************************
Xn1	out	Anot	loww	Vaa	   nFinFETtg		num = 1
Xn2	Vaa	A		loww	gnd	   nFinFETtg		num = 1
Xn3	out	B		loww	Vaa	   nFinFETtg		num = 1
Xn4	Vaa	Bnot	loww	gnd	   nFinFETtg		num = 1

Xp5	out	Anot	high	Vbb	   pFinFETtg		num = 1
Xp6	vbb	A		high	vdd	   pFinFETtg		num = 1
Xp7	out	Bnot	high	Vbb	   pFinFETtg		num = 1
Xp8	vbb	B		high	vdd	   pFinFETtg		num = 1
Cload out 0 1f

***********************************************************************


***********************************************************************


*** Voltage ***

Vdd Vdd 0 Vddval 

Vhi high 0 dc  1.1
Vlo loww 0 dc -0.2

.tran 5p 1000n

.measure tran av_power avg power from = 1n to 1000n

vinput1 A ground pwl(
+ 0 0
+ '500p-t_rise' 0
+ 500p vddval
+ '1000p-t_fall' vddval
+ 1000p 0
+ '1750p-t_rise' 0
+ 1750p vddval
+ '2500p-t_fall' vddval
+ 2500p 0
+ '3000p-t_rise' 0
+ 3000p vddval
+ '3250p-t_fall' vddval
+ 3250p 0
+ '3500p-t_rise' 0
+ 3500p vddval
+ '4000p-t_fall' vddval
+ 4000p 0
+ 4250p 0)

vinput2 Anot ground pwl(
+ 0 vddval
+ '500p-t_rise' vddval
+ 500p 0
+ '1000p-t_fall' 0
+ 1000p vddval
+ '1750p-t_rise' vddval
+ 1750p 0
+ '2500p-t_fall' 0
+ 2500p vddval
+ '3000p-t_rise' vddval
+ 3000p 0
+ '3250p-t_fall' 0
+ 3250p vddval
+ '3500p-t_rise' vddval
+ 3500p 0
+ '4000p-t_fall' 0
+ 4000p vddval
+ 4250p vddval)

vinput3 B ground pwl(
+ 0 0
+ '500p-t_rise' 0
+ 500p vddval
+ '1000p-t_fall' vddval
+ 1000p 0
+ '1250p-t_rise' 0
+ 1250p vddval
+ '1750p-t_fall' vddval
+ 1750p 0
+ '2250p-t_rise' 0
+ 2250p vddval
+ '2750p-t_fall' vddval
+ 2750p 0
+ '3250p-t_rise' 0
+ 3250p vddval
+ '3750p-t_fall' vddval
+ 3750p 0
+ 4250p 0)

vinput4 Bnot ground pwl(
+ 0 vddval
+ '500p-t_rise' vddval
+ 500p 0
+ '1000p-t_fall' 0
+ 1000p vddval
+ '1250p-t_rise' vddval
+ 1250p 0
+ '1750p-t_fall' 0
+ 1750p vddval
+ '2250p-t_rise' vddval
+ 2250p 0
+ '2750p-t_fall' 0
+ 2750p vddval
+ '3250p-t_rise' vddval
+ 3250p 0
+ '3750p-t_fall' 0
+ 3750p vddval
+ 4250p vddval)
.measure tran tplh_1 trig v(B) val=vddval/2 cross = 3 targ v(out) val=vddval/2 cross= 1
.measure tran tplh_2 trig v(A) val=vddval/2 cross = 4 targ v(out) val=vddval/2 cross= 3
.measure tran tplh_3 trig v(A) val=vddval/2 cross = 5 targ v(out) val=vddval/2 cross= 5
.measure tran tplh_4 trig v(B) val=vddval/2 cross = 8 targ v(out) val=vddval/2 cross= 7

.measure tran tphl_1 trig v(B) val=vddval/2 cross = 5 targ v(out) val=vddval/2 cross= 2
.measure tran tphl_2 trig v(B) val=vddval/2 cross = 6 targ v(out) val=vddval/2 cross= 4
.measure tran tphl_3 trig v(A) val=vddval/2 cross = 7 targ v(out) val=vddval/2 cross= 6
.measure tran tphl_4 trig v(A) val=vddval/2 cross = 8 targ v(out) val=vddval/2 cross= 8

.measure tpd param = max(tplh_1,max(tplh_2,max(tplh_3,max(tplh_4,max(tphl_1,max(tphl_2,max(tphl_3,tphl_4)))))))
.measure tran pdp param='av_power*tpd'

.end
