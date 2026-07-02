HW 03 Soal01
.protect
.lib './libraries/tsmc65nm.l' tt
.unprotect
.option post = 2
*----------------------Parametrs
.param vddval = 1.2
.param ground = 0
.param t_rise = 10p
.param t_fall = 10p
.param frequency = 500MEG
*----------------------sub circuits--------in1:A---in2:B
.subckt nand out n_in1 n_in2 vd gd
MQ1 out n_in1 vx gd nch l=60n w=240n
MQ2 vx  n_in2 gd gd nch l=60n w=240n
MQ3 out n_in2 vd vd  pch l=60n w=240n
MQ4 out n_in1 vd vd  pch l=60n w=240n
.ends nand
*----------------------Circuit definition
xnand_gate Output A B vdd ground nand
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

.measure stpow01 avg power from =  00.0n to = 09.9n
.measure stpow02 avg power from =  10.1n to =  19.9n
.measure stpow03 avg power from =  20.1n to =  44.9n
.measure stpow04 avg power from =  45.1n to =  49.9n
.measure stpow05 avg power from =  50.1n to =  69.9n
.measure stpow06 avg power from =  70.1n to =  74.9n
.measure stpow07 avg power from =  75.1n to =  79.9n
.measure stpow08 avg power from =  80.1n to = 100.0n

.measure tran static_power param = '(stpow01+stpow02+stpow03+stpow04+stpow05+stpow06+stpow07+stpow08)/8'


.op
.end