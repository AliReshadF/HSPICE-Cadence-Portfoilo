HW 03 Soal01
.protect
.lib './libraries/tsmc65nm.l' tt
.include './Nand_Gate.pex.netlist.NAND_GATE.pxi'
.include './Nand_Gate.pex.netlist.pex'
.unprotect
.option post = 2
*----------------------Parametrs
.param vddval = 1.2
.param ground = 0
.param t_rise = 10p
.param t_fall = 10p
.param frequency = 500MEG
*----------------------sub circuits--------in1:A---in2:B
M0 N_11_M0_d N_A_M0_g N_OUTPUT_M0_s N_GND_M0_b nch L=6e-08 W=2.4e-07 AD=1.8e-14
+ AS=4.2e-14 PD=3.9e-07 PS=8.3e-07 NRD=0.3125 NRS=0.729167 SA=1.75e-07
+ SB=3.85e-07 SCA=8.21866 SCB=0.00645265 SCC=9.89553e-05 $X=1.875 $Y=1.062
M1 N_GND_M1_d N_B_M1_g N_11_M1_s N_GND_M0_b nch L=6e-08 W=2.4e-07 AD=4.2e-14
+ AS=1.8e-14 PD=8.3e-07 PS=3.9e-07 NRD=0.729167 NRS=0.3125 SA=3.85e-07
+ SB=1.75e-07 SCA=10.9078 SCB=0.0109103 SCC=0.000166847 $X=2.085 $Y=1.062
M2 N_OUTPUT_M2_d N_A_M2_g N_VDD_M2_s 13 pch L=6e-08 W=2.4e-07 AD=2.4e-14
+ AS=4.2e-14 PD=4.4e-07 PS=8.3e-07 NRD=0.416667 NRS=0.729167 SA=1.75e-07
+ SB=4.35e-07 SCA=19.3326 SCB=0.019704 SCC=0.000771523 $X=1.825 $Y=1.857
M3 N_VDD_M3_d N_B_M3_g N_OUTPUT_M3_s 13 pch L=6e-08 W=2.4e-07 AD=4.2e-14
+ AS=2.4e-14 PD=8.3e-07 PS=4.4e-07 NRD=0.729167 NRS=0.416667 SA=4.35e-07
+ SB=1.75e-07 SCA=19.3326 SCB=0.019704 SCC=0.000771523 $X=2.085 $Y=1.857
*----------------------Circuit definition
*----------------------Sources
vdd		vdd	 ground	vddval
vinput1 A 	 ground	pwl(0 0, '10n-t_rise' 0, 10n vddval, '20n-t_fall' vddval, 20n 0, '35n-t_rise' 0, 35n vddval, '50n-t_fall' vddval, 50n 0, '60n-t_rise' 0, 60n vddval, '65n-t_fall' vddval, 65n 0, '70n-t_rise' 0, 70n vddval, '80n-t_fall' vddval, 80n 0, 85n 0)
vinput2 B 	 ground	pwl(0 0, '10n-t_rise' 0, 10n vddval, '20n-t_fall' vddval, 20n 0, '25n-t_rise' 0, 25n vddval, '35n-t_fall' vddval, 35n 0, '45n-t_rise' 0, 45n vddval, '55n-t_fall' vddval, 55n 0, '65n-t_rise' 0, 65n vddval, '75n-t_fall' vddval, 75n 0, 85n 0)
*----------------------Transient analysis
.tran 5p 100n
*----------------------Measurments
.measure tran av_power avg power from = 0n to 100n

.measure tran tphl_1 trig v(a) val=vddval/2 cross = 1 targ v(Output) val=vddval/2 cross= 1
.measure tran tphl_2 trig v(b) val=vddval/2 cross = 5 targ v(Output) val=vddval/2 cross= 3
.measure tran tphl_3 trig v(a) val=vddval/2 cross = 7 targ v(Output) val=vddval/2 cross= 5

.measure tran tplh_1 trig v(a) val=vddval/2 cross = 2 targ v(Output) val=vddval/2 cross= 2
.measure tran tplh_2 trig v(a) val=vddval/2 cross = 4 targ v(Output) val=vddval/2 cross= 4
.measure tran tplh_3 trig v(b) val=vddval/2 cross = 8 targ v(Output) val=vddval/2 cross= 6

.measure tpd param = max(tphl_1,max(tphl_2,max(tphl_3,max(tplh_1,max(tplh_2,tplh_3)))))

.measure tran pdp param='av_power*tpd'

.measure stpow01 avg power from =  00.0n to =  09.9n
.measure stpow02 avg power from =  10.1n to =  19.9n
.measure stpow03 avg power from =  20.1n to =  44.9n
.measure stpow04 avg power from =  45.1n to =  49.9n
.measure stpow05 avg power from =  50.1n to =  69.9n
.measure stpow06 avg power from =  70.1n to =  74.9n
.measure stpow07 avg power from =  75.1n to =  79.9n
.measure stpow08 avg power from =  80.1n to = 100.00n

.measure tran static_power param = '(stpow01+stpow02+stpow03+stpow04+stpow05+stpow06+stpow07+stpow08)/8'


.op
.end