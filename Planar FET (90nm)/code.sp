HW05 Q1 90nm NMOS
.protect
.lib './libraries/mm90.l' tt
.unprotect
.option post=2
*---------------------- Parameters
.param vddval  = 1.2
.param ground = 0
.param width = 120n
.param length = 100n

.param Rw = 133.33
.param Cw = 33.33f

*---------------------- NMOS Transistor Definition
* اتصال استاندارد: Drain=Positive, Source=ground, Bulk=Most Negative Voltage

.subckt First_inverter inp vx vdd ground
MQ1 vx inp ground ground nmos l=length w='5*width'
MQ2 vx inp vdd 		vdd  pmos l=length w='5*2.5*width'
.ends First_inverter

.subckt Last_inverter inp vy vdd ground
MQ1 vy inp ground ground nmos l=length w='30*width'
MQ2 vy inp vdd 		vdd  pmos l=length w='30*2.5*width'
.ends Last_inverter

.subckt Second_inveter inp vy vdd ground
MQ1 vy inp ground ground nmos l=length w='13*width'
MQ2 vy inp vdd 		vdd  pmos l=length w='13*2.5*width'
.ends Second_inveter

.subckt third_inveter inp vy vdd ground
MQ1 vy inp ground ground nmos l=length w='34*width'
MQ2 vy inp vdd 		vdd  pmos l=length w='34*2.5*width'
.ends Second_inveter

.subckt repeater_inveter inp vy vdd ground
MQ1 vy inp ground ground nmos l=length w='90*width'
MQ2 vy inp vdd 		vdd  pmos l=length w='90*2.5*width'
.ends repeater_inveter

Xinverter1 input v2  vdd ground First_inverter
Xinverter2 v15 output vdd ground Last_inverter
Xinverter3 v2 v3 vdd ground Second_inveter
Xinverter4 v3 v4 vdd ground third_inveter

Xinverter5 v5 v6 vdd ground repeater_inveter
Xinverter6 v7 v8 vdd ground repeater_inveter
Xinverter7 v9 v10 vdd ground repeater_inveter
Xinverter8 v11 v12 vdd ground repeater_inveter
Xinverter9 v13 v14 vdd ground repeater_inveter

Rwire1 v4 v5 Rw
Rwire2 v6 v7 Rw
Rwire3 v8 v9 Rw
Rwire4 v10 v11 Rw
Rwire5 v12 v13 Rw
Rwire6 v14 v15 Rw

Cwire0 v4 ground Cw
Cwire1 v5 ground Cw
Cwire2 v6 ground Cw
Cwire3 v7 ground Cw
Cwire4 v8 ground Cw
Cwire5 v9 ground Cw
Cwire6 v10 ground Cw
Cwire7 v11 ground Cw
Cwire8 v12 ground Cw
Cwire9 v13 ground Cw
Cwire10 v14 ground Cw
Cwire11 v15 ground Cw


*---------------------- Sources
Vdd  vdd  ground  dc  vddval

Vinput input ground PULSE(
+ 0      
+ 1      
+ 1p      
+ 10p    
+ 10p    
+ 2n
+ 4n
)
*----------------------- Transient Analysis
.tran 1p 30n

*----------------------- Delay Measurements
.measure tran TPLH TRIG v(input) VAL='vddval/2' cross=2  TARG v(output) VAL='vddval/2' cross=2
.measure tran TPHL TRIG v(input) VAL='vddval/2' cross=1  TARG v(output) VAL='vddval/2' cross=1

.measure tran TPD PARAM='(TPLH+TPHL)/2'

.measure tran av_power avg power from = 0n to 30n

.measure tran PDP PARAM='av_power*TPD'

.op
.end