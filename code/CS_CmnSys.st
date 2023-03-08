;======================================================================================================================================================
;Small Ki Blast System States (Prototype v1)
;======================================================================================================================================================
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Ki Shot Template (Tiny Ki [Android 18 Ki Spam])
[StateDef 40000]
type = A
physics = N
movetype = A
sprpriority = 3

[State 40000, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00080       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180180      ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 40000, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=200||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):= 16||1 ;Damage
trigger1 = var(2):= 15||1 ;Target, HitPauseTime
trigger1 = var(3):= -1||1 ;Target, StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60500||1;Explosion State
trigger1 = var(5):= 2 ||1   ;Explosion State RandomMod Adder
trigger1 = var(6):=000||1  ;RandomVelMulX*0.01 (Randomizes X Vel Slightly) [Value: 0-999]
trigger1 = var(7):=099||1  ;RandomVelMulY*0.01 (Randomizes Y Vel Slightly) [Value: 0-999]
trigger1 = var(8):= 60550||1;Ground Explosion (ChangeState for contacting the ground), set to 0 to disable.
trigger1 = var(9):=030||1  ;Target, PalFX Time
trigger1 = var(10):=000||1 ;Target, PalAdd R
trigger1 = var(11):=040||1 ;Target, PalAdd G
trigger1 = var(12):=120||1 ;Target, PalAdd B
trigger1 = var(13):=100||1 ;Target, PalSinAdd Time
trigger1 = var(18):= 1 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 3 ||1 ;Particle TimeMod

[State 40000, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.200||1 ;Scale.X
trigger1 = fvar(1):= 0.120||1 ;Scale.Y
trigger1 = fvar(2):= 8.000||1 ;Vel.X
trigger1 = fvar(3):= 0.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.100||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.000||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 40000, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 40000||1                       ;HitBox/Core Anim
trigger1 = var(21):= cond(!var(54),50805,var(54))||1;Ball
trigger1 = var(22):= 50807||1                       ;Sparkles

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 40000, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= var(55)||1 ;HitBox/Core
trigger1 = var(31):= var(55)||1 ;Ball
trigger1 = var(32):= var(55)||1 ;Sparkles
[State 40000, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Ball
trigger1 = var(42):= 010||1 ;Sparkles
[State 40000, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Ball
trigger1 = fvar(32):= 0.0||1 ;Sparkles

[State 40000, DestroySelf]
type = ChangeState
trigger1 = !time
value = 40099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Ki Shot Template (Small Ki [Trunks/Vegeta/Gohan Ki Spam])
[StateDef 40001]
type = A
physics = N
movetype = A
sprpriority = 3

[State 40001, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00090       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180180      ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 40001, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=200||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):= 20||1 ;Damage
trigger1 = var(2):= 15||1 ;Enemy HitPauseTime
trigger1 = var(3):= -1||1 ;P2StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60500||1;Explosion State
trigger1 = var(5):= 4 ||1   ;Explosion State RandomMod Adder
trigger1 = var(6):=000||1 ;RandomVelMulX*0.01 (Randomizes X Vel Slightly) [Value: 0-999]
trigger1 = var(7):=099||1 ;RandomVelMulY*0.01 (Randomizes Y Vel Slightly) [Value: 0-999]
trigger1 = var(8):= 60550||1;Ground Explosion (ChangeState for contacting the ground), set to 0 to disable.
trigger1 = var(9):=030||1  ;Target, PalFX Time
trigger1 = var(10):=000||1 ;Target, PalAdd R
trigger1 = var(11):=040||1 ;Target, PalAdd G
trigger1 = var(12):=120||1 ;Target, PalAdd B
trigger1 = var(13):=100||1 ;Target, PalSinAdd Time
trigger1 = var(18):= 1 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 3 ||1 ;Particle TimeMod

[State 40001, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.240||1 ;Scale.X
trigger1 = fvar(1):= 0.135||1 ;Scale.Y
trigger1 = fvar(2):= 9.000||1 ;Vel.X
trigger1 = fvar(3):= 0.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.100||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.000||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 40001, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 40001||1                       ;HitBox/Core Anim
trigger1 = var(21):= cond(!var(54),50805,var(54))||1;Ball
trigger1 = var(22):= 50807||1                       ;Sparkles

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 40001, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= var(55)||1 ;HitBox/Core
trigger1 = var(31):= var(55)||1 ;Ball
trigger1 = var(32):= var(55)||1 ;Sparkles
[State 40001, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Ball
trigger1 = var(42):= 010||1 ;Sparkles
[State 40001, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Ball
trigger1 = fvar(32):= 0.0||1 ;Sparkles

[State 40001, DestroySelf]
type = ChangeState
trigger1 = !time
value = 40099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Ki Shot Template (Medium Ki [Goku/Tien/Piccolo])
[StateDef 40002]
type = A
physics = N
movetype = A
sprpriority = 3

[State 40002, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00100       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180180      ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 40002, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=200||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):= 23||1 ;Damage
trigger1 = var(2):= 15||1 ;Enemy HitPauseTime
trigger1 = var(3):= -1||1 ;P2StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60501||1;Explosion State
trigger1 = var(5):= 3 ||1   ;Explosion State RandomMod Adder
trigger1 = var(6):=000||1 ;RandomVelMulX*0.01 (Randomizes X Vel Slightly) [Value: 0-999]
trigger1 = var(7):=099||1 ;RandomVelMulY*0.01 (Randomizes Y Vel Slightly) [Value: 0-999]
trigger1 = var(8):= 60551||1;Ground Explosion (ChangeState for contacting the ground), set to 0 to disable.
trigger1 = var(9):=030||1  ;Target, PalFX Time
trigger1 = var(10):=000||1 ;Target, PalAdd R
trigger1 = var(11):=040||1 ;Target, PalAdd G
trigger1 = var(12):=120||1 ;Target, PalAdd B
trigger1 = var(13):=100||1 ;Target, PalSinAdd Time
trigger1 = var(18):= 1 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 3 ||1 ;Particle TimeMod

[State 40002, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.280||1 ;Scale.X
trigger1 = fvar(1):= 0.165||1 ;Scale.Y
trigger1 = fvar(2):= 9.000||1 ;Vel.X
trigger1 = fvar(3):= 0.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.100||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.000||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 40002, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 40002||1                       ;HitBox/Core Anim
trigger1 = var(21):= cond(!var(54),50805,var(54))||1;Ball
trigger1 = var(22):= 50807||1                       ;Sparkles

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 40002, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= var(55)||1 ;HitBox/Core
trigger1 = var(31):= var(55)||1 ;Ball
trigger1 = var(32):= var(55)||1 ;Sparkles
[State 40002, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Ball
trigger1 = var(42):= 010||1 ;Sparkles
[State 40002, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Ball
trigger1 = fvar(32):= 0.0||1 ;Sparkles

[State 40002, DestroySelf]
type = ChangeState
trigger1 = !time
value = 40099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Ki Shot Template (Large Ki [Nail/Bojack/GarlicJr])
[StateDef 40003]
type = A
physics = N
movetype = A
sprpriority = 3

[State 40003, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00110       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180180      ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 40003, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=200||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):= 25||1 ;Damage
trigger1 = var(2):= 15||1 ;Enemy HitPauseTime
trigger1 = var(3):= -1||1 ;P2StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60500||1;Explosion State
trigger1 = var(5):= 4 ||1   ;Explosion State RandomMod Adder
trigger1 = var(6):=000||1 ;RandomVelMulX*0.01 (Randomizes X Vel Slightly) [Value: 0-999]
trigger1 = var(7):=099||1 ;RandomVelMulY*0.01 (Randomizes Y Vel Slightly) [Value: 0-999]
trigger1 = var(9):=030||1  ;Target, PalFX Time
trigger1 = var(10):=000||1 ;Target, PalAdd R
trigger1 = var(11):=040||1 ;Target, PalAdd G
trigger1 = var(12):=120||1 ;Target, PalAdd B
trigger1 = var(13):=100||1 ;Target, PalSinAdd Time
trigger1 = var(18):= 1 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 3 ||1 ;Particle TimeMod

[State 40003, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.320||1 ;Scale.X
trigger1 = fvar(1):= 0.200||1 ;Scale.Y
trigger1 = fvar(2):= 9.000||1 ;Vel.X
trigger1 = fvar(3):= 0.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.100||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.000||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 40003, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 40003||1                       ;HitBox/Core Anim
trigger1 = var(21):= cond(!var(54),50805,var(54))||1;Ball
trigger1 = var(22):= 50807||1                       ;Sparkles

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 40003, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= var(55)||1 ;HitBox/Core
trigger1 = var(31):= var(55)||1 ;Ball
trigger1 = var(32):= var(55)||1 ;Sparkles
[State 40003, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Ball
trigger1 = var(42):= 010||1 ;Sparkles
[State 40003, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Ball
trigger1 = fvar(32):= 0.0||1 ;Sparkles

[State 40003, DestroySelf]
type = ChangeState
trigger1 = !time
value = 40099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Ki Shot GetHit(PP Adjust)
[StateDef 40090]
type     = U
physics  = U
movetype = H
;CS_CMNSYS_ID:
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.
;CS_CMNSYS gethitvar:
;fall.envshake.freq = Player ID
;fall.envshake.ampl = var(58); CMNSYS_PP
;fall.envshake.phase = var(59); CMNSYS_ID

[State 40090, NotHitBy: All]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
[State 40090, PosFreeze: GetHit]
type = PosFreeze
trigger1 = 1
value = 1

[State 40090, VarSet: PPAdjust vs CS_CommonSysProj]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) = [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = var(58):=var(58)-gethitvar(fall.envshake.ampl)

[State 40090, VarSet: PPAdjust vs Any.Target]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) != [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = gethitvar(damage)<30      ;assumed basic
trigger1 = var(58):=var(58)-100
trigger2 = gethitvar(damage)=[30,129];assumed special
trigger2 = var(58):=var(58)-300
trigger3 = gethitvar(damage)>=130    ;assumed hyper
trigger3 = var(58):=var(58)-1000
trigger4 = var(58):=var(58)-99999    ;failsafe, assume destroyself

[State 40090, ChangeState: CommonFX-Explosion]
type = Changestate
triggerall = !time
trigger1 = var(58) <= 0
trigger2 = numtarget
trigger2 = !(target, IsHelper)
value = var(4)+random%var(5)

[State 40090, ChangeState: CommonFX-PreviousState]
type = Changestate
triggerall = !time
trigger1 = var(58) > 0
value = 40099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Ki Shot Execute
[StateDef 40099]
type = A
physics = N
movetype = A
anim = var(20)
ctrl = 0

[State 40099, PosFreeze: GetHit]
type = PosFreeze
triggerall = prevstateno = 40090
trigger1 = time=[0,1] 
value = 1

[State 40099, VelSet];Updates Velocity FVars as well.
type = VelSet
trigger1 = !time
x = cond(var(6),(fvar(2):=fvar(2)-var(6)*0.005)+(random%var(6)*0.01),fvar(2))
y = cond(var(7),(fvar(3):=fvar(3)-var(7)*0.005)+(random%var(7)*0.01),fvar(3))

[State 40099, VelAdd: Accel]
type = VelAdd
trigger1 = 1
x = cond(var(6),fvar(2)*fvar(6),fvar(4))
y = cond(var(7),fvar(3)*fvar(7),fvar(5))

[State 40099, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(time*fvar(30)))%180)

[State 40099, Explod: Ki]
type = Explod
trigger1 = 1
anim = var(21)
id = 40099
postype = p1
pos = 0,0
sprpriority = 2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(31)>=180,var(31),(var(31)+random%(var(41)+1)+floor(time*fvar(31)))%180)
scale = fvar(0),fvar(1)

[State 40099, Explod: Particles]
type = Explod
triggerall = time>=var(19)
trigger1 = time%var(19)=0
anim = var(22)
id = 40099
postype = p1
pos = -12,-4+random%9
sprpriority = 2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(time*fvar(32)))%180)
scale = fvar(20):=fvar(0)*0.1+0.00125*(random%21),fvar(20)
angle = random%360
vel = 0.0+(random%21)*0.1,-1.0+(random%21)*0.1
accel = (random%11)*0.01,-0.125+(random%26)*0.01

[State 40099, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
pausemovetime = 65535
supermovetime = 65535

[State 40099, AttackDist]
type = AttackDist
trigger1 = 1
value = 40

[State 40099, HitDef]
type = HitDef
trigger1 = !time 
attr = S, NP
animtype  = Light
priority = 1, Hit
damage = ceil(var(1)*root,fvar(2)),ceil((var(1)*0.2)*root,fvar(2))
hitflag = MAFD
guardflag = MA
pausetime = 1,var(2)
sparkno = -1
sparkxy = 0,0
hitsound   = S610,0
guardsound = S610,0
ground.type = Low
ground.slidetime = 16
ground.hittime  = 16
ground.velocity = -8, 0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.velocity = -8, -4
getpower = 0
givepower = 0
palfx.time = var(9)
palfx.add = var(10),var(11),var(12)
palfx.sinadd = -var(10),-var(11),-var(12), var(13)
fall.envshake.freq = ID
fall.envshake.ampl = var(58)
fall.envshake.phase = var(59)

[State 40099, NoHit]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT
time = 1
[State 40099, HitOverride: ProjHitLoop]
type = HitOverride
trigger1 = 1
attr = SCA,NP,SP,HP
time = 1
stateno = 40090
ignorehitpause = 1

[State 40099, ChangeState: HitEnemyLoop]
type = ChangeState
trigger1 = MoveContact
value = 40090
[State 40099, ChangeState:CommonFX-Explosion]
type = ChangeState
trigger1 = MoveReversed
value = var(4)+random%var(5)

[State 40099, PosSet]
type = PosSet
triggerall = var(8)
trigger1 = pos y >0
y = 0
[State 40099, PlaySND]
type = PlaySnd
triggerall = var(8)
trigger1 = pos y >=0
value = 610,2
persistant = 0
[State 40099, ChangeState: CommonFX-Ground Explosion]
type = Changestate
triggerall = var(8)
trigger1 = pos y >=0
value = var(8)

[State 40099, DestroySelf]
type = DestroySelf
trigger1 = time >= var(0)
trigger2 = frontedgebodydist < -90
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Special Ki Blast Template (Masenko)
[StateDef 41001]
type = A
physics = N
movetype = A
sprpriority = 3

[State 41001, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00340       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180182      ||1 ;CS-Cmn_Sys ID

[State 41001, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=200||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):=080||1 ;Damage
trigger1 = var(2):= 15||1 ;Target, HitPauseTime
trigger1 = var(3):= -1||1 ;Target, StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60503||1;Explosion State
trigger1 = var(5):= 1 ||1   ;Explosion State RandomMod Adder (1-X within state range)
trigger1 = var(6):=000||1  ;RandomVelMulX*0.01 (Randomizes X Vel Slightly) [Value: 0-999]
trigger1 = var(7):=000||1  ;RandomVelMulY*0.01 (Randomizes Y Vel Slightly) [Value: 0-999]
trigger1 = var(8):= 60553||1;Ground Explosion (ChangeState for contacting the ground), set to 0 to disable.
trigger1 = var(9):=030||1  ;Target, PalFX Time
trigger1 = var(10):=100||1 ;Target, PalAdd R
trigger1 = var(11):=060||1 ;Target, PalAdd G
trigger1 = var(12):=000||1 ;Target, PalAdd B
trigger1 = var(13):=100||1 ;Target, PalSinAdd Time
trigger1 = var(18):= 1 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 2 ||1 ;Particle TimeMod

[State 41001, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.160||1 ;Scale.X
trigger1 = fvar(1):= 0.160||1 ;Scale.Y
trigger1 = fvar(2):= 12.00||1 ;Vel.X
trigger1 = fvar(3):= 0.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.000||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.000||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0
trigger1 = fvar(10):= 23.0||1;Electricity Spawn Radius

[State 41001, AI.VelYFix]
type = NULL
triggerall = root,AILevel
trigger1 = fvar(3):= cond(root,p2bodydist y<=-70,-4.4,cond(root,p2bodydist y >= 30,4.4,0.000))||1;Vel.Y(AI) - Trunkz Finish Buster Aiming

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 41001, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 40006||1                       ;HitBox/Core Anim
trigger1 = var(21):= cond(!var(54),50805,var(54))||1;Ki Ball Anim
trigger1 = var(22):= 61100||1                       ;Particles Anim (set to 0 to disable)
trigger1 = var(23):= 60960||1                       ;Electric Anims (set to 0 to disable) has hardcoded randmod adder on anim in the emitter state.

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 41001, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= 027||1 ;HitBox/Core
trigger1 = var(31):= 027||1 ;Ball
trigger1 = var(32):= 027||1 ;Particles
trigger1 = var(33):= 020||1 ;Electicity
[State 41001, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Ball
trigger1 = var(42):= 010||1 ;Particles
trigger1 = var(43):= 015||1 ;Electicity
[State 41001, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Ball
trigger1 = fvar(32):= 0.0||1 ;Particles
trigger1 = fvar(33):= 0.0||1 ;Electicity

[State 41001, DestroySelf]
type = ChangeState
trigger1 = !time
value = 41099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Special Ki Blast GetHit(PP Adjust)
[StateDef 41090]
type     = U
physics  = U
movetype = H
;CS_CMNSYS_ID:
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.
;CS_CMNSYS gethitvar:
;fall.envshake.freq = Player ID
;fall.envshake.ampl = var(58); CMNSYS_PP
;fall.envshake.phase = var(59); CMNSYS_ID

[State 41090, NotHitBy: All]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
[State 41090, PosFreeze: GetHit]
type = PosFreeze
trigger1 = 1
value = 1

[State 41090, VarSet: PPAdjust vs CS_CommonSysProj]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) = [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = var(58):=var(58)-gethitvar(fall.envshake.ampl)

[State 41090, VarSet: PPAdjust vs Any.Target]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) != [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = gethitvar(damage)<30      ;assumed basic
trigger1 = var(58):=var(58)-100
trigger2 = gethitvar(damage)=[30,129];assumed special
trigger2 = var(58):=var(58)-300
trigger3 = gethitvar(damage)>=130    ;assumed hyper
trigger3 = var(58):=var(58)-1000
trigger4 = var(58):=var(58)-99999    ;failsafe, assume destroyself

[State 41090, ChangeState: CommonFX-Explosion]
type = Changestate
triggerall = !time
trigger1 = var(58) <= 0
trigger2 = numtarget
trigger2 = !(target, IsHelper)
value = var(4)+random%var(5)

[State 41090, ChangeState: CommonFX-PreviousState]
type = Changestate
triggerall = !time
trigger1 = var(58) > 0
value = 41099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Special Ki Blast Execute
[StateDef 41099]
type = A
physics = N
movetype = A
anim = var(20)
ctrl = 0

[State 41099, PosFreeze: GetHit]
type = PosFreeze
triggerall = prevstateno = 40090
trigger1 = time=[0,1] 
value = 1

[State 41099, VelSet];Updates Velocity FVars as well.
type = VelSet
trigger1 = !time
x = cond(var(6),(fvar(2):=fvar(2)-var(6)*0.005)+(random%var(6)*0.01),fvar(2))
y = cond(var(7),(fvar(3):=fvar(3)-var(7)*0.005)+(random%var(7)*0.01),fvar(3))

[State 41099, VelAdd: Accel]
type = VelAdd
trigger1 = 1
x = cond(var(6),fvar(2)*fvar(6),fvar(4))
y = cond(var(7),fvar(3)*fvar(7),fvar(5))

[State 41099, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(time*fvar(30)))%180)

[State 41099, Explod: Ki]
type = Explod
trigger1 = 1
anim = var(21)
id = 40099
postype = p1
pos = 0,0
sprpriority = 2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(31)>=180,var(31),(var(31)+random%(var(41)+1)+floor(time*fvar(31)))%180)
scale = fvar(0),fvar(1)

[State 41099, Explod: Particles]
type = Explod
triggerall = time>=var(19)
trigger1 = time%var(19)=0
anim = var(22)
id = 40099
postype = p1
pos = -12,-4+random%9
sprpriority = 2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(time*fvar(32)))%180)
scale = fvar(20):=fvar(0)*0.1+0.00125*(random%21),fvar(20)
angle = random%360
vel = 0.0+(random%21)*0.1,-1.0+(random%21)*0.1
accel = (random%11)*0.01,-0.125+(random%26)*0.01

[State 41099, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
pausemovetime = 65535
supermovetime = 65535

[State 41099, AttackDist]
type = AttackDist
trigger1 = 1
value = 40

[State 41099, HitDef]
type = HitDef
trigger1 = !time 
attr = S, SP
animtype  = Light
priority = 1, Hit
damage = ceil(var(1)*root,fvar(2)),ceil((var(1)*0.2)*root,fvar(2))
hitflag = MAFD
guardflag = MA
pausetime = 1,var(2)
sparkno = -1
sparkxy = 0,0
hitsound   = S610,0
guardsound = S610,0
ground.type = Low
ground.slidetime = 16
ground.hittime  = 16
ground.velocity = -8, 0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.velocity = -8, -4
getpower = 0
givepower = 0
palfx.time = var(9)
palfx.add = var(10),var(11),var(12)
palfx.sinadd = -var(10),-var(11),-var(12), var(13)
fall.envshake.freq = ID
fall.envshake.ampl = var(58)
fall.envshake.phase = var(59)

[State 41099, NoHit]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT
time = 1
[State 41099, HitOverride: ProjHitLoop]
type = HitOverride
trigger1 = 1
attr = SCA,NP,SP,HP
time = 1
stateno = 41090
ignorehitpause = 1

[State 41099, ChangeState: HitEnemyLoop]
type = ChangeState
trigger1 = MoveContact
value = 41090
[State 41099, ChangeState:CommonFX-Explosion]
type = ChangeState
trigger1 = MoveReversed
value = var(4)+random%var(5)

[State 41099, PosSet]
type = PosSet
triggerall = var(8)
trigger1 = pos y >0
y = 0
[State 41099, PlaySND]
type = PlaySnd
triggerall = var(8)
trigger1 = pos y >=0
value = 610,2
persistant = 0
[State 41099, ChangeState: CommonFX-Ground Explosion]
type = Changestate
triggerall = var(8)
trigger1 = pos y >=0
value = var(8)

[State 41099, DestroySelf]
type = DestroySelf
trigger1 = time >= var(0)
trigger2 = frontedgebodydist < -90
;------------------------------------------------------------------------------------------------------------------------------------------------------
;======================================================================================================================================================
;Hyper Ki Blast System States (Prototype v1)
;======================================================================================================================================================
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Hyper Ki Blast Template (Finish Buster)
[StateDef 42000]
type = A
physics = N
movetype = A
sprpriority = 3

[State 42000, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 01000       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180182      ||1 ;CS-Cmn_Sys ID

[State 42000, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=200||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):=200||1 ;Damage
trigger1 = var(2):= 15||1 ;Target, HitPauseTime
trigger1 = var(3):= -1||1 ;Target, StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60506||1;Explosion State
trigger1 = var(5):= 1 ||1   ;Explosion State RandomMod Adder (1-X within state range)
trigger1 = var(6):=000||1  ;RandomVelMulX*0.01 (Randomizes X Vel Slightly) [Value: 0-999]
trigger1 = var(7):=000||1  ;RandomVelMulY*0.01 (Randomizes Y Vel Slightly) [Value: 0-999]
trigger1 = var(8):= 60556||1;Ground Explosion (ChangeState for contacting the ground), set to 0 to disable.
trigger1 = var(9):=030||1  ;Target, PalFX Time
trigger1 = var(10):=000||1 ;Target, PalAdd R
trigger1 = var(11):=040||1 ;Target, PalAdd G
trigger1 = var(12):=120||1 ;Target, PalAdd B
trigger1 = var(13):=100||1 ;Target, PalSinAdd Time
trigger1 = var(18):= 1 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 2 ||1 ;Particle TimeMod

[State 42000, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.200||1 ;Scale.X
trigger1 = fvar(1):= 0.200||1 ;Scale.Y
trigger1 = fvar(2):= 12.600||1 ;Vel.X
trigger1 = fvar(3):= 0.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.200||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.000||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0

[State 42000, AI.VelYFix]
type = NULL
triggerall = root,AILevel
trigger1 = fvar(3):= cond(root,p2bodydist y<=-70,-4.4,cond(root,p2bodydist y >= 30,4.4,0.000))||1;Vel.Y(AI) - Trunkz Finish Buster Aiming

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 42000, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 40006||1                       ;HitBox/Core Anim
trigger1 = var(21):= cond(!var(54),50805,var(54))||1;Ball
trigger1 = var(22):= 50807||1                       ;Particles Anim (set to 0 to disable)
trigger1 = var(23):= 0||1                           ;Electric Anim  (set to 0 to disable) has hardcoded values on emitter.

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 42000, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= var(55)||1 ;HitBox/Core
trigger1 = var(31):= var(55)||1 ;Ball
trigger1 = var(32):= var(55)||1 ;Sparkles
trigger1 = var(43):= 105||1 ;Electicity
[State 42000, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Ball
trigger1 = var(42):= 010||1 ;Sparkles
trigger1 = var(43):= 000||1 ;Electicity
[State 42000, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Ball
trigger1 = fvar(32):= 0.0||1 ;Sparkles
trigger1 = fvar(33):= 0.0||1 ;Electicity

[State 42000, DestroySelf]
type = ChangeState
trigger1 = !time
value = 42099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Hyper Ki Blast Template (Masenko)
[StateDef 42001]
type = A
physics = N
movetype = A
sprpriority = 3

[State 42001, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 01000       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180182      ||1 ;CS-Cmn_Sys ID

[State 42001, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=200||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):=200||1 ;Damage
trigger1 = var(2):= 15||1 ;Target, HitPauseTime
trigger1 = var(3):= -1||1 ;Target, StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60506||1;Explosion State
trigger1 = var(5):= 1 ||1   ;Explosion State RandomMod Adder (1-X within state range)
trigger1 = var(6):=000||1  ;RandomVelMulX*0.01 (Randomizes X Vel Slightly) [Value: 0-999]
trigger1 = var(7):=000||1  ;RandomVelMulY*0.01 (Randomizes Y Vel Slightly) [Value: 0-999]
trigger1 = var(8):= 60556||1;Ground Explosion (ChangeState for contacting the ground), set to 0 to disable.
trigger1 = var(9):=030||1  ;Target, PalFX Time
trigger1 = var(10):=000||1 ;Target, PalAdd R
trigger1 = var(11):=040||1 ;Target, PalAdd G
trigger1 = var(12):=120||1 ;Target, PalAdd B
trigger1 = var(13):=100||1 ;Target, PalSinAdd Time
trigger1 = var(18):= 1 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 2 ||1 ;Particle TimeMod

[State 42001, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.220||1 ;Scale.X
trigger1 = fvar(1):= 0.220||1 ;Scale.Y
trigger1 = fvar(2):= 16.00||1 ;Vel.X
trigger1 = fvar(3):= 0.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.000||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.000||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0
trigger1 = fvar(10):= 23.0||1;Electricity Spawn Radius

[State 42001, AI.VelYFix]
type = NULL
triggerall = root,AILevel
trigger1 = fvar(3):= cond(root,p2bodydist y<=-70,-4.4,cond(root,p2bodydist y >= 30,4.4,0.000))||1;Vel.Y(AI) - Trunkz Finish Buster Aiming

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 42001, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 40006||1                       ;HitBox/Core Anim
trigger1 = var(21):= cond(!var(54),50805,var(54))||1;Ki Ball Anim
trigger1 = var(22):= 61100||1                       ;Particles Anim (set to 0 to disable)
trigger1 = var(23):= 60960||1                       ;Electric Anims (set to 0 to disable) has hardcoded randmod adder on anim in the emitter state.

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 42001, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= 027||1 ;HitBox/Core
trigger1 = var(31):= 027||1 ;Ball
trigger1 = var(32):= 027||1 ;Particles
trigger1 = var(33):= 020||1 ;Electicity
[State 42001, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Ball
trigger1 = var(42):= 010||1 ;Particles
trigger1 = var(43):= 015||1 ;Electicity
[State 42001, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Ball
trigger1 = fvar(32):= 0.0||1 ;Particles
trigger1 = fvar(33):= 0.0||1 ;Electicity

[State 42001, DestroySelf]
type = ChangeState
trigger1 = !time
value = 42099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Hyper Ki Shot GetHit(PP Adjust)
[StateDef 42090]
type     = U
physics  = U
movetype = H
;CS_CMNSYS_ID:
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.
;CS_CMNSYS gethitvar:
;fall.envshake.freq = Player ID
;fall.envshake.ampl = var(58); CMNSYS_PP
;fall.envshake.phase = var(59); CMNSYS_ID

[State 42090, NotHitBy: All]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
[State 42090, PosFreeze]
type = PosFreeze
trigger1 = 1
value = 1

[State 42090, VarSet: PPAdjust vs CS_CommonSysProj]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) = [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = var(58):=var(58)-gethitvar(fall.envshake.ampl)

[State 42090, VarSet: PPAdjust vs Any.Target]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) != [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = gethitvar(damage)<30      ;assumed basic
trigger1 = var(58):=var(58)-100
trigger2 = gethitvar(damage)=[30,129];assumed special
trigger2 = var(58):=var(58)-300
trigger3 = gethitvar(damage)>=130    ;assumed hyper
trigger3 = var(58):=var(58)-1000
trigger4 = var(58):=var(58)-99999    ;failsafe, assume destroyself

[State 42090, ChangeState: CommonFX-Explosion]
type = Changestate
triggerall = !time
trigger1 = var(58) <= 0
trigger2 = numtarget
trigger2 = !(target, IsHelper)
value = var(4)+random%var(5)

[State 42090, ChangeState: CommonFX-PreviousState]
type = Changestate
triggerall = !time
trigger1 = var(58) > 0
value = 42099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Hyper Ki Blast Execute
[StateDef 42099]
type = A
physics = N
movetype = A
anim = var(20)
ctrl = 0

[State 42099, PosFreeze: GetHit]
type = PosFreeze
triggerall = prevstateno = 42090
trigger1 = time=[0,1] 
value = 1

[State 42099, VelSet];Updates Velocity FVars as well.
type = VelSet
trigger1 = !time
x = cond(var(6),(fvar(2):=fvar(2)-var(6)*0.005)+(random%var(6)*0.01),fvar(2))
y = cond(var(7),(fvar(3):=fvar(3)-var(7)*0.005)+(random%var(7)*0.01),fvar(3))

[State 42099, VelAdd: Accel]
type = VelAdd
trigger1 = 1
x = cond(var(6),fvar(2)*fvar(6),fvar(4))
y = cond(var(7),fvar(3)*fvar(7),fvar(5))

[State 42099, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(time*fvar(30)))%180)

[State 42099, Explod: Ki]
type = Explod
triggerall = var(21)
trigger1 = 1
anim = var(21)
id = 40099
postype = p1
pos = 0,0
sprpriority = 2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(31)>=180,var(31),(var(31)+random%(var(41)+1)+floor(time*fvar(31)))%180)
scale = fvar(0),fvar(1)
angle = random%360

[State 42099, Explod: Particles]
type = Explod
triggerall = var(22)
triggerall = time>=var(19)
trigger1 = time%var(19)=0
anim = var(22)
id = 40099
postype = p1
pos = (-100+random%201)*fvar(0),(-100+random%201)*fvar(1)
sprpriority = 2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(time*fvar(32)))%180)
scale = fvar(20):=fvar(0)*0.5+0.00125*(random%21),fvar(20)
angle = random%360
vel = 0.0+(random%21)*0.1,-1.0+(random%21)*0.1
accel = (random%11)*0.01,-0.125+(random%26)*0.01

[State 42099, Explod: Electricity]
type = Explod
triggerall = var(23)
triggerall = time>=var(19)
trigger1 = random%var(19)=0
trigger1 = fvar(20):= (random%360)*pi/180||1      ;Angle_in_Radians
anim = var(23)+random%6
id = var(23)
postype = p1
pos = floor(fvar(10)*cos(fvar(20))),-floor(fvar(10) * sin(fvar(20)))
sprpriority = 3
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(33)>=180,var(33),(var(33)+random%(var(43)+1)+floor(time*fvar(33)))%180)
scale = 0.5,0.5
angle = random%360

[State 42099, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
pausemovetime = 65535
supermovetime = 65535

[State 42099, NoHit]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 42099, AttackDist]
type = AttackDist
trigger1 = 1
value = 40

[State 42099, HitDef]
type = HitDef
trigger1 = 1
attr = S, HP
animtype  = Hard
priority = 1, Hit
damage = ceil(var(1)*root,fvar(2)),ceil((var(1)*0.2)*root,fvar(2))
hitflag = MAFD
guardflag = MA
pausetime = 1,var(2)
sparkno = -1
sparkxy = 0,0
hitsound   = S610,2
guardsound = S610,2
ground.type = High
ground.slidetime = 16
ground.hittime  = 16
ground.velocity = -12, -4.0+vel y
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.velocity = -12, -4.0+vel y
fall = 1
fall.recover = 0
getpower = 0
givepower = 0
palfx.time = var(9)
palfx.add = var(10),var(11),var(12)
palfx.sinadd = -var(10),-var(11),-var(12), var(13)
envshake.time = 17
envshake.freq = 140
envshake.ampl = 3
envshake.phase = 90
id=180182
fall.envshake.freq = ID
fall.envshake.ampl = var(58)
fall.envshake.phase = var(59)

[State DEBUG: DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "CSCMNSYS_pp=%d,CSCMNSYS_ID=%d"
params = var(58),var(59)

[State 42099, NoHit]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT
time = 1
[State 42099, HitOverride: ProjHitLoop]
type = HitOverride
trigger1 = 1
attr = SCA,NP,SP,HP
time = 1
stateno = 42090
ignorehitpause = 1

[State 42099, ChangeState: HitEnemyLoop]
type = ChangeState
trigger1 = MoveContact
value = 42090
[State 42099, ChangeState:CommonFX-Explosion]
type = ChangeState
trigger1 = MoveReversed
value = var(4)+random%var(5)

[State 42099, PosSet]
type = PosSet
triggerall = var(8)
trigger1 = pos y >0
y = 0
[State 42099, PlaySND]
type = PlaySnd
triggerall = var(8)
trigger1 = pos y >=0
value = 610,2
persistant = 0

[State 42099, ChangeState: CommonFX-Ground Explosion]
type = Changestate
triggerall = var(8)
trigger1 = pos y >=0
value = var(8)

[State 42099, DestroySelf]
type = DestroySelf
trigger1 = time >= var(0)
trigger2 = frontedgebodydist < -90

;------------------------------------------------------------------------------------------------------------------------------------------------------
;Ki Shot EnemyHit(PP Adjust) (Unused, saved for backup)
[StateDef 42095]
type = U
physics = U
movetype = A
hitdefpersist=1
movehitpersist=1

[State 42095, VarSet: PPAdjust vs CS_CMNSYS.Proj,Target]
type = NULL
triggerall = numtarget
triggerall = !time && target,var(59)-180180=[-1,9]
trigger1 = var(58):=var(58)-target,var(58)
;trigger1 = target,var(59)-180180=-1
;trigger1 = target,var(59)-180180=0
;trigger2 = target,var(59)-180180=4
;trigger3 = target,var(59)-180180=5
;trigger4 = target,var(59)-180180=6
;trigger5 = target,var(59)-180180=7
;trigger6 = target,var(59)-180180=8
;trigger7 = target,var(59)-180180=9

[State 42095, VarSet: PPAdjust vs Any.Target]
type = NULL
triggerall = numtarget
triggerall = !time && target,var(59)-180180!=[-1,9]
trigger1 = target,gethitvar(damage)<=25    ;assumed basic
trigger1 = var(58):=var(58)-100
trigger2 = target,gethitvar(damage)=[26,99];assumed special
trigger2 = var(58):=var(58)-300
trigger3 = target,gethitvar(damage)>=100   ;assumed hyper
trigger3 = var(58):=var(58)-1000
trigger4 = var(58):=var(58)-1999

;[State 42095, VarSet: PPAdjust vs Any.Proj.NoTarget]
;type = NULL
;triggerall = !numtarget
;trigger1 = var(58):=var(58)-100

[State 42090, VarSet: PPAdjust vs CS_CommonSysProj]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) = [180180,180189]
triggerall = var(59) = [180180,180184]
trigger1 = var(58):=var(58)-gethitvar(fall.envshake.ampl)
;fall.envshake.freq = Player ID
;fall.envshake.ampl = var(58); CMNSYS_PP
;fall.envshake.phase = var(59); CMNSYS_ID
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 42095, VarSet: PPAdjust vs Any.Proj]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) != [180179,180189]
triggerall = var(59) = [180180,180184]
trigger1 = gethitvar(damage)<=25    ;assumed basic
trigger1 = var(58):=var(58)-100
trigger2 = gethitvar(damage)=[26,99];assumed special
trigger2 = var(58):=var(58)-300
trigger3 = gethitvar(damage)>=100   ;assumed hyper
trigger3 = var(58):=var(58)-1000
trigger4 = var(58):=var(58)-1499 ;failsafe

[State 42095, ChangeState: CommonFX-Explosion]
type = Changestate
triggerall = !time
trigger1 = var(58) <= 0
trigger2 = numtarget
trigger2 = !(target, IsHelper)
value = var(4)+random%var(5)

[State 42095, ChangeState: PreviousState]
type = Changestate
triggerall = !time
trigger1 = var(58) > 0
value = 42099
;======================================================================================================================================================
;Beam System States (Prototype v1)
;======================================================================================================================================================
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Template Hyper Beam User State [Default Template] (Copy this state into your characters own CNS/ST to make a new beam)
[StateDef 49999]
type    = S
movetype= A
physics = N
ctrl    = 0
velset  = 0,0
anim    = 69999 ;Empty/Invisible/-1 Animation

;Example beam/line:  
;&O===================D
;&     -==============D
;&: Represents your character that fired the beam.
;D: Beam Head
;=: Beam Slice/Body/Shaft
;-: Beam Tail 1 (may be important for "push" beams, otherwise set it the same is Beam Tail 2)
;O: Beam Tail 2 (in hands)
;Note: The origin(x0,y0) position of the beam is the head.

;Define these vars to adjust the beam easily
;You can override where these are used manually in the code, but changing things here should be faster.
[State 49999, VarSet: UserVars]
type = NULL
triggerall = !time
trigger1 = var(0):= 120    || 1 ;Life Time (time until beam enters its death state)
trigger1 = var(1):= 50000  || 1 ;Anim: Head   (Beam tip of the beam projects outwards)
trigger1 = var(2):= 50002  || 1 ;Anim: Slice  (Beam Middle/Shaft, generally 1 pixel wide)
trigger1 = var(3):= 50003  || 1 ;Anim: Tail 1 (Beam Tail)
trigger1 = var(4):= 50004  || 1 ;Anim: Tail 2 (Beam Tail if Beam is Held in Hands)
trigger1 = var(5):= 0      || 1 ;Beam Mode- [0: Penetrate] [1: Push]
trigger1 = var(6):= 13     || 1 ;Beam Radius (the thickness of the beam)
trigger1 = var(7):= 50060  || 1 ;State: Hitbox Helper (defines the Hitdef and hit Animations)
trigger1 = var(8):= 10     || 1 ;Max Hits Per Target
trigger1 = var(9):= 8      || 1 ;Default HitBox Helper HitDelay
trigger1 = var(10):= 50080 || 1 ;State: Death State(ChangeState to kill off the beam)
trigger1 = var(11):= 16    || 1 ;Death Time (time until death state ends)
trigger1 = var(12):= 50010 || 1 ;State: Render State (Use default for simple beams, if you desire special explods added to your beam copy the default and make a custom render state)
trigger1 = var(13):= 50000 || 1 ;State: BeamSys Init Loop (generally never change, unless you need to change the statenos of the beamSys)
trigger1 = var(14):= 30    || 1 ;Beam Clip Offset Correction. When 0 beam to hit only in the range of the stretched beam slice. If Beam Tail is large you may need to give this a larger value (in pixels), covers both X and Y.
trigger1 = var(15):= parent,var(45)||1;RemapPalNo
trigger1 = var(20):= 36    || 1 ;Damage Per Hit
trigger1 =fvar(30):= 0.20  || 1 ;Explod Scale X&Y (if you need different scales then replace the var(30) refs in the code below)
trigger1 =fvar(31):= 15.00 || 1 ;X-Velocity
trigger1 =fvar(32):= 00.00 || 1 ;Y-Velocity
trigger1 =fvar(33):= 01.00 || 1 ;Death State Tail Velocity Multiplier (used only for Push beams)
;Note: Angle is based off the velocities in the code, so no need to worry about adjusting the angle!
;var(15-39)  {Unused}
;fvar(33-39) {Unused}
;var(40-49)  {reserved}
;40: Time (resets to 0 when changing from Main Loop to death state)
;41:Enemy Clipped
;42:Enemy Contact
;43:Enemy Detection Iterator
;44:Hit Counter
;47-48:Death State Fade-to-Black PalFX handling based off magnitude or time
;fvar(0-27){Reserved}
;26: Previous Magnitude, 27: Prev-Current Mag
;24:Min X-clip point, 25:Min Y-clip point, 26:Max X-clip point, 27:Max Y-clip point
;28: PrevMagnitude 29:

[State 49999, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent, Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 01000       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180192      ||1 ;CS-Cmn_Sys ID

[State 49999, RemapPal]
type = RemapPal
trigger1 = 1
source = 60000,999
dest = 60000,100

[State 49999, ChangeState: Beam_System_Init] 
type = ChangeState
trigger1 = !time
value = var(13) ;Beam System Init State
;---------------------------------------------------------------------------
;Beam System - Main Loop State: Initialize & Calculate Line
[StateDef 50000]
type    = U
movetype= U
physics = U

[State 50000, ChangeState: Death_State];Go to Beam Death State
type = ChangeState
trigger1 = var(40)>=var(0)                                      ;Lifetime reached
trigger2 = var(8)<=var(44)                                      ;Maxhits reached
trigger3 = frontedgebodydist < -2500 || backedgebodydist < -2500;Way past edge of screen (failsafe)
trigger4 = root,movetype=H                                      ;Parent has been hit.
trigger5 = var(58)<= 0                                          ;CS-Cmn_Sys PP
value = cond(var(58)>0,var(10),50081)

[State 50000, VarSet: Init];Basic Variable Initialization
type = NULL
triggerall = !var(40)
trigger1 = var(40):= 0||1                                                 ;Time (Loop Count)
trigger1 = var(44):= 0||1                                                 ;Hit Count
trigger1 = var(49):= 48||1                                                ;NumHelpers to check (multiply value by 2 for actual value, value*2 must not exceed 2500)
trigger1 = fvar(0):= (parent,Pos X+CameraPos X)-(Pos X+CameraPos X)||1    ;Origin PosX Relative to Parent
trigger1 = fvar(1):= parent, pos y - pos y||1                             ;PosY Relative to Parent
trigger1 = fvar(2):= pos x+CameraPos X||1                                 ;X-Origin
trigger1 = fvar(3):= pos y||1                                             ;Y-Origin
[State 50000, VarSet: Orientation_Calulations];Line Drawing Calculations (and Enemy Iter Reset)
type = NULL
trigger1 = fvar(4):= (pos x+CameraPos X)||1                               ;Current X
trigger1 = fvar(5):= (pos y)||1                                           ;Current Y
trigger1 = fvar(6):= (fvar(4)-fvar(2))||1                                 ;Dist X
trigger1 = fvar(7):= -(fvar(5)-fvar(3))||1                                ;Dist Y
trigger1 = fvar(8):= (fvar(6)*fvar(6)+fvar(7)*fvar(7))**0.5||1            ;Magnitude
trigger1 = fvar(9):= cond(abs(fvar(8))>0,fvar(6)/fvar(8),fvar(9))||1      ;Unit X
trigger1 = fvar(10):= cond(abs(fvar(8))>0,fvar(7)/fvar(8),fvar(10))||1    ;Unit Y
trigger1 = fvar(11):= cond(abs(fvar(9))>0,cond(fvar(6)<0,atan(fvar(10)/fvar(9))*(180.0/Pi)+180,atan(fvar(10)/fvar(9))*(180.0/Pi)),fvar(10)*90.0)||1;Angle
trigger1 = var(43):= (ID+32)||1                                           ;Reset Enemy Count (Based off PlayerId, Min is 56)

[State 50000, VarSet: BindToParent]
type = NULL
triggerall = (parent,Pos X+CameraPos X)-fvar(2)!=fvar(0) || parent, pos y - fvar(3)!=fvar(1)
trigger1 = fvar(2):= (parent,Pos X+CameraPos X)-fvar(0)||1                ;Snap Tail Relative to Parent X-Origin (BindToParent X)
trigger1 = fvar(3):=(parent,Pos Y)-fvar(1)||1                             ;Snap Tail Relative to Parent Y-Origin (BindToParent Y)

[State 50000, AttackDist]
type = AttackDist
trigger1 = 1
value = 140 ;Dist before opponent can guard (ideally > vel x).

[State 50000, AssertSpecial: NoTurn]
type = AssertSpecial
trigger1 = 1
flag = noautoturn
supermovetime = 65535
pausemovetime = 65535
ignorehitpause = 1

[State 50000, VelSet]
type = VelSet
trigger1 = !var(40) && var(58)>0
x = fvar(31)
y = fvar(32)

[State 50000, ChangeState: BeamSystem-LoopState Enemy/Helper ID] 
type = ChangeState
trigger1 = !time
value = 50001
;---------------------------------------------------------------------------
;Beam System - LoopState Enemy/Helper ID
[StateDef 50001]
type    = U
movetype= U
physics = U

[State 50001, VarSet: Track_EnemyIter]
type = NULL
;triggerall=!time
trigger1 = var(43):=var(43)-1||1;Player/Enemy Iterator

[State 50001, VarSet: Track_EnemyIter, Reset-to-Player]
type = NULL
;triggerall=!time
trigger1 = var(43)<=ID-var(49) && var(43)>59
trigger1 = var(43):=59

[State DEBUG: DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "v43=%d"
params = var(43)

[State 50001, ChangeState: Beam_System-DetectNextEnemy]
type = ChangeState
;triggerall=time=1
trigger1 = !PlayerIDExist(var(43)) ;PlayerID Not Detected or is HomeTeam. Skip and check for the next ID.
trigger2 = PlayerID(var(43)),IsHomeTeam = IsHomeTeam
trigger3 = PlayerID(var(43)),IsHelper && PlayerID(var(43)),HitdefAttr != SCA,NP,SP,HP && PlayerID(var(43)),var(59)!=[180190,180199]
value = cond(var(43)<56,var(12),stateno) ;Loop thru PlayerID range or Go To Render

[State 50001, ChangeState: BeamSystem-EnemyRead] 
type = ChangeState
trigger1 = !time;time=1;!time
value = 50002
;---------------------------------------------------------------------------
;Beam System - Enemy Read and Clipping State
[StateDef 50002]
type    = U
movetype= U
physics = U

;Move (^) up into its own loop so it calculates once per tick instead of EnemyNear(X)/PlayerID(X) per tick
[State 50002, VarSet: Enemy_Info];Enemy Info
type = NULL
triggerall = PlayerIDExist(var(43))
triggerall = !(PlayerID(var(43)), IsHelper)
trigger1 = fvar(12):= PlayerID(var(43)),const(size.ground.front)+PlayerID(var(43)),const(size.ground.back) || 1                ;Enemy Width
trigger1 = fvar(13):= PlayerID(var(43)),pos x-(PlayerID(var(43)),const(size.ground.front))+CameraPos X-abs(var(6)*fvar(10))|| 1;Enemy X: Front 
trigger1 = fvar(14):= PlayerID(var(43)),pos x+(PlayerID(var(43)),const(size.ground.back))+CameraPos X +abs(var(6)*fvar(10))|| 1;Enemy X: Back
trigger1 = fvar(15):= PlayerID(var(43)),pos y+abs(var(6)*fvar(9)) || 1                                                         ;Enemy Y: Origin
trigger1 = fvar(16):= PlayerID(var(43)),pos y-PlayerID(var(43)),const(size.height)-abs(var(6)*fvar(9)) || 1                    ;Enemy Y: Height
trigger1 = fvar(16):= (fvar(16)*2)-30||1;Height constant is not accurate to characters pixel-height in mugen on most characters(especially bigger ones), so compensate height*2+30.
;Note: The abs(var(6)*fvar(xx)) multiplier is there to adjust the opponents "hitbox" to the thickness of the beam. 
;Remember this code is drawing a line, so if you have a thick beam, the hitbox clipping area should be widened. Set var(6) to 0 if you do not want the clip box to ever adjust its size.

[State 50002, VarSet: Enemy_Helper_Info];Enemy Info Fixes for Helper
type = NULL
triggerall = PlayerIDExist(var(43))
triggerall = PlayerID(var(43)), IsHelper
trigger1 = PlayerID(var(43)), var(59)!=[180190,180199] ;Not CS-CMNSYS Beam Helper
trigger1 = fvar(12):= 20 || 1                ;Enemy Width
trigger1 = fvar(13):= PlayerID(var(43)),pos x-cond(facing=-1,(PlayerID(var(43)),abs(vel x)+fvar(31)+10),10)+CameraPos X-abs(var(6)*fvar(10))||1;Enemy X: Front 
trigger1 = fvar(14):= PlayerID(var(43)),pos x+cond(facing=-1,10,(PlayerID(var(43)),abs(vel x)+fvar(31)+10))+CameraPos X+abs(var(6)*fvar(10))||1;Enemy X: Back
trigger1 = fvar(15):= PlayerID(var(43)),pos y+(PlayerID(var(43)),vel y+fvar(32)+10)+abs(var(6)*fvar(9))||1  ;Enemy Y: Origin (untested, might need to be fixed)
trigger1 = fvar(16):= PlayerID(var(43)),pos y-(PlayerID(var(43)),vel y+fvar(32)+10)-abs(var(6)*fvar(9))||1  ;Enemy Y: Height (untested, might need to be fixed)
trigger2 = PlayerID(var(43)), var(59)=[180190,180199]  ;Is CS-CMNSYS Beam Helper
trigger2 = fvar(12):= var(6)*2.0 || 1                ;Enemy Width
trigger2 = fvar(13):= cond((PlayerID(var(43)),fvar(4)>PlayerID(var(43)),fvar(2)),PlayerID(var(43)),fvar(2)-var(6),PlayerID(var(43)),fvar(4)-var(6));+CameraPos X-abs(var(6)*fvar(10))||1;Enemy X: CurrentX
trigger2 = fvar(14):= cond((PlayerID(var(43)),fvar(4)>PlayerID(var(43)),fvar(2)),PlayerID(var(43)),fvar(4)+var(6),PlayerID(var(43)),fvar(2)+var(6));+CameraPos X+abs(var(6)*fvar(10))||1;Enemy X: TailX (Back)
trigger2 = fvar(15):= cond((PlayerID(var(43)),fvar(5)>PlayerID(var(43)),fvar(3)),PlayerID(var(43)),fvar(5)+var(6),PlayerID(var(43)),fvar(3)+var(6));+abs(var(6)*fvar(9))||1  ;Enemy Y: Lower Height
trigger2 = fvar(16):= cond((PlayerID(var(43)),fvar(5)>PlayerID(var(43)),fvar(3)),PlayerID(var(43)),fvar(3)-var(6),PlayerID(var(43)),fvar(5)-var(6));-abs(var(6)*fvar(9))||1  ;Enemy Y: Upper Height

[State 50002, Line Clipping];Line Clipping Calculations (Liang-Barsky method)
type = NULL
triggerall = PlayerIDExist(var(43))
;Line Clipping Init Values
trigger1 = fvar(2):=fvar(2)-(var(14)*fvar(9))
trigger1 = fvar(3):=fvar(3)-(var(14)*fvar(10))
trigger1 = fvar(17):= fvar(4)-fvar(2)||1                                ;X-Delta
trigger1 = fvar(18):= fvar(5)-fvar(3)||1                                ;Y-Delta
trigger1 = fvar(19):= 0.0||1                                            ;Min Clip (t0)
trigger1 = fvar(20):= 1.0||1                                            ;Max Clip (t1)
trigger1 = var(41):= 0||1                                               ;Enemy Contact False
;Line Clipping Calcualtions
trigger1 = fvar(21):= -fvar(17) + 0*(fvar(22):= -(fvar(13)-fvar(2)))|| 1;set p,q [Edge L]
trigger1 = cond(fvar(21)=0 && fvar(22)<0,0,1) ;p!=0 && q>0
trigger1 = fvar(23):= cond(fvar(21)!=0,fvar(22)/fvar(21),fvar(22)) || 1  ;set r
trigger1 = cond(fvar(21)<0,  cond(fvar(23)>fvar(20),0,cond(fvar(23)>fvar(19),fvar(19):=fvar(23),1)),  cond(fvar(23)<fvar(19),0,cond(fvar(23)<fvar(20),fvar(20):=fvar(23),1)))
trigger1 = fvar(21):= fvar(17) + 0*(fvar(22):= (fvar(14)-fvar(2)))|| 1;set p,q [Edge R]
trigger1 = cond(fvar(21)=0 && fvar(22)<0,0,1) ;p!=0 && q>0
trigger1 = fvar(23):= cond(fvar(21)!=0,fvar(22)/fvar(21),fvar(22)) || 1  ;set r
trigger1 = cond(fvar(21)<0,  cond(fvar(23)>fvar(20),0,cond(fvar(23)>fvar(19),fvar(19):=fvar(23),1)),  cond(fvar(23)<fvar(19),0,cond(fvar(23)<fvar(20),fvar(20):=fvar(23),1)))
trigger1 = fvar(21):= fvar(18) + 0*(fvar(22):= (fvar(15)-fvar(3))) || 1;set p,q [Edge B]
trigger1 = cond(fvar(21)=0 && fvar(22)<0,0,1) ;p!=0 && q>0
trigger1 = fvar(23):= cond(fvar(21)!=0,fvar(22)/fvar(21),fvar(22)) || 1  ;set r
trigger1 = cond(fvar(21)<0,  cond(fvar(23)>fvar(20),0,cond(fvar(23)>fvar(19),fvar(19):=fvar(23),1)),  cond(fvar(23)<fvar(19),0,cond(fvar(23)<fvar(20),fvar(20):=fvar(23),1)))
trigger1 = fvar(21):= -fvar(18) + 0*(fvar(22):= -(fvar(16)-fvar(3))) || 1;set p,q [Edge T]
trigger1 = cond(fvar(21)=0 && fvar(22)<0,0,1) ;p!=0 && q>0
trigger1 = fvar(23):= cond(fvar(21)!=0,fvar(22)/fvar(21),fvar(22)) || 1  ;set r
trigger1 = cond(fvar(21)<0,  cond(fvar(23)>fvar(20),0,cond(fvar(23)>fvar(19),fvar(19):=fvar(23),1)),  cond(fvar(23)<fvar(19),0,cond(fvar(23)<fvar(20),fvar(20):=fvar(23),1)))
;Successful Clipping detected! Results stored below:
trigger1 = var(41):=1                            ;If the trigger read made it here then Enemy Clipped = True
trigger1 = fvar(24):=fvar(2)+fvar(17)*fvar(19)||1;Min X-clip point
trigger1 = fvar(25):=fvar(3)+fvar(18)*fvar(19)||1;Min Y-clip point
trigger1 = fvar(26):=fvar(2)+fvar(17)*fvar(20)||1;Max X-clip point
trigger1 = fvar(27):=fvar(3)+fvar(18)*fvar(20)||1;Max Y-clip point

[State 50002, ChangeState: Beam_System- Render or DetectNextEnemy]
type = ChangeState
trigger1 = !var(41)  ;Enemy player was missed
value = cond(var(43)<=56,var(12),50001);Go to Render or Loop thru PlayerID range

[State 50002, ChangeState: Beam_System- HitBox/HitCount/Split]
type = ChangeState
trigger1 = var(41)=1 ;Enemy Player was clipped
value = 50003
;---------------------------------------------------------------------------
;Beam System - Spawn HitBox/Record HitCount/Split Beam
[StateDef 50003]
type    = U
movetype= U
physics = U

;Note[HitDetection]: HitDetection must occur 1 tick after a successful hit. Due to the way MUGEN works.
;With that said the HitDetection StateController below along with the HitCounter controller base their hit timing off the Beams assigned HitDelay variable+1 due to the nature of the timing.
[State 50003, HitDetection]
type = NULL
triggerall = numhelper(50060+var(43)-56)
triggerall = helper(50060+var(43)-56), movecontact
trigger1 = var(42)=0
trigger1 = var(42):=var(9)+1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1
;Note[SplitBeam]: This Controller only occurs during "Push" beams after enemy contact is made when the beam head is beyond the enemy it contacted.
;BeamSysv2- Split beam and push beams in general are fairly beta. There might be issues with slow moving beams that bounce an enemy into the tail of a split beam. 
;           In theory this should never happen thanks to hit pauses and sane vels, but this shouldnt be a problem when finalized anyway.
[State 50003, Helper: SplitBeam];Push_Beam_Only: Split against back of enemy
type = Helper
triggerall = var(5)
trigger1 = var(42)
trigger1 = numhelper(50060+var(43)-56)
trigger1 = helper(50060+var(43)-56), movecontact
trigger1 = ((fvar(2)-fvar(26))*(fvar(2)-fvar(26))+(fvar(3)-fvar(27))*(fvar(3)-fvar(27)))**0.5 < fvar(8) ;Magnitude of Beam to Back of Enemy < Entire Magnitude of Beam
name = "SplitBeam"
stateno = 50009
id = 50009
postype = p1
pos = 0,0
ownpal = 1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1
;Note[Hitbox]: When line clipping is detected attempt to spawn a helper with the actual hitbox anim. 
;Due to the issues encountered in Simul Mode(and later Helper detection) I had to turn the trigger definition into this monster below. To prevent spawning 2 helpers within the opponent+hitbox width.
;BeamSysv1-Check only agaisnt the 4 nearest enemies (only need to check 2 for MUGEN realistically).
;BeamSysv2-Id like to change how this works if possible. When I add helper detection it would do a loop from 0-63 PlayerIDs. Which means the trigger definition for this SCTRL would reach upwards from 128*2 lines. 
;          There must be a better way without using second recursive loop, or so I hope.
[State 50003, Helper: HitBox]
type = Helper
triggerall = !numhelper(50060+var(43)-56)
triggerall = var(8)>var(44)
trigger1 = numhelper(50060)
trigger1 = abs(helper(50060),pos x - (fvar(24)-CameraPos X)) > fvar(12)+helper(50060),var(10) || abs(helper(50060),pos y - fvar(25)) > abs(fvar(16))+helper(50060),var(11)
trigger2 = numhelper(50061)
trigger2 = abs(helper(50061),pos x - (fvar(24)-CameraPos X)) > fvar(12)+helper(50061),var(10) || abs(helper(50061),pos y - fvar(25)) > abs(fvar(16))+helper(50061),var(11)
trigger3 = numhelper(50062)
trigger3 = abs(helper(50062),pos x - (fvar(24)-CameraPos X)) > fvar(12)+helper(50062),var(10) || abs(helper(50062),pos y - fvar(25)) > abs(fvar(16))+helper(50062),var(11)
trigger4 = numhelper(50063)
trigger4 = abs(helper(50063),pos x - (fvar(24)-CameraPos X)) > fvar(12)+helper(50063),var(10) || abs(helper(50063),pos y - fvar(25)) > abs(fvar(16))+helper(50063),var(11)
trigger5 = !numhelper(50060) && !numhelper(50061) && !numhelper(50062) && !numhelper(50063) ;&& !numhelper(50064) && !numhelper(50065) && !numhelper(50066) && !numhelper(50067) && !numhelper(50068) && !numhelper(50069)
;trigger5 = !numhelper(50070) && !numhelper(50071) && !numhelper(50072) && !numhelper(50073) && !numhelper(50074) && !numhelper(50075) && !numhelper(50076) && !numhelper(50077) && !numhelper(50078) && !numhelper(50079)
;trigger5 = !numhelper(50080) && !numhelper(50081) && !numhelper(50082) && !numhelper(50083) && !numhelper(50084) && !numhelper(50085) && !numhelper(50086) && !numhelper(50087) && !numhelper(50088) && !numhelper(50089)
;trigger5 = !numhelper(50090) && !numhelper(50091) && !numhelper(50092) && !numhelper(50093) && !numhelper(50094) && !numhelper(50095) && !numhelper(50096) && !numhelper(50097) && !numhelper(50098) && !numhelper(50099)
;trigger5 = !numhelper(50100) && !numhelper(50101) && !numhelper(50102) && !numhelper(50103) && !numhelper(50104) && !numhelper(50105) && !numhelper(50106) && !numhelper(50107) && !numhelper(50108) && !numhelper(50109)
;trigger5 = !numhelper(50110) && !numhelper(50111) && !numhelper(50112) && !numhelper(50113) && !numhelper(50114) && !numhelper(50115) && !numhelper(50116) && !numhelper(50117) && !numhelper(50118) && !numhelper(50119)
;trigger5 = !numhelper(50120) && !numhelper(50121) && !numhelper(50122) && !numhelper(50123)
name = "HitBox"
stateno = cond((var(43)=[56,59]),var(7),var(7)+10)
id = 50060+var(43)-56
postype = p1
pos = ((fvar(24)+fvar(26))*0.5-(Pos X+CameraPos X))*facing, (fvar(25)+fvar(27))*0.5-Pos Y;(fvar(24)-(Pos X+CameraPos X))*facing, fvar(25)-Pos Y
ownpal = 1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

[State 50003, VelSet]
type = VelSet
triggerall = var(8)>var(44); && var(58)>0
trigger1 = numhelper(50060+var(43)-56) 
trigger1 = helper(50060+var(43)-56), movecontact=0 && helper(50060+var(43)-56), time
trigger2 = !numhelper(50060+var(43)-56)
x = fvar(31)
y = fvar(32)
;Note[Push Beam]: Snap position to enemy, stop movement.
[State 50003, PosSet: PushBeam.PositionIfContact] ;snap to front clipping point against enemy
type = PosSet
trigger1 = var(5)                                                                       ;trigger if var(5)=push beam
trigger1 = numhelper(50060+var(43)-56)
trigger1 = helper(50060+var(43)-56), movecontact
trigger2 = PlayerID(var(43)), IsHelper && ((PlayerID(var(43)),var(59)=[180182,180186]) || PlayerID(var(43)),var(59)=[180192,180196])
x = fvar(24)-(CameraPos X)
y = fvar(25)
[State 50003, VelSet: PushBeam.StopIfContact] ;stop if beam is clipping enemy
type = VelSet
trigger1 = var(5)                                                                       ;trigger if var(5)=push beam
trigger1 = numhelper(50060+var(43)-56)
trigger1 = helper(50060+var(43)-56), movecontact
trigger2 = (PlayerID(var(43)),IsHelper) && ((PlayerID(var(43)),var(59)=[180182,180186]) || PlayerID(var(43)),var(59)=[180192,180196]) ;trigger if target is helper and helper is CS_CMNSYS hyper proj 
x = 0
y = 0
[State 50003, VelSet.Failsafe-PP remains]
type = VelSet
trigger1 = (PlayerID(var(43)), IsHelper) && ((PlayerID(var(43)),var(59)=[180182,180186])|| PlayerID(var(43)),var(59)=[180192,180196]) && var(58)>0 ;trigger if target is helper and helper is CS_CMNSYS hyper proj and still PP remaining
x = fvar(31)
y = fvar(32)
[State 50090, PosFreeze]
type = PosFreeze
trigger1 = numhelper(50060+var(43)-56) 
trigger1 = helper(50060+var(43)-56), stateno = 50090 ;|| helper(50060+var(43)-56), movecontact
value = 1
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

;Note[HitCounter]: This manner of hit count/detection is designed to track one hit per Hit Delay cycle, even in simul. 
;This way it will act like classic dbz mugen beams. ex. Max hits is 10, then in simul both opponents can be hit up to 10 times for a max of 20 hits!
;BeamSysv2- This method could change and become an option where max hits takes both opponents hitcounts into the current total, so the beam can hit no more than 10 times no matter what.
[State 50003, HitCounter];Track the number of hits the beam has had 
type = NULL
triggerall = var(43) && var(42);Last HitDetectLoop ;numenemy-1
trigger1 = var(42):=var(42)-1||1
trigger1 = !var(42)
trigger1 = var(44):=var(44)+1||1

[State 50003, ChangeState: EnemyDetect_Loop];Attempt to Detect Next Enemy Player
type = ChangeState
trigger1 = var(43)>=56||(var(43)>=ID-var(49)||var(43)=[56,59])
value = 50001
[State 50003, ChangeState: Beam_System_Render];Go to Beam Render State
type = ChangeState
trigger1 = 1
value = var(12)
;---------------------------------------------------------------------------
;Beam System - Split Beam (only used with "Push" type beams)
[StateDef 50009]
type    = S
movetype= A
physics = N
ctrl    = 0
anim    = 69999 ;Empty/Invisible/-1 Animation

[State 50009, VarSet: Parent,UserVars]
type = NULL
triggerall = !time
trigger1 = var(0):= parent,var(0)   || 1 ;Life Time (time until beam enters its death state)
trigger1 = var(1):= parent,var(1)   || 1 ;Anim: Head   (Beam tip of the beam projects outwards)
trigger1 = var(2):= parent,var(2)   || 1 ;Anim: Slice  (Beam Middle/Shaft, generally 1 pixel wide)
trigger1 = var(3):= parent,var(3)   || 1 ;Anim: Tail 1 (Beam Tail)
trigger1 = var(4):= parent,var(4)   || 1 ;Anim: Tail 2 (Beam Tail if Beam is Held in Hands)
trigger1 = var(5):= parent,var(5)   || 1 ;Beam Mode- [0: Penetrate] [1: Push] [2: Explode(Death State on Contact)]
trigger1 = var(6):= parent,var(6)   || 1 ;Beam Radius (the thickness of the beam)
trigger1 = var(7):= parent,var(7)   || 1 ;State: Hitbox Helper (defines the Hitdef and hit Animations)
trigger1 = var(8):= parent,var(8)   || 1 ;Max Hits Per Target
trigger1 = var(9):= parent,var(9)   || 1 ;Default HitBox Helper HitDelay
trigger1 = var(10):=parent,var(10)  || 1 ;State: Death State(ChangeState to kill off the beam)
trigger1 = var(11):=parent,var(11)  || 1 ;Death Time (time until death state ends)
trigger1 = var(12):=parent,var(12)  || 1 ;State: Render State
trigger1 = var(13):=parent,var(13)  || 1 ;State: Init Loop State
trigger1 = var(20):=parent,var(20)  || 1 ;Damage per Hit.
trigger1 = var(44):= parent,var(44) || 1                                   ;Hit Count
trigger1 = var(40):= parent,var(40)-1||1                                   ;Time (Loop Count)
trigger1 = fvar(0):= (parent, Pos X + CameraPos X)-(Pos X + CameraPos X)||1;Start PosX Relative to Parent
trigger1 = fvar(1):= parent, pos y - pos y||1                              ;Start PosY Relative to Parent
trigger1 = fvar(2):= parent,fvar(2) + parent,fvar(17)*parent,fvar(20)||1   ;X-Origin
trigger1 = fvar(3):= parent,fvar(3) + parent,fvar(18)*parent,fvar(20)||1   ;Y-Origin
trigger1 =fvar(30):=parent,fvar(30) || 1 ;Explod Scale X&Y (if you need different scales then replace the var(30) refs in the code below)
trigger1 =fvar(31):=parent,fvar(31) || 1 ;X-Velocity
trigger1 =fvar(32):=parent,fvar(32) || 1 ;Y-Velocity
trigger1 =fvar(33):=parent,fvar(33) || 1 ;Death State Trail Velocity Multiplier (used only for Push beams)

[State 50009, Var(50-59): Parent,InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
triggerall = !time
trigger1 = var(53):= parent,stateno||1 ;Parent,StateNo
trigger1 = var(54):= parent,var(54)||1 ;Parent, Defined AnimNo
trigger1 = var(55):= parent,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= parent,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= parent,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= parent,var(58)||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= parent,var(59)||1 ;CS-Cmn_Sys ID

[State 50009, DestroySelf]
type = DestroySelf
trigger1 = var(0)=0 || var(10)=0 ;A Zero in either var imply the beam has already ended.

[State 50009, ChangeState: BeamSys-Death State]
type = ChangeState
trigger1 = !time
value = var(10)
;---------------------------------------------------------------------------
;Beam System - Render Beam [Default Template]
[StateDef 50010]
type    = U
movetype= U
physics = U
;------------\/Do not remove\/------------
[State 50010, ChangeState: Beam_System_Loop];Usually the "Main Loop" of beam system. Can also loop back to death state. 
type = ChangeState
trigger1 = time=1
value = var(13)
[State 50010, VarSet: Track_LoopTime]
type = NULL
trigger1 = var(40):=var(40)+1||1         ;Track Lifetime of Beam (Loop Count)
trigger1 = fvar(2):=fvar(2)+(var(14)*fvar(9))||1
trigger1 = fvar(3):=fvar(3)+(var(14)*fvar(10))
;trigger1 = fvar(2):= pos x+CameraPos X||1;Reset fvar(2)[X-Origin] and fvar(3)[Y-Origin] without Compensation Var counted (this allows the beam to Render at the correct length).
;trigger1 = fvar(3):= pos y||1 
;------------/\Do not remove/\------------
;[State DEBUG: DisplayToClipboard]
;type = DisplayToClipboard
;trigger1 = 1
;text = "fv2=%d,fv4=%d,fv7=%d,fv(8)=%d"
;params = fvar(2),fvar(4),fvar(7),fvar(8)

[State 50010, Explod: Beam Head]
type = Explod
trigger1 = 1
anim = var(1)
id = var(1)
space = stage
pos = fvar(4), Pos Y
bindtime = 0
sprpriority = 3
removeongethit = 0
removetime = 1
ownpal = 0
scale = fvar(30), fvar(30)
angle = fvar(11)
persistant = 1
[State 50010, Explod: Beam Slice]
type = Explod
trigger1 = 1
anim = var(2)
id = var(2)
space = stage
pos = fvar(2), fvar(3)
bindtime = 0
sprpriority = 3
removeongethit = 0
removetime = 1
ownpal = 0
scale = fvar(8),fvar(30) ;X-Scale should typically be fvar(8)
angle = fvar(11)         ;Angle should typically be fvar(11)
persistant = 1
[State 50010, Explod: Beam Tail]
type = Explod
trigger1 = 1
anim = var(3);cond(var(13)=var(10)&&var(5)>0,var(3),var(4)) ;If a Push Beam is in Death State Use "Free" Beam tail. Else use Handheld Beam Tail
;anim = cond(var(13)=var(10),var(3),var(4)) ;If a Push Beam is in Death State Use "Free" Beam tail. Else use Handheld Beam Tail
id = var(4)
space = stage
pos = fvar(2), fvar(3)
bindtime = 0
sprpriority = 3
removeongethit = 0
removetime = 1
ownpal = 0
scale = fvar(30), fvar(30)
angle = fvar(11)
persistant = 1

;---------------------------------------------------------------------------
;Beam System - HitBox [Default Template]
[StateDef 50060]
type    = S
movetype= A
physics = N
velset  = 0, 0
anim    = 50062 ;Hitbox Default(h:30, w:30, centered)
ctrl    = 0

[State 50060, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
[State 50060, HitOverride];Failsafe
type = HitOverride
trigger1 = 1
time=1
attr = SCA, AA, AP, AT
stateno = 59999;DestroySelf Override State
ignorehitpause = 1
[State 50060, ChangeState:CommonFX-HitSpark]
type = ChangeState
trigger1 = MoveReversed && !numhelper(60302)
value = 60302

;Hitbox Vars - Adjust as needed or copy state and adjust.
[State 50060, Init: UserVars]
type = NULL
triggerall = !time
trigger1 = var(0):=1 ||1             ;Lifetime  (Typically 1)
trigger1 = var(1):=0 ||1             ;Hit Count
trigger1 = var(2):=parent,var(9) ||1 ;Hit Delay (Better to set var(9) in the parent UserVars state)
trigger1 = var(3):=parent,var(15)||1 ;Parent, RemapPalNo
trigger1 = var(10):=15 ||1           ;Hitbox Width Radius (used to prevent hitboxes from overlapping [Width/2] for CLSN boxes off center from origin, take the maximum value from origin divided by 2)
trigger1 = var(11):=15 ||1           ;Hitbox Height Radius
trigger1 = var(20):=parent,var(20)||1 ;Damage Per Hit

[State 50060, Var(50-59): Parent,InitVars]
type = NULL
triggerall = !time
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= parent,stateno||1 ;Parent,StateNo
trigger1 = var(54):= parent,var(54)||1 ;Parent, Defined AnimNo
trigger1 = var(55):= parent,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= parent,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= parent,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= parent,var(58)||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= parent,var(59)||1 ;CS-Cmn_Sys ID

[State 50060, HitDef]
type = HitDef
trigger1 = !time
attr = S, HP
animtype = Hard
Damage = ceil(var(20)*(root,fvar(2))),ceil((var(20)*0.2)*(root,fvar(2)))
priority = 4, Hit
hitflag = MAFD
guardflag = MA
pausetime = 1,24
sparkno = -1
guard.sparkno = -1
sparkxy = 0,0
getpower = 0
givepower = 0
hitsound   = S600,1
guardsound = S301,0
ground.type = High
ground.slidetime = 16
ground.hittime  = 16
ground.velocity = -12, -5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.velocity = -12, -5
fall = 1
fall.recover = 1
kill = 1
palfx.time = 30
palfx.add = 100,0,40
palfx.sinadd = -100,0,-40, 95
envshake.time = 14
envshake.freq = 140
envshake.ampl = 3
envshake.phase = 90
id=180182
fall.envshake.freq = ID
fall.envshake.ampl = var(58)
fall.envshake.phase = var(59)

[State 50060, Helper: HitSpark]
type = Helper
triggerall = !numhelper(60302) && var(1)
trigger1= movehit && numenemy
trigger2= moveguarded && numenemy
name = "HitSpark"
stateno = ifelse(movehit, 60302, 60053)
id = 60302
postype = p1
pos = 0,0
ownpal = 1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

;[State 50060, VarSet: HitDetect.Reset]
;type = NULL
;triggerall = !hitpausetime
;trigger1 = var(1):=0
[State 50060, VarSet: HitDetect]
type = NULL
triggerall = hitpausetime
trigger1 = var(1):=1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

[State 50060, DestroySelf]
type = DestroySelf
trigger1 = time >= cond(var(1)=1,var(2),var(0)) ;When Time >= HitDelay or Lifetime
removeexplods = 0
recursive = 1

[State 50060, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 0,0
value = 0
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1
;---------------------------------------------------------------------------
;Beam System - Projectile HitBox [Default Template]
[StateDef 50070]
type    = A
movetype= A
physics = N
velset  = 0, 0
anim    = 50062 ;Hitbox Default(h:30, w:30, centered)
ctrl    = 0

;Hitbox Vars - Adjust as needed or copy state and adjust.
[State 50070, Init: UserVars]
type = NULL
triggerall = !time
trigger1 = var(0):=2 ||1             ;Lifetime  (Typically 1)
trigger1 = var(1):=0 ||1             ;Hit Count
trigger1 = var(2):=parent,var(9) ||1 ;Hit Delay (Better to set var(9) in the parent UserVars state)
trigger1 = var(3):=parent,var(15)||1 ;Parent, RemapPalNo
trigger1 = var(10):=15 ||1           ;Hitbox Width Radius (used to prevent hitboxes from overlapping [Width/2] for CLSN boxes off center from origin, take the maximum value from origin divided by 2)
trigger1 = var(11):=15 ||1           ;Hitbox Height Radius
trigger1 = var(20):=parent,var(20)||1 ;Damage Per Hit

[State 50070, Var(50-59): Parent,InitVars]
type = NULL
triggerall = !time
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= parent,stateno||1 ;Parent,StateNo
trigger1 = var(54):= parent,var(54)||1 ;Parent, Defined AnimNo
trigger1 = var(55):= parent,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= parent,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= parent,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= parent,var(58)||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= parent,var(59)||1 ;CS-Cmn_Sys ID

[State 50070, HitDef]
type = HitDef
trigger1 = !time
attr = S, HP
animtype = Hard
damage = ceil(var(20)*(root,fvar(2))),ceil((var(20)*0.2)*(root,fvar(2)))
priority = 1, Hit
hitflag = MAFD
guardflag = MA
pausetime = 1,24
sparkno = -1
guard.sparkno = -1
sparkxy = 0,0
getpower = 0
givepower = 0
hitsound   = S600,1
guardsound = S301,0
ground.type = High
ground.slidetime = 16
ground.hittime  = 16
ground.velocity = -12, -5
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.velocity = -12, -5
fall = 1
fall.recover = 1
kill = 1
palfx.time = 30
palfx.add = 100,0,40
palfx.sinadd = -100,0,-40, 95
getpower = 0
givepower = 0
id=180182
fall.envshake.freq = ID
fall.envshake.ampl = var(58)
fall.envshake.phase = var(59)

[State 50070, NotHitBy]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT
time=  1
[State 50070, HitOverride]
type = HitOverride
trigger1 = 1
attr = SCA,NP,SP,HP
time = 1
stateno = 50090;PPAdjust Override State
ignorehitpause = 1
[State 50070, ChangeState: HitEnemyLoop]
type = ChangeState
trigger1 = MoveContact
value = 50090;PPAdjust Override State
[State 50070, ChangeState:CommonFX-HitSpark]
type = ChangeState
trigger1 = MoveReversed && !numhelper(60302)
value = 60302

[State 50070, Helper: HitSpark]
type = Helper
triggerall = !numhelper(60302) && var(1)
trigger1= movehit && numenemy
trigger2= moveguarded && numenemy
name = "HitSpark"
stateno = ifelse(movehit, 60302, 60053)
id = 60302
postype = p1
pos = 0,0
ownpal = 1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

[State 50070, VarSet: HitDetect]
type = NULL
triggerall = hitpausetime
trigger1 = var(1):=1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

[State 50070, DestroySelf]
type = DestroySelf
trigger1 = time >= cond(var(1)=1,var(2),var(0)) ;When Time >= HitDelay or Lifetime
removeexplods = 0
recursive = 1

[State 50070, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 0,0
value = 0
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

;---------------------------------------------------------------------------
;Beam System - Generic Death State (Fizzle)
[StateDef 50080]
type    = U
movetype= I
physics = U

[State 50080, VarSet: MainLoopState, SetLoopTracker]
type = NULL
trigger1 = var(13):=stateno || 1 ;Set Death State as the New LoopStart
trigger1 = var(40):=cond(prevstateno=var(12),var(40)+1,0)||1 ;Time (Loop Count) -- Reset if previous state was NOT the BeamSys Render State
;trigger1 = var(3):=var(4)||1 ;Set Tail Anim

[State 50080, PalFX: FadeToBlack]
type = PalFX
trigger1 = var(48):= -(var(40)+1)*floor(256/var(11))||1
time = 1
add = var(48),var(48),var(48)

[State 50080, VarSet: Orientation_Calulations];Line Drawing Calculations (and Enemy Iter Reset)
type = NULL
trigger1 = fvar(2):= (parent,Pos X+CameraPos X)-fvar(0)||1                ;Snap Tail Relative to Parent X-Origin (BindToParent X)
trigger1 = fvar(3):= (parent,Pos Y)-fvar(1)||1                            ;Snap Tail Relative to Parent Y-Origin (BindToParent Y)
trigger1 = fvar(4):= (pos x+CameraPos X)||1                               ;Current X
trigger1 = fvar(5):= (pos y)||1                                           ;Current Y
trigger1 = fvar(6):= (fvar(4)-fvar(2))||1                                 ;Dist X
trigger1 = fvar(7):= -(fvar(5)-fvar(3))||1                                ;Dist Y
trigger1 = fvar(8):= (fvar(6)*fvar(6)+fvar(7)*fvar(7))**0.5||1            ;Magnitude
trigger1 = fvar(9):= cond(abs(fvar(8))>0,fvar(6)/fvar(8),fvar(9))||1      ;Unit X
trigger1 = fvar(10):= cond(abs(fvar(8))>0,fvar(7)/fvar(8),fvar(10))||1    ;Unit Y
trigger1 = fvar(11):= cond(abs(fvar(9))>0,cond(fvar(6)<0,atan(fvar(10)/fvar(9))*(180.0/Pi)+180,atan(fvar(10)/fvar(9))*(180.0/Pi)),fvar(10)*90.0)||1;Angle
trigger1 = var(43):=-1||1                                                 ;Reset Enemy Count

[State 50080, VarSet: FixTailPos]
type = NULL
trigger1 = var(14)!=0 ;Fix Tail Position if Hit Range Adjust var is not 0
trigger1 = fvar(2):=fvar(2)-(var(14)*fvar(9))||1
trigger1 = fvar(3):=fvar(3)-(var(14)*fvar(10))||1

;[State 50080, VarSet: BindToParent]
;type = NULL
;triggerall = (parent,Pos X+CameraPos X)-fvar(2)!=fvar(0) || parent, pos y - fvar(3)!=fvar(1)
;trigger1 = fvar(2):= (parent,Pos X+CameraPos X)-fvar(0)||1                ;Snap Tail Relative to Parent X-Origin (BindToParent X)
;trigger1 = fvar(3):=(parent,Pos Y)-fvar(1)||1                             ;Snap Tail Relative to Parent Y-Origin (BindToParent Y)

;Adjust Pos and Vels if PP runs out
[State 50081, PosAdd]
type = PosAdd
triggerall = !time
trigger1 = var(58)<=0
x = -vel x
y = -vel y
[State 50081, VelSet]
type = VelSet
trigger1 = var(58)<=0
x = 0.0
y = 0.0

[State 50080, DestroySelf]
type = DestroySelf
trigger1 = var(40) >= var(11)
removeexplods = 1
recursive = 0

[State 50080, ChangeState: BeamSystemRender];No Need to Check for Enemies or Spawn Helpers, so skip to Render state.
type = ChangeState
trigger1 = !time
value = 50001;var(12)

[State 50080, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 0,0
value = 0

;---------------------------------------------------------------------------
;Beam System - Generic Death State (Tail Trail)
[StateDef 50081]
type    = U
movetype= U
physics = U

[State 50081, VarSet: MainLoopState, SetLoopTracker, SetPreviousMagnitude]
type = NULL
trigger1 = var(13):=stateno||1 ;Set Death State as the New LoopStart
trigger1 = var(40):=cond(prevstateno=var(12),var(40)+1,0)||1 ;Time (Loop Count) -- Reset if previous state was NOT the BeamSys Render State
trigger1 = fvar(28):=fvar(8)||1 ;Previous Magnitude
trigger1 = var(3):=var(4)||1 ;Set Tail Anim

[State 50081, PalFX: FadeToBlack];Based off time and/or Magnitude
type = PalFX
trigger1 = var(47):= cond(fvar(8)>256,0,floor(fvar(8)-256))||1
trigger1 = var(48):= -(var(40)+1)*floor(256/var(11))||1
trigger1 = var(48):= cond(var(47)<var(48),var(47),var(48))||1
time = 1
add = var(48),var(48),var(48)

[State 50081, VarSet: Orientation_Calulations];Line Drawing Calculations (and Enemy Iter Reset)
type = NULL
trigger1 = fvar(2):= fvar(2)+fvar(31)*fvar(33)*facing||1                  ;X-Origin
trigger1 = fvar(3):= fvar(3)+fvar(32)*fvar(33)||1                         ;Y-Origin
trigger1 = fvar(4):= (pos x+CameraPos X)||1                               ;Current X
trigger1 = fvar(5):= (pos y)||1                                           ;Current Y
trigger1 = fvar(6):= (fvar(4)-fvar(2))||1                                 ;Dist X
trigger1 = fvar(7):= -(fvar(5)-fvar(3))||1                                ;Dist Y
trigger1 = fvar(8):= (fvar(6)*fvar(6)+fvar(7)*fvar(7))**0.5||1            ;Magnitude
trigger1 = fvar(9):= cond(abs(fvar(8))>0,fvar(6)/fvar(8),fvar(9))||1      ;Unit X
trigger1 = fvar(10):= cond(abs(fvar(8))>0,fvar(7)/fvar(8),fvar(10))||1    ;Unit Y
trigger1 = fvar(11):= cond(abs(fvar(9))>0,cond(fvar(6)<0,atan(fvar(10)/fvar(9))*(180.0/Pi)+180,atan(fvar(10)/fvar(9))*(180.0/Pi)),fvar(10)*90.0)||1;Angle
trigger1 = var(43):=-1||1                                                 ;Reset Enemy Count

[State 50081, AttackDist]
type = null;AttackDist
trigger1 = 1
value = 140 ;Dist before opponent can guard (ideally > vel x).

[State 50081, AssertSpecial: NoTurn]
type = AssertSpecial
trigger1 = 1
flag = noautoturn
supermovetime = 65535
pausemovetime = 65535
ignorehitpause = 1

;Adjust Pos and Vels if PP runs out
[State 50081, PosAdd]
type = PosAdd
triggerall = !time
trigger1 = var(58)<=0
x = -vel x
y = -vel y
[State 50081, VelSet]
type = VelSet
trigger1 = var(58)<=0
trigger1 = var(40)=0
x = cond(var(58)>0,fvar(31),0.0)
y = cond(var(58)>0,fvar(32),0.0)

[State 50081, DestroySelf];Fix this trigger
type = DestroySelf
trigger1 = var(40)>= var(11)
trigger2 = time
trigger2 = fvar(28):=fvar(28)-fvar(8)||1  ;Difference in Magnitude
trigger2 = fvar(28)+1>=fvar(8) || fvar(28)<=0
trigger2 = frontedgebodydist < -2500 || backedgebodydist < -2500
removeexplods = 1
recursive = 0

[State 50081, ChangeState: BeamSystemLoop]
type = ChangeState
trigger1 = 1
value = 50001 ;Beam System Enemy Detection Loop State

[State 50081, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 0,0
value = 0
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Beam System - PP Adjust
[StateDef 50090]
type     = U
physics  = U
movetype = H
;CS_CMNSYS_ID:
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.
;CS_CMNSYS gethitvar:
;fall.envshake.freq = Player ID
;fall.envshake.ampl = var(58); CMNSYS_PP
;fall.envshake.phase = var(59); CMNSYS_ID

[State 50090, NotHitBy: All]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
[State 50090, PosFreeze]
type = PosFreeze
trigger1 = 1
value = 1

;[State 50090, VarSet: Init.Parent-CMNSYSVars]
;type = NULL
;triggerall = !time
;trigger1 = var(58):=parent,var(58)||1
;trigger1 = var(59):=parent,var(59)||1

[State 50090, VarSet: PPAdjust vs CS_CommonSysProj]
type = NULL
triggerall = !time
trigger1 = floor(gethitvar(fall.envshake.phase)+0.5) = [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = var(40):=gethitvar(fall.envshake.ampl)

[State 50090, VarSet: PPAdjust vs Any.Target]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) != [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = gethitvar(damage)<30      ;assumed basic
trigger1 = var(40) := 100
trigger2 = gethitvar(damage)=[30,129];assumed special
trigger2 = var(40) := 300
trigger3 = gethitvar(damage)>=130    ;assumed hyper
trigger3 = var(40) := 1000
trigger4 = var(40):=99999            ;failsafe, assume destroyself

[State 50090, ParVarSet: PP]
type = ParentVarSet
trigger1 = !time
v = 58
value = var(58)-var(40)

[State DEBUG: DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "v58=%d,v40=%d,ghv(a)=%d,pv58=%d"
params = var(58),var(40),gethitvar(fall.envshake.ampl),(parent,var(58))

[State 50090, Helper: HitSpark];If we are in 50090 then it didnt activate before.
type = Helper
triggerall = !numhelper(60302)
trigger1= !time
name = "HitSpark"
stateno = 60302
id = 60302
postype = p1
pos = 0,0
ownpal = 1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

[State 50090, DestroySelf]
type = DestroySelf
trigger1=time=3;!time
;---------------------------------------------------------------------------
;Destroy Helper State (HitOverride failsafe)
[StateDef 59999]
type    = U
movetype= U
physics = U

[State 59999, DestroySelf]
type = DestroySelf
trigger1=!time
recursive=1
removeexplods=1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Pursuit #1 - Parameter Template + Mathematics Helper/Variable Call
[StateDef 55000]
type = S
physics = N
movetype = I
anim = 9999
ctrl = 0
sprpriority = 0

[State 55000, Var(00-49), Fvar(00-19): PursuitVars]
type = NULL
;Basic Pursuit State Params
trigger1 = var(0):= 3430||1  ;Pursuit Anim
trigger1 = var(1):= 3401||1  ;Attack Anim
trigger1 = var(2):= 3430||1  ;Standard Attack State (3430: Standard, 3440: Heavy, or enter a custom attack state)
trigger1 = var(3):= -200||1  ;PowerAdd
trigger1 =fvar(0):= 16.0||1  ;Pursuit Speed (Vel to multiply by calculated Unit Vectors. Ex: When pursuit is going strait forward this will be the X velocity)
;HitDef Params
trigger1 = var(10):= 2  ||1  ;AnimType [0:light, 1:medium, 2:hard, 3:back, 4:up, 5:diagup]
trigger1 = var(11):= 0  ||1  ;Attr [0:N,1:S,2:H]
trigger1 = var(12):= 4  ||1  ;Priority
trigger1 = var(13):= 45 ||1  ;Damage
trigger1 = var(14):= 14 ||1  ;Pausetime
trigger1 = var(15):= 60003||1;Sparkno (CSCMNSYS Hit Sparks Anim)
trigger1 = var(16):=-1  ||1  ;Guard.Sparkno
trigger1 = var(17):=-10 ||1  ;Spark X
trigger1 = var(18):=-60 ||1  ;Spark Y
trigger1 = var(19):= 205||1  ;HitSound Group
trigger1 = var(20):= 2  ||1  ;HitSound No
trigger1 = var(21):= 301||1  ;GuardSound Group
trigger1 = var(22):= 1  ||1  ;GuardSound No
trigger1 = var(23):= 0  ||1  ;GroundType [0:High,1:Low,2:Trip]
trigger1 = var(24):= 14 ||1  ;Ground.Slidetime
trigger1 = var(25):= 16 ||1  ;Ground.HitTime
trigger1 =fvar(10):=-6.0 ||1 ;Ground.Velocity X
trigger1 =fvar(11):=-8.48||1 ;Ground.Velocity Y
trigger1 =fvar(12):=-6.0 ||1 ;Air.Velocity X
trigger1 =fvar(13):=-8.48||1 ;Air.Velocity X
trigger1 = var(26):= 1   ||1 ;Fall
trigger1 = var(27):= 1   ||1 ;Fall.Recover
trigger1 = var(28):= 15  ||1 ;Envshake.Time
trigger1 =fvar(14):=140.0||1 ;Envshake.Freq
trigger1 = var(29):=-3   ||1 ;Envshake.Ampl
trigger1 =fvar(15):=090.0||1 ;Envshake.Phase
trigger1 = var(30):= 1   ||1 ;Kill
trigger1 =fvar(19):=30.0 ||1 ;HitSpark Angle (CSCMNSYS Hit Spark Angle)

;PURSUIT PARAM/MATH RESERVED VARS
;Reserved Vars fvar(50-59) [Chrono_Strife CSCMNSYS only]
;Reserved FVars fvar(20-39)

[State 55000, Var(50-59): InitVars] ;CSCMNSYS vars for Chrono_Strife characters, handles Beam/Blast Power and IDs, Pal and Anims, and Parent State/Target info.
type = NULL
;trigger1 = var(50-51):= 0||1        ;{unused}
trigger1 = var(52):= root,var(52)||1 ;Parent,Target
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00500       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 0           ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 55000, DestroySelf]
type = ChangeState
trigger1 = !time
value = 55099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Pursuit #2 - Parameter Template + Mathematics Helper/Variable Call
[StateDef 55001]
type = S
physics = N
movetype = I
anim = 9999
ctrl = 0
sprpriority = 0

[State 55001, Var(00-49), Fvar(00-19): PursuitVars]
type = NULL
;Basic Pursuit State Params
trigger1 = var(0):= 3430||1  ;Standard Attack State (3430: Standard, 3440: Heavy, or enter a custom attack state)
trigger1 = var(1):= 3430||1  ;Attack Anim
trigger1 =fvar(0):= 16.0||1  ;Pursuit Speed (Vel to multiply by calculated Unit Vectors. Ex: When pursuit is going strait forward this will be the X velocity)
;HitDef Params
trigger1 = var(10):= 2  ||1  ;AnimType [0:light, 1:medium, 2:hard, 3:back, 4:up, 5:diagup]
trigger1 = var(11):= 0  ||1  ;Attr [0:N,1:S,2:H]
trigger1 = var(12):= 4  ||1  ;Priority
trigger1 = var(13):= 45 ||1  ;Damage
trigger1 = var(14):= 14 ||1  ;Pausetime
trigger1 = var(15):= 60003||1;Sparkno (CSCMNSYS Hit Sparks Anim)
trigger1 = var(16):=-1  ||1  ;Guard.Sparkno
trigger1 = var(17):=-10 ||1  ;Spark X
trigger1 = var(18):=-60 ||1  ;Spark Y
trigger1 = var(19):= 205||1  ;HitSound Group
trigger1 = var(20):= 2  ||1  ;HitSound No
trigger1 = var(21):= 301||1  ;GuardSound Group
trigger1 = var(22):= 1  ||1  ;GuardSound No
trigger1 = var(23):= 0  ||1  ;GroundType [0:High,1:Low,2:Trip]
trigger1 = var(24):= 14 ||1  ;Ground.Slidetime
trigger1 = var(25):= 16 ||1  ;Ground.HitTime
trigger1 =fvar(10):=-6.0 ||1 ;Ground.Velocity X
trigger1 =fvar(11):=-8.48||1 ;Ground.Velocity Y
trigger1 =fvar(12):=-6.0 ||1 ;Air.Velocity X
trigger1 =fvar(13):=-8.48||1 ;Air.Velocity X
trigger1 = var(26):= 1   ||1 ;Fall
trigger1 = var(27):= 1   ||1 ;Fall.Recover
trigger1 = var(28):= 15  ||1 ;Envshake.Time
trigger1 =fvar(14):=140.0||1 ;Envshake.Freq
trigger1 = var(29):=-3   ||1 ;Envshake.Ampl
trigger1 =fvar(15):=090.0||1 ;Envshake.Phase
trigger1 = var(30):= 1   ||1 ;Kill
trigger1 =fvar(19):=30.0 ||1 ;HitSpark Angle (CSCMNSYS Hit Spark Angle)

;PURSUIT PARAM/MATH RESERVED VARS
;Reserved Vars fvar(50-59) [Chrono_Strife CSCMNSYS only]
;Reserved FVars fvar(20-39)

[State 55001, Var(50-59): InitVars] ;CSCMNSYS vars for Chrono_Strife characters, handles Beam/Blast Power and IDs, Pal and Anims, and Parent State/Target info.
type = NULL
;trigger1 = var(50-51):= 0||1        ;{unused}
trigger1 = var(52):= root,var(52)||1 ;Parent,Target
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00500       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 0           ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 55001, DestroySelf]
type = ChangeState
trigger1 = !time
value = 55099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Pursuit #3 - Parameter Template + Mathematics Helper/Variable Call
[StateDef 55002]
type = S
physics = N
movetype = I
anim = 9999
ctrl = 0
sprpriority = 0

[State 55002, Var(00-49), Fvar(00-19): PursuitVars]
type = NULL
;Basic Pursuit State Params
trigger1 = var(0):= 3430||1  ;Standard Attack State (3430: Standard, 3440: Heavy, or enter a custom attack state)
trigger1 = var(1):= 3430||1  ;Attack Anim
trigger1 =fvar(0):= 16.0||1  ;Pursuit Speed (Vel to multiply by calculated Unit Vectors. Ex: When pursuit is going strait forward this will be the X velocity)
;HitDef Params
trigger1 = var(10):= 2  ||1  ;AnimType [0:light, 1:medium, 2:hard, 3:back, 4:up, 5:diagup]
trigger1 = var(11):= 0  ||1  ;Attr [0:N,1:S,2:H]
trigger1 = var(12):= 4  ||1  ;Priority
trigger1 = var(13):= 45 ||1  ;Damage
trigger1 = var(14):= 14 ||1  ;Pausetime
trigger1 = var(15):= 60003||1;Sparkno (CSCMNSYS Hit Sparks Anim)
trigger1 = var(16):=-1  ||1  ;Guard.Sparkno
trigger1 = var(17):=-10 ||1  ;Spark X
trigger1 = var(18):=-60 ||1  ;Spark Y
trigger1 = var(19):= 205||1  ;HitSound Group
trigger1 = var(20):= 2  ||1  ;HitSound No
trigger1 = var(21):= 301||1  ;GuardSound Group
trigger1 = var(22):= 1  ||1  ;GuardSound No
trigger1 = var(23):= 0  ||1  ;GroundType [0:High,1:Low,2:Trip]
trigger1 = var(24):= 14 ||1  ;Ground.Slidetime
trigger1 = var(25):= 16 ||1  ;Ground.HitTime
trigger1 =fvar(10):=-6.0 ||1 ;Ground.Velocity X
trigger1 =fvar(11):=-8.48||1 ;Ground.Velocity Y
trigger1 =fvar(12):=-6.0 ||1 ;Air.Velocity X
trigger1 =fvar(13):=-8.48||1 ;Air.Velocity X
trigger1 = var(26):= 1   ||1 ;Fall
trigger1 = var(27):= 1   ||1 ;Fall.Recover
trigger1 = var(28):= 15  ||1 ;Envshake.Time
trigger1 =fvar(14):=140.0||1 ;Envshake.Freq
trigger1 = var(29):=-3   ||1 ;Envshake.Ampl
trigger1 =fvar(15):=090.0||1 ;Envshake.Phase
trigger1 = var(30):= 1   ||1 ;Kill
trigger1 =fvar(19):=30.0 ||1 ;HitSpark Angle (CSCMNSYS Hit Spark Angle)

;PURSUIT PARAM/MATH RESERVED VARS
;Reserved Vars fvar(50-59) [Chrono_Strife CSCMNSYS only]
;Reserved FVars fvar(20-39)

[State 55002, Var(50-59): InitVars] ;CSCMNSYS vars for Chrono_Strife characters, handles Beam/Blast Power and IDs, Pal and Anims, and Parent State/Target info.
type = NULL
;trigger1 = var(50-51):= 0||1        ;{unused}
trigger1 = var(52):= root,var(52)||1 ;Parent,Target
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00500       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 0           ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 55002, DestroySelf]
type = ChangeState
trigger1 = !time
value = 55099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Pursuit #1 - Parameter Template + Mathematics Helper/Variable Call
[StateDef 55010]
type = S
physics = N
movetype = I
anim = 9999
ctrl = 0
sprpriority = 0

[State 55010, Var(00-49), Fvar(00-19): PursuitVars]
type = NULL
;Basic Pursuit State Params
trigger1 = var(0):= 3430||1  ;Standard Attack State (3430: Standard, 3440: Heavy, or enter a custom attack state)
trigger1 = var(1):= 3430||1  ;Attack Anim
trigger1 =fvar(0):= 16.0||1  ;Pursuit Speed (Vel to multiply by calculated Unit Vectors. Ex: When pursuit is going strait forward this will be the X velocity)
;HitDef Params
trigger1 = var(10):= 2  ||1  ;AnimType [0:light, 1:medium, 2:hard, 3:back, 4:up, 5:diagup]
trigger1 = var(11):= 0  ||1  ;Attr [0:N,1:S,2:H]
trigger1 = var(12):= 4  ||1  ;Priority
trigger1 = var(13):= 45 ||1  ;Damage
trigger1 = var(14):= 14 ||1  ;Pausetime
trigger1 = var(15):= 60003||1;Sparkno (CSCMNSYS Hit Sparks Anim)
trigger1 = var(16):=-1  ||1  ;Guard.Sparkno
trigger1 = var(17):=-10 ||1  ;Spark X
trigger1 = var(18):=-60 ||1  ;Spark Y
trigger1 = var(19):= 205||1  ;HitSound Group
trigger1 = var(20):= 2  ||1  ;HitSound No
trigger1 = var(21):= 301||1  ;GuardSound Group
trigger1 = var(22):= 1  ||1  ;GuardSound No
trigger1 = var(23):= 0  ||1  ;GroundType [0:High,1:Low,2:Trip]
trigger1 = var(24):= 14 ||1  ;Ground.Slidetime
trigger1 = var(25):= 16 ||1  ;Ground.HitTime
trigger1 =fvar(10):=-6.0 ||1 ;Ground.Velocity X
trigger1 =fvar(11):=-8.48||1 ;Ground.Velocity Y
trigger1 =fvar(12):=-6.0 ||1 ;Air.Velocity X
trigger1 =fvar(13):=-8.48||1 ;Air.Velocity X
trigger1 = var(26):= 1   ||1 ;Fall
trigger1 = var(27):= 1   ||1 ;Fall.Recover
trigger1 = var(28):= 15  ||1 ;Envshake.Time
trigger1 =fvar(14):=140.0||1 ;Envshake.Freq
trigger1 = var(29):=-3   ||1 ;Envshake.Ampl
trigger1 =fvar(15):=090.0||1 ;Envshake.Phase
trigger1 = var(30):= 1   ||1 ;Kill
trigger1 =fvar(19):=30.0 ||1 ;HitSpark Angle (CSCMNSYS Hit Spark Angle)

;PURSUIT PARAM/MATH RESERVED VARS
;Reserved Vars fvar(50-59) [Chrono_Strife CSCMNSYS only]
;Reserved FVars fvar(20-39)

[State 55010, Var(50-59): InitVars] ;CSCMNSYS vars for Chrono_Strife characters, handles Beam/Blast Power and IDs, Pal and Anims, and Parent State/Target info.
type = NULL
;trigger1 = var(50-51):= 0||1        ;{unused}
trigger1 = var(52):= root,var(52)||1 ;Parent,Target
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00500       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 0           ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 55010, DestroySelf]
type = ChangeState
trigger1 = !time
value = 55099
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Basic Pursuit Mathematics Helper/Variable Container
[StateDef 55099]
type = S
physics = N
movetype = I
anim = 9999
ctrl = 0
sprpriority = 0

[State 55010, Var(50-59): InitVars] ;CSCMNSYS vars for Chrono_Strife characters, handles Beam/Blast Power and IDs, Pal and Anims, and Parent State/Target info.
type = NULL
triggerall = !time
;trigger1 = var(50-51):= 0||1        ;{unused}
trigger1 = var(52):= root,var(52)||1 ;Parent,Target
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00500       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 0           ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.


[State 55099, Parent_Bind]
type = Bindtoparent
trigger1 = 1
x = 0
y = 0

[State 55099, Get UnitX.UnitY.Angle]
type = Bindtoparent
trigger1 = fvar(20):= playerID(var(52)), Vel X||1                          ;Enemy VelX
trigger1 = fvar(21):= playerID(var(52)), Vel Y||1                          ;Enemy VelY
trigger1 = fvar(22):= (playerID(var(52)), Pos X + playerID(var(52)), const(size.mid.pos.x))+CameraPos X ;Enemy MidPosX
trigger1 = fvar(23):= (playerID(var(52)), Pos Y + playerID(var(52)), const(size.mid.pos.y))             ;Enemy MidPosY
trigger1 = fvar(24):= (Root,Pos X+Root, const(size.mid.pos.x))+CameraPos X||1;Root X
trigger1 = fvar(25):= (Root,Pos Y+Root,const(size.mid.pos.y))||1           ;Root Y
trigger1 = fvar(26):= (fvar(24)-fvar(22))||1                                 ;Dist X
trigger1 = fvar(27):= -(fvar(25)-fvar(23))||1                                ;Dist Y
trigger1 = fvar(28):= (fvar(26)*fvar(26)+fvar(27)*fvar(27))**0.5||1            ;Magnitude
trigger1 = fvar(29):= cond(abs(fvar(28))>0,fvar(26)/fvar(28),fvar(29))||1      ;Unit X
trigger1 = fvar(30):= cond(abs(fvar(28))>0,fvar(27)/fvar(28),fvar(30))||1    ;Unit Y
;trigger1 = fvar(31):= cond(abs(fvar(29))>0,cond(fvar(26)<0,atan(fvar(30)/fvar(29))*(180.0/Pi)+180,atan(fvar(30)/fvar(29))*(180.0/Pi)),fvar(30)*90.0)||1;Angle
trigger1 = fvar(31):= cond(abs(fvar(29))>0,cond(fvar(29)<0,atan(fvar(30)/fvar(29))*(180.0/Pi),-atan(fvar(30)/fvar(29))*(180.0/Pi)),fvar(30)*90.0)||1;Angle
[State DEBUG: DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "fv2=%d,fv4=%d,fv6=%d,fv9=%d"
params = fvar(22),fvar(24),fvar(26),fvar(29)

[State 55099, DestroySelf]
type = DestroySelf
trigger1 = time = 999;30;Root, stateno != [var(53)-1,var(53)+1]
;trigger2 = var(52)=-1

;------------------------------------------------------------------------
[StateDef 99999];Dont call this state, its just a place holder for the beam debug explods
type = S
physics = N
movetype = I
anim = 69999
ctrl = 0
sprpriority = 0

;------Place these explods in StateDef 50000 under: [State 50000, VarSet: BindToParent]-------
[State 65535, Debug: ClipDetectionBoxA];Use this to debug where your beams artificial hitbox is
type = null;Explod
trigger1 = 1
Id = 65540
Anim = 65542
space = stage
pos = fvar(2)-(var(14)*fvar(9)), fvar(3)+(var(14)*fvar(10))
Bindtime = 0
sprpriority = 3
removeongethit = 0
removetime = 1
ownpal = 1
scale = fvar(8)+(var(14)*fvar(9)),var(6)
angle = fvar(11)
persistant = 1
remappal = 60000, 100
[State 65535, Debug: ClipDetectionBoxB];Use this to debug where your beams artificial hitbox is
type = null;Explod
trigger1 = 1
Id = 65540
Anim = 65542
space = stage
pos = fvar(2)-(var(14)*fvar(9)), fvar(3)+(var(14)*fvar(10))
Bindtime = 0
sprpriority = 3
removeongethit = 0
removetime = 1
ownpal = 1
scale = fvar(8)+(var(14)*fvar(9)),-var(6)
angle = fvar(11)
persistant = 1
remappal = 60000, 100
[State 65535, Debug: MinimumClippingPoint]
type = null;Explod
trigger1 = var(41)=1
anim = 65537
id = 65537
space = stage
pos = fvar(24), fvar(25)
bindtime = 0
sprpriority = 4
removeongethit = 0
removetime = 1
ownpal = 1
scale = 1.0, 1.0
persistant = 1
remappal = 60000, 0
[State 65535, Debug: MaximumClippingPoint]
type = null;Explod
trigger1 = var(41)=1
anim = 65537
id = 65538
space = stage
pos = fvar(26), fvar(27)
bindtime = 0
sprpriority = 4
removeongethit = 0
removetime = 1
ownpal = 1
scale = 1.0, 1.0
persistant = 1
remappal = 60000, 30

;------Place these explods in StateDef 50002 under: [State 50002, VarSet: Enemy_Helper_Info]-------
[State 65535, Debug: BeamXBeam.Borrom Front Corner]
type = null;Explod
triggerall = PlayerIDExist(var(43))
triggerall = PlayerID(var(43)), IsHelper
trigger1 = PlayerID(var(43)), var(59)=[180190,180199]
anim = 65537
id = 65537
space = stage
pos = fvar(13), fvar(15)
bindtime = 0
sprpriority = 4
removeongethit = 0
removetime = 1
ownpal = 1
scale = 1.0, 1.0
persistant = 1
remappal = 60000, 30
angle = 45
[State 65535, Debug: BeamXBeam.Top Back Corner]
type = null;Explod
triggerall = PlayerIDExist(var(43))
triggerall = PlayerID(var(43)), IsHelper
trigger1 = PlayerID(var(43)), var(59)=[180190,180199]
anim = 65537
id = 65537
space = stage
pos = fvar(14), fvar(16)
bindtime = 0
sprpriority = 4
removeongethit = 0
removetime = 1
ownpal = 1
scale = 1.0, 1.0
persistant = 1
remappal = 60000, 60
angle = 45

;------Place these explods in StateDef 50002 under: [State 50002, Line Clipping]-------
[State 65535, Debug: MinimumClippingPoint]
type = null;Explod
trigger1 = var(41)=1
anim = 65537
id = 65537
space = stage
pos = fvar(24), fvar(25)
bindtime = 0
sprpriority = 4
removeongethit = 0
removetime = 1
ownpal = 1
scale = 1.0, 1.0
persistant = 1
remappal = 60000, 0
[State 65535, Debug: MaximumClippingPoint]
type = null;Explod
trigger1 = var(41)=1
anim = 65537
id = 65538
space = stage
pos = fvar(26), fvar(27)
bindtime = 0
sprpriority = 4
removeongethit = 0
removetime = 1
ownpal = 1
scale = 1.0, 1.0
persistant = 1
remappal = 60000, 30
[State 65535, HelperOrigin.RedX]
type = null;Explod
triggerall = PlayerIDExist(var(43))
trigger1 = PlayerID(var(43)), IsHelper
anim = 65536
id = 65540
space = stage
pos = (PlayerID(var(43)),pos x+CameraPos X), (PlayerID(var(43)),pos y)
bindtime = 0
sprpriority = 3
removeongethit = 0
removetime = 1
ownpal = 1
scale = 0.5, 0.5
;persistant = 1
remappal = 60000, 0
angle = 45
[State 65535, V1]
type = null;Explod
trigger1 = 1
anim = 65536
id = 65540
space = stage
pos = fvar(13), fvar(15)
bindtime = 0
sprpriority = 3
removeongethit = 0
removetime = 1
ownpal = 1
scale = 0.5, 0.5
;persistant = 1
remappal = 60000, 85
angle = 0
[State 65535, V2]
type = null;Explod
trigger1 = 1
anim = 65536
id = 65540
space = stage
pos = fvar(14), fvar(16)
bindtime = 0
sprpriority = 3
removeongethit = 0
removetime = 1
ownpal = 1
scale = 0.5, 0.5
;persistant = 1
remappal = 60000, 95
angle = 0
