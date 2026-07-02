HW 03 Soal01
.protect
.lib './libraries/tsmc65nm.l' tt
.unprotect
.option post = 2
*----------------------Parametrs
.param vdd = 1.2
.param vddval = 1.2
.param ground = 0
.param t = 10p
.param frequency = 500MEG
*----------------------sub circuits--------in1:A---in2:B
.subckt nand out n_in1 n_in2 vd gd
MQ1 out n_in1 vx gd nch l=60n w=240n
MQ2 vx  n_in2 gd gd nch l=60n w=240n
MQ3 out n_in2 vd vd  pch l=60n w=240n
MQ4 out n_in1 vd vd  pch l=60n w=240n
.ends nand
*----------------------Circuit definition
xnand_gate1 Output1 A B vdd ground nand
xnand_gate2 Output2 B C vdd ground nand
xnand_gate3 F Output1 Output2 vdd ground nand
*----------------------Sources
vdd		vdd	 ground	1.2
**500MHZ
Vina A 0 PWL 0n 0, '6n-t' 0, 6n vdd, '14n-t' vdd, 14n 0, '20n-t' 0, 20n vdd, '21n-t' vdd, 21n 0, '22n-t' 0, 22n vdd, 
+ '23n-t' vdd, 23n 0  , '24n-t' 0  , 24n vdd, '25n-t' vdd, 25n 0  , '26n-t' 0  , 26n vdd, '27n-t' vdd, 27n 0,  
+ '32n-t' 0  , 32n vdd, '40n-t' vdd, 40n 0  , '41n-t' 0  , 41n vdd, '42n-t' vdd, 42n 0  , '43n-t' 0, 43n vdd, 
+ '44n-t' vdd, 44n 0  , '45n-t' 0  , 45n vdd, '46n-t' vdd, 46n 0  , '47n-t' 0  , 47n vdd, '50n-t' vdd, 50n 0,
+ '51n-t' 0  , 51n vdd, '52n-t' vdd, 52n 0  , '53n-t' 0  , 53n vdd, '54n-t' vdd, 54n 0  , '55n-t' 0, 55n vdd, 
+ '56n-t' vdd, 56n 0  , '57n-t' 0  , 57n vdd, '58n-t' vdd, 58n 0  , '59n-t' 0  , 59n vdd, '60n-t' vdd, 60n 0,
+ '61n-t' 0  , 61n vdd, '62n-t' vdd, 62n 0  , '64n-t' 0  , 64n vdd, '69n-t' vdd, 69n 0

Vinb B 0 PWL 0n 0, '3n-t' 0, 3n vdd, '5n-t' vdd, 5n 0, '8n-t' 0, 8n vdd, '13n-t' vdd, 13n 0, '15n-t' 0, 15n vdd, 
+ '19n-t' vdd, 19n 0, '20n-t' 0, 20n vdd, '21n-t' vdd, 21n 0, '22n-t' 0, 22n vdd, '23n-t' vdd, 23n 0, 
+ '25n-t' 0, 25n vdd, '26n-t' vdd, 26n 0, '29n-t' 0, 29n vdd, '30n-t' vdd, 30n 0, '31n-t' 0, 31n vdd, 
+ '35n-t' vdd, 35n 0, '39n-t' 0, 39n vdd, '45n-t' vdd, 45n 0, '48n-t' 0, 48n vdd, '49n-t' vdd, 49n 0, 
+ '50n-t' 0, 50n vdd, '51n-t' vdd, 51n 0, '54n-t' 0, 54n vdd, '55n-t' vdd, 55n 0, '56n-t' 0, 56n vdd, 
+ '57n-t' vdd, 57n 0, '59n-t' 0, 59n vdd, '60n-t' vdd, 60n 0, '61n-t' 0, 61n vdd, '65n-t' vdd, 65n 0
+ '66n-t' 0, 66n vdd, '67n-t' vdd, 67n 0, '68n-t' 0, 68n vdd, '69n-t' vdd, 69n 0

Vinc C 0 PWL 0n 0, '1n-t' 0, 1n vdd, '2n-t' vdd, 2n 0, '10n-t' 0, 10n vdd, '12n-t' vdd, 12n 0, '15n-t' 0, 15n vdd, 
+ '17n-t' vdd, 17n 0, '18n-t' 0, 18n vdd, '19n-t' vdd, 19n 0, '22n-t' 0, 22n vdd, '25n-t' vdd, 25n 0, 
+ '27n-t' 0, 27n vdd, '29n-t' vdd, 29n 0, '30n-t' 0, 30n vdd, '35n-t' vdd, 35n 0, '36n-t' 0, 36n vdd, 
+ '38n-t' vdd, 38n 0, '39n-t' 0, 39n vdd, '41n-t' vdd, 41n 0, '43n-t' 0, 43n vdd, '44n-t' vdd, 44n 0, 
+ '45n-t' 0, 45n vdd, '46n-t' vdd, 46n 0, '47n-t' 0, 47n vdd, '48n-t' vdd, 48n 0,  '49n-t' 0, 49n vdd, 
+ '51n-t' vdd, 51n 0, '52n-t' 0, 52n vdd, '53n-t' vdd, 53n 0, '56n-t' 0, 56n vdd, '59n-t' vdd, 59n 0, 
+ '60n-t' 0, 60n vdd, '62n-t' vdd, 62n 0, '64n-t' 0, 64n vdd, '69n-t' vdd, 69n 0

*----------------------Transient analysis
.tran 5p 100n
*----------------------Measurments
.measure tran av_power avg power from = 0n to 100n

.measure tran tphl_1 trig v(b) val=vddval/2 cross = 4 targ v(f) val=vddval/2 cross= 2
.measure tran tphl_2 trig v(c) val=vddval/2 cross = 6 targ v(f) val=vddval/2 cross= 4
.measure tran tphl_3 trig v(c) val=vddval/2 cross = 8 targ v(f) val=vddval/2 cross= 6
.measure tran tphl_4 trig v(b) val=vddval/2 cross = 8 targ v(f) val=vddval/2 cross= 8
.measure tran tphl_5 trig v(b) val=vddval/2 cross = 10 targ v(f) val=vddval/2 cross= 10
.measure tran tphl_6 trig v(c) val=vddval/2 cross = 14 targ v(f) val=vddval/2 cross= 12
.measure tran tphl_7 trig v(a) val=vddval/2 cross = 14 targ v(f) val=vddval/2 cross= 14
.measure tran tphl_8 trig v(c) val=vddval/2 cross = 20 targ v(f) val=vddval/2 cross= 16
.measure tran tphl_9 trig v(c) val=vddval/2 cross = 25 targ v(f) val=vddval/2 cross= 18
.measure tran tphl_10 trig v(b) val=vddval/2 cross = 22 targ v(f) val=vddval/2 cross= 20
.measure tran tphl_11 trig v(b) val=vddval/2 cross = 26 targ v(f) val=vddval/2 cross= 22
.measure tran tphl_12 trig v(c) val=vddval/2 cross = 31 targ v(f) val=vddval/2 cross= 24
.measure tran tphl_13 trig v(c) val=vddval/2 cross = 32 targ v(f) val=vddval/2 cross= 26
.measure tran tphl_14 trig v(b) val=vddval/2 cross = 30 targ v(f) val=vddval/2 cross= 28
.measure tran tphl_15 trig v(b) val=vddval/2 cross = 32 targ v(f) val=vddval/2 cross= 30
.measure tran tphl_16 trig v(c) val=vddval/2 cross = 34 targ v(f) val=vddval/2 cross= 32

.measure tran tplh_1 trig v(b) val=vddval/2 cross = 3 targ v(f) val=vddval/2 cross= 1
.measure tran tplh_2 trig v(b) val=vddval/2 cross = 5 targ v(f) val=vddval/2 cross= 3
.measure tran tplh_3 trig v(c) val=vddval/2 cross = 7 targ v(f) val=vddval/2 cross= 5
.measure tran tplh_4 trig v(b) val=vddval/2 cross = 7 targ v(f) val=vddval/2 cross= 7
.measure tran tplh_5 trig v(c) val=vddval/2 cross = 9 targ v(f) val=vddval/2 cross= 9
.measure tran tplh_6 trig v(b) val=vddval/2 cross = 15 targ v(f) val=vddval/2 cross= 11
.measure tran tplh_7 trig v(c) val=vddval/2 cross = 17 targ v(f) val=vddval/2 cross= 13
.measure tran tplh_8 trig v(c) val=vddval/2 cross = 19 targ v(f) val=vddval/2 cross= 15
.measure tran tplh_9 trig v(c) val=vddval/2 cross = 24 targ v(f) val=vddval/2 cross= 17
.measure tran tplh_10 trig v(b) val=vddval/2 cross = 21 targ v(f) val=vddval/2 cross= 19
.measure tran tplh_11 trig v(b) val=vddval/2 cross = 25 targ v(f) val=vddval/2 cross= 21
.measure tran tplh_12 trig v(b) val=vddval/2 cross = 27 targ v(f) val=vddval/2 cross= 23
.measure tran tplh_13 trig v(b) val=vddval/2 cross = 29 targ v(f) val=vddval/2 cross= 25
.measure tran tplh_14 trig v(c) val=vddval/2 cross = 33 targ v(f) val=vddval/2 cross= 27
.measure tran tplh_15 trig v(b) val=vddval/2 cross = 31 targ v(f) val=vddval/2 cross= 29
.measure tran tplh_16 trig v(b) val=vddval/2 cross = 33 targ v(f) val=vddval/2 cross= 31

.measure tpd param = max(tphl_1,max(tphl_2,max(tphl_3,max(tphl_4,max(tphl_5,max(tphl_6,max(tphl_7,max(tphl_8,max(tphl_9,max(tphl_10,max(tphl_11,max(tphl_12,max(tphl_13,max(tphl_14,max(tphl_15,max(tphl_16,max(tplh_1,max(tplh_2,max(tplh_3,max(tplh_4,max(tplh_5,max(tplh_6,max(tplh_7,max(tplh_8,max(tplh_9,max(tplh_10,max(tplh_11,max(tplh_12,max(tplh_13,max(tplh_14,max(tplh_15,tplh_16)))))))))))))))))))))))))))))))

.measure tran pdp param='av_power*tpd'

.measure stpow01 avg power from =  00.00n to =  7.9n
.measure stpow02 avg power from =  08.1n to =  12.9n
.measure stpow03 avg power from =  13.1n to =  14.9n
.measure stpow04 avg power from =  15.1n to =  16.9n
.measure stpow05 avg power from =  17.1n to =  17.9n
.measure stpow06 avg power from =  18.1n to =  18.9n
.measure stpow07 avg power from =  19.1n to =  19.9n
.measure stpow08 avg power from =  20.1n to =  20.9n
.measure stpow09 avg power from =  21.1n to =  21.9n
.measure stpow10 avg power from =  22.1n to =  22.9n
.measure stpow11 avg power from =  23.1n to =  30.9n
.measure stpow12 avg power from =  31.1n to =  34.9n
.measure stpow13 avg power from =  35.1n to =  38.9n
.measure stpow14 avg power from =  39.1n to =  41.9n
.measure stpow15 avg power from =  42.1n to =  42.9n
.measure stpow16 avg power from =  43.1n to =  43.9n
.measure stpow17 avg power from =  44.1n to =  47.9n
.measure stpow18 avg power from =  48.1n to =  48.9n
.measure stpow19 avg power from =  49.1n to =  49.9n
.measure stpow20 avg power from =  50.1n to =  50.9n
.measure stpow21 avg power from =  51.1n to =  55.9n
.measure stpow22 avg power from =  56.1n to =  56.9n
.measure stpow23 avg power from =  57.1n to =  58.9n
.measure stpow24 avg power from =  59.1n to =  59.9n
.measure stpow25 avg power from =  60.1n to =  60.9n
.measure stpow26 avg power from =  61.1n to =  61.9n
.measure stpow27 avg power from =  62.1n to =  63.9n
.measure stpow28 avg power from =  64.1n to =  64.9n
.measure stpow29 avg power from =  65.1n to =  65.9n
.measure stpow30 avg power from =  66.1n to =  66.9n
.measure stpow31 avg power from =  67.1n to =  67.9n
.measure stpow32 avg power from =  68.1n to =  69.9n
.measure stpow33 avg power from =  70.1n to =  100n


.measure tran static_power param = '(stpow01+stpow02+stpow03+stpow04+stpow05+stpow06+stpow07+stpow08+stpow09+stpow10+stpow11+stpow12+stpow13+stpow14+stpow15+stpow16+stpow17+stpow18+stpow19+stpow20+stpow21+stpow22+stpow23+stpow24+stpow25+stpow26+stpow27+stpow28+stpow29+stpow30+stpow31+stpow32+stpow33)/33'


.op
.end