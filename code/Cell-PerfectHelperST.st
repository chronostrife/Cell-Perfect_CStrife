;===========================================================================
;Helpers
;===========================================================================

;---------------------------------------------------------------------------
;Sparkles[XXXX] - Hand-Wave Trail
;Var(1-9) - Position Constants  
;Var(10-19) - Random Values
;Var(20-21) - Change Values
;Var(30-31) - Parent Values
;FVar(1-9) - Velocity Constants
;FVar(10-19) - Random Values (Scale, Offset, Velocity, Acceleration)
[StateDef 19000]
type = S
physics = N
movetype = I
velset = 0, 0
anim = 9999
ctrl = 0

[State 19000, BindToParent]
type = BindToParent
triggerall = parent, stateno = [1050,1052]
trigger1 = 1
time = 1

[State 19000, ActualPos-X]
type = VarSet
trigger1 = !time
v = 0
value = -42
[State 19000, ActualPos-Y]
type = VarSet
trigger1 = !time
v = 1
value = -74

[State 19000, Time]
type = VarSet
trigger1 = !time
v = 9
value = 8
[State 19000, Time2]
type = VarSet
trigger1 = time = 8
v = 9
value = 6

[State 19000, ChangeActualPos-X]
type = VarAdd
trigger1 = time
v = 0
value = floor((var(4)-var(2))/var(9))
[State 19000, ChangeActualPos-Y]
type = VarAdd
trigger1 = time
v = 1
value = floor((var(5)-var(3))/var(9))

[State 19000, StartPos-X]
type = VarSet
trigger1 = !time
v = 2
value = -42
[State 19000, StartPos-Y]
type = VarSet
trigger1 = !time
v = 3
value = -74
[State 19000, EndPos-X]
type = VarSet
trigger1 = !time
v = 4
value = -33
[State 19000, EndPos-Y]
type = VarSet
trigger1 = !time
v = 5
value = -38
[State 19000, StartPos-X_Update]
type = VarSet
trigger1 = time = 8
v = 2
value = -33
[State 19000, StartPos-Y_Update]
type = VarSet
trigger1 = time = 8
v = 3
value = -38
[State 19000, EndPos-X_Update]
type = VarSet
trigger1 = time = 8
v = 4
value = 0;49
[State 19000, EndPos-Y_Update]
type = VarSet
trigger1 = time = 8
v = 5
value = -47;-59

[State 19000, RandomOffset-X]
type = VarSet
trigger1 = 1
v = 10
value = -5+random%12
[State 19000, RandomOffset-Y]
type = VarSet
trigger1 = 1
v = 11
value = -5+random%12

[State 19000, RandomScale-XY]
type = VarSet
trigger1 = 1
fv = 10
value = (1+random%12)*0.01

[State 19000, RandomVel-X]
type = VarSet
trigger1 = 1
fv = 12
value = (1+random%21)*0.005
[State 19000, RandomVel-Y]
type = VarSet
trigger1 = 1
fv = 13
value = (1+random%21)*0.005

[State 19000, RandomAccel-X]
type = VarSet
trigger1 = 1
fv = 14
value = (1+random%21)*0.005
[State 19000, RandomAccel-Y]
type = VarSet
trigger1 = 1
fv = 15
value = (1+random%21)*0.005

[State 19000, SparkleA]
type = Explod
trigger1 = time%2=1
anim = ifelse(random%2,11100,11120)
pos = Var(0)+Var(10),Var(1)+Var(11)
postype = p1
vel = 0.0,0.0;-0.05+fvar(12),0
accel = 0.0,0.0;-0.05+fvar(14),-fvar(15)
id = 11155
ownpal = 0
sprpriority = 3
scale = 0.1+fvar(10),0.1+fvar(10)
supermovetime = 9999
pausemovetime = 9999

[State 19000, DestroySelf]
type = DestroySelf
trigger1 = parent,stateno != [1050,1052]
trigger2 = time = 24
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Big Sparkle 1 - Disperse Particles
[StateDef 20100]
type = A
physics = N
movetype = I
velset = 0,0
anim = 9999
ctrl = 0

[State 20100, VarSet: LifeTime]
type = NULL
triggerall = !time
trigger1 = (var(0):= 160)              || 1 ;Lifetime
trigger1 = (var(1):= parent,stateno)   || 1 ;Parent Stateno
trigger1 = (fvar(8):= 4.0)             || 1 ;Radius
trigger1 = (fvar(9):= 1.0)             || 1 ;Radius Start Size Divider

[State 20100, Explod: Big Sparkle]
type = Explod
triggerall = time < var(0) && time%4=0
trigger1 = cond(fvar(5)<0.4,fvar(5):= (0.05+time*0.0075),fvar(5):=0.4) || 1
trigger1 = fvar(25):= ((random%360)*pi)/180 || 1;Angle_in_Radians
anim = 61100+random%4
id = 61100
postype = p1
pos=0,0
ownpal = 1
remappal = 60000, cond(random%2=0,27,160)
sprpriority = 3-(parent, stateno=[2600,2602])
angle = fvar(25)
scale = fvar(5),fvar(5)
vel = 0,0
accel = 0,0
supermovetime  = 9999
pausemovetime  = 9999

[State 20100, RemapPal: Purple]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000,160

[State 20100, Explod: Flash]
type = Explod
trigger1 = !time
Anim = 60806
Id = 60806
Pos = 0,0
velocity = 0,0
sprpriority = 3-(parent, stateno=[2600,2602])
bindtime = 1
Postype = p1
persistent = 0
ownpal = 0
remappal = 60000, 25
scale = 1.0-fvar(13), 1.0-fvar(13)
supermovetime  = 9999
pausemovetime  = 9999

[State 20100, Explod: Small Sparkles]
type = Explod
triggerall = time > 8
triggerall = time < var(0) && time%4=0
trigger1 = fvar(26):= ((random%360)*pi)/180 || 1   ;Angle_in_Radians
trigger1 = fvar(27):= (time+(fvar(8)/fvar(9))) || 1;Radius Resize
trigger1 = fvar(28):= cos(fvar(26))
trigger1 = fvar(29):= -sin(fvar(26))
anim = 61100+random%4
id = 61100
postype = p1
pos=floor(0 + (cond(fvar(27)<=fvar(8),fvar(27),fvar(8)) * cos(fvar(26)))),-floor(0 + (cond(fvar(27)<=fvar(8),fvar(27),fvar(8)) * sin(fvar(26))))
ownpal = 0
remappal = 60000, 25
sprpriority = 3-(parent, stateno=[2600,2602])
angle = fvar(25)
scale = 0.125, 0.125
vel = fvar(28),fvar(29)
accel = -fvar(28)*0.05,-fvar(29)*0.05
supermovetime  = 9999
pausemovetime  = 9999

[State 20100, End]
type = DestroySelf
trigger1 = time = var(0)
trigger2 = parent, stateno != [var(1),var(1)+10]
trigger3 = parent, movetype = H
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Big Sparkle 2 - Rising Particles
[StateDef 20101]
type = A
physics = N
movetype = I
velset = 0,0
anim = 9999
ctrl = 0

[State 20101, VarSet: LifeTime]
type = NULL
triggerall = !time
trigger1 = (var(0):= 90)               || 1 ;Lifetime
trigger1 = (var(1):= parent,stateno)   || 1 ;Parent Stateno
trigger1 = (fvar(5):= 0.5)             || 1 ;Radius Start Size Divider
trigger1 = (fvar(8):= 4.0)             || 1 ;Radius
trigger1 = (fvar(9):= 1.0)             || 1 ;Radius Start Size Divider

[State 20101, Explod: Sparkle]
type = Explod
triggerall = time < var(0) && time%4=0
trigger1 = fvar(25):= ((random%360)*pi)/180 || 1;Angle_in_Radians
anim = 61100+random%2
id = 61100
postype = p1
pos=0,0
ownpal = 1
remappal = 60000, cond(random%2=0,0,160)
sprpriority = 3
angle = fvar(25)
scale = fvar(5),fvar(5)
vel = 0,0
accel = 0,0
supermovetime  = 9999
pausemovetime  = 9999

[State 20101, RemapPal: Purple]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000,160

[State 20101, Explod: Flash]
type = Explod
trigger1 = !time
Anim = 60806
Id = 60806
Pos = 0,0
velocity = 0,0
sprpriority = 3-(parent, stateno=[2600,2602])
bindtime = 1
Postype = p1
persistent = 0
ownpal = 0
remappal = 60000, 25
scale = 1.0-fvar(13), 1.0-fvar(13)
supermovetime  = 9999
pausemovetime  = 9999

[State 20101, Explod: Small Sparkles]
type = Explod
triggerall = time < var(0) && time%4=0
trigger1 = fvar(26):= ((random%360)*pi)/180 || 1   ;Angle_in_Radians
trigger1 = fvar(27):= (time+(fvar(8)/fvar(9))) || 1;Radius Resize
trigger1 = fvar(28):= cos(fvar(26))
trigger1 = fvar(29):= -sin(fvar(26))
anim = 61100+random%8
id = 61100
postype = p1
pos=floor(0 + (cond(fvar(27)<=fvar(8),fvar(27),fvar(8)) * cos(fvar(26)))),-floor(0 + (cond(fvar(27)<=fvar(8),fvar(27),fvar(8)) * sin(fvar(26))))
ownpal = 0
remappal = 60000, 25
sprpriority = 3
angle = fvar(25)
scale = 0.125, 0.125
vel = 0,-abs(fvar(29))*1.2
accel = 0,abs(fvar(29))*0.05
supermovetime  = 9999
pausemovetime  = 9999

[State 20101, End]
type = DestroySelf
trigger1 = time = var(0)
trigger2 = parent, stateno != [var(1),var(1)+1]
;---------------------------------------------------------------------------
;Crater Helper
[StateDef 20600]
type = A
physics = N
movetype = I
velset = 0,0
anim = 20605
ctrl = 0
sprpriority = -3

[State 20600, PosSet]
type = PosSet
trigger1 = !time
y = 8

[State 20600, AllPalFX]
type = AllPalFX
trigger1 = time < 10
add = 40-(time*4),40-(time*4),40-(time*4)
time = 1
supermovetime = 9999
pausemovetime = 9999

[State 20600, PlaySound]
type = PlaySnd
trigger1 = !time
value = 253,0

[State 20600, No Shadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
supermovetime = 9999
pausemovetime = 9999
ignorehitpause=1

[State 20600, Helper: CMNFX.Ground_Explosion]
type = Helper
trigger1 = time=1
trigger1 = var(55):=15||1
name = "CMNFX.Ground_Explosion"
stateno = 60557
id = 60550
postype = p1
pos = 0, 0
ownpal = 1
supermovetime  = 0
pausemovetime  = 0
ignorehitpause = 1

[State 20600, Helper: Crack/Shockwave]
type = Helper
trigger1 = time=1
trigger1 = var(55):=15||1
name = "Crack/Shockwave"
stateno = 20610
id = 20610
postype = p1
pos = 0, 0
ownpal = 1
supermovetime  = 0
pausemovetime  = 0
ignorehitpause = 1

[State 20600, CMNFX.Rocks Helper]
type = null;Helper
trigger1 = time = 2
trigger2 = time = 6
trigger3 = time = 10
trigger4 = time = 14
name = "CMNFX.Debris"
stateno = 61050
id = 61050
postype = p1
pos = -9+random%19, -4-random%6
ownpal = 1
supermovetime  = 0
pausemovetime  = 0
ignorehitpause = 1
size.xscale = 0.5
size.yscale = 0.5

[State 20600, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0

[State 20600, ChangeState]
type = ChangeState
trigger1 = time = 160
;trigger2 = root, stateno != 2513
value = 20601
;---------------------------------------------------------------------------
;Crater Helper - Fade
[StateDef 20601]
type = A
physics = N
movetype = I
velset = 0,0
anim = 20606
ctrl = 0
sprpriority = -3

[State 20601, DestroySelf]
type = DestroySelf
trigger1 = !animtime
;---------------------------------------------------------------------------
;Hole Helper
[StateDef 20605]
type = A
physics = N
movetype = A
velset = 0,0
anim = 69999
ctrl = 0
sprpriority = 4

[State 20605, Push]
type = PlayerPush
trigger1 = 1
value = 0

[State 20605, DMG.Anim]
type = ChangeAnim
trigger1 = time=20
value=15299

[State 20605, Crater.Sprite]
type = Explod
trigger1 = !time
id = 20607
anim = 20607
postype = p1
pos = 0,0
bindtime = -1
sprpriority = 4
removeongethit = 0
ownpal = 1
scale = 1,1



[State 20605, PlaySND]
type = PlaySnd
trigger1 = time = 15
value = 1005,0
volume = 200

[State 20605, GlowingBall]
type = Explod
trigger1 = time = 15
Id = 15278
Anim = 15278
Postype = p1
Pos = 0, -4
Bindtime = -1
sprpriority = 3
removeongethit = 1
ownpal = 0
scale = 0.45,0.45

[State 20605, VarSet.BeamScale]
type = VarSet
trigger1 = !time
v = 1
value = 1
[State 20605, VarAdd.BeamScale]
type = VarAdd
trigger1 = time>=21
v = 1
value = 15

[State 20605, BeamOfLight]
type = Explod
trigger1 = time = 21
Id = 15287
Anim = 15287
Postype = p1
Pos = 0, -2
Bindtime = -1
sprpriority = 3
removeongethit = 1
ownpal = 0
scale = 0.4,var(1)
[State 20605, Modify.BeamOfLight]
type = ModifyExplod
trigger1 = time > 21
Id = 15287
scale = 0.5,var(1)

[State 20605, BoL_Top]
type = Explod
trigger1 = time = 21
Id = 15288
Anim = 15288
Postype = p1
Pos = 0, -18
Bindtime = 1
sprpriority = 3
removeongethit = 1
ownpal = 0
scale = 0.5,0.5
vel = 0, -15

[State 20607, CMNFX.Rocks Helper]
type = Helper
trigger1 = time = 20
trigger2 = time = 26
trigger3 = time = 34
trigger4 = time = 44
name = "CMNFX.Rocks"
stateno = 61050
postype = p1
pos = -9+random%19, -6-random%6
keyctrl = 0
ownpal = 0
id = 61050
size.xscale = 0.5
size.yscale = 0.5

[State 20605, VarSet]
type = VarRandom
triggerall = time >= 20
trigger1 = time%4 = 0
v = 23
range = 2,7
[State 20605, VarSet]
type = VarSet
triggerall = time >= 20
trigger1 = time%4 = 0
v = 23
value = ifelse(random%2=0,var(23),-var(23))
[State 20605, VarSet2]
type = VarRandom
triggerall = time >= 20
trigger1 = time%4 = 0
v = 24
range = -18,-8
[State 20605, VarSet2]
type = VarRandom
triggerall = time >= 20
trigger1 = time%4 = 0
v = 25
range = 10,30

[State 20605, Particles]
type = Explod
triggerall = time >= 20
trigger1 = time%4 = 0
anim = 10051+(random%4)
id = 10050
postype = p1
pos = var(23), var(24)
vel = var(23)*0.3, -abs(var(24)*0.5)
accel = 0, 0.2
scale = var(25)*0.004, var(25)*0.004
sprpriority = 3
persistant = 0

[State 20605, VarSet.PalFX]
type = VarSet
trigger1 = !time
v = 30
value = 0
[State 20605, VarAdd.PalFX]
type = VarAdd
trigger1 = time>=180
v = 30
value = -12
[State 20605, AllPalFX]
type = PalFX
trigger1 = time=[180,199]
add = var(30),var(30),var(30)
time = 1

[State 20605, HitDef]
type = HitDef
trigger1 = time%3=0
attr = S, HP
animtype  = Hard
damage = 5,1
getpower = 0
givepower = 0
hitflag = MAP
guardflag = MA
pausetime = 1,3
sparkno = -1
sparkxy = 0,0
hitsound   = -1
guardsound = 6,0
ground.type = High
ground.slidetime = 15
ground.hittime  = 15
ground.velocity = -1.0, -9   
air.velocity = -1.0,-9
ground.cornerpush.veloff = 0
fall = 1

[State 20605, Remove.GlowingBall]
type = RemoveExplod
trigger1 = time = 199
trigger2 = root, stateno != [2513,2519]
ID = 15278
[State 20605, Remove.BeamOfLight]
type = RemoveExplod
trigger1 = time = 199
trigger2 = root, stateno != [2513,2519]
ID = 15287
[State 20605, Remove.Bol_Top]
type = RemoveExplod
trigger1 = time = 199
trigger2 = root, stateno != [2513,2519]
ID = 15288

[State 20605, ChangeState]
type = ChangeState
trigger1 = time = 201
trigger2 = root, stateno != [2513,2519]
value = 20606
;---------------------------------------------------------------------------
;Hole Helper - Fade
[StateDef 20606]
type = A
physics = N
movetype = I
velset = 0,0
anim = 20608
ctrl = 0
sprpriority = 4

[State 20606, Remove.Hole]
type = RemoveExplod
trigger1 = time=1
ID = 20607

[State 20606, DestroySelf]
type = DestroySelf
trigger1 = !animtime
;---------------------------------------------------------------------------
;P2 Out of Ground Hole Helper
[StateDef 20607]
type = A
physics = N
movetype = I
velset = 0,0
anim = 69999
ctrl = 0
sprpriority = 5

[State 20607, PosAdd]
type = PosAdd
trigger1 = !time
y = -2

[State 20607, Crater.Sprite]
type = Explod
trigger1 = !time
Id = 20607
Anim = 20607
Postype = p1
Pos = 0,0
Bindtime = -1
sprpriority = 4
removeongethit = 0
ownpal = 1
scale = 1,1

[State 20607, PlaySND]
type = PlaySnd
trigger1 = time = 2
value = 1005,0
volume = 200

[State 20607, GlowingBall]
type = Explod
trigger1 = time = 2
Id = 20608
Anim = 20608
Postype = p1
Pos = 0, -4
Bindtime = -1
sprpriority = 3
removeongethit = 1
ownpal = 0
scale = 0.45,0.45

[State 20607, VarSet.BeamScale]
type = VarSet
trigger1 = !time
v = 1
value = 1
[State 20607, VarAdd.BeamScale]
type = VarAdd
trigger1 = time>=5
v = 1
value = 15

[State 20607, BeamOfLight]
type = Explod
trigger1 = time = 5
Id = 15287
Anim = 15287
Postype = p1
Pos = 0, -2
Bindtime = -1
sprpriority = 3
removeongethit = 1
ownpal = 0
scale = 0.4,var(1)
[State 20607, Modify.BeamOfLight]
type = ModifyExplod
trigger1 = time > 5
Id = 15287
scale = 0.5,var(1)

[State 20607, BoL_Top]
type = Explod
trigger1 = time = 5
Id = 15288
Anim = 15288
Postype = p1
Pos = 0, -18
Bindtime = 1
sprpriority = 3
removeongethit = 1
ownpal = 0
scale = 0.5,0.5
vel = 0, -15

[State 20607, CMNFX.Rocks Helper]
type = Helper
trigger1 = time = 4
trigger2 = time = 10
trigger3 = time = 18
trigger4 = time = 26
name = "CMNFX.Rocks"
stateno = 61050
postype = p1
pos = -9+random%19, -6-random%6
keyctrl = 0
ownpal = 0
id = 61050
size.xscale = 0.5
size.yscale = 0.5

[State 20607, VarSet]
type = VarRandom
triggerall = time >= 4
trigger1 = time%4 = 0
v = 23
range = 2,7
[State 20607, VarSet]
type = VarSet
triggerall = time >= 4
trigger1 = time%4 = 0
v = 23
value = ifelse(random%2=0,var(23),-var(23))
[State 20607, VarSet2]
type = VarRandom
triggerall = time >= 4
trigger1 = time%4 = 0
v = 24
range = -18,-8
[State 20607, VarSet2]
type = VarRandom
triggerall = time >= 4
trigger1 = time%4 = 0
v = 25
range = 10,30

[State 20607, Particles]
type = Explod
triggerall = time >= 4
trigger1 = time%4 = 0
anim = 10051+(random%4)
id = 10050
postype = p1
pos = var(23), var(24)
vel = var(23)*0.3, -abs(var(24)*0.5)
accel = 0, 0.2
scale = var(25)*0.004, var(25)*0.004
sprpriority = 3
persistant = 0

[State 20607, VarSet.PalFX]
type = VarSet
trigger1 = !time
v = 30
value = 0
[State 20607, VarAdd.PalFX]
type = VarAdd
trigger1 = time>=40
v = 30
value = -12
[State 20607, PalFX]
type = PalFX
trigger1 = time=[40,60]
add = var(30),var(30),var(30)
time = 1

[State 20607, Remove.GlowingBall]
type = RemoveExplod
trigger1 = time = 60
ID = 20608
[State 20607, Remove.BeamOfLight]
type = RemoveExplod
trigger1 = time = 60
ID = 15287
[State 20607, Remove.Bol_Top]
type = RemoveExplod
trigger1 = time = 60
ID = 15288

[State 20607, ChangeState]
type = ChangeState
trigger1 = time = 61
value = 20608
;---------------------------------------------------------------------------
;Hole Helper - Fade
[StateDef 20608]
type = A
physics = N
movetype = I
velset = 0,0
anim = 20608
ctrl = 0
sprpriority = 4

[State 20608, Remove.Hole]
type = RemoveExplod
trigger1 = time=1
ID = 20607

[State 20608, DestroySelf]
type = DestroySelf
trigger1 = !animtime
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Bounce Shockwave - Parameters - Hard Bounce
[StateDef 20610]
type = A
physics = N
movetype = I
anim = 69999
ctrl = 0
sprpriority = -5

[State 20610, VarSet: Dust Parameters]
type = NULL
trigger1 = !time
trigger1 = (var(5):= 60660) || 1            ;Anim: Base Dust Animation
trigger1 = (var(0):=  12)   || 1            ;LifeTime
trigger1 = (var(1):=  0)    || 1            ;Offset X
trigger1 = (var(2):=  0)    || 1            ;Offset Y
trigger1 = (var(3):=  28)   || 1            ;Dust Spawn Radius: X-Axis
trigger1 = (fvar(1):=0.500) || 1            ;Scale X
trigger1 = (fvar(2):=0.500) || 1            ;Scale Y
trigger1 = (fvar(3):=  -1.0)|| 1            ;Angle (Degrees): 0 or Positive value for static angle, negative for random angle.
trigger1 = (fvar(4):=  0.0) || 1            ;Vel X
trigger1 = (fvar(5):=  -0.4)|| 1            ;Vel Y
trigger1 = (fvar(6):=  0.0) || 1            ;Accel X
trigger1 = (fvar(7):=  0.1) || 1            ;Accel Y
trigger1 = (fvar(8):=  0.7) || 1            ;Offset Y Over Time Multiplier
trigger1 = (var(11):= 2)    || 1            ;NumAnims: Number of Animations to randomize dust (3 will select from Var(10), Var(10)+1, and Var(10)+2, ex (60640,60641,60642)
;trigger1 = (fvar(10):= Parent, Vel X)|| 1  ;Parent, Vel X *Set in Emitter*
;trigger1 = (fvar(11):=0.0) || 1            ;Parent, Vel Y *Set in Emitter*
trigger1 = (fvar(12):=  0.018) || 1         ;Reduce XScale over Time
trigger1 = (fvar(13):=  0.018) || 1         ;Reduce YScale over Time
trigger1 = (var(37):= 999)  || 1            ;Color: Based of CS Common FX Pallettes (60000,0-179 & 60000, 999).
trigger1 = (fvar(39):=0.0)  || 1            ;PalAddPerTick: Adds to the palette over time. (Note: PalRange 0-179)

[State 20610, VarSet: Ring Style 1 Parameters]
type = NULL
trigger1 = !time
trigger1 = (var(6):= 60891)  || 1           ;Anim: Ring 1 Animation
trigger1 = (var(20):= 1)     || 1           ;Spawn Ring (0: Dont Spawn, non-zero: spawn)
trigger1 = (var(21):=  0)    || 1           ;Offset X
trigger1 = (var(22):=  0)    || 1           ;Offset Y
trigger1 = (fvar(21):=  0.75)|| 1           ;Scale X
trigger1 = (fvar(22):=  0.2) || 1           ;Scale Y
trigger1 = (fvar(23):=  0.0) || 1           ;Angle
trigger1 = (var(38):= 999)   || 1           ;Color: Based of CS Common FX Pallettes (60000,0-179 & 60000, 999).

[State 20610, VarSet: Directional Shockwave Params]
type = NULL
trigger1 = !time
trigger1 = (var(7):= 62850)  || 1           ;Anim: D.Shockwave Animation
trigger1 = (var(30):= 2)     || 1           ;Spawn Shockwave (0: Dont Spawn, non-zero: spawn)
trigger1 = (var(31):=  0)    || 1           ;Offset X
trigger1 = (var(32):=  0)    || 1           ;Offset Y
trigger1 = (fvar(31):=  0.5) || 1           ;Scale X
trigger1 = (fvar(32):=  0.5) || 1           ;Scale Y
trigger1 = (fvar(33):= 90.0) || 1           ;Angle
trigger1 = (fvar(34):=  0.0) || 1           ;Vel X
trigger1 = (fvar(35):= -2.0) || 1           ;Vel Y
trigger1 = (fvar(36):=  0.0) || 1           ;Accel X
trigger1 = (fvar(37):=  0.1) || 1           ;Accel Y
trigger1 = (var(39):= 999)   || 1           ;Color: Based of CS Common FX Pallettes (60000,0-179 & 60000, 999)

[State 20610, VarSet: Ground Crack Vars]
type = NULL
trigger1 = !time
trigger1 = (var(50):= 60601)    || 1       ;Cracked Earth Anim (Set to -1 to disable crack effect)
trigger1 = (var(51):= -064)  || 1          ;Starting Opacity (0 : default, - less opaque, + more opaque. Keep the value between [-256,256] for best results)
trigger1 = (var(52):= 64)     || 1         ;Fade Time (Fade time starts after var(0) Lifetime, must be a positive integer [>=1])
trigger1 = (var(53):=var(51))|| 1          ;*Do Not Change* Initialize Fade Var
trigger1 = (var(59):= 999)   || 1          ;Crack RemapPal
trigger1 = (fvar(29):=  0.4) || 1          ;Scale X+Y

[State 20610, ChangeState: Emitter]
type = ChangeState
trigger1 = !time
value = 20619
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Big Crack - Emitter
[StateDef 20619]
type = A
physics = N
movetype = I

[State 20619, RemapPal: Crack Palette]
type = RemapPal
trigger1 = 1
source = 60000,999
dest = 60000,var(59)

[State 20619, VarSet: Ground Crack FadeVar]
type = NULL
triggerall = time > var(0) && var(52)>0
trigger1 = var(53):= (var(53)-(var(51)+256)/var(52)) || 1
[State 20619, PalFX: FadeOut_CrackEffect]
type = PalFX
trigger1 = 1
time = 1
add = var(53),var(53),var(53)

[State 20619, Explod: Cracks]
type = Explod
triggerall = var(50)>=0
trigger1 = !time
anim = var(50)
id = 20619
Postype = p1
Pos = 0,0
sprpriority = -5
Bindtime = 0
removetime = (var(0)+var(52))
ownpal = 0
scale = fvar(29),fvar(29)*0.75

[State 20619, VarSet: Parent, Vels]
type = NULL
trigger1 = (fvar(10):= Parent,Vel X*0.35)|| 1;Parent, Vel X
trigger1 = (fvar(11):=0.0)  || 1             ;Parent, Vel Y

[State 20619, Explod: Dust]
type = Explod
trigger1 = time <= var(0)
anim = var(5)+random%var(11)
id = 60669
Postype = p1
Pos = floor(var(1)+(fvar(10)*time)+(-abs(var(3))+random%(var(3)*2-1))),floor((fvar(11)*time)+var(2)-time*fvar(8))
sprpriority = -2+random%5
Bindtime = 0
ownpal = 1
remappal = 60000, cond(var(37)<180,floor(var(37)+fvar(39))%180,var(37))
scale = fvar(1)-(time*fvar(12)),fvar(2)-(time*fvar(13))
angle = cond(fvar(3)>=0.000,fvar(3),random%360)
vel = fvar(4),fvar(5)
accel = fvar(6),fvar(7)

[State 20619, Explod: Ring.1]
type = Explod
triggerall = var(20)!=0
trigger1 = !time
anim = var(6)
id = 60609
Postype = p1
Pos = var(21),var(22)
sprpriority = -4
Bindtime = 0
ownpal = 1
remappal = 60000, var(38)
angle = fvar(23)
scale = fvar(21),fvar(22)
vel = 0, 0
accel = 0, 0

[State 20619, Explod: Shockwave]
type = Explod
triggerall = var(30)!=0
trigger1 = time%4=0 && time < 4*var(30)
anim = var(7)
id = 60609
Postype = p1
Pos = var(31),var(32)
sprpriority = 2
Bindtime = 0
ownpal = 1
remappal = 60000, var(39)
angle = fvar(33)
scale = fvar(31),fvar(32)
vel = fvar(34), fvar(35)
accel = fvar(36), fvar(37)

[State 20619, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
persistent = 1
ignorehitpause = 1
flag = noshadow

[State 20619, DestroySelf]
type = DestroySelf
trigger1 = time >= var(0)+var(52)
;---------------------------------------------------------------------------
;Destructo Disc/Kienzan Special
[StateDef 22200]
type = A
physics = N
movetype = A
sprpriority = 3

[State 22200, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 00200       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180181      ||1 ;CS-Cmn_Sys ID [180180-180187]
;180180=basic proj,180181=special proj ,180182=hyperproj.lv1,180183=hyperproj.lv2,180184=hyperproj.lv3,
;180185=indestructable, except beam struggle(used on lv2&3 hypers, special beam cannon,neo kikoho),180186=indestructable, ignores hyper beam struggle(lv3 cinematic attacks, such as heat dome)
;180187=ignorecontact(belly blast,ki strings),18019X=Same as above but for CSCMNSYS Beams.

[State 22200, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=200||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):= 20||1 ;Damage
trigger1 = var(2):= 15||1 ;Enemy HitPauseTime
trigger1 = var(3):= -1||1 ;P2StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60223||1;Explosion State
trigger1 = var(5):= 2 ||1   ;Explosion State RandomMod Adder
trigger1 = var(6):=000||1 ;RandomVelMulX*0.01 (Randomizes X Vel Slightly) [Value: 0-999]
trigger1 = var(7):=000||1 ;RandomVelMulY*0.01 (Randomizes Y Vel Slightly) [Value: 0-999]
trigger1 = var(8):= 0 ||1;Ground Explosion (ChangeState for contacting the ground), set to 0 to disable.
trigger1 = var(9):=030||1  ;Target, PalFX Time
trigger1 = var(10):=100||1 ;Target, PalAdd R
trigger1 = var(11):=100||1 ;Target, PalAdd G
trigger1 = var(12):=000||1 ;Target, PalAdd B
trigger1 = var(13):=100||1 ;Target, PalSinAdd Time
trigger1 = var(17):= 3 ||1 ;Max Hit Count (for Destructo Disc)
trigger1 = var(18):= 0 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 3 ||1 ;Particle TimeMod

[State 22200, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.350||1 ;Scale.X
trigger1 = fvar(1):= 0.350||1 ;Scale.Y
trigger1 = fvar(2):= 13.000||1 ;Vel.X
trigger1 = fvar(3):= 2.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.100||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):=-0.050||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 22200, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 72210||1                       ;HitBox/Core Anim
trigger1 = var(21):= 72200||1                       ;Disc
trigger1 = var(22):= 50807||1                       ;Sparkles

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 22200, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= var(55)||1 ;HitBox/Core
trigger1 = var(31):= var(55)||1 ;Disc
trigger1 = var(32):= var(55)||1 ;Sparkles
[State 22200, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 010||1 ;Disc
trigger1 = var(42):= 010||1 ;Sparkles
[State 22200, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Disc
trigger1 = fvar(32):= 0.0||1 ;Sparkles

[State 22200, ChangeState: Kienzan]
type = ChangeState
trigger1 = !time
value = 22208
;------------------------------------------------------------------------------------------------------------------------------------------------------
;DDisc/Kienzan Execute (Hover)
[StateDef 22208]
type = S
physics = N
movetype = A
anim = var(20)
ctrl = 0

[State 22208, PosFreeze: GetHit]
type = PosFreeze
triggerall = prevstateno = 22210
trigger1 = time=[0,1] 
value = 1

[State 22208, VelSet]
type = VelSet
trigger1 = !time
x = 0
y = 0

[State 22208, PalSet(For Cells Stance)]
type = NULL
trigger1 = var(30):=cond((root,var(2)!=2),20,150)||1
trigger1 = var(55):=var(30)||1

[State 22208, RemapPal: SharedPalette]
type = RemapPal
trigger1 = 1;!time
source = 60000,999
dest = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(time*fvar(30)))%180)

[State 22208, Explod: DiscEffect]
type = Explod
trigger1 = 1
anim = var(21)+floor((gametime%7)/2.0)
id = 22209
postype = p1
pos = 0,0
sprpriority = 3
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(time*fvar(30)))%180)
scale = fvar(0),fvar(1)
ignorehitpause = 1

;Change State to Hit Spark State
[State 22208, ChangeState: CommonFX-KienzanHitSpark]
type = Changestate
trigger1 = root, movetype=H
value = 22220

[State 22208, Explod: Particles]
type = Explod
triggerall = time>=var(19)
trigger1 = time%var(19)=0
anim = var(22)
id = 22209
postype = p1
pos = -12,-4+random%9
sprpriority = 2+random%2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(time*fvar(32)))%180)
scale = fvar(20):=fvar(0)*0.1+0.00125*(random%21),fvar(20)
angle = random%360
vel = 0.0+(random%21)*0.1,-1.0+(random%21)*0.1
accel = (random%11)*0.01,-0.125+(random%26)*0.01
ignorehitpause = 1
[State 41099, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
pausemovetime = 65535
supermovetime = 65535

[State 22208, AttackDist]
type = AttackDist
trigger1 = 1
value = 80

[State 22208, HitDef]
type = HitDef
triggerall = var(17)>0
trigger1 = prevstateno != 22210
trigger1 = !time
trigger2 = prevstateno = 22210
trigger2 = time = 2
attr = S, SP
animtype  = Hard
priority = 1, Hit
damage = ceil(var(1)*root,fvar(2)),ceil((var(1)*0.3)*root,fvar(2))
hitflag = MAFDP
guardflag = MA
pausetime = 3,var(2)
sparkno = -1
guard.sparkno = -1
sparkxy = 0,0
hitsound   = S941,0
guardsound = S302,0
ground.type = High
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

[State 22209, Explod: Hit/DeathParticlesTest1]
type = null;Explod
triggerall = 1
trigger1 = fvar(10):=(random%90+(180*(random%2)))*pi/180||1           ;Angle_in_Radians
anim = 60061
id = 60060
postype = p1
pos = 0,0
sprpriority = 3
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(time*fvar(32)))%180)
scale = 0.125,0.125;fvar(20):=fvar(0)*0.1+0.00125*(random%21),fvar(20)
angle = (180/pi)*fvar(10)
vel = cos(fvar(10))*2.0,-sin(fvar(10))*2.0
accel = cos(fvar(10))*0.12,-sin(fvar(10))*0.12
ignorehitpause = 1
[State 22209, Explod: Hit/DeathParticlesTest2]
type = null;Explod
triggerall = time%3=0
trigger1 = fvar(10):=random%360*pi/180||1           ;Angle_in_Radians
anim = 60066
id = 60066
postype = p1
pos = 0,0
sprpriority = 3
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(time*fvar(32)))%180)
scale = 0.25,0.25;fvar(20):=fvar(0)*0.1+0.00125*(random%21),fvar(20)
angle = random%360
vel = cos(fvar(10))*3.0,-sin(fvar(10))*3.0
accel = -cos(fvar(10))*0.2,sin(fvar(10))*0.2
ignorehitpause = 1

[State 22208, VarSet: MoveGuarded.Reset]
type = Null
trigger1=!time
trigger1 = var(16):=0
ignorehitpause = 1
[State 22208, VarSet: MoveGuarded.Set]
type = Null
triggerall = moveguarded
trigger1 = var(16):=1
ignorehitpause = 1

[State 22208, NoHit]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT
time = 1
[State 22208, HitOverride: ProjHitLoop]
type = HitOverride
trigger1 = 1
attr = SCA,NP,SP,HP
time = 1
stateno = 22210
ignorehitpause = 1

[State 22208, ChangeState: HitEnemyLoop]
type = ChangeState
trigger1 = MoveContact
value = 22210
[State 22208, ChangeState:CommonFX-Explosion]
type = ChangeState
trigger1 = MoveReversed
value = var(4)+random%var(5)

[State 22208, ChangeState: Execute2State]
type = ChangeState
trigger1 = root, stateno != var(53)
value = 22209

[State 22208, PosSet]
type = PosSet
triggerall = var(8)
trigger1 = pos y >0
y = 0

[State 22208, DestroySelf]
type = DestroySelf
trigger1 = time >= var(0)
trigger2 = frontedgebodydist < -90
;------------------------------------------------------------------------------------------------------------------------------------------------------
;DDisc/Kienzan Execute (Thrown)
[StateDef 22209]
type = S
physics = N
movetype = A
anim = var(20)
ctrl = 0

[State 22209, PosFreeze: GetHit]
type = PosFreeze
triggerall = prevstateno = 22210
trigger1 = time=[0,1] 
value = 1

[State 22209, PosAdd]
type = PosAdd
trigger1 = root,anim=1051
trigger1 = root,animelemtime(1)=0
x = 25
y = 12

[State 22209, PosAdd]
type = PosAdd
trigger1 = root,anim=1051
trigger1 = root,animelemtime(2)=0
x = 25
y = 31

[State 22209, VelSet];Updates Velocity FVars as well.
type = VelSet
trigger1 = root, anim=1051
trigger1 = root, animelemtime(2)=0
x = cond(var(6),(fvar(2):=fvar(2)-var(6)*0.005)+(random%var(6)*0.01),fvar(2))
y = cond(var(7),(fvar(3):=fvar(3)-var(7)*0.005)+(random%var(7)*0.01),fvar(3))

[State 22209, VelAdd: Accel]
type = VelAdd
trigger1 = root, anim=1051
trigger1 = root, animelemtime(2)>=0
x = cond(var(6),fvar(2)*fvar(6),fvar(4))
y = cond(var(7),fvar(3)*fvar(7),fvar(5))

[State 22208, PalSet(For Cells Stance)]
type = NULL
trigger1 = var(30):=cond((root,var(2)!=2),20,150)||1
trigger1 = var(55):=var(30)||1

[State 22209, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(time*fvar(30)))%180)

[State 22209, Explod: DiscEffect]
type = Explod
trigger1 = 1
anim = var(21)+floor((gametime%6)/2.0)
id = 22209
postype = p1
pos = 0,0
sprpriority = 3
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(31)>=180,var(31),(var(31)+random%(var(41)+1)+floor(time*fvar(31)))%180)
scale = fvar(0),fvar(1)
ignorehitpause = 1

;Change State to Hit Spark State
[State 22208, ChangeState: CommonFX-KienzanHitSpark]
type = Changestate
triggerall = root,animelemtime(2)<0
trigger1 = root,movetype=H
value = 22220

[State 22209, Explod: Particles]
type = Explod
triggerall = time>=var(19)
trigger1 = time%var(19)=0
anim = var(22)
id = 22209
postype = p1
pos = -12,-4+random%9
sprpriority = 2+random%2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(time*fvar(32)))%180)
scale = fvar(20):=fvar(0)*0.1+0.00125*(random%21),fvar(20)
angle = random%360
vel = 0.0+(random%21)*0.1,-1.0+(random%21)*0.1
accel = (random%11)*0.01,-0.125+(random%26)*0.01
ignorehitpause = 1
[State 41099, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
pausemovetime = 65535
supermovetime = 65535

[State 22209, AttackDist]
type = AttackDist
trigger1 = 1
value = 80

[State 22209, HitDef]
type = HitDef
triggerall = var(17)>0
trigger1 = prevstateno != 22210
trigger1 = !time
trigger2 = prevstateno = 22210
trigger2 = time = 2
id = 22200
attr = S, SP
animtype  = Hard
priority = 1, Hit
damage = ceil(var(1)*root,fvar(2)),ceil((var(1)*0.3)*root,fvar(2))
hitflag = MAFDP
guardflag = MA
pausetime = 3,var(2)
sparkno = -1
guard.sparkno = -1
sparkxy = 0,0
hitsound   = S941,0
guardsound = S302,0
ground.type = High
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

[State 22209, VarSet: MoveGuarded.Reset]
type = Null
trigger1=!time
trigger1 = var(16):=0
ignorehitpause = 1
[State 22209, VarSet: MoveGuarded.Set]
type = Null
triggerall = moveguarded
trigger1 = var(16):=1
ignorehitpause = 1

[State 22209, NoHit]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT
time = 1
[State 22209, HitOverride: ProjHitLoop]
type = HitOverride
trigger1 = 1
attr = SCA,NP,SP,HP
time = 1
stateno = 22210
ignorehitpause = 1

[State 22209, ChangeState: HitEnemyLoop]
type = ChangeState
trigger1 = MoveContact
value = 22210
[State 22209, ChangeState:CommonFX-Explosion]
type = ChangeState
trigger1 = MoveReversed
value = var(4)+random%var(5)

[State 22209, PosSet]
type = PosSet
triggerall = var(8)
trigger1 = pos y >0
y = 0

[State DEBUG: DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "posx=%d,posy=%d"
params = (pos x),(pos y)

[State 22209, DestroySelf]
type = DestroySelf
trigger1 = root,var(2)!=2 ;Cell IS NOT in energy Stance
trigger1 = time >= var(0) || frontedgebodydist < -90
trigger2 = root,var(2)=2  ;Cell IS in energy Stance
trigger2 = time >= var(0)+30 || frontedgebodydist < -390
;------------------------------------------------------------------------------------------------------------------------------------------------------
;DDisc/Kienzan Hit Calculations
[StateDef 22210]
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

[State 22210, VarSet: DDisc.HitCount]
type = Null
triggerall = !time
trigger1 = var(17):=var(17)-1
ignorehitpause = 1

[State 22210, NotHitBy: All]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
[State 22210, PosFreeze: GetHit]
type = PosFreeze
trigger1 = 1
value = 1

[State 22210, VarSet: PPAdjust vs CS_CommonSysProj]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) = [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = var(58):=var(58)-gethitvar(fall.envshake.ampl)

[State 22210, VarSet: PPAdjust vs Any.Helper]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) != [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
triggerall = target(22200),IsHelper
trigger1 = gethitvar(damage)<30      ;assumed basic
trigger1 = var(58):=var(58)-100
trigger2 = gethitvar(damage)=[30,129];assumed special
trigger2 = var(58):=var(58)-300
trigger3 = gethitvar(damage)>=130    ;assumed hyper
trigger3 = var(58):=var(58)-1000
trigger4 = var(58):=var(58)-99999    ;failsafe, assume destroyself

[State 22210, VarSet: PPAdjust vs Any.NonHelper]
type = NULL
triggerall = !time
triggerall = !(target(22200),IsHelper)
trigger1 = var(58):=var(58)-70

[State 22210, KienzanHitSpark: Helper]
type = Helper
trigger1=var(58)> 0
name = "KHitSpark"
stateno = cond(!var(16), 22220, 60052)
id = 60220
postype = p1
pos = (p2dist x-15), 0
ownpal = 1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

[State 22210, ChangeState: CommonFX-KienzanHitSpark]
type = Changestate
triggerall = !time
trigger1 = target(22200),IsHelper
trigger1 = var(58) <= 0
;trigger2 = numtarget
;trigger2 = !(target, IsHelper)
value = var(4)+random%var(5)

[State 22210, ChangeState: CommonFX-PreviousState]
type = Changestate
trigger1 = !time
;trigger1 = var(58) > 0
value = prevstateno
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Kienzan Hit Spark
[StateDef 22220]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

;-----------------
;Init Constants
;-----------------
;Scale                - (Typically, X-Scale should always = Y-Scale, increase/decrease values to resize hitspark)
;Angle Emitter Offset - Change the initial angle the emitters start shooting at 0 is right(facing right) 90 is up.
;VelSet               - X and Y Velocity for something specific (ex. Lightning Strike). Rarely used
[State 22220, Const-FVar(0-4): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 00.53)            || 1 ;X-Scale
trigger1 = (fvar(1):= 00.53)            || 1 ;Y-Scale
trigger1 = (fvar(2):= parent,fvar(30)) || 1 ;Angle Emitter Offset (degrees)
trigger1 = (fvar(3):= 00.0)            || 1 ;VelSet X
trigger1 = (fvar(4):= 00.0)            || 1 ;VelSet Y

[State 22220, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 7) ||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
;trigger1 = (var(53)) {unused}
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(55):=var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):=var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):=var(57))||1;Parent, Optional Var (State Specific)
trigger1 = (var(58):= 3) ||1 ;Emission Cone Modifier (1-9 for wider cone of sparks) (Not used for Kienzan Hit Sparks)
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 22220, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = !time
trigger1 = (var(0):= 60000) ||1 ;Core Hitspark - Change this one as needed
trigger1 = (var(1):= 60061) ||1 ;Tracer Shock Anim
trigger1 = (var(2):= 60013) ||1 ;Small Line Spark Anim
trigger1 = (var(3):= 60066) ||1 ;Explosion Debris Particle Anim
trigger1 = (var(4):= 60017) ||1 ;Flash Effect Anim
trigger1 = (var(5):= 60421) ||1 ;Ring Effect Anim

;Number of Emitters
[State 22220, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Core Hit Spark (0: Off 1: On)
trigger1 = (var(11):= 2) ||1 ;Tracer Shock (Pick a value between 0-X)
trigger1 = (var(12):= 2) ||1 ;Small Line Sparks (Pick a value between 0-X)
trigger1 = (var(13):= 2) ||1 ;Explosion Debris Particle (Pick a value between 0-X)
trigger1 = (var(14):= 1) ||1 ;Flash(0: Off 1: On)
trigger1 = (var(15):= 1) ||1 ;Ring (0: Off 1: On)

;Number of Explods to spawn per emitter (1 explod per tick per emitter)
;If Hitspark Lifetime is exceeded by these values, then it will go by lifetime
[State 22220, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;unused
trigger1 = (var(21):= 2) ||1 ;Tracer Shock (Pick a value between 1-lifetime)
trigger1 = (var(22):= 2) ||1 ;Small Line Sparks (Pick a value between 1-lifetime)
trigger1 = (var(23):= 3) ||1 ;Explosion Debris Particle (Pick a value between 1-lifetime)
trigger1 = (var(24):= 1) ||1 ;Flash
trigger1 = (var(25):= 1) ||1 ;Ring (Pick a value between 0-5, spawns one ring per 3 ticks)

;Pallette Map is based off a Hue Scale of 0-179.
;After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently.
;Default Pal GroupNo is 60000. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030][Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120][Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 22220, PalNo.VarSet]
type = NULL
trigger1 = (var(30):= var(55))||1 ;Core Hitspark
trigger1 = (var(31):= var(55)+172)||1 ;Tracer Lines Emitter
trigger1 = (var(32):= var(55)+172)||1 ;Small Line Spark Particles Emitter
trigger1 = (var(33):= var(55)+172)||1 ;Explosion Debris Particle Emitter
trigger1 = (var(34):= 999)||1 ;Gradient Glow/Lighting Effect
trigger1 = (var(35):= var(55))||1 ;Shockwave Circle
[State 22220, PalNoAddRandom.VarSet]
type = NULL
trigger1 = (var(40):= 000)||1 ;Core Hitspark Add Random
trigger1 = (var(41):= 025)||1 ;Tracer Lines Add Random
trigger1 = (var(42):= 025)||1 ;Small Line Spark Particles Add Random 
trigger1 = (var(43):= 025)||1 ;Explosion Debris Particle Add Random
trigger1 = (var(44):= 000)||1 ;Gradient Glow/Lighting Effect
trigger1 = (var(45):= 015)||1 ;Shockwave Circle
[State 22220, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;Core Hitspark
trigger1 = (fvar(31):= 0.0)||1 ;Tracer Lines Emitter
trigger1 = (fvar(32):= 0.0)||1 ;Small Line Spark Particles Emitter
trigger1 = (fvar(33):= 0.0)||1 ;Explosion Debris Particle Emitter
trigger1 = (fvar(34):= 0.0)||1 ;Gradient Glow/Lighting Effect
trigger1 = (fvar(35):= 0.0)||1 ;Shockwave Circle

;Other In Use Vars (do not use)
;var(0-9,10-19,20-29)-- Anims, Emitter Count, Explod Count
;var(30-39,40-49) -- PalNo,PalRandom
;var(50)     -- LifeTime
;var(51&52)  -- Time & Loop Count
;var(54-57)  -- Parent,StateNo. Parent FX PalNos. (pulled from parent vars)
;var(58)     -- Emission Cone Modifier
;var(59)     -- PrevStateNo
;fvar(0-4)   -- Scale-Angle-Vel
;fvar(10-12) -- Emitter Angle/Vel
;fvar(19)    -- Velocity Randomize
;fvar(30-39) -- PalAdd Over Time

[State 22220, ChangeState]
type = ChangeState
trigger1 = !time
value = 60229
;---------------------------------------------------------------------------
;Destrcuto Disc Charge
[StateDef 22205]
type = A
physics = N
movetype = I
anim = 9999
ctrl = 0
sprpriority = 3

[State 22205, BindToParent]
type = BindToParent
trigger1 = 1
time = 1
pos = -26,-55

[State 22205, VarSet]
type = VarRandom
trigger1 = 1
v = 23
range = -50,50
ignorehitpause = 1

[State 22205, VarSet2]
type = VarRandom
trigger1 = 1
v = 24
range = -50,50
ignorehitpause = 1

[State 22205, VarSet3]
type = VarRandom
trigger1 = 1
v = 25
range = 2,25
ignorehitpause = 1

[State 22205, Particles]
type = Explod
trigger1 = time < 36
anim = 10053
id = 10050
postype = p1
pos = var(23), var(24)
vel = -var(23)*0.0625, -var(24)*0.0625
scale = var(25)*0.0025, var(25)*0.0025
sprpriority = 3
supermovetime  = 9999
pausemovetime  = 9999
ignorehitpause = 1

[State 22205, VarSetA]
type = VarRandom
trigger1 = 1
v = 26
range = -80,80
ignorehitpause = 1

[State 22205, VarSetB]
type = VarRandom
trigger1 = 1
v = 27
range = -80,80
ignorehitpause = 1

[State 22205, VarSetC]
type = VarRandom
trigger1 = 1
v = 28
range = 2,25
ignorehitpause = 1

[State 22205, Particles]
type = Explod
trigger1 = time < 26
anim = 10053
id = 10050
postype = p1
pos = var(26), var(27)
vel = -var(26)*0.0475, -var(27)*0.0475
scale = var(28)*0.0025, var(28)*0.0025
sprpriority = 3
supermovetime  = 9999
pausemovetime  = 9999
ignorehitpause = 1

[State 22205, Next]
type = DestroySelf
trigger1 = time = 36
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Particle Aura - Standard - (Standard,SSj)
[StateDef 20900]
type = A
physics = N
movetype = I
anim = 69999
ctrl = 0
sprpriority = 0

[State 20900, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):=-1) ||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(54):= parent,var(54))||1;Parent, Anim Var
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific) [Aura Level Min Value]
trigger1 = (var(58):= parent,var(58))||1;Parent, Optional Var (State Specific) [Aura Level Max Value]
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Pallette Map is based off a Hue Scale of 0-179.
;After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently.
;Default Pal GroupNo is 60000. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030]
;[Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120]
;[Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 20900, VarSet: Aura Parameters]
type = NULL
trigger1 = !time
trigger1 = (var(1):=   0)   || 1            ;Aura Mode
trigger1 = (var(2):=  1000) || 1            ;Aura Display Min Power    (Minimum Power to start displaying aura and scaling brightness)
trigger1 = (var(3):=  parent, powermax) || 1;Aura Display Max Power    (Maximum Power to show maximum aura brightness (Aura Level Max)
trigger1 = (var(4):= var(3)-var(2))         ;*Aura Display Difference  *Do Not Change* (Used in Calculations as an adjusted Max Power)
;trigger1 = (var(10):=  0)                  ;*Aura Level               *Calculated Later* (Affects Brightness) 
trigger1 = (var(11):=cond(var(57),var(57),110))||1;Aura Level Min Value      (0 is invisible, 512 is full bright scales from Min-Max with Display Min-Max Power)
trigger1 = (var(12):=cond(var(58),var(58),166))||1;Aura Level Max Value      (0 is invisible, 512 is full bright)
trigger1 = (var(13):= var(12)-var(11)) || 1 ;Aura Level Difference     *Do Not Change*
trigger1 = (var(14):=  20) || 1             ;Aura Level Super Add      (Amount to add to Max Aura Level Value while in a super state/power up state) (0 does nothing)
;trigger1 = (var(20):=  0)                  ;*Aura Emission LoopTime   (Pick a value between 3 and X (3 is faster, 21 is slower) *Calculated Later*
trigger1 = (var(21):=  07)  || 1            ;Aura Emission Min LoopTime(Pick a value between 3 and X (3 is faster, 21 is slower) [Default: 7]
trigger1 = (var(22):=  20)  || 1            ;Aura Emission Max LoopTime(Pick a value between 3 and X (3 is faster, 21 is slower) [Default: 20]
trigger1 = (var(23):=  var(22)-var(21)) || 1;*Aura Emission Difference *Do Not Change*
trigger1 = (var(24):=  -1) || 1             ;Aura Emission Super Sub   (Amount to Subtract from the Emission Min Loop Time[var(21)] for super states) (lower number is faster emission)
;trigger1 = (var(25):=  0)                  ;Adjusted Display Power    *Calculated Later*
;trigger1 = (var(26):=  0)                  ;Power Ratio               *Calculated Later*
trigger1 = (var(30):=   0)  || 1            ;Ownpal (Determines whether to RemapPal the Helper or each Explod. Keep at 0 unless you want a random/rainbow aura)
trigger1 = (var(31):=cond(var(56),var(56),25))||1;Color: Based of CS Common FX Pallettes (60000,0-179 & 60000, 999).
trigger1 = (var(32):=   7)  || 1            ;PalAddRange: (PalAddRange goes from var(31) to var(31)+var(32)[PalAdjMax]. If value > 0 pallette will increase to PalAdjMax, then decrease back to var(31). If 0 just loop 0-179 started at var(31))
trigger1 = (var(33):=  var(31)+var(32)) || 1;*AdjustedMaxPal:          *Do Not Change*
trigger1 = (fvar(34):=0.02)  || 1            ;PalAddPerTick: Adds to the palette over time. (Note: PalRange 0-179)
trigger1 = (var(35):=   0)  || 1            ;PalOffset: Aura Bottom Left
trigger1 = (var(36):=   0)  || 1            ;PalOffset: Aura Bottom Right  (Only used when OwnPal=1)
trigger1 = (var(37):=   0)  || 1            ;PalOffset: Aura Diagonal Left (Only used when OwnPal=1)
trigger1 = (var(38):=   0)  || 1            ;PalOffset: Aura Diagonal Right(Only used when OwnPal=1)
trigger1 = (var(39):=   0)  || 1            ;PalOffset: Aura Top Center    (Only used when OwnPal=1)
trigger1 = (var(40):=   0)  || 1            ;Electricity Explod: Electricity OFF[0]/ON[1]
trigger1 = (var(41):= 105)  || 1            ;Electricity Explod: PalNo
trigger1 = (var(42):= 000)  || 1            ;Electricity Explod: X Offset
trigger1 = (var(43):= 030)  || 1            ;Electricity Explod: Y Offset
trigger1 = (fvar(35):=1.3)  || 1            ;Electricity Explod: Height(Y-Axis) Spawn Range Multiplier (increase for a vertically stretched oval)
trigger1 = (var(44):=    0) || 1            ;Rising Particle Explod: OFF[0]/Rising[1]
trigger1 = (var(45):=60910) || 1            ;Rising Particle Explod: Anim
trigger1 = (var(46):=    5) || 1            ;Rising Particle Explod: Anim RandomMod Adder (Set to 1 if only using single particle anim)
trigger1 = (fvar(32):=0.025)|| 1            ;Rising Particle Explod: Scale
;var(49) *Reserved*
;fvar(33) && fvar(36-39) *Reserved*

[State 20900, ChangeState: Emitter]
type = ChangeState
trigger1 = !time
value = 20919
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Particle Aura - Blue Electricity (SSj2)
[StateDef 20901]
type = A
physics = N
movetype = I
anim = 69999
ctrl = 0
sprpriority = 0

[State 20901, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):=-1) ||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(54):= parent,var(54))||1;Parent, Anim Var
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific) [Aura Level Min Value]
trigger1 = (var(58):= parent,var(58))||1;Parent, Optional Var (State Specific) [Aura Level Max Value]
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Pallette Map is based off a Hue Scale of 0-179.
;After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently.
;Default Pal GroupNo is 60000. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030]
;[Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120]
;[Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 20901, VarSet: Aura Parameters]
type = NULL
trigger1 = !time
trigger1 = (var(1):=   0)   || 1            ;Aura Mode
trigger1 = (var(2):=  1000) || 1            ;Aura Display Min Power    (Minimum Power to start displaying aura and scaling brightness)
trigger1 = (var(3):=  parent, powermax) || 1;Aura Display Max Power    (Maximum Power to show maximum aura brightness (Aura Level Max)
trigger1 = (var(4):= var(3)-var(2))         ;*Aura Display Difference  *Do Not Change* (Used in Calculations as an adjusted Max Power)
;trigger1 = (var(10):=  0)                  ;*Aura Level               *Calculated Later* (Affects Brightness) 
trigger1 = (var(11):=cond(var(57),var(57),110))||1;Aura Level Min Value      (0 is invisible, 512 is full bright scales from Min-Max with Display Min-Max Power)
trigger1 = (var(12):=cond(var(58),var(58),166))||1;Aura Level Max Value      (0 is invisible, 512 is full bright)
trigger1 = (var(13):= var(12)-var(11)) || 1 ;Aura Level Difference     *Do Not Change*
trigger1 = (var(14):=  20) || 1             ;Aura Level Super Add      (Amount to add to Max Aura Level Value while in a super state/power up state) (0 does nothing)
;trigger1 = (var(20):=  0)                  ;*Aura Emission LoopTime   (Pick a value between 3 and X (3 is faster, 21 is slower) *Calculated Later*
trigger1 = (var(21):=  07)  || 1            ;Aura Emission Min LoopTime(Pick a value between 3 and X (3 is faster, 21 is slower) [Default: 7]
trigger1 = (var(22):=  20)  || 1            ;Aura Emission Max LoopTime(Pick a value between 3 and X (3 is faster, 21 is slower) [Default: 20]
trigger1 = (var(23):=  var(22)-var(21)) || 1;*Aura Emission Difference *Do Not Change*
trigger1 = (var(24):=  -1) || 1             ;Aura Emission Super Sub   (Amount to Subtract from the Emission Min Loop Time[var(21)] for super states) (lower number is faster emission)
;trigger1 = (var(25):=  0)                  ;Adjusted Display Power    *Calculated Later*
;trigger1 = (var(26):=  0)                  ;Power Ratio               *Calculated Later*
trigger1 = (var(30):=   0)  || 1            ;Ownpal (Determines whether to RemapPal the Helper or each Explod. Keep at 0 unless you want a random/rainbow aura)
trigger1 = (var(31):=cond(var(56),var(56),25))||1;Color: Based of CS Common FX Pallettes (60000,0-179 & 60000, 999).
trigger1 = (var(32):=   7)  || 1            ;PalAddRange: (PalAddRange goes from var(31) to var(31)+var(32)[PalAdjMax]. If value > 0 pallette will increase to PalAdjMax, then decrease back to var(31). If 0 just loop 0-179 started at var(31))
trigger1 = (var(33):=  var(31)+var(32)) || 1;*AdjustedMaxPal:          *Do Not Change*
trigger1 = (fvar(34):=0.02)  || 1            ;PalAddPerTick: Adds to the palette over time. (Note: PalRange 0-179)
trigger1 = (var(35):=   0)  || 1            ;PalOffset: Aura Bottom Left
trigger1 = (var(36):=   0)  || 1            ;PalOffset: Aura Bottom Right  (Only used when OwnPal=1)
trigger1 = (var(37):=   0)  || 1            ;PalOffset: Aura Diagonal Left (Only used when OwnPal=1)
trigger1 = (var(38):=   0)  || 1            ;PalOffset: Aura Diagonal Right(Only used when OwnPal=1)
trigger1 = (var(39):=   0)  || 1            ;PalOffset: Aura Top Center    (Only used when OwnPal=1)
trigger1 = (var(40):=   1)  || 1            ;Electricity Explod: Electricity ON[1]/OFF[0]
trigger1 = (var(41):= 105)  || 1            ;Electricity Explod: PalNo
trigger1 = (var(42):= 000)  || 1            ;Electricity Explod: X Offset
trigger1 = (var(43):= 030)  || 1            ;Electricity Explod: Y Offset
trigger1 = (fvar(35):=1.3)  || 1            ;Electricity Explod: Height(Y-Axis) Spawn Range Multiplier (increase for a vertically stretched oval)
trigger1 = (var(44):=    0) || 1            ;Rising Particle Explod: OFF[0]/Rising[1]
trigger1 = (var(45):=60910) || 1            ;Rising Particle Explod: Anim
trigger1 = (var(46):=    5) || 1            ;Rising Particle Explod: Anim RandomMod Adder (Set to 1 if only using single particle anim)
trigger1 = (fvar(32):=0.025)|| 1            ;Rising Particle Explod: Scale
;var(48-49) *Reserved*
;fvar(33) && fvar(36-39) *Reserved*

[State 20901, ChangeState: Emitter]
type = ChangeState
trigger1 = !time
value = 20919
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Particle Aura - Emitter
[StateDef 20919]
type = A
physics = N
movetype = I
anim = 69999
ctrl = 0
sprpriority = 0

[State 20901, VarSet: Check Parent Form]
type = NULL
trigger1 = 1
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(11):=cond(parent,var(57),parent,var(57),110))||1;Aura Level Min Value      (0 is invisible, 512 is full bright scales from Min-Max with Display Min-Max Power)
trigger1 = (var(12):=cond(parent,var(58),parent,var(58),166))||1;Aura Level Max Value      (0 is invisible, 512 is full bright)
trigger1 = (var(13):= var(12)-var(11)) || 1 ;Aura Level Difference     *Do Not Change*
trigger1 = (var(31):=cond(var(56),var(56),999))||1;Color: Based of CS Common FX Pallettes (60000,0-179 & 60000, 999).
trigger1 = (var(32):=   7)||1           ;PalAddRange: (PalAddRange goes from var(31) to var(31)+var(32)[PalAdjMax]. If value > 0 pallette will increase to PalAdjMax, then decrease back to var(31). If 0 just loop 0-179 
trigger1 = (var(33):=  var(31)+var(32)) || 1;*AdjustedMaxPal:          *Do Not Change*

[State 20901, VarSet: Check Parent Form]
type = NULL
trigger1 = !time
trigger1 = var(48):=parent,var(2)

[State 20901, VarSet: DestroyAura]
type = DestroySelf
trigger1 = var(48)!=parent,var(2)

[State 20919, RemapPal: Palette]
type = RemapPal
trigger1 = var(30) = 0
source = 60000,999
dest = 60000, cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+fvar(34)*time)%180)))

[State 20919, Explod: Particle]
type = Explod
triggerall = parent,alive && var(1)>=0 && var(44)
trigger1 = gametime%3=0
trigger1 = fvar(33):=0.0015*(fvar(32)*(random%1000))
anim = var(45)+random%var(46)
id = var(45)
postype = p1
pos = -16+random%33,0-random%25
sprpriority = cond(random%2,-1,3)
bindtime = 0
ownpal = var(30)
remappal = cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(var(36)+fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+var(36)+fvar(34)*time)%180)))
scale = fvar(32)+fvar(33),fvar(32)+fvar(33)
angle = 0
vel = -1.0+(2.0*0.001*(random%1000)),-3.5+(1.75*0.001*(random%1000))
accel = 0.1-(0.2*0.001*(random%1000)),0-(0.05*0.001*(random%1000))
pausemovetime   = 65535
supermovetime  = 65535

[State DEBUG, DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "AjPw: %d, PwRat: %d, EmR: %d, ALev: %d, ALeD: %d, Pal: %d"
;text = "Pal: %d, paPal: %d, pForm:%d"
params = fvar(25), fvar(26), var(20), var(10), var(13), cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+fvar(34)*time)%180)))
;params = cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+fvar(34)*time)%180))),var(56),var(48)

[State 20919, VarSet: Parent,Power]
type = VarSet
trigger1 = 1
v= 49
value = parent, power

[State 20919, VarSet: AuraMode- Default.Display]
type = VarSet
trigger1 = 1
v = 1
value = 0
[State 20919, VarSet: AuraMode- NoAura.Display]
type = VarSet
trigger1 = var(49) < var(2)           ;No Aura when Power is Lower than [Aura Display Min Power]
trigger2 = (parent, movetype = H) && ((parent, stateno != [5000,5099]) && (parent, stateno != [120,179])) ;No Aura when Hit during any Fall/Liedown States, Custom Hit States, or Guard States.
trigger3 = (parent,stateno=[190,191])||(parent,stateno=[193,194])||(parent,stateno=[196,199]);No Aura during Intro States
v = 1
value = -1
[State 20919, VarSet: AuraMode- FullAura.Display]
type = VarSet
trigger1 = (parent,stateno=3101)        ;PowerUp State
trigger2 = (parent,stateno=[2000,2999]) ;Super States
v = 1
value = 1

[State 20919, VarSet: EmissionRate]
type = VarSet
trigger1 = fvar(25):=(cond(var(49)<var(2),var(2),var(49))-var(2)) || 1 ;Current Ajusted Power of Parent (Adjusted means Max display power - Minimum display power)
trigger1 = fvar(26):=(fvar(25)/var(4)) || 1                            ;Power Ratio
v= 20
value = cond(var(1)=1,var(21)+var(24),var(22)-floor(var(23)*fvar(26)))

[State 20919, VarSet: PalFX - FullAura]
type = VarSet
trigger1 = var(1) = 1
trigger2 = var(49)>=var(3) && (var(1) != -1)
v = 10
value = -256+var(12)+var(14)

[State 20919, VarSet: PalFX - NormalAura]
type = VarSet
triggerall = var(1)= 0
trigger1 = var(49)=[var(2),var(3)]
v = 10
value = -256+var(11)+floor(var(13)*fvar(26))

[State 20919, PalFX: AuraBrightness]
type = PalFX
trigger1 = 1
time=1
add = var(10),var(10),var(10)
persistant = 1

[State 20919, Explod: AuraParticle.BottomL]
type = Explod
triggerall = parent,alive && var(1)>=0
trigger1 = gametime%var(20)=0
anim = 60901
ID = 60900
pos = -10,-12+ifelse(parent,statetype=A,-10,0)
postype = p1
facing = 1
vfacing = 1
bindtime = 1
random = 10,20
scale = .3,.3
sprpriority = ifelse(random%2,-1,3)
ownpal = var(30)
remappal = 60000, cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(var(35)+fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+var(35)+fvar(34)*time)%180)))
pausemovetime   = 65535
supermovetime  = 65535
accel = -0.05,0
[State 20919, Explod: AuraParticle.BottomR]
type = Explod
triggerall = parent,alive && var(1)>=0
trigger1 = gametime%var(20)=0
anim = 60901
ID = 60900
pos = 10,-12+ifelse(parent,statetype=A,-10,0)
postype = p1
facing = -1
vfacing = 1
bindtime = 1
random = 10,20
scale = .3,.3
sprpriority = ifelse(random%2,-1,3)
ownpal = var(30)
remappal = 60000, cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(var(36)+fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+var(36)+fvar(34)*time)%180)))
pausemovetime   = 65535
supermovetime  = 65535
accel = 0.05,0
[State 20919,  Explod: AuraParticle.DiagonalL]
type = Explod
triggerall = parent,alive && var(1)>=0
trigger1 = gametime%var(20)=floor(var(20)-(var(20)*0.3334))
anim = 60900
ID = 60900
pos = -6,-20+ifelse(parent,statetype=A,-10,0)
postype = p1
facing = 1
vfacing = 1
bindtime = 1
random = 10,50
scale = .3,.3
sprpriority = ifelse(random%2,-1,3)
ownpal = var(30)
remappal = 60000, cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(var(37)+fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+var(37)+fvar(34)*time)%180)))
pausemovetime   = 65535
supermovetime  = 65535
accel = -0.04,-0.03
[State 20919, Explod: AuraParticle.DiagonalR]
type = Explod
triggerall = parent,alive && var(1)>=0
trigger1 = gametime%var(20)=floor(var(20)-(var(20)*0.3334))
anim = 60900
ID = 60900
pos = 6,-20+ifelse(parent,statetype=A,-10,0)
postype = p1
facing = -1
vfacing = 1
bindtime = 1
random = 10,50
scale = .3,.3
sprpriority = ifelse(random%2,-1,3)
ownpal = var(30)
remappal = 60000, cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(var(38)+fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+var(38)+fvar(34)*time)%180)))
pausemovetime   = 65535
supermovetime  = 65535
accel = 0.04,-0.03
[State 20919, Explod: AuraParticle.Top]
type = Explod
triggerall = parent,alive && var(1)>=0
trigger1 = gametime%var(20)=floor(var(20)-(var(20)*0.6667))
anim = 60902
ID = 60900
pos = 0,-28+ifelse(parent,statetype=A,-10,0)
postype = p1
facing = ifelse(random>500,-1,1)
vfacing = 1
bindtime = 1
random = 10,50
scale = .3,.3
sprpriority = ifelse(random%2,-1,3)
ownpal = var(30)
remappal = 60000, cond(var(31)>=180,999,cond(var(32)>0,(abs((floor(var(39)+fvar(34)*time)%(2*(var(33)-var(31))))-(var(33)-var(31)))+var(31))%180,(floor(var(31)+var(39)+fvar(34)*time)%180)))
pausemovetime   = 65535
supermovetime  = 65535
accel = 0, -0.05

[State 20919, Explod: Electricity];Customized for PCell
type = Explod
triggerall = (var(40) || stateno=[2510,2519]) && var(1)>=0
triggerall = random%5=0
trigger1 = fvar(38):=16||1
trigger1 = fvar(39):=((random%360)*pi)/180||1;Angle_in_Radians
anim = 60960+random%6
id = 60960
postype = p1
pos=floor(var(42)+(fvar(38)*cos(fvar(39)))),-floor(var(43)+(fvar(38)*sin(fvar(39))))*fvar(35)
facing = parent,facing
sprpriority = 3
removeongethit = 1
ownpal = 1
remappal = 60000,var(41)
angle = random%360
pausemovetime   = 65535
supermovetime  = 65535

[State 20919, BindToParent]
type = BindToParent
trigger1 = 1
time = 1
pos = 0,0
;------------------------------------------------------------------------------------------------------------------------------------------------------
;KameHameHa (KHH) Hyper Beam User State [Default Template] (Copy this state into your characters own CNS/ST to make a new beam)
[StateDef 30000]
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
;O: Beam Tail 1 (beam held in player hands)
;-: Beam Tail 2 (may be important for "push" beams, otherwise set it the same is Beam Tail 2)
;Note: The origin(x0,y0) position of the beam is the head.

;Define these vars to adjust the beam easily
;You can override where these are used manually in the code, but changing things here should be faster.
[State 30000, VarSet: UserVars]
type = NULL
triggerall = !time
trigger1 = var(0):= 110    || 1 ;Life Time (time until beam enters its death state)
trigger1 = var(1):= 50010  || 1 ;Anim: Head   (Beam tip of the beam projects outwards)
trigger1 = var(2):= 50012  || 1 ;Anim: Slice  (Beam Middle/Shaft, generally 1 pixel wide)
trigger1 = var(3):= 50014  || 1 ;Anim: Tail 1 (Beam Tail if Beam is Held in Hands)
trigger1 = var(4):= 50013  || 1 ;Anim: Tail 2 (Beam Tail)
trigger1 = var(5):= 0      || 1 ;Beam Mode- [0: Penetrate] [1: Push]
trigger1 = var(6):= 13     || 1 ;Beam Radius (the thickness of the beam)
trigger1 = var(7):= 50060  || 1 ;State: Hitbox Helper (defines the Hitdef and hit Animations)
trigger1 = var(8):= 10     || 1 ;Max Hits Per Target
trigger1 = var(9):= 6      || 1 ;Default HitBox Helper HitDelay
trigger1 = var(10):= 50080 || 1 ;State: Death State(ChangeState to kill off the beam)
trigger1 = var(11):= 16    || 1 ;Death Time (time until death state ends)
trigger1 = var(12):= 50010 || 1 ;State: Render State (Use default for simple beams, if you desire special explods added to your beam copy the default and make a custom render state)
trigger1 = var(13):= 50000 || 1 ;State: BeamSys Init Loop (generally never change, unless you need to change the statenos of the beamSys)
trigger1 = var(14):= 40    || 1 ;Beam Clip Offset Correction. When 0 beam to hit only in the range of the stretched beam slice. If Beam Tail is large you may need to give this a larger value (in pixels), covers both X and Y.
trigger1 = var(15):= parent,var(45)||1;RemapPalNo
trigger1 = var(20):= 20    || 1 ;Damage Per Hit
trigger1 =fvar(30):= .18   || 1 ;Explod Scale X&Y (if you need different scales then replace the var(30) refs in the code below)
trigger1 =fvar(31):= 18.00 || 1 ;X-Velocity
trigger1 =fvar(32):= cond(root,var(13)=1,9.00,cond(root,var(13)=2,-9.00,00.00))|| 1 ;Y-Velocity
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

[State 30000, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent, Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 01000       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180192      ||1 ;CS-Cmn_Sys ID

[State 30000, RemapPal]
type = RemapPal
trigger1 = 1
source = 60000,999
dest = 60000,105

[State 30000, Helper: Overlay]
type = Helper
trigger1 = !time
;trigger1 = var(55):= 105
name = "Overlay"
stateno = 61500
id = 61500
postype = p1
pos = 0,0
keyctrl = 0
ownpal = 1

[State 30000, Helper: Wind]
type = Helper
trigger1 = !time
helpertype = normal
name = "Wind Force"
ID = 61350
stateno = 61360
postype = p1
pos = 0, 0
ownpal = 1
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999
[State 30000, PlaySnd: WindForce]
type = PlaySnd
trigger1 = !time
value = 406, 0
volumescale = 100

[State 30000, ChangeState: Beam_System_Init] 
type = ChangeState
trigger1 = !time
value = var(13) ;Beam System Init State
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Special Beam Cannon (SBC) User State [Default Template] (Copy this state into your characters own CNS/ST to make a new beam)
[StateDef 30100]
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
;O: Beam Tail 1 (beam held in player hands)
;-: Beam Tail 2 (may be important for "push" beams, otherwise set it the same is Beam Tail 2)
;Note: The origin(x0,y0) position of the beam is the head.

;Define these vars to adjust the beam easily
;You can override where these are used manually in the code, but changing things here should be faster.
[State 30100, VarSet: UserVars]
type = NULL
triggerall = !time
trigger1 = var(0):= 40    || 1 ;Life Time (time until beam enters its death state)
trigger1 = var(1):= 50020  || 1 ;Anim: Head   (Beam tip of the beam projects outwards)
trigger1 = var(2):= 50022  || 1 ;Anim: Slice  (Beam Middle/Shaft, generally 1 pixel wide)
trigger1 = var(3):= 50024  || 1 ;Anim: Tail 1 (Beam Tail if Beam is Held in Hands)
trigger1 = var(4):= 50023  || 1 ;Anim: Tail 2 (Beam Tail)
trigger1 = var(5):= 0      || 1 ;Beam Mode- [0: Penetrate] [1: Push]
trigger1 = var(6):= 7      || 1 ;Beam Radius (the thickness of the beam)
trigger1 = var(7):= 50060  || 1 ;State: Hitbox Helper (defines the Hitdef and hit Animations)
trigger1 = var(8):= 3      || 1 ;Max Hits Per Target
trigger1 = var(9):= 6      || 1 ;Default HitBox Helper HitDelay
trigger1 = var(10):= 50080 || 1 ;State: Death State(ChangeState to kill off the beam)
trigger1 = var(11):= 12    || 1 ;Death Time (time until death state ends)
trigger1 = var(12):= 30102 || 1 ;State: Render State (Use default for simple beams, if you desire special explods added to your beam copy the default and make a custom render state)
trigger1 = var(13):= 50000 || 1 ;State: BeamSys Init Loop (generally never change, unless you need to change the statenos of the beamSys)
trigger1 = var(14):= 0     || 1 ;Beam Clip Offset Correction. When 0 beam to hit only in the range of the stretched beam slice. If Beam Tail is large you may need to give this a larger value (in pixels), covers both X and Y.
trigger1 = var(15):= parent,var(45)||1;RemapPalNo
trigger1 = var(20):= 64    || 1 ;Damage Per Hit
trigger1 =fvar(30):= 0.040 || 1 ;Explod Scale X&Y (if you need different scales then replace the var(30) refs in the code below)
trigger1 =fvar(31):= 28.00 || 1 ;X-Velocity
trigger1 =fvar(32):= cond(root,var(13)=1,9.00,cond(root,var(13)=2,-9.00,00.00))|| 1 ;Y-Velocity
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

[State 30100, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent, Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 01000       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180192      ||1 ;CS-Cmn_Sys ID

[State 30100, RemapPal]
type = RemapPal
trigger1 = 1
source = 60000,999
dest = 60000,var(55)

[State 30100, Helper: Overlay]
type = null;Helper
trigger1 = !time
name = "Overlay"
stateno = 61500
id = 61500
postype = p1
pos = 0,0
keyctrl = 0
ownpal = 1

[State 30100, Helper: Wind]
type = null;Helper
trigger1 = !time
helpertype = normal
name = "Wind Force"
ID = 61350
stateno = 61360
postype = p1
pos = 0, 0
ownpal = 1
ignorehitpause = 1
supermovetime = 9999
pausemovetime = 9999
[State 30000, PlaySnd: WindForce]
type = null;PlaySnd
trigger1 = !time
value = 406, 0
volumescale = 100

[State 30100, ChangeState: Beam_System_Init] 
type = ChangeState
trigger1 = !time
value = var(13) ;Beam System Init State
;---------------------------------------------------------------------------
;Beam System - Main Loop State: Initialize & Calculate Line
[StateDef 30101]
type    = U
movetype= U
physics = U

[State 30101, ChangeState: Change Beam Mode from Push to Penetrate];While it kind of sounds 18+, it is not.
type = Null
trigger1 = var(44)>1;(var(8)-1)<=var(44)
trigger1 = var(5):=0||1 ;Beam Mode- [0: Penetrate] [1: Push]

[State 30101, ChangeState: Death_State];Go to Beam Death State
type = ChangeState
trigger1 = var(40)>=var(0)                                      ;Lifetime reached
trigger2 = var(8)<=var(44)                                      ;Maxhits reached
trigger3 = frontedgebodydist < -2500 || backedgebodydist < -2500;Way past edge of screen (failsafe)
trigger4 = root,movetype=H                                      ;Parent has been hit.
trigger5 = var(58)<= 0                                          ;CS-Cmn_Sys PP
value = cond(var(58)>0,var(10),50081)

[State 30101, VarSet: Init];Basic Variable Initialization
type = NULL
triggerall = !var(40)
trigger1 = var(40):= 0||1                                                 ;Time (Loop Count)
trigger1 = var(44):= 0||1                                                 ;Hit Count
trigger1 = var(49):= 48||1                                                ;NumHelpers to check (multiply value by 2 for actual value, value*2 must not exceed 2500)
trigger1 = fvar(0):= (parent,Pos X+CameraPos X)-(Pos X+CameraPos X)||1    ;Origin PosX Relative to Parent
trigger1 = fvar(1):= parent, pos y - pos y||1                             ;PosY Relative to Parent
trigger1 = fvar(2):= pos x+CameraPos X||1                                 ;X-Origin
trigger1 = fvar(3):= pos y||1                                             ;Y-Origin
[State 30101, VarSet: Orientation_Calulations];Line Drawing Calculations (and Enemy Iter Reset)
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

[State 30101, VarSet: BindToParent]
type = NULL
triggerall = (parent,Pos X+CameraPos X)-fvar(2)!=fvar(0) || parent, pos y - fvar(3)!=fvar(1)
trigger1 = fvar(2):= (parent,Pos X+CameraPos X)-fvar(0)||1                ;Snap Tail Relative to Parent X-Origin (BindToParent X)
trigger1 = fvar(3):=(parent,Pos Y)-fvar(1)||1                             ;Snap Tail Relative to Parent Y-Origin (BindToParent Y)

[State 30101, AttackDist]
type = AttackDist
trigger1 = 1
value = 140 ;Dist before opponent can guard (ideally > vel x).

[State 30101, AssertSpecial: NoTurn]
type = AssertSpecial
trigger1 = 1
flag = noautoturn
supermovetime = 65535
pausemovetime = 65535
ignorehitpause = 1

[State 30101, VelSet]
type = VelSet
trigger1 = !var(40) && var(58)>0
x = fvar(31)
y = fvar(32)

[State 30101, ChangeState: BeamSystem-LoopState Enemy/Helper ID] 
type = ChangeState
trigger1 = !time
value = 50001
;---------------------------------------------------------------------------
;Beam System - Render Beam [Default Template]
[StateDef 30102]
type    = U
movetype= U
physics = U
;------------\/Do not remove\/------------
[State 30102, ChangeState: Beam_System_Loop];Usually the "Main Loop" of beam system. Can also loop back to death state. 
type = ChangeState
trigger1 = time=1
value = var(13)
[State 30102, VarSet: Track_LoopTime]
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

[State 30102, Explod: Beam Head]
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
[State 30102, Explod: Beam Slice]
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
[State 30102, Explod: Beam Tail]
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

[State 30102, Explod: Test_Beam_Spiral]
type = Explod
trigger1 = var(40)>1
anim = 71000
id = 71000
;space = stage
postype=p1
pos = -vel x, 0
bindtime = 0
removeongethit = 0
sprpriority = 4
ownpal = 1
scale = 0.0650, 0.0550
angle = fvar(11)
vel = 2.0,0
remappal = 60000, 215
persistant = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Solar Flare (Taiyoken)
[StateDef 70410]
type = S
physics = N
movetype = A
velset = 0, 0
anim = 70410
ctrl = 0
sprpriority = 3

[State 70410, Flash_Rays]
type = Explod
trigger1 = !time
Anim = 70411
Pos = 0,0
Id = 70411
sprpriority = 4
removeongethit = 1
Postype = p1
Bindtime = -1
ownpal = 1
scale = 0.75, 0.75

[State 70410, FVarAdd]
type = VarAdd
trigger1 = time < 30
fv = 1
value = 0.05

[State 70410, Flash]
type = Explod
trigger1 = !time
Anim = 70412
Pos = 0,0
Id = 70412
sprpriority = 4
bindtime = 1
Postype = p1
persistent = 0
ownpal = 1
scale = 0.1,0.1
supermovetime = 9999
pausemovetime = 9999
ontop = 1

[State 70410, ModifyExplod]
type = ModifyExplod
trigger1 = time
id = 70412
scale = 0.01+fvar(1),0.01+fvar(1)
supermovetime = 9999
pausemovetime = 9999

[State 70410, HitDef]
type = HitDef
trigger1 = !Time
attr = S, SP
animtype  = Light
damage    = 0
hitflag = MA
guardflag = MA
getpower = 0
pausetime = 0,110
guard.pausetime = 0,10
sparkno = -1
sparkxy = 0,0
hitsound   = -1
guardsound = -1
ground.type = High
ground.slidetime = 10
ground.hittime  = 10
ground.velocity = -6
ground.cornerpush.veloff = 0
air.velocity = -6,0
palfx.time = 110
palfx.sinadd = 120,120,120, 220

[State 70410, Next]
type = DestroySelf
trigger1 = time = 100
trigger2 = MoveReversed
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Hyper - Energy Field (Energy Shield)
[StateDef 73000]
type = A
physics = N
movetype = A
sprpriority = 3

[State 73000, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= 147||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 01000       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180185      ||1 ;CS-Cmn_Sys ID

[State 73000, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=64||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):=35||1 ;Damage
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
trigger1 = var(17):= 6 ||1 ;Max Hit Count (for Energy Field)
trigger1 = var(18):= 1 ||1 ;OwnPal: SharedPal=0, OwnPal=1
trigger1 = var(19):= 2 ||1 ;Particle TimeMod

[State 73000, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= cond(root,var(2)=0,0.300,cond(root,var(2)=1,0.26,0.385))||1 ;Scale.X
trigger1 = fvar(1):= cond(root,var(2)=0,0.300,cond(root,var(2)=1,0.26,0.385))||1 ;Scale.Y
trigger1 = fvar(2):= 0.000||1 ;Vel.X
trigger1 = fvar(3):= 0.000||1 ;Vel.Y
trigger1 = fvar(4):= 0.000||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.000||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 73000, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 73005+(root,var(2))||1                       ;HitBox/Core Anim
trigger1 = var(21):= 73000||1                       ;Energy Shield/Field Anim
trigger1 = var(22):= 50807||1                       ;Particles Anim (set to 0 to disable)
trigger1 = var(23):= 0||1                           ;Electric Anim  (set to 0 to disable) has hardcoded values on emitter.

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 73000, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= 150||1 ;HitBox/Core
trigger1 = var(31):= 150||1 ;Energy Shield/Field
trigger1 = var(32):= var(55)||1 ;Sparkles
trigger1 = var(43):= 105||1 ;Electicity
[State 73000, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Energy Shield/Field
trigger1 = var(42):= 010||1 ;Sparkles
trigger1 = var(43):= 000||1 ;Electicity
[State 73000, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Energy Shield/Field
trigger1 = fvar(32):= 0.0||1 ;Sparkles
trigger1 = fvar(33):= 0.0||1 ;Electicity

[State 73000, DestroySelf]
type = ChangeState
trigger1 = !time
value = 73009
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Hyper - Energy Field (Energy Shield) Execute
[StateDef 73009]
type = A
physics = N
movetype = A
anim = var(20)
ctrl = 0

[State 73009, PosFreeze: GetHit]
type = PosFreeze
triggerall = prevstateno = 42090
trigger1 = time=[0,1] 
value = 1

[State 73009, VelSet];Updates Velocity FVars as well.
type = VelSet
trigger1 = !time
x = cond(var(6),(fvar(2):=fvar(2)-var(6)*0.005)+(random%var(6)*0.01),fvar(2))
y = cond(var(7),(fvar(3):=fvar(3)-var(7)*0.005)+(random%var(7)*0.01),fvar(3))

[State 73009, VelAdd: Accel]
type = VelAdd
trigger1 = 1
x = cond(var(6),fvar(2)*fvar(6),fvar(4))
y = cond(var(7),fvar(3)*fvar(7),fvar(5))

[State 73009, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(time*fvar(30)))%180)

[State 73009, Explod: EnergyShield]
type = Explod
triggerall = var(21)
trigger1 = prevstateno = 73000
trigger1 = !time
anim = var(21)
id = 40099
postype = p1
pos = 0,0
sprpriority = 4
removeongethit = 0
removetime = var(0)
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(31)>=180,var(31),(var(31)+random%(var(41)+1)+floor(time*fvar(31)))%180)
scale = fvar(0),fvar(1)
angle = 0

[State 73009, Explod: Particles]
type = null;Explod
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

[State 73009, Explod: Electricity]
type = null;Explod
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

[State 73009, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
pausemovetime = 65535
supermovetime = 65535

[State 73009, NoHit]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 73009, AttackDist]
type = AttackDist
trigger1 = 1
value = 200

[State 73009, HitDef]
type = HitDef
triggerall=var(17)
trigger1 = time=6
attr = S, HP
animtype  = Hard
priority = 1, Hit
damage = ceil(var(1)*root,fvar(1)),ceil((var(1)*0.2)*root,fvar(1));Despite being an Energy attack, Im using the Physical damage modifier.
hitflag = MAFD
guardflag = MA
pausetime = 1,var(2)
sparkno = -1
sparkxy = 0,0
hitsound   = S600,2
guardsound = S302,2
ground.type = High
ground.slidetime = 16
ground.hittime  = 16
ground.velocity = -4, -10.0
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.velocity = -4, -10.0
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
id=var(59)
fall.envshake.freq = ID
fall.envshake.ampl = var(58)
fall.envshake.phase = var(59)

[State DEBUG: DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "CSCMNSYS_pp=%d,CSCMNSYS_ID=%d"
params = var(58),var(59)

[State 73009, NoHit]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT
time = 1
[State 73009, HitOverride: ProjHitLoop]
type = HitOverride
trigger1 = 1
attr = SCA,NP,SP,HP
time = -1
stateno = 73010
ignorehitpause = 1

[State 73009, ChangeState: HitEnemyLoop]
type = ChangeState
trigger1 = MoveContact
value = 73010
[State 73009, ChangeState:CommonFX-Explosion]
type = ChangeState
trigger1 = MoveReversed
value = 70010;var(4)+random%var(5)

[State 73009, PosSet]
type = PosSet
triggerall = var(8)
trigger1 = pos y >0
y = 0
[State 73009, PlaySND]
type = PlaySnd
triggerall = var(8)
trigger1 = pos y >=0
value = 610,2
persistant = 0

;[State 73009, ChangeState: CommonFX-Ground Explosion]
;type = Changestate
;triggerall = var(8)
;trigger1 = pos y >=0
;value = var(8)

[State 73009, DestroySelf]
type = DestroySelf
trigger1 = time >= var(0)
trigger2 = frontedgebodydist < -90
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Energy Field (Energy Shield) Hit Calculations
[StateDef 73010]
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

[State 73010, VarSet: DDisc.HitCount]
type = Null
triggerall = !time
trigger1 = var(17):=var(17)-1
ignorehitpause = 1

[State 73010, NotHitBy: All]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
[State 73010, PosFreeze: GetHit]
type = PosFreeze
trigger1 = 1
value = 1

[State 73010, VarSet: PPAdjust vs CS_CommonSysProj]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) = [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = var(58):=var(58)-gethitvar(fall.envshake.ampl)

[State 73010, VarSet: PPAdjust vs Any.Helper]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) != [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
triggerall = numtarget(var(59))>0
triggerall = target(var(59)),IsHelper
trigger1 = gethitvar(damage)<30      ;assumed basic
trigger1 = var(58):=var(58)-100
trigger2 = gethitvar(damage)=[30,129];assumed special
trigger2 = var(58):=var(58)-300
trigger3 = gethitvar(damage)>=130    ;assumed hyper
trigger3 = var(58):=var(58)-1000
trigger4 = var(58):=var(58)-99999    ;failsafe, assume destroyself

[State 73010, VarSet: PPAdjust vs Any.NonHelper]
type = NULL
triggerall = !time
triggerall = numtarget(var(59))>0
triggerall = !(target(var(59)),IsHelper)
trigger1 = var(58):=var(58)-70

[State 73010, HitSpark: Helper]
type = Helper
trigger1=var(58)> 0
name = "EFHitSpark"
stateno = cond(!var(16), 60322, 60053)
id = 60220
postype = p1
pos = (p2dist x-15), 0
ownpal = 1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

[State 73010, ChangeState: CommonFX-EField.HitSpark]
type = Changestate
triggerall = !time
triggerall = numtarget(var(59))>0
trigger1 = target(var(59)),IsHelper
trigger1 = var(58) <= 0
;trigger2 = numtarget
;trigger2 = !(target, IsHelper)
value = var(4)+random%var(5)

[State 73010, ChangeState: CommonFX-PreviousState]
type = Changestate
trigger1 = !time
;trigger1 = var(58) > 0
value = 73009
;------------------------------------------------------------------------------------------------------------------------------------------------------
;CUSTOM Directional Wind Force/WindTunnel Params (Gray Pal) Upwards
;Ideally these params should be copy pasted into a new state, or pull the anim and palette from parent defined vars.
[StateDef 73020]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 2

[State 73020, VarSet: WindExplod.Parameters]
type = NULL
trigger1 = (var(0):=  0)    ||1            ;*Reserved Explod Counter Always 0*
trigger1 = (var(1):= 61370) ||1            ;Anim1: Base Wind  Animation
trigger1 = (var(2):= 61371) ||1            ;Anim2: Opposing Wind  Animation (Will be a smaller wind effect to the opossite side of the base wind)
trigger1 = (var(3):=6135000)||1            ;Base Wind Explod ID (opposing Wind is ID+1000)
trigger1 = (var(4):= -1)    ||1            ;SprPriority of Base Wind Explod
trigger1 = (var(5):=  3)    ||1            ;SprPriority of Opposing Wind Explod
trigger1 = (var(6):=  0)    ||1            ;Bind to Parent 0:Off/1:On (Y origin is always [-parent, pos y], this keeps the wind effect on the ground)
trigger1 = (var(7):=  10)   ||1            ;BindToParent X Offset
trigger1 = (var(8):=-75)    ||1            ;BindToParent Y Offset
trigger1 = (var(9):=  1)    ||1            ;Facing for Base Wind
trigger1 = (var(10):= 1)    ||1            ;Facing for Opposing Wind
trigger1 = (var(11):= 1)    ||1            ;VFacing for Base Wind
trigger1 = (var(12):=-1)    ||1            ;VFacing for Opposing Wind
trigger1 = (var(20):= 6)    ||1            ;TimeMod of Explods (Default: 6)
trigger1 = (var(21):= 3)    ||1            ;TimeMod=X of Base Wind Explod (Default: 1)
trigger1 = (var(22):= 0)    ||1            ;TimeMod=X of Opposing Wind Explod (Default: 0)
trigger1 = (var(23):= 16)   ||1            ;Time before DestroySelf to stop spawning explods (should be AnimTime of explod anims, allows modifyexplod to run its course on the last explods spawned)
trigger1 = (var(30):= -1)   ||1            ;Flip Base and Opposing Wind after spawning each aka Turn Helper to opposite Face. 0: Standard, 1: Start Facing Opposite direction, -1 Disable Turning. 
trigger1 = (var(39):=parent,ID)||1         ;Parent,ID
trigger1 = (var(40):=root,var(2))||1       ;*Custom* Stance/Scale Checker
trigger1 = (fvar(0):= cond(var(40)=0,0.350,cond(var(40)=1,0.305,0.425)))||1;Scale X of Explods
trigger1 = (fvar(1):= cond(var(40)=0,0.350,cond(var(40)=1,0.305,0.425)))||1;Scale Y of Explods
trigger1 = (fvar(10):= 0.0) ||1            ;Vel X for Base Wind
trigger1 = (fvar(11):=-2.4) ||1            ;Vel Y for Base Wind
trigger1 = (fvar(12):= 0.0) ||1            ;Accel X for Base Wind
trigger1 = (fvar(13):=-0.2) ||1            ;Accel Y for Base Wind
trigger1 = (fvar(14):= 000.0)||1           ;Angle(Z) for Base Wind (Standard Angle Param in Mugen)
trigger1 = (fvar(15):= 060.0)||1           ;Angle(X) for Base Wind
trigger1 = (fvar(16):= 000.0)||1           ;Angle(Y) for Base Wind
trigger1 = (fvar(17):= 12.0)||1            ;Angle(Z) Change over Time Multiplier for Base Wind
trigger1 = (fvar(18):= 0.0)||1             ;Angle(X) Change over Time Multiplier for Base Wind
trigger1 = (fvar(19):= 0.0)||1             ;Angle(Y) Change over Time Multiplier for Base Wind
trigger1 = (fvar(20):= 0.0)||1             ;Vel X for Opposing Wind
trigger1 = (fvar(21):=-2.4) ||1            ;Vel Y for Opposing Wind
trigger1 = (fvar(22):= 0.0) ||1            ;Accel X for Opposing Wind
trigger1 = (fvar(23):=-0.2) ||1            ;Accel Y for Opposing Wind
trigger1 = (fvar(24):= 000.0)||1           ;Angle(Z) for Opposing Wind (Standard Angle Param in Mugen)
trigger1 = (fvar(25):= 060.0)||1           ;Angle(X) for Opposing Wind
trigger1 = (fvar(26):= 000.0)||1           ;Angle(Y) for Opposing Wind
trigger1 = (fvar(27):= -12.0)||1           ;Angle(Z) Change over Time Multiplier for Opposing Wind
trigger1 = (fvar(28):= 00.0)||1            ;Angle(X) Change over Time Multiplier for Opposing Wind
trigger1 = (fvar(29):= 00.0)||1            ;Angle(Y) Change over Time Multiplier for Opposing Wind
;Extra Vars
trigger1 = (var(50):= 48)   ||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0)    ||1 ;Time (Always 0)
trigger1 = (var(52):= -1)   ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno) ||1   ;Parent, StateNo
trigger1 = (var(54):= parent,var(54)) ||1   ;Parent, ChangeAnimVar that defines the animation to use for Explods (If less than or = 0 use hardcoded var(1) value).
trigger1 = (var(55):= parent,var(55)) ||1   ;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56)) ||1   ;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57)) ||1   ;Parent, Optional Var (State Specific)
trigger1 = (var(50):= cond(var(57),var(57),var(50)))||1;Optional LifeTime Update

[State 73020, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000, 999

[State 73020, ChangeState]
type = ChangeState
trigger1 = !time
value = 61379;CS_CMNFX
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Death Beam [Lv1] Hyper Parameters
[StateDef 75000]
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
;O: Beam Tail 1 (beam held in player hands)
;-: Beam Tail 2 (may be important for "push" beams, otherwise set it the same is Beam Tail 2)
;Note: The origin(x0,y0) position of the beam is the head.

;Define these vars to adjust the beam easily
;You can override where these are used manually in the code, but changing things here should be faster.
[State 75000, VarSet: UserVars]
type = NULL
triggerall = !time
trigger1 = var(0):= 40     || 1 ;Life Time (time until beam enters its death state)
trigger1 = var(1):= 50032  || 1 ;Anim: Head   (Beam tip of the beam projects outwards)
trigger1 = var(2):= 50031  || 1 ;Anim: Slice  (Beam Middle/Shaft, generally 1 pixel wide)
trigger1 = var(3):= 50033  || 1 ;Anim: Tail 1 (Beam Tail if Beam is Held in Hands)
trigger1 = var(4):= 50030  || 1 ;Anim: Tail 2 (Beam Tail)
trigger1 = var(5):= 0      || 1 ;Beam Mode- [0: Penetrate] [1: Push]
trigger1 = var(6):= 4      || 1 ;Beam Radius (the thickness of the beam)
trigger1 = var(7):= 50060  || 1 ;State: Hitbox Helper (defines the Hitdef and hit Animations)
trigger1 = var(8):= 1      || 1 ;Max Hits Per Target
trigger1 = var(9):= 8      || 1 ;Default HitBox Helper HitDelay
trigger1 = var(10):= 75009 || 1 ;State: Death State(ChangeState to kill off the beam)
trigger1 = var(11):= 7    || 1 ;Death Time (time until death state ends)
trigger1 = var(12):= 50010 || 1 ;State: Render State (Use default for simple beams, if you desire special explods added to your beam copy the default and make a custom render state)
trigger1 = var(13):= 50000 || 1 ;State: BeamSys Init Loop (generally never change, unless you need to change the statenos of the beamSys)
trigger1 = var(14):= 30    || 1 ;Beam Clip Offset Correction. When 0 beam to hit only in the range of the stretched beam slice. If Beam Tail is large you may need to give this a larger value (in pixels), covers both X and Y.
trigger1 = var(15):= parent,var(45)||1;RemapPalNo
trigger1 = var(20):= 200   || 1 ;Damage Per Hit
trigger1 =fvar(30):= 0.125 || 1 ;Explod Scale X&Y (if you need different scales then replace the var(30) refs in the code below)
trigger1 =fvar(31):= 25.00 || 1 ;X-Velocity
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

[State 75000, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50-52):= 0||1        ;{unused}
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent, Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 01000       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180192      ||1 ;CS-Cmn_Sys ID

[State 75000, RemapPal]
type = RemapPal
trigger1 = 1
source = 60000,999
dest = 60000,165

[State 75000, ChangeState: Beam_System_Init] 
type = ChangeState
trigger1 = !time
value = var(13) ;Beam System Init State
;---------------------------------------------------------------------------
;Death Beam Death State
[StateDef 75009]
type = A
physics = N
movetype = I
anim = 69999
ctrl = 0
sprpriority = 4

[State 75009, VarSet: MainLoopState, SetLoopTracker]
type = NULL
trigger1 = var(13):=stateno || 1 ;Set Death State as the New LoopStart
trigger1 = var(40):=cond((prevstateno=var(12)||prevstateno=75010),var(40)+1,0)||1 ;Time (Loop Count) -- Reset if previous state was NOT the BeamSys Render State
;trigger1 = var(3):=var(4)||1 ;Set Tail Anim

[State 75009, PalFX: FadeToBlack]
type = PalFX
trigger1 = var(48):= -var(40)*(floor((256/var(11))*0.9))||1
time = 1
add = var(48),var(48),var(48)

[State 75009, VarSet: Orientation_Calulations];Line Drawing Calculations (and Enemy Iter Reset)
type = NULL
;trigger1 = fvar(2):= fvar(2)+fvar(31)*fvar(33)*facing||1                  ;X-Origin
;trigger1 = fvar(3):= fvar(3)+fvar(32)*fvar(33)||1                         ;Y-Origin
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
trigger1 = var(43):=-1||1   
[State 75009, VarSet: FixTailPos]
type = NULL
trigger1 = var(14)!=0 ;Fix Tail Position if Hit Range Adjust var is not 0
trigger1 = fvar(2):=fvar(2)-(var(14)*fvar(9))||1
trigger1 = fvar(3):=fvar(3)-(var(14)*fvar(10))||1

;[State 75009, PalFX]
;type = PalFX
;trigger1 = 1
;time = 1
;add = -var(40)*35,-var(40)*35,-var(40)*35

[State 75009, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 0,0
value = 0

[State 75009, ChangeState: BeamSystemRender];No Need to Check for Enemies or Spawn Helpers, so skip to Render state.
type = ChangeState
trigger1 = !time
value = 75010

[State 75009, DestroySelf]
type = DestroySelf
trigger1 = var(40) >= var(11)
removeexplods = 1
recursive = 0
;---------------------------------------------------------------------------
;Beam System - Render Beam [Default Template]
[StateDef 75010]
type    = U
movetype= U
physics = U
;------------\/Do not remove\/------------
[State 75010, ChangeState: Beam_System_Loop];Usually the "Main Loop" of beam system. Can also loop back to death state. 
type = ChangeState
trigger1 = time=1
value = var(13)
[State 75010, VarSet: Track_LoopTime]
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

[State 75010, Explod: Beam Head]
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
scale = fvar(30), fvar(30)*(1-var(40)*0.07)
angle = fvar(11)
persistant = 1
[State 75010, Explod: Beam Slice]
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
scale = fvar(8),fvar(30)*(1-var(40)*0.07) ;X-Scale should typically be fvar(8)
angle = fvar(11)         ;Angle should typically be fvar(11)
persistant = 1
[State 75010, Explod: Beam Tail]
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
scale = fvar(30), fvar(30)*(1-var(40)*0.07)
angle = fvar(11)
persistant = 1
;---------------------------------------------------------------------------
;World Cutter Death Beam : Used in States [2300-2302] 
;this code is based off my old beam system, but it doesnt matter because the beam itself is only visual
[StateDef 75100]
type = S
movetype = I
physics = N
velset = 0.0, 0.0
anim = 9999
ctrl = 0
sprpriority = 5
;--Do not change the following variables unless you know what you are doing!
;var(5)   Enemy Facing
;var(20)  Beam Clips (Hits Opponent)
;var(21)  NumHits
;fvar(1)  Origin PosX Relative to Parent
;fvar(2)  PosY Relative to Parent
;fvar(3)  line.X0
;fvar(4)  line.Y0
;fvar(5)  line.X1
;fvar(6)  line.Y1
;fvar(7)  Dist X
;fvar(8)  Dist Y
;fvar(9)  Magnitude
;fvar(10) Unit X
;fvar(11) Unit Y
;fvar(12) Angle
;fvar(13) {Unused}
;fvar(14) Enemy Width
;fvar(15) enemy.Edge-L
;fvar(16) enemy.Edge-R
;fvar(17) enemy.Edge-B
;fvar(18) enemy.Edge-T
;fvar(20) line.XDelta
;fvar(21) line.YDelta
;fvar(22) p
;fvar(23) q
;fvar(24) r
;fvar(25) t0
;fvar(26) t1

;--Feel free to change the following Adjustable User Variables
;var(0)   LifeTime (time until beam enters its death state)
;var(1)   DeathTime (time until death state ends)
;var(2)   Death State(ChangeState to kill off the beam)
;var(3)   Max Hits per Target
;var(4)   Max Target/Enemies to Scan
;var(5)   Beam Type-- 0: Penetrate. 1: Push. 2: Explode and Death State on Contact.
;var(6)   Beam Radius (the thickness of the beam)
;var(7)   Hitbox Helper (defines the Hitdef and hit Animations)
;var(8-19){Unused}
;fvar(13) {Unused}
;fvar(27) x+y Explod Scale (override scale values on explods manually if needed)
;fvar(28) Beam Vel X
;fvar(29) Beam Vel Y

;Define these to whatever you like
;You can override where these are using manually in the code, but changing things here should be faster.
[State 75100, VarSet: UserVars]
type = NULL
triggerall = !time
trigger1 = var(0):= 92      || 1 ;Life Time (time until beam enters its death state)
trigger1 = var(1):= 7       || 1 ;Death Time(time until death state ends)
trigger1 = var(2):= 75104   || 1 ;Death State(ChangeState to kill off the beam)
trigger1 = var(3):= 1       || 1 ;Max Hits Per Target
trigger1 = var(4):= 4       || 1 ;Max Target/Enemies to Scan
trigger1 = var(5):= 0       || 1 ;Beam Type-- 0: Penetrate. 1: Push. 2: Explode and Death State on Contact.
trigger1 = var(6):= 4       || 1 ;Beam Radius (the thickness of the beam)
trigger1 = var(7):= 65060   || 1 ;Hitbox Helper (defines the Hitdef and hit Animations)
trigger1 = fvar(27):= 0.0675 || 1 ;Explod Scale X and Y (if you need different scales override the fvar(27) refs with you own values in the code below)
trigger1 = fvar(28):= 60.00 || 1 ;Beam Vel X
trigger1 = fvar(29):= 12.50 || 1 ;Beam Vel Y
;Note: Angle is based off the velocities in the code, so no need to worry about adjusting the angle.

[State 75100, RemapPal]
type = RemapPal
trigger1 = 1
source = 60000,999
dest = 60000,164+cond(time<60,floor(time*0.25),15)

[State 75100, VelSet: Start]
type = VelSet
trigger1 = !time
x = fvar(28)
y = fvar(29)

[State 75100, AssertSpecial: NoShadow.NoTurn]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = noautoturn
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
[State 65000, PlayerPush: NoPush]
type = PlayerPush
trigger1 = 1
value = 0
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
[State 75100, NoHitBy: All]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1
[State 75100, HitOverride: All];Fix this
type = null;HitOverride
trigger1 = 1
attr = SCA, AA, AT, AP
slot = 0
stateno = 13000
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 1

[State 75100, VarSet: Init]
type = NULL
triggerall = !time
trigger1 = fvar(1):= (parent, Pos X + CameraPos X)-(Pos X + CameraPos X)||1          ;Origin PosX Relative to Parent
trigger1 = fvar(2):= parent, pos y - pos y || 1                                      ;PosY Relative to Parent
trigger1 = fvar(3):= (pos x+CameraPos X)|| 1                                         ;X-Origin
trigger1 = fvar(4):= pos y || 1                                                      ;Y-Origin
[State 75100, VarSet: Orientation_Calulations]
type = NULL
trigger1 = fvar(5):= (pos x+CameraPos X) || 1                                        ;Current X
trigger1 = fvar(6):= (pos y) || 1                                                    ;Current Y
trigger1 = fvar(7):= (fvar(3)-fvar(5))  || 1                                         ;Dist X
trigger1 = fvar(8):= -(fvar(4)-fvar(6)) || 1                                         ;Dist Y
trigger1 = fvar(9):= (fvar(7)*fvar(7)+fvar(8)*fvar(8))**0.5 || 1                     ;Magnitude
trigger1 = fvar(10):= cond(abs(fvar(9))>0.0000000,fvar(7)/fvar(9),fvar(10))|| 1      ;Unit X
trigger1 = fvar(11):= cond(abs(fvar(9))>0.0000000,fvar(8)/fvar(9),fvar(11))|| 1      ;Unit Y
trigger1 = fvar(12):= cond(abs(fvar(10))>0,cond(fvar(7)<0.000000,atan(fvar(11)/fvar(10))*(180.0/Pi)+180,atan(fvar(11)/fvar(10))*(180.0/Pi)),fvar(11)*90.0) || 1 ;Angle
[State 75100, VarSet: Enemy_Info]
type = NULL
trigger1 = fvar(17):= -pos y || 1 ;Enemy Y: Height
;Note: The abs(Var(6)*fvar(x)) multiplier is there to adjust the opponents "hitbox" to the thickness of the beam. 
;Remember this code is drawing a line, so if you have a thick beam, the hitbox clipping area should be widened. Set var(6) to 0 if you dont want the clip box to ever adjust its size.

[State 75100, Calcs]
type = Null
trigger1 = fvar(20):= fvar(5)-fvar(3) || 1 ;X-Delta
trigger1 = fvar(21):= fvar(6)-fvar(4) || 1 ;Y-Delta
trigger1 = fvar(25):= 0.0             || 1 ;t0 : Min
trigger1 = fvar(26):= 1.0             || 1 ;t1 : Max
trigger1 = var(20):= 0                || 1 ;Enemy Contact False

[State 75100, Ground_Location]
type = Null
trigger1 = fvar(22):= -fvar(21) + 0*(fvar(23):= -(fvar(18)-fvar(4))) || 1;set p,q
trigger1 = cond(fvar(22)=0 && fvar(23)<0,0,1) ;p!=0 && q>0
trigger1 = fvar(24):= fvar(23)/fvar(22) || 1  ;set r
trigger1 = cond(fvar(22)<0,  cond(fvar(24)>fvar(26),0,cond(fvar(24)>fvar(25),fvar(25):=fvar(24),1)),  cond(fvar(24)<fvar(25),0,cond(fvar(24)<fvar(26),fvar(26):=fvar(24),1)))
;If we made it this far then the beam intersects
trigger1 = var(20):= 1 || 1 ;Enemy Contact True

[State 75100, VelSet: Stop]
type = VelSet
trigger1 = floor(fvar(4) + fvar(21)*fvar(25)) >=0 && vel y > 0
x = 0
y = 0
[State 75100, VelSet: AcrossGround]
type = VelAdd
triggerall = vel x > -30.0
trigger1 = vel y=0 || vel x < 0
x = -0.8
[State 75100, PosSet: Ground]
type = PosSet
trigger1 = floor(fvar(4) + fvar(21)*fvar(25))>0
x = floor(fvar(3) + fvar(20)*fvar(25))
y = floor(fvar(4) + fvar(21)*fvar(25))

[State 75100, PlaySND: BeamSound]
type = PlaySnd
triggerall = var(20) && var(30):=var(30)+1
trigger1 = var(30)=27
value = 920, 0

[State 75100, Explod: Sparkle]
type = Explod
triggerall = var(20) && time%4=0
triggerall = frontedgebodydist > -100 || backedgebodydist > -100
trigger1 = fvar(25):= ((random%360)*pi)/180 || 1;Angle_in_Radians
anim = 61100+random%2
id = 61100
space = stage
pos = (Pos X + CameraPos X)-2*facing, Pos Y
facing = facing
sprpriority = 3
removeongethit = 0
ownpal = 1
scale = 0.4, 0.4
remappal = 60000, cond(random%2=0,0,160)
vel = vel x*facing,0
accel = -vel x*0.025*facing,0

[State 75100, Explod: Beam Slice]
type = Explod
trigger1 = 1
Id = 50030
Anim = 50031
space = stage
pos = fvar(5), Pos Y
Bindtime = 0
sprpriority = 2
removeongethit = 0
removetime = 1
ownpal = 0
scale = fvar(9),fvar(27) ;X-Scale should typically be fvar(9)
angle = fvar(12)         ;Angle should typically be fvar(12)
persistant = 1

[State 75100, ChangeState]
type = ChangeState
trigger1 = time = var(0)   ;Lifetime reached
trigger2 = frontedgebodydist < -1500 || backedgebodydist < -1500;Way past edge of screen
value = var(2)
;---------------------------------------------------------------------------
;World Cutter Eruption
[StateDef 75101]
type = A
physics = N
movetype = A
anim = 75105
ctrl = 0

[State 75101, PlaySND: Explosion]
type = PlaySnd
trigger1 = !time
value = 610, 3
volumescale = 100

[State 75101, VarSet(58): Emission_Cone_Modifier]
type = VelSet
trigger1 = time
x = -10.0

[State 75101, Helper: World Cutter Eruption]
type = Helper
triggerall = time
trigger1=time%6=0
name = "WorldCutterExplosion"
stateno = 75103
id = 75103
postype = p1
pos = -20, 10
ownpal = 1
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

[State 75101, HitDef]
type = HitDef
trigger1 = !time
attr = S, HP
animtype = Hard
Damage = 360,80
priority = 4, Hit
hitflag = MAFD
guardflag = L
pausetime = 1,24
sparkno = -1
sparkxy = 0,0
getpower = 0
givepower = 0
hitsound   = -1
guardsound = -1
ground.type = Low
ground.slidetime = 16
ground.hittime  = 16
ground.velocity = 1, -15
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
air.velocity = 1, -15
fall = 1
fall.recover = 1
kill = 1
palfx.time = 60
palfx.add = 100,0,40
palfx.sinadd = -100,0,-40, 95
p2facing = 1

[State 75101, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 0,0
value = 0

[State 75101, DestroySelf]
type = DestroySelf
trigger1 = screenpos x <= -50 || screenpos x >= gamewidth+50
removeexplods = 0
recursive = 1

;------------------------------------------------------------------------------------------------------------------------------------------------------
;World Cutter Explosion
[StateDef 975103]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 2

[State 75103, PlaySND: Explosion]
type = PlaySnd
trigger1 = !time
value = 610, random%3

;-----------------
;Init Constants
;-----------------
;Scale                - Typically X-Scale should always = Y-Scale. Increase/decrease values to resize sprites.
;Angle Emitter Offset - Change the initial angle the emitters start shooting at. [0 is right facing, 90 is up.]
;VelSet               - X and Y Velocity for something specific (ex. Lightning Strike). [rarely used]
;Explosion Radius     - Maximum radius of explosion circle, use this in conjunction with scale.
;Explosion Divider    - 'fvar(5)/fvar(6)' is the start size of the explosion [set 1.0 if unused]
;Explosion Growth Mul - 'time*fvar(7)' is the rate of growth the explosion will have until it reaches max radius fvar(5) [set 0.0 if unused]
;Note: The divider and growth multiplier can be used to create/prevent 'doughnut explosions'. 
;An explosion will start at the origin and burst outwards, otherwise set to 1 and 0 respectively.
[State 75103, FVar(0-7): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 00.375)           || 1 ;X-Scale
trigger1 = (fvar(1):= 00.375)           || 1 ;Y-Scale
trigger1 = (fvar(2):= 90.0)            || 1 ;Angle Emitter Offset (degrees)
trigger1 = (fvar(3):= -2.0)             || 1 ;VelSet X
trigger1 = (fvar(4):= -3.2)            || 1 ;VelSet Y
trigger1 = (fvar(5):= 32.0)            || 1 ;Explosion Radius
trigger1 = (fvar(6):= 2.0)             || 1 ;Explosion Radius Start Size Divider
trigger1 = (fvar(7):= 0.8)             || 1 ;Explosion Radius Growth Multiplier
trigger1 = (fvar(8):= 0.86)            || 1 ;Accel Y Multiplier (non-standard var)

;This is a simple multiplier for how wide the cone is. A value of 1-9 is ideal (increase for wider cone of sparks).
;Only Affects the Tracer Shock and Line Sparks, does not effect the Disperse Balls.
[State 75103, VarSet(58): Emission_Cone_Modifier]
type = VarSet
trigger1 = !time
v = 58
value = 6

;Lifetime - (Length of time the Helper lasts, typically the animtime of the Core of the Hitspark)
[State 75103, Var(0): Lifetime]
type = VarSet
trigger1 = !time
v = 0
value = 16

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
;Core Hitspark uses anims 11050-11055 (from quick and small to slow and large respectively) as delivered, can change these anims or make new onces
[State 75103, AnimNo.VarSet(1-9)]
type = NULL
trigger1 = !time
trigger1 = (var(1):= 60198) || 1 ;Burst Flash
trigger1 = (var(2):= 60090) || 1 ;Explosion Emitter
trigger1 = (var(3):= 60196) || 1 ;Tracer Lines Emitter Anim
trigger1 = (var(4):= 60197) || 1 ;Disperse Shards Anim
trigger1 = (var(5):= 60194) || 1 ;Light Effect Anim
trigger1 = (var(6):= 60195) || 1 ;Ring Effect Anim
;trigger1 = var(7-9)             ;{not used}

;Number of Emitters Per Emitter Type (Number of Explod States active per effect)
[State 75103, NumEmitter.VarSet(10-14)]
type = NULL
trigger1 = !time
trigger1 = (var(10):= 2) || 1 ;Explosion Emitter   (Pick a value between 0-4)
trigger1 = (var(11):= 2) || 1 ;Tracer Lines Emitter(Pick a value between 0-4)
trigger1 = (var(12):= 4) || 1 ;Disperse Shards     (Pick a value between 0-4)
trigger1 = (var(13):= 0) || 1 ;Ring Emitter        (Pick a value between 0-5)
;trigger1 = var(14)             ;{not used}

;Number of Explods to spawn per emitter (1 explod per tick per emitter)
;If Hitspark Lifetime is exceeded by these values, then it will go by lifetime
[State 75103, NumExplodPerEmitter.VarSet(15-19)]
type = NULL
trigger1 = !time
trigger1 = (var(15):= 23)|| 1 ;Explosion Emitter   (Pick a value between 1-lifetime)
trigger1 = (var(16):= 1) || 1 ;Tracer Lines Emitter(Pick a value between 1-lifetime)
trigger1 = (var(17):= 3) || 1 ;Disperse Shards     (Pick a value between 1-lifetime)
trigger1 = (var(18):= 0) || 1 ;Ring Emitter        (Does nothing)
;trigger1 = var(19)             ;{not used}

;Pallette Map is based off a Hue Scale of 0-179.
;After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently.
;Default Pal GroupNo is 60000. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030]
;[Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120]
;[Blue-Viol:135][Violet   :150][Magenta  :165]
;[Grayscale:999]
[State 75103, PalNo.VarSet(30-52)]
type = NULL
trigger1 = !time
trigger1 = (var(30):= 999)|| 1 ;Burst Flash
trigger1 = (var(31):= 000)|| 1 ;Gradient Glow/Lighting Effect (centered on hitspark)
trigger1 = (var(32):= 999)|| 1 ;Shockwave Circle  (centered on hitspark)
trigger1 = (var(33):= 165)|| 1 ;Explosion Emitter-A    {var(10)>=1} [Explosion Emitter]
trigger1 = (var(34):= 165)|| 1 ;Explosion Emitter-B    {var(10)>=2}
trigger1 = (var(35):= 165)|| 1 ;Explosion Emitter-C    {var(10)>=3}
trigger1 = (var(36):= 165)|| 1 ;Explosion Emitter-D    {var(10)>=4}
trigger1 = (var(37):= 018)|| 1 ;Tracer Lines Emitter-A {var(11)>=1} [Tracer Shock]
trigger1 = (var(38):= 014)|| 1 ;Tracer Lines Emitter-B {var(11)>=2}
trigger1 = (var(39):= 022)|| 1 ;Tracer Lines Emitter-C {var(11)>=3}
trigger1 = (var(40):= 010)|| 1 ;Tracer Lines Emitter-D {var(11)>=4}
trigger1 = (var(41):= 005)|| 1 ;Disperse Shard-A   {var(12)>=1} [Disperse Shard]
trigger1 = (var(42):= 005)|| 1 ;Disperse Shard-B   {var(12)>=2}
trigger1 = (var(43):= 005)|| 1 ;Disperse Shard-C   {var(12)>=3}
trigger1 = (var(44):= 005)|| 1 ;Disperse Shard-D   {var(12)>=3}
;trigger1 = (var(45-48))  || 1 ;{not used}   {var(13)>=1} [not used]
;trigger1 = (var(49-52))  || 1 ;{not used}   {var(14)>=1} [not used]
trigger1 = (var(29):= 1) || 1 ;Explosion PalAdd over time ('time*var(29)' per tick)

;Range is how much +/- an explod emitter can randomize its pallette. Set to 0 to never randomize.
[State 75103, PalRange.VarSet]
type = NULL
trigger1 = !time
trigger1 = (var(53):= 2) || 1 ;Explosion Emitter
trigger1 = (var(54):= 4) || 1 ;Tracer Lines Emitter
trigger1 = (var(55):= 8) || 1 ;Disperse Shard
trigger1 = (var(56):= 0) || 1 ;{not used}
trigger1 = (var(57):= 0) || 1 ;{not used}

;In Use Vars - {not used} vars are free to use for whatever you need. 
;Check the code above to see if the are free animation, emitter, an pallette variables too.
;If variable could be called "var(x_scale)" or "$cs_xscale" this code would be alot nicer. Elecbyte, please deliver us from variable hell!
;var(0)      -- Lifetime
;var(1-9)    -- Animations for Emitters
;var(10-14)  -- Num Emitter of a Given Anim Type
;var(15-19)  -- Num Explods per Emitter
;var(20-28)  --{not used}
;var(29)     -- PalAdd Overtime ('PalNo-var(28)' per tick)
;var(30-52)  -- PalNo VarSet
;var(53-57)  -- PalRange VarSet 
;var(58)     -- Cone of Emission Multiplier
;var(59)     -- Range Correction
;fvar(1-7)   -- Scale/Angle/Vel/Radius/Radius Divide/Radius Growth Multiplier
;fvar(8-9)   -- {not used}
;fvar(10-12) -- Emitter Angle/Vel
;fvar(13-24) -- {not used}
;fvar(25)    -- Angle in Radians
;fvar(26)    -- Radial Growth
;fvar(27-28) --  (not used}
;fvar(29)    -- Rescale
;fvar(30-38) --  (not used}
;fvar(39)    -- Velocity Randomize

[State 75103, ChangeState]
type = ChangeState
trigger1 = !time
value = 60599
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Ground Explosion (Orange) - [Massive] - Parameters
[StateDef 75103]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 2

[State 75103, PlaySND: Explosion]
type = PlaySnd
trigger1 = !time
value = 610, random%3

;-----------------
;Init Constants
;-----------------
;Scale                - Typically X-Scale should always = Y-Scale. Increase/decrease values to resize sprites.
;Angle Emitter Offset - Change the initial angle the emitters start shooting at. [0 is right facing, 90 is up.]
;VelSet               - X and Y Velocity for something specific (ex. Lightning Strike). [rarely used]
;Explosion Radius     - Maximum radius of explosion circle, use this in conjunction with scale.
;Explosion Divider    - 'fvar(5)/fvar(6)' is the start size of the explosion [set 1.0 if unused]
;Explosion Growth Mul - 'time*fvar(7)' is the rate of growth the explosion will have until it reaches max radius fvar(5) [set 0.0 if unused]
;Note: The divider and growth multiplier can be used to create/prevent 'doughnut explosions'. 
;An explosion will start at the origin and burst outwards, otherwise set to 1 and 0 respectively.
[State 75103, FVar(0-8): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 00.375)          || 1 ;X-Scale
trigger1 = (fvar(1):= 00.375)          || 1 ;Y-Scale
trigger1 = (fvar(2):= 90.0)            || 1 ;Angle Emitter Offset (degrees)
trigger1 = (fvar(3):= -1.0)            || 1 ;VelSet X
trigger1 = (fvar(4):= -3.2)            || 1 ;VelSet Y
trigger1 = (fvar(5):= 32.0)            || 1 ;Explosion Radius
trigger1 = (fvar(6):= 2.0)            || 1 ;Explosion Radius Start Size Divider
trigger1 = (fvar(7):= 0.8)             || 1 ;Explosion Radius Growth Multiplier
trigger1 = (fvar(8):= 0.86)           || 1 ;Accel Y Multiplier (non-standard var)

[State 75103, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 16) ||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(54):= parent,var(54))||1 ;Parent,AnimNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Optional Var: Parent, Optional Var
trigger1 = (var(58):= 6)             ||1;Optional Var: Emission Cone Modifier (1-9 for wider cone of sparks) (Only Affects the Tracer Shock and Line Sparks, does not effect the Disperse Balls)
trigger1 = (var(59):= stateno)       ||1;Optional Var: PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 75103, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = (var(0):= 60198) || 1 ;Burst Flash
trigger1 = (var(1):= 60090) || 1 ;Explosion Emitter
trigger1 = (var(2):= 60196) || 1 ;Tracer Lines Emitter Anim
trigger1 = (var(3):= 60197) || 1 ;Disperse Shards Anim
trigger1 = (var(4):= 60194) || 1 ;Light Effect Anim
trigger1 = (var(5):= 60195) || 1 ;Ring Effect Anim

;Number of Emitters Per Emitter Type (Number of Explod States active per effect)
[State 75103, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Burst Flash Effect  (0: Disable or 1: Enable)
trigger1 = (var(11):= 2) ||1 ;Explosion Emitter   (Pick a value between 0-4)
trigger1 = (var(12):= 3) ||1 ;Tracer Lines Emitter(Pick a value between 0-4)
trigger1 = (var(13):= 3) ||1 ;Disperse Shards     (Pick a value between 0-4)
trigger1 = (var(14):= 1) ||1 ;Light Effect        (0: Disable or 1: Enable)
trigger1 = (var(15):= 3) ||1 ;Ring Emitter        (Pick a value between 0-5)

;Number of Explods to spawn per emitter (1 explod per tick per emitter)
;If Explosion Lifetime is exceeded by these values, then it will go by lifetime
[State 75103, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;Burst Flash         {not used}
trigger1 = (var(21):=26) ||1 ;Explosion Emitter   (Pick a value between 1-lifetime)
trigger1 = (var(22):= 3) ||1 ;Tracer Lines Emitter(Pick a value between 1-lifetime)
trigger1 = (var(23):= 5) ||1 ;Disperse Shards     (Pick a value between 1-lifetime)
trigger1 = (var(24):= 1) ||1 ;Light Effect        {not used}
trigger1 = (var(25):= 0) ||1 ;Ring Emitter        {not used}           ;{not used}

;Pallette Map is based off a Hue Scale of 0-179.
;After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently.
;Default Pal GroupNo is 60000. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030]
;[Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120]
;[Blue-Viol:135][Violet   :150][Magenta  :165]
;[Grayscale:999]
[State 75103, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= 999)||1 ;Burst Flash
trigger1 = (var(31):= 000)||1 ;Gradient Glow/Lighting Effect (centered on hitspark)
trigger1 = (var(32):= 165)||1 ;Explosion Emitter    {var(10)>=1} [Explosion Emitter]
trigger1 = (var(33):= 018)||1 ;Tracer Lines Emitter {var(11)>=1} [Tracer Shock]
trigger1 = (var(34):= 005)||1 ;Disperse Shard   {var(12)>=1} [Disperse Shard]
trigger1 = (var(35):= 999)||1 ;Ring Emitter
[State 75103, RandomPalAdd.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Burst Flash PalAdd Random
trigger1 = (var(41):= 000)||1 ;Gradient Glow/Lighting Effect PalAdd Random
trigger1 = (var(42):= 002)||1 ;Explosion PalAdd Random
trigger1 = (var(43):= 014)||1 ;Tracer PalAdd Random
trigger1 = (var(44):= 008)||1 ;Disperse Shard PalAdd Random
trigger1 = (var(45):= 000)||1 ;Ring Emitter PalAdd Random
[State 75103, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;{not used}
trigger1 = (fvar(31):= 0.0)||1 ;{not used}
trigger1 = (fvar(32):= 1.0)||1 ;Explosion PalAdd over time ('time*fvar(35)' per tick)
trigger1 = (fvar(33):= 0.0)||1 ;Tracer PalAdd over time
trigger1 = (fvar(34):= 0.0)||1 ;Disperse Shard over time
trigger1 = (fvar(35):= 0.0)||1 ;{not used}

[State 75103, VarSet: Scorch and Burn Scar]
type = NULL
trigger1 = !var(51) && !var(52)
trigger1 = (var(57):= 0)|| 1             ;*Do Not Change* Initialize Fade Var
trigger1 = (var(47):= 60650)||1          ;Scorch Anim (Set to 0 to disable crack effect)
trigger1 = (var(48):= 60651)||1          ;BurnScar Anim (Set to 0 to disable crack effect)
trigger1 = (var(49):= 24)||1             ;Scorch Lifetime

[State 75103, ChangeState]
type = ChangeState
trigger1 = !time
value = 60599
;---------------------------------------------------------------------------
;Death Beam Death State
[StateDef 75104]
type = A
physics = N
movetype = I
anim = 69999
ctrl = 0

[State 75101, Helper: World Cutter Eruption]
type = Helper
trigger1= !time
name = "WorldCutterEruption"
stateno = 75101
id = 75101
postype = front
pos = 40, 0
ownpal = 0
supermovetime  = 65535
pausemovetime  = 65535
ignorehitpause = 1

;Carried over calculations from beam state, this will allow it to continue its travelling as it dies.
[State 75104, VarSet: Orientation_Calulations]
type = NULL
trigger1 = fvar(5):= (pos x+CameraPos X) || 1                                        ;Current X
trigger1 = fvar(6):= (pos y) || 1                                                    ;Current Y
trigger1 = fvar(7):= (fvar(3)-fvar(5))  || 1                                         ;Dist X
trigger1 = fvar(8):= -(fvar(4)-fvar(6)) || 1                                         ;Dist Y
trigger1 = fvar(9):= (fvar(7)*fvar(7)+fvar(8)*fvar(8))**0.5 || 1                     ;Magnitude
trigger1 = fvar(10):= cond(abs(fvar(9))>0.0000000,fvar(7)/fvar(9),fvar(10))|| 1      ;Unit X
trigger1 = fvar(11):= cond(abs(fvar(9))>0.0000000,fvar(8)/fvar(9),fvar(11))|| 1      ;Unit Y
trigger1 = fvar(12):= cond(abs(fvar(10))>0,cond(fvar(7)<0.000000,atan(fvar(11)/fvar(10))*(180.0/Pi)+180,atan(fvar(11)/fvar(10))*(180.0/Pi)),fvar(11)*90.0) || 1 ;Angle

[State 75104, Ground Location]
type = null
trigger1 = fvar(22):= -fvar(21) + 0*(fvar(23):= -(fvar(18)-fvar(4))) || 1;set p,q
trigger1 = cond(fvar(22)=0 && fvar(23)<0,0,1) ;p!=0 && q>0
trigger1 = fvar(24):= fvar(23)/fvar(22) || 1  ;set r
trigger1 = cond(fvar(22)<0,  cond(fvar(24)>fvar(26),0,cond(fvar(24)>fvar(25),fvar(25):=fvar(24),1)),  cond(fvar(24)<fvar(25),0,cond(fvar(24)<fvar(26),fvar(26):=fvar(24),1)))
;If we made it this far then the beam intersects
trigger1 = var(20):= 1 || 1 ;Enemy Contact True

[State 75104, VelSet: Stop]
type = VelSet
trigger1 = floor(fvar(4) + fvar(21)*fvar(25)) >=0
x = 0
y = 0
[State 75104, VelSet: AcrossGround]
type = VelSet
trigger1 = vel y=0 || vel x < 0
x = vel x-1.0
[State 75104, PosSet: Ground]
type = PosSet
trigger1 = floor(fvar(4) + fvar(21)*fvar(25))>0
x = floor(fvar(3) + fvar(20)*fvar(25))
y = floor(fvar(4) + fvar(21)*fvar(25))

[State 75104, PalFX]
type = PalFX
trigger1 = time
time = 1
add = -time*35,-time*35,-time*35

[State 75104, Explod: Beam Slice]
type = Explod
trigger1 = time
Id = 65001
Anim = 65001
space = stage
pos = fvar(5), Pos Y
Bindtime = 0
sprpriority = 2
removeongethit = 0
removetime = 1
ownpal = 0
scale = fvar(9),fvar(27)*(1-time*0.15)
angle = fvar(12)
persistant = 1

[State 75104, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 0,0
value = 0

[State 75104, DestroySelf]
type = DestroySelf
trigger1 = time = var(1)
removeexplods = 1
recursive = 0
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Spirit Bomb (Genki Dama)
[StateDef 76000]
type = A
physics = N
movetype = A
sprpriority = 3

[State 76000, Var(50-59): InitVars]
type = NULL
;trigger1 = var(50):=0           ||1 ;{unused}
trigger1 = var(51):= 0		     ||1 ;Do not Modify: Current Time Alive
trigger1 = var(52):= 0           ||1 ;Do not Modify: Special Timing Handler for Spirit Bomb
trigger1 = var(53):= root,stateno||1 ;Parent,StateNo
trigger1 = var(54):= root,var(54)||1 ;Parent Defined AnimNo
trigger1 = var(55):= root,var(55)||1 ;Parent, Primary FX PalNo
trigger1 = var(56):= root,var(56)||1 ;Parent, Aura PalNo
trigger1 = var(57):= root,var(57)||1 ;Parent, Optional Var (State Specific)
trigger1 = var(58):= 03000       ||1 ;CS-Cmn_Sys PP (Power Points, effectively atttack Health/Power Level)
trigger1 = var(59):= 180182      ||1 ;CS-Cmn_Sys ID

[State 76000, Config.VarSet(0-19)]
type = NULL
trigger1 = var(0):=320||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = var(1):=100||1 ;Damage
trigger1 = var(2):= 15||1 ;Target, HitPauseTime
trigger1 = var(3):= -1||1 ;Target, StateNo (Used for Custom States). -1 to use standard hit states.
trigger1 = var(4):= 60520||1;Explosion State (old: 60508)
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

[State 76000, Config.FVarSet(0-9)]
type = NULL
trigger1 = fvar(0):= 0.500||1 ;Scale.X
trigger1 = fvar(1):= 0.500||1 ;Scale.Y
trigger1 = fvar(2):= 0.100||1 ;Vel.X
trigger1 = fvar(3):= 0.100||1 ;Vel.Y
trigger1 = fvar(4):= 0.100||1 ;Accel.X, Only used if Var6=0
trigger1 = fvar(5):= 0.100||1 ;Accel.Y, Only used if Var7=0
trigger1 = fvar(6):= 0.000||1;RandomVel-AccelMulX, Only used if Var6>0 (Applies a multiplier to the randomized start VelX of the projectile, set to 0 for no Accel, set to -0.1 for an accel of -0.1*Vel X)
trigger1 = fvar(7):= 0.000||1;RandomVel-AccelMulY, Only used if Var7>0
trigger1 = fvar(10):= 120.0||1;Electricity Spawn Radius

[State 76000, AI.VelYFix]
type = NULL
triggerall = root,AILevel
trigger1 = fvar(3):= cond(root,p2bodydist y<=-70,-4.4,cond(root,p2bodydist y >= 30,4.4,0.000))||1;Vel.Y(AI) - Trunkz Finish Buster Aiming

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 76000, AnimNo.VarSet(20-29)]
type = NULL
trigger1 = var(20):= 73400||1                       ;HitBox/Core Anim
trigger1 = var(21):= 73420||1                       ;Ki Ball Anim
trigger1 = var(22):= 61110||1                       ;Particles Anim (set to 0 to disable) Anim will randomly increment by 1 (So anim will be 61110 or 61111).
trigger1 = var(23):= 60960||1                       ;Electric Anims (set to 0 to disable) has hardcoded randmod adder on anim in the emitter state.
trigger1 = var(24):= 73431||1                       ;SpiritBombLines(set to 0 to disable)
trigger1 = var(25):= 60414||1                       ;Pulse Ring(set to 0 to disable)
trigger1 = var(26):= 60198||1                       ;Burst Flash(set to 0 to disable)

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 60400. Default Pallete for single color gradients is grayscale.
;[Red:000][Orange:015][Yellow:030][YlwGrn:045][Green:060][Turquoise:075][Cyan:090][CyanBlue:105][Blue:120][BlueViol:135][Violet:150][Magenta:165][Grayscale:999]
[State 76000, PalNo.VarSet(30-39)]
type = NULL
trigger1 = var(30):= 105||1 ;HitBox/Core
trigger1 = var(31):= 100||1 ;Ball
trigger1 = var(32):= 105||1 ;Particles
trigger1 = var(33):= 095||1 ;Electicity
trigger1 = var(34):= 105||1 ;SpiritBombLines
trigger1 = var(35):= 105||1 ;Pulse Ring
trigger1 = var(36):= 999||1 ;Burst Flash
[State 76000, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = var(40):= 000||1 ;HitBox/Core
trigger1 = var(41):= 000||1 ;Ball
trigger1 = var(42):= 004||1 ;Particles
trigger1 = var(43):= 010||1 ;Electicity
trigger1 = var(44):= 010||1 ;SpiritBombLines
trigger1 = var(45):= 010||1 ;Pulse Ring
trigger1 = var(46):= 000||1 ;Burst Flash
[State 76000, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = fvar(30):= 0.0||1 ;HitBox/Core
trigger1 = fvar(31):= 0.0||1 ;Ball
trigger1 = fvar(32):= 0.0||1 ;Particles
trigger1 = fvar(33):= 0.0||1 ;Electicity
trigger1 = fvar(34):= 0.0||1 ;SpiritBombLines
trigger1 = fvar(35):= 0.0||1 ;Pulse Ring
trigger1 = fvar(36):= 0.0||1 ;Burst Flash

[State 76000, DestroySelf]
type = ChangeState
trigger1 = !time
value = 76009
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Spirit Bomb (Genki Dama) - GetHit(PP Adjust)
[StateDef 76008]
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

[State 76008, NotHitBy: All]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1
[State 76008, PosFreeze]
type = PosFreeze
trigger1 = 1
value = 1

[State 76008, VarSet: PPAdjust vs CS_CommonSysProj]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) = [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
trigger1 = var(58):=var(58)-gethitvar(fall.envshake.ampl)

[State 76008, VarSet: PPAdjust vs Any.Target]
type = NULL
triggerall = !time
triggerall = floor(gethitvar(fall.envshake.phase)+0.5) != [180180,180199]
triggerall = (var(59) = [180180,180184]) || (var(59) = [180190,180194])
triggerall = target(180182),IsHelper
trigger1 = gethitvar(damage)<30      ;assumed basic
trigger1 = var(58):=var(58)-100
trigger2 = gethitvar(damage)=[30,129];assumed special
trigger2 = var(58):=var(58)-300
trigger3 = gethitvar(damage)>=130    ;assumed hyper
trigger3 = var(58):=var(58)-1000
trigger4 = var(58):=var(58)-99999    ;failsafe, assume destroyself

[State 76008, VarSet: PPAdjust vs Any.NonHelper]
type = NULL
triggerall = !time
triggerall = !(target(180182),IsHelper)
trigger1 = var(58):=var(58)-1000

[State 76008, StopSnd: Spirit_Bomb_Loop_StopSND]
type = StopSnd
triggerall = !time
trigger1 = var(58) <= 0
channel=31
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

[State 76009, PlaySnd: Spirit_Bomb_Explosion]
type = PlaySnd
triggerall = !time
trigger1 = var(58) <= 0
value = 615,0
volumescale = 70
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

[State 76008, ChangeState: CommonFX-Explosion]
type = Changestate
triggerall = !time
trigger1 = var(58) <= 0
;trigger2 = numtarget
;trigger2 = !(target, IsHelper)
value = 76010;var(4);+random%var(5)

[State 76008, ChangeState: CommonFX-PreviousState]
type = Changestate
trigger1 = !time
;trigger1 = var(58) > 0
value = 76009
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Spirit Bomb (Genki Dama) - Execute
[StateDef 76009]
type = A
physics = N
movetype = A
anim = var(20)
ctrl = 0

[State 76009, ChangeState: Special_Timings_for_Pulse_FX_Increment]
type = Null
trigger1 = var(52)%2=0                             ;Increment var(52) to next odd number.
trigger1 = var(52):=var(52)+1||1

[State 76009, PlaySnd: Spirit_Bomb_Loop]
type = PlaySnd
trigger1 = var(51)=20
value = 950,1
volumescale = 60
ignorehitpause = 1
loop=1
channel=31
supermovetime = 65535
pausemovetime = 65535

[State 76009, StopSnd: Spirit_Bomb_Loop_StopSND]
type = StopSnd
trigger1 = MoveReversed
channel=31
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

;Workaround Changestates
[State 76009, ChangeState: HitEnemyLoop]
type = ChangeState
trigger1 = MoveContact
value = 76008
[State 76009, ChangeState:CommonFX-Explosion]
type = ChangeState
trigger1 = MoveReversed
value = var(4)+random%var(5)

[State 76009, ChangeState: TimeLoop]
type = ChangeState
triggerall = time
trigger1 = var(51):=var(51)+1
value = stateno

[State 76009, ChangeState: Special_Timings_for_Pulse_FX]
type = Null
trigger1 = var(51)=0                               ;Set var(52) to 0 at start
trigger1 = var(52):=0||1
trigger2 = var(52)<=1 && (fvar(0)*var(51)*0.02)>=1.0;Set var(52) To 2 when spriit bomb reaches max size(>=1.0)
trigger2 = var(52):=2||1
trigger3 = var(52)<=3 && pos y > -40                ;Set var(52) to 4 when spirit bomb touches the ground. This should never happen before max size is reached..
trigger3 = var(52):=4||1

[State 76009, PosFreeze: GetHit]
type = PosFreeze
triggerall = prevstateno = 76008
trigger1 = var(51)=[0,1] 
value = 1

[State 76009, VelSet];Updates Velocity FVars as well.
type = VelSet
trigger1 = !var(51) && var(52) < 4 && root, stateno != [2700,2709]
x = cond(var(6),(fvar(2):=fvar(2)-var(6)*0.005)+(random%var(6)*0.01),fvar(2))
y = cond(var(7),(fvar(3):=fvar(3)-var(7)*0.005)+(random%var(7)*0.01),fvar(3))

[State 76009, VelSet];Updates Velocity FVars as well.
type = VelSet
trigger1 = !var(51) && var(52) >= 4 && root, stateno != [2700,2709]
y = fvar(3):=0.0

[State 76009, VelAdd: Accel]
type = VelAdd
trigger1 = var(52) < 4 && root, stateno != [2700,2709]
x = cond(var(6),fvar(2)*fvar(6),fvar(4))
y = cond(var(7),fvar(3)*fvar(7),fvar(5))

[State 76009, Helper: Wind_Tunnel: Dynamic, Vel-Based Angle]
type = Helper
trigger1 = var(52) < 4 && root, stateno != [2700,2709]
trigger1 = var(51)%3=0  && !numhelper(61380)
helpertype = normal
name = "Wind Force"
ID = 61380
stateno = 61380
postype = p1
pos = 0,0
ownpal = 1
ignorehitpause = 1
facing = 1
supermovetime = 65535
pausemovetime = 65535

:Impact Ground VelSet and PosSet
[State 76009,VelSet]
type = VelSet
trigger1 = var(52) = 4
y = 0
[State 76009, PosSet]
type = PosSet
trigger1 = var(52) = 4
y = -40

[State 76009, Remove.Explod.Shader: Spirit Bomb Glow Shader]
type = null;RemoveExplod
trigger1 = 1
id = 876009

[State 76009, Explod.Shader: Spirit Bomb Glow Shader]
type = null;Explod
trigger1 = 1
id = 876009
anim = 876080
postype = p1
pos = 0,0
screenbound = 0
sprpriority = 9999
bindtime = -1
time = 1
scale = cond((fvar(0)*var(51)*0.0115)<0.75,fvar(0)*var(51)*0.115,0.75),cond((fvar(1)*var(51)*0.0115)<0.75,fvar(1)*var(51)*0.115,0.75)
trans = addalpha
alpha = 128,128
shader.name = SpiritBombGlow
shader = "spiritbomb_aura"
shaderparam.p0 = 0.8 ;Glow intensity
shaderparam.p1 = 80.0;Blur radius in pixels
shaderparam.p2 = 0.05;Pulse strength
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

[State 76009, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !var(51)
source = 60000,999
dest = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(var(51)*fvar(30)))%180)

[State 76009, Explod: EnergyBall]
type = Explod
triggerall = var(21)
trigger1 = 1
anim = var(21);+cond(ceil(abs(vel x))>0,1,0);Increment anim if projectile is in motion
id = var(21)
postype = p1
pos = 0,0
sprpriority = 4
removeongethit = 0
removetime = 1
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(31)>=180,var(31),(var(31)+random%(var(41)+1)+floor(var(51)*fvar(31)))%180)
scale = cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0),cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0)
angle = 0;random%360
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

[State 76009, Explod: Particles]
type = Explod
triggerall = var(22)
triggerall = var(52)<=2;(fvar(0)*var(51)*0.02)<1.0
trigger1 = fvar(20):=(random%360)*(3.142/180) ||1                             ;Start Orientation Angle
trigger1 = fvar(21):=200.0+((random)*1.0) ||1                                      ;Offset Mul
trigger1 = fvar(22):=(fvar(0)*0.04)+((random%11)*0.003) ||1                   ;Scale VarSet
anim = var(22)
id = 40099
postype = p1
pos = cos(fvar(20))*fvar(21),-sin(fvar(20))*fvar(21)
sprpriority = 2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(var(51)*fvar(32)))%180)
scale = fvar(0)*0.2,fvar(1)*0.2
angle = random%360
vel = -cos(fvar(20))*fvar(21)*0.02,sin(fvar(20))*fvar(21)*0.02
;accel = -cos(fvar(20))*0.5, sin(fvar(20))*0.5
supermovetime = 65535
pausemovetime = 65535

[State 76009, Explod: Electricity]
type = Explod
triggerall = var(23)
triggerall = var(51)>=8
trigger1 = random%var(19)=0
trigger1 = fvar(20):= (random%360)*pi/180||1      ;Angle_in_Radians
anim = var(23)+random%6
id = var(23)
postype = p1
pos = floor(fvar(10)*cos(fvar(20))*cond(var(51)*0.01<1.0,var(51)*0.01,1.0)),floor(fvar(10)*sin(fvar(20))*cond(var(51)*0.01<1.0,var(51)*0.01,1.0))
;pos = floor(fvar(10)*cos(fvar(20))),-floor(fvar(10) * sin(fvar(20)))
sprpriority = 3
removeongethit = 0
bindtime = -1
ownpal = var(18)
remappal = 60000, cond(var(33)>=180,var(33),(var(33)+random%(var(43)+1)+floor(var(51)*fvar(33)))%180)
scale = 0.5,0.5
angle = random%360
supermovetime = 65535
pausemovetime = 65535

[State 76009, Explod: SpiritBombLines]
type = Explod
triggerall = var(24)
trigger1 = cond(var(51)%6=0,fvar(29):=random%360,1)||1
trigger1 = var(51)%3=0
anim = var(24);+random%2
id = var(21) ;Share with SpiritBombId
postype = p1
pos = 0,0
sprpriority = 4
removeongethit = 0
bindtime = -1
ownpal = var(18)
remappal = 60000, cond(var(34)>=180,var(34),(var(34)+random%(var(44)+1)+floor(var(51)*fvar(34)))%180)
scale = cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0),cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0)
angle = fvar(29)
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

[State 76009, Explod: Cloudy-Spark Effect]
type = Explod
triggerall = var(24)
trigger1 = time%4=0;&&time<var(0)-20
anim = 73440+random%2
id = 73440 ;Share with SpiritBombId
postype = p1
pos = 0,0
sprpriority = 4
removeongethit = 0
bindtime = -1
ownpal = var(18)
remappal = 60000, cond(var(34)>=180,var(34),(var(34)+random%(var(44)+1)+floor(var(51)*fvar(34)))%180)
scale = cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0)+0.2,cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0)+0.2
angle = 0
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535
[State 76009, ModifyExplod: Cloudy-Spark Effect-Angle]
type = ModifyExplod
trigger1 = var(51)
id = 73440
angle = var(51)*3.0
scale = cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0)+0.2,cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0)+0.2
supermovetime = 65535
pausemovetime = 65535
[State 76009, RemoveExplod: Cloudy-Spark Effect-Anim]
type = RemoveExplod
trigger1 = var(51)>=var(0)
trigger2 = MoveContact
trigger3 = MoveReversed
id = 73440
supermovetime = 65535
pausemovetime = 65535

[State 76009, Explod: Pulse_Rings]
type = Explod
trigger1 = var(52) = 2 ;Max Size Reached
trigger2 = var(52) = 4 ;Touch Ground
anim = var(25)
id = var(25)
postype = p1
pos = 0,0
sprpriority = 3
bindtime = -1
ownpal = 1
remappal = 60000, (var(35)+random%(var(45)+1))%180
scale = 3.0*fvar(0),3.0*fvar(1)
supermovetime = 65535
pausemovetime = 65535

[State 76009, Explod: Burst Flash]
type = Explod
trigger1 = var(52) = 2 ;Max Size Reached
trigger2 = var(52) = 4 ;Touch Ground
anim = var(26)
id = var(26)
postype = p1
pos = 0, floor(-4*fvar(1))
sprpriority = 4
bindtime = -1
ownpal = 1
remappal = 60000, (var(36)+random%(var(46)+1))%180
scale = 1.6*fvar(0),1.6*fvar(1)
supermovetime = 65535
pausemovetime = 65535

[State 76009, PlaySND: Pulse - Full Size]
type = PlaySnd
trigger1 = var(52) = 2 ;Max Size Reached
value = 507,1
volumescale = 100

[State 76009, PlaySND: Pulse - Hit Ground]
type = PlaySnd
trigger1 = var(52) = 4 ;Touch Ground
value = 507,0
volumescale = 100

[State 76009, PlaySND: Wind - Hit Ground]
type = PlaySnd
trigger1 = var(52) = 4 ;Touch Ground
value = 405,0
volumescale = 100

[State 76009, EnvShake: TouchGround]
type = EnvShake
triggerall = var(51)%4=0
trigger1 = var(52) >= 4
time = 7
ampl = -3
freq = 90
phase = 0

[State 76009, Helper: Scorched_Ground]
type = Helper
triggerall = var(51)%4=0
trigger1 = var(52) >= 4
helpertype = normal
name = "Scorched Earth"
ID = 76100
stateno = 76100
postype = p1
pos = 0,-pos y
ownpal = 1
ignorehitpause = 1
facing = 1
supermovetime = 65535
pausemovetime = 65535

[State 76009, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
pausemovetime = 65535
supermovetime = 65535

[State 76009, NoHit]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 76009, AttackDist]
type = AttackDist
trigger1 = 1
value = 200

[State 76009, HitDef]
type = HitDef
trigger1 = prevstateno != 76008
trigger1 = 1
attr = S, HP
animtype  = Hard
priority = 1, Hit
damage = ceil(var(1)*root,fvar(2)),ceil((var(1)*0.2)*root,fvar(2))
hitflag = MAFD
guardflag = MA
pausetime = 3,var(2)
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
text = "CSCMNSYS_pp=%d,CSCMNSYS_ID=%d,SB52=%d"
params = var(58),var(59),var(52)

[State 76009, NoHit]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT
time = 1
[State 76009, HitOverride: ProjHitLoop]
type = HitOverride
trigger1 = 1
attr = SCA,NP,SP,HP
time = 1
stateno = 76008
ignorehitpause = 1

[State 76009, ChangeState: CommonFX-Ground Explosion]
type = null;Changestate
triggerall = var(8)
trigger1 = pos y >=0
value = var(8)

[State 76009, ChangeState: Character-Out_of_Super_State];FIX: Update this so when spirit bomb is thrown, this is disabled
type = ChangeState
triggerall = var(4) && vel x <= 0
trigger1 = (root, stateno = [2700,2709]) && var(51) >= var(0)
value = 76010;var(4)

[State 76009, DestroySelf]
type = null;DestroySelf
trigger1 = var(51) >= var(0)
trigger2 = frontedgebodydist < -90
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Spirit Bomb (Genki Dama) - Die/Overload
[StateDef 76010]
type = A
physics = N
movetype = I
anim = var(20)
ctrl = 0

[State 76009, Remove.Explod.Shader: Spirit Bomb Glow Shader]
type = RemoveExplod
trigger1 = 1
id = 876009

[State 76010, VarSet: Init]
type = Null
trigger1 = prevstateno = [76008,76009]
trigger1 = var(51):=0||1  

[State 76010, VarSet: Special_Timings_for_Pulse_FX_Increment]
type = Null
trigger1 = var(52)%2=0                             ;Increment var(52) to next odd number.
trigger1 = var(52):=var(52)+1||1
trigger1 = var(0):=128||1

[State 76010, ChangeState: TimeLoop]
type = ChangeState
triggerall = time
trigger1 = var(51):=var(51)+1
value = stateno

:Impact Ground VelSet and PosSet
[State 76010,VelSet]
type = VelSet
trigger1 = abs(vel x) > 0.0 || abs(vel y) > 0.0
x = (vel x)*0.75
y = (vel y)*0.75

[State 76010, PosSet]
type = PosSet
trigger1 = pos y < -40
y = -40

[State 76010, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !var(51)
source = 60000,999
dest = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(var(51)*fvar(30)))%180)

[State 76010, Explod: EnergyBall]
type = Explod
triggerall = var(21)
trigger1 = 1
anim = var(21);+cond(ceil(abs(vel x))>0,1,0);Increment anim if projectile is in motion
id = var(21)
postype = p1
pos = 0,0
sprpriority = 4
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(gametime%2,cond(var(31)>=180,var(31),(var(31)+random%(var(41)+1)+floor(var(51)*fvar(31)))%180),(random%2)*999)
scale = 1.0 + 0.068 * ((1.0245 ** var(51)) - 1.0), 1.0 + 0.068 * ((1.0245 ** var(51)) - 1.0) ;Default 1.0345
;scale = cond((fvar(0)*var(51)*0.02)<2.0,fvar(0)*var(51)*0.02,2.0),cond((fvar(0)*var(51)*0.02)<2.0,fvar(0)*var(51)*0.02,2.0)
angle = 0;random%360
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

[State 76010, Helper: Beam_Light_Show];With tilt over time
type = Helper
trigger1 = var(51)=10
helpertype = normal
name = "Beam_Light_Show"
ID = 63810
stateno = 63810
postype = p1
pos = 0,0
ownpal = 1
ignorehitpause = 1
facing = 1
supermovetime = 65535
pausemovetime = 65535
bindtime = -1

[State 76009, Explod: Particles]
type = null;Explod
triggerall = var(22)
triggerall = var(52)<=2;(fvar(0)*var(51)*0.02)<1.0
trigger1 = fvar(20):=(random%360)*(3.142/180) ||1                             ;Start Orientation Angle
trigger1 = fvar(21):=200.0+((random)*1.0) ||1                                 ;Offset Mul
trigger1 = fvar(22):=(fvar(0)*0.04)+((random%11)*0.003) ||1                   ;Scale VarSet
anim = var(22)
id = 40099
postype = p1
pos = floor(cos(fvar(20))*fvar(21)+ (0.068 * ((1.0345 ** var(51)) - 1.0))),floor(-sin(fvar(20))*fvar(21)+ (0.068 * ((1.0345 ** var(51)) - 1.0)));Default 1.0345
sprpriority = 2
removeongethit = 0
bindtime = 0
ownpal = var(18)
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(var(51)*fvar(32)))%180)
scale = fvar(0)*0.2,fvar(1)*0.2
angle = random%360
vel = -cos(fvar(20))*fvar(21)*0.02,sin(fvar(20))*fvar(21)*0.02
;accel = -cos(fvar(20))*0.5, sin(fvar(20))*0.5
supermovetime = 65535
pausemovetime = 65535

[State 76009, Explod: Electricity]
type = Explod
triggerall = var(23)
trigger1 = random%var(19)=0
trigger1 = fvar(20):= (random%360)*pi/180||1      ;Angle in Radians
trigger1 = fvar(21):= fvar(10) * (1.0 + 0.068 * ((1.0245 ** var(51)) - 1.0)) || 1 ; Radial Scaling;Default 1.0345
anim = var(23)+random%6
id = var(23)
postype = p1
pos = floor(fvar(21) * cos(fvar(20))), -floor(fvar(21) * sin(fvar(20)))
;pos = floor(fvar(10)*cos(fvar(20)) + 0.068 * (1.0345 ** var(51))),-floor(fvar(10) * sin(fvar(20)) + 0.068 * (1.0345 ** var(51)));Default 1.0345
;pos = floor(fvar(10)*cos(fvar(20))),-floor(fvar(10) * sin(fvar(20)))
sprpriority = 3
removeongethit = 0
bindtime = -1
ownpal = var(18)
remappal = 60000, cond(var(33)>=180,var(33),(var(33)+random%(var(43)+1)+floor(var(51)*fvar(33)))%180)
scale = 1.0,1.0
angle = random%360
supermovetime = 65535
pausemovetime = 65535

[State 76009, Explod: SpiritBombLines]
type = Explod
triggerall = var(24)
trigger1 = cond(var(51)%6=0,fvar(29):=random%360,1)||1
trigger1 = var(51)%3=0
anim = var(24);+random%2
id = var(21) ;Share with SpiritBombId
postype = p1
pos = 0,0
sprpriority = 4
removeongethit = 0
bindtime = -1
ownpal = var(18)
remappal = 60000, cond(var(34)>=180,var(34),(var(34)+random%(var(44)+1)+floor(var(51)*fvar(34)))%180)
scale = 1.0 + 0.068 * ((1.0245 ** var(51)) - 1.0), 1.0 + 0.068 * ((1.0245 ** var(51)) - 1.0);Default 1.0345
;scale = cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0),cond((fvar(0)*var(51)*0.02)<1.0,fvar(0)*var(51)*0.02,1.0)
angle = fvar(29)
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

[State 76009, Helper: Wind_Tunnel]
type = Helper
trigger1 = !var(51)
helpertype = normal
name = "Wind Force"
ID = 61370
stateno = 61371
postype = p1
pos = 4,0
ownpal = 1
ignorehitpause = 1
facing = 1
supermovetime = 65535
pausemovetime = 65535

[State 76009, PlaySND: WindBlast]
type = PlaySnd
trigger1 = !var(51)
value = 406,0
volumescale = 100

[State 76009, EnvShake: ScreenShake]
type = EnvShake
triggerall = var(51)%7=0
trigger1 = var(52) >= 4
time = 7
ampl = -3
freq = 90
phase = 0

[State 76009, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
pausemovetime = 65535
supermovetime = 65535

[State 76009, NoHit]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 76009, AttackDist]
type = AttackDist
trigger1 = 1
value = 200

[State DEBUG: DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "CSCMNSYS_pp=%d,CSCMNSYS_ID=%d,SB51=%d"
params = var(58),var(59),var(51)

[State 76010, NotHitBy: NoHitByAnything]
type = NotHitBy
trigger1 = 1
value = ,NA,SA,HA,NT,ST,HT,NP,SP,HP
time = 1

[State 76010, DestroySelf]
type =DestroySelf
trigger1 = var(51) >= var(0)
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Spirit Bomb Scorched Ground Params - [Very Massive-w/Debris] - Parameters
[StateDef 76100]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 2

;-----------------
;Init Constants
;-----------------
;Scale                - Typically X-Scale should always = Y-Scale. Increase/decrease values to resize sprites.
;Angle Emitter Offset - Change the initial angle the emitters start shooting at. [0 is right facing, 90 is up.]
;VelSet               - X and Y Velocity for something specific (ex. Lightning Strike). [rarely used]
;Explosion Radius     - Maximum radius of explosion circle, use this in conjunction with scale.
;Explosion Divider    - 'fvar(5)/fvar(6)' is the start size of the explosion [set 1.0 if unused]
;Explosion Growth Mul - 'time*fvar(7)' is the rate of growth the explosion will have until it reaches max radius fvar(5) [set 0.0 if unused]
;Note: The divider and growth multiplier can be used to create/prevent 'doughnut explosions'. 
;An explosion will start at the origin and burst outwards, otherwise set to 1 and 0 respectively.
[State 76100, FVar(0-8): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 01.0)            || 1 ;X-Scale
trigger1 = (fvar(1):= 00.6)            || 1 ;Y-Scale
trigger1 = (fvar(2):= 90.0)            || 1 ;Angle Emitter Offset (degrees)
trigger1 = (fvar(3):= 00.0)            || 1 ;VelSet X
trigger1 = (fvar(4):= 00.0)            || 1 ;VelSet Y
trigger1 = (fvar(5):= 45.0)            || 1 ;Explosion Radius
trigger1 = (fvar(6):= 18.0)            || 1 ;Explosion Radius Start Size Divider
trigger1 = (fvar(7):= 01.2)            || 1 ;Explosion Radius Growth Multiplier
trigger1 = (fvar(8):= 0.00)            || 1 ;Accel Y Multiplier (non-standard var)
trigger1 = (fvar(9):=-20+random%40+cond(random%500,0,180))||1;Random Angle

[State 76100, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 26) ||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(54):= parent,var(54))||1 ;Parent,AnimNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Optional Var: Parent, Optional Var
trigger1 = (var(58):= 6)             ||1;Optional Var: Emission Cone Modifier (1-9 for wider cone of sparks) (Only Affects the Tracer Shock and Line Sparks, does not effect the Disperse Balls)
trigger1 = (var(59):= stateno)       ||1;Optional Var: PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 76100, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = (var(0):= 60198) || 1 ;Burst Flash
trigger1 = (var(1):= 60090) || 1 ;Explosion Emitter
trigger1 = (var(2):= 60196) || 1 ;Tracer Lines Emitter Anim
trigger1 = (var(3):= 60197) || 1 ;Disperse Shards Anim

;Number of Emitters Per Emitter Type (Number of Explod States active per effect)
[State 76100, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Burst Flash Effect  (0: Disable or 1: Enable)
trigger1 = (var(11):= 2) ||1 ;Explosion Emitter   (Pick a value between 0-4)
trigger1 = (var(12):= 3) ||1 ;Tracer Lines Emitter(Pick a value between 0-4)
trigger1 = (var(13):= 3) ||1 ;Disperse Shards     (Pick a value between 0-4)

;Number of Explods to spawn per emitter (1 explod per tick per emitter)
;If Explosion Lifetime is exceeded by these values, then it will go by lifetime
[State 76100, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;Burst Flash         {not used}
trigger1 = (var(21):=26) ||1 ;Explosion Emitter   (Pick a value between 1-lifetime)
trigger1 = (var(22):= 3) ||1 ;Tracer Lines Emitter(Pick a value between 1-lifetime)
trigger1 = (var(23):= 12)||1 ;Disperse Shards     (Pick a value between 1-lifetime)

;Pallette Map is based off a Hue Scale of 0-179.
;After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently.
;Default Pal GroupNo is 60000. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030]
;[Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120]
;[Blue-Viol:135][Violet   :150][Magenta  :165]
;[Grayscale:999]
[State 76100, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= 999)||1 ;Burst Flash
trigger1 = (var(31):= 000)||1 ;Gradient Glow/Lighting Effect (centered on hitspark)
trigger1 = (var(32):= 105)||1 ;Explosion Emitter    {var(10)>=1} [Explosion Emitter]
trigger1 = (var(33):= 113)||1 ;Tracer Lines Emitter {var(11)>=1} [Tracer Shock]
trigger1 = (var(34):= 105)||1 ;Disperse Shard   {var(12)>=1} [Disperse Shard]
trigger1 = (var(35):= 999)||1 ;Ring Emitter
[State 76100, RandomPalAdd.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Burst Flash PalAdd Random
trigger1 = (var(41):= 000)||1 ;Gradient Glow/Lighting Effect PalAdd Random
trigger1 = (var(42):= 002)||1 ;Explosion PalAdd Random
trigger1 = (var(43):= 014)||1 ;Tracer PalAdd Random
trigger1 = (var(44):= 008)||1 ;Disperse Shard PalAdd Random
trigger1 = (var(45):= 000)||1 ;Ring Emitter PalAdd Random
[State 76100, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;{not used}
trigger1 = (fvar(31):= 0.0)||1 ;{not used}
trigger1 = (fvar(32):= 0.0)||1 ;Explosion PalAdd over time ('time*fvar(35)' per tick)
trigger1 = (fvar(33):= 0.0)||1 ;Tracer PalAdd over time
trigger1 = (fvar(34):= 0.0)||1 ;Disperse Shard over time
trigger1 = (fvar(35):= 0.0)||1 ;{not used}

[State 76100, VarSet: Scorch and Burn Scar]
type = NULL
trigger1 = !var(51) && !var(52)
trigger1 = (var(57):= 0)|| 1             ;*Do Not Change* Initialize Fade Var
trigger1 = (var(47):= 60650)||1          ;Scorch Anim (Set to 0 to disable crack effect)
trigger1 = (var(48):= 60651)||1          ;BurnScar Anim (Set to 0 to disable crack effect)
trigger1 = (var(49):= 24)||1             ;Scorch Lifetime

[State 76100, ChangeState]
type = ChangeState
trigger1 = !time
value = 76109
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Spirit Bomb Scorched Ground - Emitter
[StateDef 76109]
type = A
physics = N
movetype = A
;velset = fvar(3), fvar(4)
anim = 69999
ctrl = 0
sprpriority = 3

[State ***TEST***, Boom Sound]
type = PlaySnd
triggerall = parent, stateno = 199
trigger1 = !var(51) && !var(52)
value = 1100, 0

[State 76109, VarSet: PrevStateNo]
type = Null
triggerall = !var(51) && !var(52)
trigger1 = var(59):=PrevStateNo

[State 76109, VelSet: VelSet]
type = VelSet
trigger1 = !var(51) && !var(52)
x = fvar(3)
y = fvar(4)

[State 76109, ChangeState: TimeLoop]
type = ChangeState
triggerall = time
trigger1 = var(51):=var(51)+1
trigger1 = var(52):=0 ||1
value = stateno

[State 76109, RemapPal: Scorch Palette]
type = RemapPal
trigger1 = 1
source = 60000,999
dest = 60000,999
[State 76109, VarSet: Scorch FadeVar]
type = NULL
triggerall = var(51)>=var(50) && !var(52)
trigger1 = var(57):=var(57)-floor(256/var(49))
[State 76109, PalFX: FadeOut_CrackEffect]
type = PalFX
trigger1 = 1
time = 1
add = var(57),var(57),var(57)
[State 606599, Explod: Scorch]
type = Explod
triggerall = var(47)
trigger1 = !var(51) && !var(52)
anim = var(47)
id = var(47)
Postype = p1
Pos = 0,0
sprpriority = -5
Bindtime = 0
removetime = var(50)+var(49)-var(51)
ownpal = 0
scale = fvar(0)*0.9,fvar(1)*0.9
angle = fvar(9)
xangle = 75

[State 76109, Explod: BurnScar]
type = Explod
triggerall = var(48)
trigger1 = !var(51) && !var(52)
anim = var(48)
id = var(48)
Postype = p1
Pos = 0,0
sprpriority = -4
Bindtime = 0
ownpal = 1
remappal = 60000, var(32)
scale = fvar(0)*0.5,fvar(1)*0.5
angle = fvar(9)
xangle = 75

[State 76109, VelSet: Accel]
type = VelSet
trigger1 = !var(52)
trigger1 = var(51)
y = vel y*fvar(8)

[State 76109, Explod: Disperse_Shards]
type = Explod
triggerall = var(52)<var(13)                              ;Number of Emitters
trigger1 = var(51)<var(23)                                ;Number to Spawn per Emitter
trigger1 = fvar(10):= fvar(2)+(-(var(58)*50)+random%(var(58)*100+5))*0.2;Angle
trigger1 = fvar(11):= (random%360)*(3.142/180)||1         ;Vel/Accel
trigger1 = fvar(12):=(fvar(0)*0.3)+((random%11)*0.01)||1  ;Scale
trigger1 = fvar(19):= (16.0*fvar(12))-((random)*0.0015)||1;Velocity Randomize Multiplier VarSet
anim = var(3)
id = 60530
Postype = p1
pos=floor(0 + ((fvar(5)) * cos(fvar(10)))), (-pos y)-floor(0 + ((fvar(5)) * sin(fvar(10))))
sprpriority = 3
Bindtime = 0
ownpal = 1
remappal = 60000, (var(34)+random%(var(44)+1)+floor(time*fvar(34)))%180
scale = fvar(12),fvar(12)
vel = cos(fvar(11))*fvar(19),-abs(sin(fvar(11))*fvar(19))*1.6
accel = -cos(fvar(11))*0.075, 0.06
angle = random%360

[State 76109, AssertSpecial: NoShadow]
type = AssertSpecial
trigger1 = 1
persistent = 1
ignorehitpause = 1
flag = noshadow

[State 76109, ChangeState: EmitterLoop];Loop within single tick
type = ChangeState
trigger1 = var(52)<var(10) || var(52)<var(11) || var(52)<var(12) || var(52)<var(13) || var(52)<var(14)
trigger1 = var(52):=var(52)+1 ||1
value = stateno

[State 76109, DestroySelf]
type = DestroySelf
trigger1 = var(51)>var(50)+var(49)
;------------------------------------------------------------------------------------------------------------
;Dynamic Directional Wind Force/WindTunnel Params (Gray Pal) - Spirit Bomb
;Ideally these params should be copy pasted into a new state, or pull the anim and palette from parent defined vars.
[StateDef 76110]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 2

[State 76110, VarSet: WindExplod.Parameters]
type = NULL
trigger1 = (var(0):=  0)    ||1            ;*Reserved Explod Counter Always 0*
trigger1 = (var(1):= 61372) ||1            ;Anim1: Base Wind  Animation
trigger1 = (var(2):= 61373) ||1            ;Anim2: Opposing Wind  Animation (Will be a smaller wind effect to the opossite side of the base wind)
trigger1 = (var(3):=6135000)||1            ;Base Wind Explod ID (opposing Wind is ID+1000)
trigger1 = (var(4):= -1)    ||1            ;SprPriority of Base Wind Explod
trigger1 = (var(5):=  3)    ||1            ;SprPriority of Opposing Wind Explod
trigger1 = (var(6):=  1)    ||1            ;Bind to Parent 0:Off/1:On (Y origin is always [-parent, pos y], this keeps the wind effect on the ground)
trigger1 = (var(7):=  45)   ||1            ;BindToParent X Offset
trigger1 = (var(8):=  45)   ||1            ;BindToParent Y Offset
trigger1 = (var(9):=  1)    ||1            ;Facing for Base Wind
trigger1 = (var(10):= 1)    ||1            ;Facing for Opposing Wind
trigger1 = (var(11):= 1)    ||1            ;VFacing for Base Wind
trigger1 = (var(12):=-1)    ||1            ;VFacing for Opposing Wind
trigger1 = (var(20):= 7)    ||1            ;TimeMod of Explods (Default: 6)
trigger1 = (var(21):= 4)    ||1            ;TimeMod=X of Base Wind Explod (Default: 1)
trigger1 = (var(22):= 0)    ||1            ;TimeMod=X of Opposing Wind Explod (Default: 0)
trigger1 = (var(23):= 16)   ||1            ;Time before DestroySelf to stop spawning explods (should be AnimTime of explod anims, allows modifyexplod to run its course on the last explods spawned)
trigger1 = (var(30):= -1)   ||1            ;Flip Base and Opposing Wind after spawning each aka Turn Helper to opposite Face. 0: Standard, 1: Start Facing Opposite direction, -1 Disable Turning. 
trigger1 = (var(39):=parent,ID)||1         ;Parent,ID
trigger1 = (fvar(0):= 0.33)  ||1           ;Scale X of Explods
trigger1 = (fvar(1):= 0.33)  ||1           ;Scale Y of Explods
trigger1 = (fvar(2):= 0.01)  ||1           ;ScaleMulX of Explods
trigger1 = (fvar(3):= 0.01)  ||1           ;ScaleMulY of Explods
;trigger1 =(fvar(5-7):= 1.03)||1           ;Parent Vel (init/calculated by execution state)
trigger1 = (fvar(10):= -5.2) ||1           ;Vel X for Base Wind
trigger1 = (fvar(11):= -5.2) ||1           ;Vel Y for Base Wind
trigger1 = (fvar(12):= -0.2) ||1           ;Accel X for Base Wind
trigger1 = (fvar(13):= -0.2) ||1           ;Accel Y for Base Wind
trigger1 = (fvar(14):= 10.0)||1            ;Angle(Z) for Base Wind (Standard Angle Param in Mugen) (init/calculated by execution state)
trigger1 = (fvar(15):= 00.0)||1            ;Angle(X) for Base Wind (init/calculated by execution state)
trigger1 = (fvar(16):= 00.0)||1            ;Angle(Y) for Base Wind (init/calculated by execution state)
trigger1 = (fvar(17):= 20.0)||1            ;Angle(Z) Change over Time Multiplier for Base Wind (init/calculated by execution state)
trigger1 = (fvar(18):= 0.0)||1             ;Angle(X) Change over Time Multiplier for Base Wind (init/calculated in execution state)
trigger1 = (fvar(19):= 0.0)||1             ;Angle(Y) Change over Time Multiplier for Base Wind (init/calculated in execution state)
trigger1 = (fvar(20):= -5.2)||1            ;Vel X for Opposing Wind
trigger1 = (fvar(21):= -5.2)||1            ;Vel Y for Opposing Wind
trigger1 = (fvar(22):= -0.2)||1            ;Accel X for Opposing Wind
trigger1 = (fvar(23):= -0.2)||1            ;Accel Y for Opposing Wind
trigger1 = (fvar(24):= 10.0)||1            ;Angle(Z) for Opposing Wind (Standard Angle Param in Mugen) (init/calculated by execution state)
trigger1 = (fvar(25):= 00.0)||1            ;Angle(X) for Opposing Wind (init/calculated by execution state)
trigger1 = (fvar(26):= 00.0)||1            ;Angle(Y) for Opposing Wind (init/calculated by execution state)
trigger1 = (fvar(27):= -20.0)||1           ;Angle(Z) Change over Time Multiplier for Opposing Wind (init/calculated by execution state)
trigger1 = (fvar(28):= 00.0)||1            ;Angle(X) Change over Time Multiplier for Opposing Wind (init/calculated by execution state)
trigger1 = (fvar(29):= 00.0)||1            ;Angle(Y) Change over Time Multiplier for Opposing Wind (init/calculated by execution state)
;Extra Vars
trigger1 = (var(50):= 32)   ||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0)    ||1 ;Time (Always 0)
trigger1 = (var(52):= -1)    ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno) ||1   ;Parent, StateNo
trigger1 = (var(54):= parent,var(54)) ||1   ;Parent, ChangeAnimVar that defines the animation to use for Explods (If less than or = 0 use hardcoded var(1) value).
trigger1 = (var(55):= parent,var(55)) ||1   ;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56)) ||1   ;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57)) ||1   ;Parent, Optional Var (State Specific)
trigger1 = (var(50):= cond(var(57),var(57),var(50)))||1;Optional LifeTime Update

[State 76110, RemapPal: SharedPalette]
type = RemapPal
trigger1 = !time
source = 60000,999
dest = 60000, 999

[State 76110, ChangeState]
type = ChangeState
trigger1 = !time
value = 61389
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Super FX: Capcom vs SNK inspired(Special Beam Cannon/SBC) - Parms - Level[1]
[StateDef 80401]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

;Scale                - (Typically, X-Scale should always = Y-Scale, increase/decrease values to resize effect)
;Angle Emitter Offset - Change the angle of certain explods.
[State 80401, Const-FVar(0-4): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 0.315)        || 1 ;X-Scale
trigger1 = (fvar(1):= 0.315)        || 1 ;Y-Scale
trigger1 = (fvar(2):= -1.0)         || 1 ;Angle Offset (degrees) (negative for random)
;Absorb Ball Particle Vars
trigger1 = (fvar(6):= 0.5)          ||1  ;ScaleMul X/Y of Explod (multiplied to fvar(1) and fvar(2))
trigger1 = (fvar(7):= 0.05)         ||1  ;Random Scale Adder (max value to randomly add to scale)
trigger1 = (fvar(8):= 2.80)         ||1  ;Vel X of Explod
trigger1 = (fvar(9):= 2.80)         ||1  ;Vel Y of Explod
trigger1 = (fvar(10):= 0.00)        ||1  ;Accel X of Explod
trigger1 = (fvar(11):= 0.00)        ||1  ;Accel Y of Explod
trigger1 = (fvar(12):=-1.00)        ||1  ;Angle(Degrees) of Explod: 0 or Positive value for static angle, negative for random angle.
trigger1 = (fvar(13):= 0.00)        ||1  ;
trigger1 = (fvar(14):= 0.00)        ||1  ;Spawn Origin Vel X Over Time Multiplier (moves the actual helper along X-Axis)
trigger1 = (fvar(15):= 0.00)        ||1  ;Spawn Origin Vel Y Over Time Multiplier (moves the actual helper along Y-Axis)
trigger1 = (fvar(16):= 32.0)        ||1  ;Spawn Radius
trigger1 = (fvar(17):= 1.00)        ||1  ;X Spawn Radius Multiplier (can be used to create oval shapes)
trigger1 = (fvar(18):= 1.00)        ||1  ;Y Spawn Radius Multiplier
trigger1 = (fvar(19):= 0.50)        ||1  ;Radius Growth Over Time Multiplier (Adds/Subtracts to Radius every tick)
trigger1 = (var(49):= 05)           ||1  ;NumAnims: Number of Animations to randomize thru (3 will select from Var(0), Var(0)+1, and Var(0)+2, ex (60640,60641,60642) (set to 1 to just use the define anim)

[State 80401, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 30)||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific)
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 80401, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = !time
trigger1 = (var(0):= 60401) ||1 ;Core Spark
trigger1 = (var(1):= 60410) ||1 ;Ring
trigger1 = (var(2):= 60425) ||1 ;Shockwave
trigger1 = (var(3):= 60433) ||1 ;Spirals
trigger1 = (var(4):= 60419) ||1 ;Lightning Strike
trigger1 = (var(5):= 61100) ||1 ;Absorb Ball Particle Animation
trigger1 = (var(6):= 50823) ||1 ;Growing Energy Ball
trigger1 = (var(7):= 60960) ||1 ;Electric Sparks

;Number of Emitters
[State 80401, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Core     (0: Off 1: On)
trigger1 = (var(11):= 1) ||1 ;Ring     (0: Off 1: On)
trigger1 = (var(12):= 0) ||1 ;Shockwave(0: Off 1: On)
trigger1 = (var(13):= 0) ||1 ;Spirals  (0: Off 1: On)
trigger1 = (var(14):= 0) ||1 ;Lighting Strike(0: Off 1: On)
trigger1 = (var(15):= 2) ||1 ;Absorb Ball Particle(0: Off 1: On)
trigger1 = (var(16):= 1) ||1 ;Growing Energy Ball
trigger1 = (var(17):= 1) ||1 ;Electric Sparks

;Number of Explods to spawn per emitter (1 explod per tick per emitter) (Lifetime will override these values if they exceed lifetime) 
[State 80401, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;unused
trigger1 = (var(21):= 3) ||1 ;Ring     (Pick a value between 0-5, spawns one ring per 4 ticks)
trigger1 = (var(22):= 1) ||1 ;Shockwave(Pick a value between 0-5, spawns one ring per 6 ticks)
trigger1 = (var(23):= 1) ||1 ;Spirals  (unused)
trigger1 = (var(24):= 3) ||1 ;Lighting Strike(Number of lightning strikes, all spawn at the same time, at calculated evenly spaced angles)
trigger1 = (var(25):= 7) ||1 ;Absorb Ball Particle
trigger1 = (var(26):= 1) ||1 ;Growing Energy Ball (unused)
trigger1 = (var(27):= 9) ||1 ;Electric Sparks

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 80400. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030][Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120][Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 80401, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= var(55))||1 ;Core Hitspark
trigger1 = (var(31):= var(55))||1 ;Ring
trigger1 = (var(32):= var(55))||1 ;Shockwave
trigger1 = (var(33):= var(55)+23)||1;Spirals
trigger1 = (var(34):= 170)||1 ;Lightning Strike
trigger1 = (var(35):= var(55))||1 ;Absorb Ball Particle
trigger1 = (var(36):= var(55))||1 ;Growing Energy Ball
trigger1 = (var(37):= 116)    ||1 ;Electric Sparks
[State 80401, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Core Hitspark AddRandom
trigger1 = (var(41):= 000)||1 ;Ring
trigger1 = (var(42):= 000)||1 ;Shockwave
trigger1 = (var(43):= 000)||1 ;Spirals
trigger1 = (var(44):= 000)||1 ;Lightning Strike
trigger1 = (var(45):= 000)||1 ;Absorb Ball Particle
trigger1 = (var(46):= 000)||1 ;Growing Energy Ball
trigger1 = (var(47):= 012)||1 ;Electric Sparks
[State 80401, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;Core Hitspark
trigger1 = (fvar(31):= 0.0)||1 ;Ring
trigger1 = (fvar(32):= 0.0)||1 ;Shockwave
trigger1 = (fvar(33):= 0.0)||1 ;Spirals
trigger1 = (fvar(34):= 0.0)||1 ;Lightning Strike
trigger1 = (fvar(35):= 0.0)||1 ;Absorb Ball Particle
trigger1 = (fvar(36):= 0.0)||1 ;Growing Energy Ball
trigger1 = (fvar(37):= 0.0)||1 ;Electric Sparks

[State 80401, ChangeState]
type = ChangeState
trigger1 = !time
value = 80409
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Super FX: Capcom vs SNK inspired(Special Beam Cannon/SBC) - Parms - Level[2]
[StateDef 80402]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

;Scale                - (Typically, X-Scale should always = Y-Scale, increase/decrease values to resize effect)
;Angle Emitter Offset - Change the angle of certain explods.
[State 80402, Const-FVar(0-4): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 0.365)         || 1 ;X-Scale
trigger1 = (fvar(1):= 0.365)         || 1 ;Y-Scale
trigger1 = (fvar(2):= -1.0)         || 1 ;Angle Offset (degrees) (negative for random)
;Absorb Ball Particle Vars
trigger1 = (fvar(6):= 0.44)         ||1  ;ScaleMul X/Y of Explod (multiplied to fvar(1) and fvar(2))
trigger1 = (fvar(7):= 0.05)         ||1  ;Random Scale Adder (max value to randomly add to scale)
trigger1 = (fvar(8):= 3.25)         ||1  ;Vel X of Explod
trigger1 = (fvar(9):= 3.25)         ||1  ;Vel Y of Explod
trigger1 = (fvar(10):= 0.00)        ||1  ;Accel X of Explod
trigger1 = (fvar(11):= 0.00)        ||1  ;Accel Y of Explod
trigger1 = (fvar(12):=-1.00)        ||1  ;Angle(Degrees) of Explod: 0 or Positive value for static angle, negative for random angle.
trigger1 = (fvar(13):= 0.00)        ||1  ;
trigger1 = (fvar(14):= 0.00)        ||1  ;Spawn Origin Vel X Over Time Multiplier (moves the actual helper along X-Axis)
trigger1 = (fvar(15):= 0.00)        ||1  ;Spawn Origin Vel Y Over Time Multiplier (moves the actual helper along Y-Axis)
trigger1 = (fvar(16):= 40.0)        ||1  ;Spawn Radius
trigger1 = (fvar(17):= 1.00)        ||1  ;X Spawn Radius Multiplier (can be used to create oval shapes)
trigger1 = (fvar(18):= 1.00)        ||1  ;Y Spawn Radius Multiplier
trigger1 = (fvar(19):= 0.50)        ||1  ;Radius Growth Over Time Multiplier (Adds/Subtracts to Radius every tick)
trigger1 = (var(49):= 05)           ||1  ;NumAnims: Number of Animations to randomize thru (3 will select from Var(0), Var(0)+1, and Var(0)+2, ex (60640,60641,60642) (set to 1 to just use the define anim)

[State 80402, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 30)||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific)
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 80402, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = !time
trigger1 = (var(0):= 60401) ||1 ;Core Spark
trigger1 = (var(1):= 60410) ||1 ;Ring
trigger1 = (var(2):= 60420) ||1 ;Shockwave
trigger1 = (var(3):= 60433) ||1 ;Spirals
trigger1 = (var(4):= 60419) ||1 ;Lightning Strike
trigger1 = (var(5):= 61100) ||1 ;Absorb Ball Particle Animation
trigger1 = (var(6):= 50823) ||1 ;Growing Energy Ball
trigger1 = (var(7):= 60960) ||1 ;Electric Sparks

;Number of Emitters
[State 80402, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Core     (0: Off 1: On)
trigger1 = (var(11):= 1) ||1 ;Ring     (0: Off 1: On)
trigger1 = (var(12):= 1) ||1 ;Shockwave(0: Off 1: On)
trigger1 = (var(13):= 0) ||1 ;Spirals  (0: Off 1: On)
trigger1 = (var(14):= 0) ||1 ;Lighting Strike(0: Off 1: On)
trigger1 = (var(15):= 2) ||1 ;Absorb Ball Particle(0: Off 1: On)
trigger1 = (var(16):= 1) ||1 ;Growing Energy Ball
trigger1 = (var(17):= 1) ||1 ;Electric Sparks

;Number of Explods to spawn per emitter (1 explod per tick per emitter) (Lifetime will override these values if they exceed lifetime) 
[State 80402, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;unused
trigger1 = (var(21):= 4) ||1 ;Ring     (Pick a value between 0-5, spawns one ring per 4 ticks)
trigger1 = (var(22):= 1) ||1 ;Shockwave(Pick a value between 0-5, spawns one ring per 6 ticks)
trigger1 = (var(23):= 1) ||1 ;Spirals  (unused)
trigger1 = (var(24):= 3) ||1 ;Lighting Strike(Number of lightning strikes, all spawn at the same time, at calculated evenly spaced angles)
trigger1 = (var(25):= 8) ||1 ;Absorb Ball Particle
trigger1 = (var(26):= 1) ||1 ;Growing Energy Ball (unused)
trigger1 = (var(27):= 1) ||1 ;Electric Sparks

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 80400. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030][Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120][Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 80402, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= var(55))||1 ;Core Hitspark
trigger1 = (var(31):= var(55))||1 ;Ring
trigger1 = (var(32):= var(55))||1 ;Shockwave
trigger1 = (var(33):= var(55)+23)||1;Spirals
trigger1 = (var(34):= 170)||1 ;Lightning Strike
trigger1 = (var(35):= var(55))||1 ;Absorb Ball Particle
trigger1 = (var(36):= var(55))||1 ;Growing Energy Ball
trigger1 = (var(37):= 116)    ||1 ;Electric Sparks
[State 80402, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Core Hitspark AddRandom
trigger1 = (var(41):= 000)||1 ;Ring
trigger1 = (var(42):= 000)||1 ;Shockwave
trigger1 = (var(43):= 000)||1 ;Spirals
trigger1 = (var(44):= 000)||1 ;Lightning Strike
trigger1 = (var(45):= 000)||1 ;Absorb Ball Particle
trigger1 = (var(46):= 000)||1 ;Growing Energy Ball
trigger1 = (var(47):= 012)||1 ;Electric Sparks
[State 80402, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;Core Hitspark
trigger1 = (fvar(31):= 0.0)||1 ;Ring
trigger1 = (fvar(32):= 0.0)||1 ;Shockwave
trigger1 = (fvar(33):= 0.0)||1 ;Spirals
trigger1 = (fvar(34):= 0.0)||1 ;Lightning Strike
trigger1 = (fvar(35):= 0.0)||1 ;Absorb Ball Particle

[State 80402, ChangeState]
type = ChangeState
trigger1 = !time
value = 80409
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Super FX: Capcom vs SNK inspired(Special Beam Cannon/SBC) - Parms - Level[3]
[StateDef 80403]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

;Scale                - (Typically, X-Scale should always = Y-Scale, increase/decrease values to resize effect)
;Angle Emitter Offset - Change the angle of certain explods.
[State 80403, Const-FVar(0-4): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 0.400)        || 1 ;X-Scale
trigger1 = (fvar(1):= 0.400)        || 1 ;Y-Scale
trigger1 = (fvar(2):= -1.0)         || 1 ;Angle Offset (degrees) (negative for random)
;Absorb Ball Particle Vars
trigger1 = (fvar(6):= 0.400)        ||1  ;ScaleMul X/Y of Explod (multiplied to fvar(1) and fvar(2))
trigger1 = (fvar(7):= 0.100)        ||1  ;Random Scale Adder (max value to randomly add to scale)
trigger1 = (fvar(8):= 3.500)        ||1  ;Vel X of Explod
trigger1 = (fvar(9):= 3.500)        ||1  ;Vel Y of Explod
trigger1 = (fvar(10):= 0.00)        ||1  ;Accel X of Explod
trigger1 = (fvar(11):= 0.00)        ||1  ;Accel Y of Explod
trigger1 = (fvar(12):=-1.00)        ||1  ;Angle(Degrees) of Explod: 0 or Positive value for static angle, negative for random angle.
trigger1 = (fvar(13):= 0.00)        ||1  ;
trigger1 = (fvar(14):= 0.00)        ||1  ;Spawn Origin Vel X Over Time Multiplier (moves the actual helper along X-Axis)
trigger1 = (fvar(15):= 0.00)        ||1  ;Spawn Origin Vel Y Over Time Multiplier (moves the actual helper along Y-Axis)
trigger1 = (fvar(16):= 48.0)        ||1  ;Spawn Radius
trigger1 = (fvar(17):= 1.00)        ||1  ;X Spawn Radius Multiplier (can be used to create oval shapes)
trigger1 = (fvar(18):= 1.00)        ||1  ;Y Spawn Radius Multiplier
trigger1 = (fvar(19):= 0.50)        ||1  ;Radius Growth Over Time Multiplier (Adds/Subtracts to Radius every tick)
trigger1 = (var(49):= 05)           ||1  ;NumAnims: Number of Animations to randomize thru (3 will select from Var(0), Var(0)+1, and Var(0)+2, ex (60640,60641,60642) (set to 1 to just use the define anim)

[State 80403, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 30)||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific)
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 80403, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = !time
trigger1 = (var(0):= 60401) ||1 ;Core Spark
trigger1 = (var(1):= 60410) ||1 ;Ring
trigger1 = (var(2):= 60425) ||1 ;Shockwave
trigger1 = (var(3):= 60433) ||1 ;Spirals
trigger1 = (var(4):= 60419) ||1 ;Lightning Strike
trigger1 = (var(5):= 61100) ||1 ;Absorb Ball Particle Animation
trigger1 = (var(6):= 50823) ||1 ;Growing Energy Ball
trigger1 = (var(7):= 60960) ||1 ;Electric Sparks

;Number of Emitters
[State 80403, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Core     (0: Off 1: On)
trigger1 = (var(11):= 1) ||1 ;Ring     (0: Off 1: On)
trigger1 = (var(12):= 1) ||1 ;Shockwave(0: Off 1: On)
trigger1 = (var(13):= 1) ||1 ;Spirals  (0: Off 1: On)
trigger1 = (var(14):= 0) ||1 ;Lighting Strike(0: Off 1: On)
trigger1 = (var(15):= 2) ||1 ;Absorb Ball Particle(0: Off 1: On)
trigger1 = (var(16):= 1) ||1 ;Growing Energy Ball
trigger1 = (var(17):= 1) ||1 ;Electric Sparks

;Number of Explods to spawn per emitter (1 explod per tick per emitter) (Lifetime will override these values if they exceed lifetime) 
[State 80403, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;unused
trigger1 = (var(21):= 5) ||1 ;Ring     (Pick a value between 0-5, spawns one ring per 4 ticks)
trigger1 = (var(22):= 3) ||1 ;Shockwave(Pick a value between 0-5, spawns one ring per 6 ticks)
trigger1 = (var(23):= 1) ||1 ;Spirals  (unused)
trigger1 = (var(24):= 3) ||1 ;Lighting Strike(Number of lightning strikes, all spawn at the same time, at calculated evenly spaced angles)
trigger1 = (var(25):= 10) ||1 ;Absorb Ball Particle
trigger1 = (var(26):= 1) ||1 ;Growing Energy Ball (unused)
trigger1 = (var(27):= 15) ||1 ;Electric Sparks

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 80400. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030][Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120][Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 80403, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= var(55))||1 ;Core Hitspark
trigger1 = (var(31):= var(55))||1 ;Ring
trigger1 = (var(32):= var(55))||1 ;Shockwave
trigger1 = (var(33):= var(55)+23)||1;Spirals
trigger1 = (var(34):= 170)||1 ;Lightning Strike
trigger1 = (var(35):= var(55))||1 ;Absorb Ball Particle
trigger1 = (var(36):= var(55))||1 ;Growing Energy Ball
trigger1 = (var(37):= 116)    ||1 ;Electric Sparks
[State 80403, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Core Hitspark AddRandom
trigger1 = (var(41):= 000)||1 ;Ring
trigger1 = (var(42):= 000)||1 ;Shockwave
trigger1 = (var(43):= 000)||1 ;Spirals
trigger1 = (var(44):= 000)||1 ;Lightning Strike
trigger1 = (var(45):= 000)||1 ;Absorb Ball Particle
trigger1 = (var(46):= 000)||1 ;Growing Energy Ball
trigger1 = (var(47):= 012)||1 ;Electric Sparks
[State 80403, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;Core Hitspark
trigger1 = (fvar(31):= 0.0)||1 ;Ring
trigger1 = (fvar(32):= 0.0)||1 ;Shockwave
trigger1 = (fvar(33):= 0.0)||1 ;Spirals
trigger1 = (fvar(34):= 0.0)||1 ;Lightning Strike
trigger1 = (fvar(35):= 0.0)||1 ;Absorb Ball Particle

[State 80403, ChangeState]
type = ChangeState
trigger1 = !time
value = 80409
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Super FX: Capcom vs SNK inspired(Special Beam Cannon/SBC) - Parms - Level[0].Cancel - More of a Special Spark
[StateDef 80405]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

;Scale                - (Typically, X-Scale should always = Y-Scale, increase/decrease values to resize effect)
;Angle Emitter Offset - Change the angle of certain explods.
[State 80405, Const-FVar(0-4): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 0.25)         || 1 ;X-Scale
trigger1 = (fvar(1):= 0.25)         || 1 ;Y-Scale
trigger1 = (fvar(2):= -1.0)         || 1 ;Angle Offset (degrees) (negative for random)
;Absorb Ball Particle Vars
trigger1 = (fvar(6):= 0.55)         ||1  ;ScaleMul X/Y of Explod (multiplied to fvar(1) and fvar(2))
trigger1 = (fvar(7):= 0.05)         ||1  ;Random Scale Adder (max value to randomly add to scale)
trigger1 = (fvar(8):= 1.45)         ||1  ;Vel X of Explod
trigger1 = (fvar(9):= 1.45)         ||1  ;Vel Y of Explod
trigger1 = (fvar(10):= 0.00)        ||1  ;Accel X of Explod
trigger1 = (fvar(11):= 0.00)        ||1  ;Accel Y of Explod
trigger1 = (fvar(12):=-1.00)        ||1  ;Angle(Degrees) of Explod: 0 or Positive value for static angle, negative for random angle.
trigger1 = (fvar(13):= 0.00)        ||1  ;
trigger1 = (fvar(14):= 0.00)        ||1  ;Spawn Origin Vel X Over Time Multiplier (moves the actual helper along X-Axis)
trigger1 = (fvar(15):= 0.00)        ||1  ;Spawn Origin Vel Y Over Time Multiplier (moves the actual helper along Y-Axis)
trigger1 = (fvar(16):= 16.0)        ||1  ;Spawn Radius
trigger1 = (fvar(17):= 1.00)        ||1  ;X Spawn Radius Multiplier (can be used to create oval shapes)
trigger1 = (fvar(18):= 1.00)        ||1  ;Y Spawn Radius Multiplier
trigger1 = (fvar(19):= 0.50)        ||1  ;Radius Growth Over Time Multiplier (Adds/Subtracts to Radius every tick)
trigger1 = (var(49):= 05)           ||1  ;NumAnims: Number of Animations to randomize thru (3 will select from Var(0), Var(0)+1, and Var(0)+2, ex (60640,60641,60642) (set to 1 to just use the define anim)

[State 80405, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 19)||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific)
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 80405, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = !time
trigger1 = (var(0):= 60400) ||1 ;Core Spark
trigger1 = (var(1):= 60410) ||1 ;Ring
trigger1 = (var(2):= 60425) ||1 ;Shockwave
trigger1 = (var(3):= 60433) ||1 ;Spirals
trigger1 = (var(4):= 60419) ||1 ;Lightning Strike
trigger1 = (var(5):= 61100) ||1 ;Absorb Ball Particle Animation
trigger1 = (var(6):= 50823) ||1 ;Growing Energy Ball
trigger1 = (var(7):= 60960) ||1 ;Electric Sparks

;Number of Emitters
[State 80405, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Core     (0: Off 1: On)
trigger1 = (var(11):= 1) ||1 ;Ring     (0: Off 1: On)
trigger1 = (var(12):= 0) ||1 ;Shockwave(0: Off 1: On)
trigger1 = (var(13):= 0) ||1 ;Spirals  (0: Off 1: On)
trigger1 = (var(14):= 1) ||1 ;Lighting Strike(0: Off 1: On)
trigger1 = (var(15):= 2) ||1 ;Absorb Ball Particle(0: Off 1: On)
trigger1 = (var(16):= 1) ||1 ;Growing Energy Ball
trigger1 = (var(17):= 1) ||1 ;Electric Sparks

;Number of Explods to spawn per emitter (1 explod per tick per emitter) (Lifetime will override these values if they exceed lifetime) 
[State 80405, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;unused
trigger1 = (var(21):= 1) ||1 ;Ring     (Pick a value between 0-5, spawns one ring per 4 ticks)
trigger1 = (var(22):= 1) ||1 ;Shockwave(Pick a value between 0-5, spawns one ring per 6 ticks)
trigger1 = (var(23):= 1) ||1 ;Spirals  (unused)
trigger1 = (var(24):= 2) ||1 ;Lighting Strike(Number of lightning strikes, all spawn at the same time, at calculated evenly spaced angles)
trigger1 = (var(25):= 5) ||1 ;Absorb Ball Particle
trigger1 = (var(26):= 1) ||1 ;Growing Energy Ball (unused)
trigger1 = (var(27):= 6) ||1 ;Electric Sparks

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 80400. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030][Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120][Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 80405, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= var(55))||1 ;Core Hitspark
trigger1 = (var(31):= var(55))||1 ;Ring
trigger1 = (var(32):= var(55))||1 ;Shockwave
trigger1 = (var(33):= var(55)+23)||1;Spirals
trigger1 = (var(34):= 170)||1 ;Lightning Strike
trigger1 = (var(35):= var(55))||1 ;Absorb Ball Particle
trigger1 = (var(36):= var(55))||1 ;Growing Energy Ball
trigger1 = (var(37):= 116)    ||1 ;Electric Sparks
[State 80405, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Core Hitspark AddRandom
trigger1 = (var(41):= 000)||1 ;Ring
trigger1 = (var(42):= 000)||1 ;Shockwave
trigger1 = (var(43):= 000)||1 ;Spirals
trigger1 = (var(44):= 000)||1 ;Lightning Strike
trigger1 = (var(45):= 000)||1 ;Absorb Ball Particle
trigger1 = (var(46):= 000)||1 ;Growing Energy Ball
trigger1 = (var(47):= 012)||1 ;Electric Sparks
[State 80405, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;Core Hitspark
trigger1 = (fvar(31):= 0.0)||1 ;Ring
trigger1 = (fvar(32):= 0.0)||1 ;Shockwave
trigger1 = (fvar(33):= 0.0)||1 ;Spirals
trigger1 = (fvar(34):= 0.0)||1 ;Lightning Strike
trigger1 = (fvar(35):= 0.0)||1 ;Absorb Ball Particle

[State 80405, ChangeState]
type = ChangeState
trigger1 = !time
value = 80409
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Super FX: Capcom vs SNK inspired(Special Beam Cannon/SBC) - Parms - Level[1].Cancel
[StateDef 80406]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

;Scale                - (Typically, X-Scale should always = Y-Scale, increase/decrease values to resize effect)
;Angle Emitter Offset - Change the angle of certain explods.
[State 80406, Const-FVar(0-4): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 0.30)         || 1 ;X-Scale
trigger1 = (fvar(1):= 0.30)         || 1 ;Y-Scale
trigger1 = (fvar(2):= -1.0)         || 1 ;Angle Offset (degrees) (negative for random)
;Absorb Ball Particle Vars
trigger1 = (fvar(6):= 0.5)          ||1  ;ScaleMul X/Y of Explod (multiplied to fvar(1) and fvar(2))
trigger1 = (fvar(7):= 0.05)         ||1  ;Random Scale Adder (max value to randomly add to scale)
trigger1 = (fvar(8):= 2.80)         ||1  ;Vel X of Explod
trigger1 = (fvar(9):= 2.80)         ||1  ;Vel Y of Explod
trigger1 = (fvar(10):= 0.00)        ||1  ;Accel X of Explod
trigger1 = (fvar(11):= 0.00)        ||1  ;Accel Y of Explod
trigger1 = (fvar(12):=-1.00)        ||1  ;Angle(Degrees) of Explod: 0 or Positive value for static angle, negative for random angle.
trigger1 = (fvar(13):= 0.00)        ||1  ;
trigger1 = (fvar(14):= 0.00)        ||1  ;Spawn Origin Vel X Over Time Multiplier (moves the actual helper along X-Axis)
trigger1 = (fvar(15):= 0.00)        ||1  ;Spawn Origin Vel Y Over Time Multiplier (moves the actual helper along Y-Axis)
trigger1 = (fvar(16):= 32.0)        ||1  ;Spawn Radius
trigger1 = (fvar(17):= 1.00)        ||1  ;X Spawn Radius Multiplier (can be used to create oval shapes)
trigger1 = (fvar(18):= 1.00)        ||1  ;Y Spawn Radius Multiplier
trigger1 = (fvar(19):= 0.50)        ||1  ;Radius Growth Over Time Multiplier (Adds/Subtracts to Radius every tick)
trigger1 = (var(49):= 05)           ||1  ;NumAnims: Number of Animations to randomize thru (3 will select from Var(0), Var(0)+1, and Var(0)+2, ex (60640,60641,60642) (set to 1 to just use the define anim)

[State 80406, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 30)||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific)
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 80406, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = !time
trigger1 = (var(0):= 60401) ||1 ;Core Spark
trigger1 = (var(1):= 60410) ||1 ;Ring
trigger1 = (var(2):= 60425) ||1 ;Shockwave
trigger1 = (var(3):= 60433) ||1 ;Spirals
trigger1 = (var(4):= 60419) ||1 ;Lightning Strike
trigger1 = (var(5):= 61100) ||1 ;Absorb Ball Particle Animation
trigger1 = (var(6):= 50823) ||1 ;Growing Energy Ball
trigger1 = (var(7):= 60960) ||1 ;Electric Sparks

;Number of Emitters
[State 80406, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Core     (0: Off 1: On)
trigger1 = (var(11):= 1) ||1 ;Ring     (0: Off 1: On)
trigger1 = (var(12):= 0) ||1 ;Shockwave(0: Off 1: On)
trigger1 = (var(13):= 0) ||1 ;Spirals  (0: Off 1: On)
trigger1 = (var(14):= 1) ||1 ;Lighting Strike(0: Off 1: On)
trigger1 = (var(15):= 2) ||1 ;Absorb Ball Particle(0: Off 1: On)
trigger1 = (var(16):= 1) ||1 ;Growing Energy Ball
trigger1 = (var(17):= 1) ||1 ;Electric Sparks

;Number of Explods to spawn per emitter (1 explod per tick per emitter) (Lifetime will override these values if they exceed lifetime) 
[State 80406, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;unused
trigger1 = (var(21):= 3) ||1 ;Ring     (Pick a value between 0-5, spawns one ring per 4 ticks)
trigger1 = (var(22):= 1) ||1 ;Shockwave(Pick a value between 0-5, spawns one ring per 6 ticks)
trigger1 = (var(23):= 1) ||1 ;Spirals  (unused)
trigger1 = (var(24):= 3) ||1 ;Lighting Strike(Number of lightning strikes, all spawn at the same time, at calculated evenly spaced angles)
trigger1 = (var(25):= 6) ||1 ;Absorb Ball Particle
trigger1 = (var(26):= 1) ||1 ;Growing Energy Ball (unused)
trigger1 = (var(27):= 9) ||1 ;Electric Sparks

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 80400. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030][Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120][Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 80406, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= var(55))||1 ;Core Hitspark
trigger1 = (var(31):= var(55))||1 ;Ring
trigger1 = (var(32):= var(55))||1 ;Shockwave
trigger1 = (var(33):= var(55)+23)||1;Spirals
trigger1 = (var(34):= 170)||1 ;Lightning Strike
trigger1 = (var(35):= var(55))||1 ;Absorb Ball Particle
trigger1 = (var(36):= var(55))||1 ;Growing Energy Ball
trigger1 = (var(37):= 116)    ||1 ;Electric Sparks
[State 80406, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Core Hitspark AddRandom
trigger1 = (var(41):= 000)||1 ;Ring
trigger1 = (var(42):= 000)||1 ;Shockwave
trigger1 = (var(43):= 000)||1 ;Spirals
trigger1 = (var(44):= 000)||1 ;Lightning Strike
trigger1 = (var(45):= 000)||1 ;Absorb Ball Particle
trigger1 = (var(46):= 000)||1 ;Growing Energy Ball
trigger1 = (var(47):= 012)||1 ;Electric Sparks
[State 80406, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;Core Hitspark
trigger1 = (fvar(31):= 0.0)||1 ;Ring
trigger1 = (fvar(32):= 0.0)||1 ;Shockwave
trigger1 = (fvar(33):= 0.0)||1 ;Spirals
trigger1 = (fvar(34):= 0.0)||1 ;Lightning Strike
trigger1 = (fvar(35):= 0.0)||1 ;Absorb Ball Particle

[State 80406, ChangeState]
type = ChangeState
trigger1 = !time
value = 80409
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Super FX: Capcom vs SNK inspired(Special Beam Cannon/SBC) - Parms - Level[2].Cancel
[StateDef 80407]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

;Scale                - (Typically, X-Scale should always = Y-Scale, increase/decrease values to resize effect)
;Angle Emitter Offset - Change the angle of certain explods.
[State 80407, Const-FVar(0-4): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 0.35)         || 1 ;X-Scale
trigger1 = (fvar(1):= 0.35)         || 1 ;Y-Scale
trigger1 = (fvar(2):= -1.0)         || 1 ;Angle Offset (degrees) (negative for random)
;Absorb Ball Particle Vars
trigger1 = (fvar(6):= 0.44)         ||1  ;ScaleMul X/Y of Explod (multiplied to fvar(1) and fvar(2))
trigger1 = (fvar(7):= 0.05)         ||1  ;Random Scale Adder (max value to randomly add to scale)
trigger1 = (fvar(8):= 3.25)         ||1  ;Vel X of Explod
trigger1 = (fvar(9):= 3.25)         ||1  ;Vel Y of Explod
trigger1 = (fvar(10):= 0.00)        ||1  ;Accel X of Explod
trigger1 = (fvar(11):= 0.00)        ||1  ;Accel Y of Explod
trigger1 = (fvar(12):=-1.00)        ||1  ;Angle(Degrees) of Explod: 0 or Positive value for static angle, negative for random angle.
trigger1 = (fvar(13):= 0.00)        ||1  ;
trigger1 = (fvar(14):= 0.00)        ||1  ;Spawn Origin Vel X Over Time Multiplier (moves the actual helper along X-Axis)
trigger1 = (fvar(15):= 0.00)        ||1  ;Spawn Origin Vel Y Over Time Multiplier (moves the actual helper along Y-Axis)
trigger1 = (fvar(16):= 40.0)        ||1  ;Spawn Radius
trigger1 = (fvar(17):= 1.00)        ||1  ;X Spawn Radius Multiplier (can be used to create oval shapes)
trigger1 = (fvar(18):= 1.00)        ||1  ;Y Spawn Radius Multiplier
trigger1 = (fvar(19):= 0.50)        ||1  ;Radius Growth Over Time Multiplier (Adds/Subtracts to Radius every tick)
trigger1 = (var(49):= 05)           ||1  ;NumAnims: Number of Animations to randomize thru (3 will select from Var(0), Var(0)+1, and Var(0)+2, ex (60640,60641,60642) (set to 1 to just use the define anim)

[State 80407, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 30)||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific)
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 80407, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = !time
trigger1 = (var(0):= 60401) ||1 ;Core Spark
trigger1 = (var(1):= 60410) ||1 ;Ring
trigger1 = (var(2):= 60420) ||1 ;Shockwave
trigger1 = (var(3):= 60433) ||1 ;Spirals
trigger1 = (var(4):= 60419) ||1 ;Lightning Strike
trigger1 = (var(5):= 61100) ||1 ;Absorb Ball Particle Animation
trigger1 = (var(6):= 50823) ||1 ;Growing Energy Ball
trigger1 = (var(7):= 60960) ||1 ;Electric Sparks

;Number of Emitters
[State 80407, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Core     (0: Off 1: On)
trigger1 = (var(11):= 1) ||1 ;Ring     (0: Off 1: On)
trigger1 = (var(12):= 1) ||1 ;Shockwave(0: Off 1: On)
trigger1 = (var(13):= 0) ||1 ;Spirals  (0: Off 1: On)
trigger1 = (var(14):= 1) ||1 ;Lighting Strike(0: Off 1: On)
trigger1 = (var(15):= 2) ||1 ;Absorb Ball Particle(0: Off 1: On)
trigger1 = (var(16):= 1) ||1 ;Growing Energy Ball
trigger1 = (var(17):= 1) ||1 ;Electric Sparks

;Number of Explods to spawn per emitter (1 explod per tick per emitter) (Lifetime will override these values if they exceed lifetime) 
[State 80407, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;unused
trigger1 = (var(21):= 4) ||1 ;Ring     (Pick a value between 0-5, spawns one ring per 4 ticks)
trigger1 = (var(22):= 1) ||1 ;Shockwave(Pick a value between 0-5, spawns one ring per 6 ticks)
trigger1 = (var(23):= 1) ||1 ;Spirals  (unused)
trigger1 = (var(24):= 3) ||1 ;Lighting Strike(Number of lightning strikes, all spawn at the same time, at calculated evenly spaced angles)
trigger1 = (var(25):= 7) ||1 ;Absorb Ball Particle
trigger1 = (var(26):= 1) ||1 ;Growing Energy Ball (unused)
trigger1 = (var(27):= 12) ||1 ;Electric Sparks

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 80400. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030][Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120][Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 80407, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= var(55))||1 ;Core Hitspark
trigger1 = (var(31):= var(55))||1 ;Ring
trigger1 = (var(32):= var(55))||1 ;Shockwave
trigger1 = (var(33):= var(55)+23)||1;Spirals
trigger1 = (var(34):= 170)||1 ;Lightning Strike
trigger1 = (var(35):= var(55))||1 ;Absorb Ball Particle
trigger1 = (var(36):= var(55))||1 ;Growing Energy Ball
trigger1 = (var(37):= 116)    ||1 ;Electric Sparks
[State 80407, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Core Hitspark AddRandom
trigger1 = (var(41):= 000)||1 ;Ring
trigger1 = (var(42):= 000)||1 ;Shockwave
trigger1 = (var(43):= 000)||1 ;Spirals
trigger1 = (var(44):= 000)||1 ;Lightning Strike
trigger1 = (var(45):= 000)||1 ;Absorb Ball Particle
trigger1 = (var(46):= 000)||1 ;Growing Energy Ball
trigger1 = (var(47):= 012)||1 ;Electric Sparks
[State 80407, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;Core Hitspark
trigger1 = (fvar(31):= 0.0)||1 ;Ring
trigger1 = (fvar(32):= 0.0)||1 ;Shockwave
trigger1 = (fvar(33):= 0.0)||1 ;Spirals
trigger1 = (fvar(34):= 0.0)||1 ;Lightning Strike
trigger1 = (fvar(35):= 0.0)||1 ;Absorb Ball Particle

[State 80407, ChangeState]
type = ChangeState
trigger1 = !time
value = 80409
;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Super FX: Capcom vs SNK inspired(Special Beam Cannon/SBC) - Parms - Level[3].Cancel
[StateDef 80408]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

;Scale                - (Typically, X-Scale should always = Y-Scale, increase/decrease values to resize effect)
;Angle Emitter Offset - Change the angle of certain explods.
[State 80408, Const-FVar(0-4): Scale-Angle-Vel]
type = NULL
triggerall = !time
trigger1 = (fvar(0):= 0.4)          || 1 ;X-Scale
trigger1 = (fvar(1):= 0.4)          || 1 ;Y-Scale
trigger1 = (fvar(2):= -1.0)         || 1 ;Angle Offset (degrees) (negative for random)
;Absorb Ball Particle Vars
trigger1 = (fvar(6):= 0.400)        ||1  ;ScaleMul X/Y of Explod (multiplied to fvar(1) and fvar(2))
trigger1 = (fvar(7):= 0.100)        ||1  ;Random Scale Adder (max value to randomly add to scale)
trigger1 = (fvar(8):= 3.500)        ||1  ;Vel X of Explod
trigger1 = (fvar(9):= 3.500)        ||1  ;Vel Y of Explod
trigger1 = (fvar(10):= 0.00)        ||1  ;Accel X of Explod
trigger1 = (fvar(11):= 0.00)        ||1  ;Accel Y of Explod
trigger1 = (fvar(12):=-1.00)        ||1  ;Angle(Degrees) of Explod: 0 or Positive value for static angle, negative for random angle.
trigger1 = (fvar(13):= 0.00)        ||1  ;
trigger1 = (fvar(14):= 0.00)        ||1  ;Spawn Origin Vel X Over Time Multiplier (moves the actual helper along X-Axis)
trigger1 = (fvar(15):= 0.00)        ||1  ;Spawn Origin Vel Y Over Time Multiplier (moves the actual helper along Y-Axis)
trigger1 = (fvar(16):= 48.0)        ||1  ;Spawn Radius
trigger1 = (fvar(17):= 1.00)        ||1  ;X Spawn Radius Multiplier (can be used to create oval shapes)
trigger1 = (fvar(18):= 1.00)        ||1  ;Y Spawn Radius Multiplier
trigger1 = (fvar(19):= 0.50)        ||1  ;Radius Growth Over Time Multiplier (Adds/Subtracts to Radius every tick)
trigger1 = (var(49):= 05)           ||1  ;NumAnims: Number of Animations to randomize thru (3 will select from Var(0), Var(0)+1, and Var(0)+2, ex (60640,60641,60642) (set to 1 to just use the define anim)

[State 80408, Var(50-59): InitVars]
type = NULL
trigger1 = (var(50):= 30)||1 ;LifeTime (should be atleast as high as NumExplodPerEmitter Max Value or animtime of primary spark animation)
trigger1 = (var(51):= 0) ||1 ;Time (Always 0)
trigger1 = (var(52):= 0) ||1 ;LoopCount (Always 0)
trigger1 = (var(53):= parent,stateno)||1;Parent,StateNo
trigger1 = (var(55):= parent,var(55))||1;Parent, Primary FX PalNo
trigger1 = (var(56):= parent,var(56))||1;Parent, Aura PalNo
trigger1 = (var(57):= parent,var(57))||1;Parent, Optional Var (State Specific)
trigger1 = (var(59):= stateno) ||1 ;PrevStateNo

;Animation variables, change these to replace animations no other ChangeAnim, or Explod Anim changes necessary beyond this
[State 80408, AnimNo.VarSet(0-9)]
type = NULL
trigger1 = !time
trigger1 = (var(0):= 60401) ||1 ;Core Spark
trigger1 = (var(1):= 60410) ||1 ;Ring
trigger1 = (var(2):= 60425) ||1 ;Shockwave
trigger1 = (var(3):= 60433) ||1 ;Spirals
trigger1 = (var(4):= 60419) ||1 ;Lightning Strike
trigger1 = (var(5):= 61100) ||1 ;Absorb Ball Particle Animation
trigger1 = (var(6):= 50823) ||1 ;Growing Energy Ball
trigger1 = (var(7):= 60960) ||1 ;Electric Sparks

;Number of Emitters
[State 80408, NumEmitter.VarSet(10-19)]
type = NULL
trigger1 = (var(10):= 1) ||1 ;Core     (0: Off 1: On)
trigger1 = (var(11):= 1) ||1 ;Ring     (0: Off 1: On)
trigger1 = (var(12):= 1) ||1 ;Shockwave(0: Off 1: On)
trigger1 = (var(13):= 1) ||1 ;Spirals  (0: Off 1: On)
trigger1 = (var(14):= 1) ||1 ;Lighting Strike(0: Off 1: On)
trigger1 = (var(15):= 2) ||1 ;Absorb Ball Particle(0: Off 1: On)
trigger1 = (var(16):= 1) ||1 ;Growing Energy Ball
trigger1 = (var(17):= 1) ||1 ;Electric Sparks

;Number of Explods to spawn per emitter (1 explod per tick per emitter) (Lifetime will override these values if they exceed lifetime) 
[State 80408, NumExplodPerEmitter.VarSet(20-29)]
type = NULL
trigger1 = (var(20):= 1) ||1 ;unused
trigger1 = (var(21):= 5) ||1 ;Ring     (Pick a value between 0-5, spawns one ring per 4 ticks)
trigger1 = (var(22):= 3) ||1 ;Shockwave(Pick a value between 0-5, spawns one ring per 6 ticks)
trigger1 = (var(23):= 1) ||1 ;Spirals  (unused)
trigger1 = (var(24):= 4) ||1 ;Lighting Strike(Number of lightning strikes, all spawn at the same time, at calculated evenly spaced angles)
trigger1 = (var(25):= 8) ||1 ;Absorb Ball Particle
trigger1 = (var(26):= 1) ||1 ;Growing Energy Ball (unused)
trigger1 = (var(27):= 15) ||1 ;Electric Sparks

;Pallette Map is based off a Hue Scale of 0-179. After 179 it loops back to 0 to become base Red again.
;Anything after 179, if the value exists, follows no pattern currently. Default Pal GroupNo is 80400. Default Pallete for single color gradients is grayscale.
;[Red      :000][Orange   :015][Yellow   :030][Ylw-Green:045][Green    :060][Turquoise:075]
;[Cyan     :090][Cyan-Blue:105][Blue     :120][Blue-Viol:135][Violet   :150][Magenta  :165][Grayscale:999]
[State 80408, PalNo.VarSet(30-39)]
type = NULL
trigger1 = (var(30):= var(55))||1 ;Core Hitspark
trigger1 = (var(31):= var(55))||1 ;Ring
trigger1 = (var(32):= var(55))||1 ;Shockwave
trigger1 = (var(33):= var(55)+23)||1;Spirals
trigger1 = (var(34):= 170)||1 ;Lightning Strike
trigger1 = (var(35):= var(55))||1 ;Absorb Ball Particle
trigger1 = (var(36):= var(55))||1 ;Growing Energy Ball
trigger1 = (var(37):= 116)    ||1 ;Electric Sparks
[State 80408, PalNoAddRandom.VarSet(40-49)]
type = NULL
trigger1 = (var(40):= 000)||1 ;Core Hitspark AddRandom
trigger1 = (var(41):= 000)||1 ;Ring
trigger1 = (var(42):= 000)||1 ;Shockwave
trigger1 = (var(43):= 000)||1 ;Spirals
trigger1 = (var(44):= 000)||1 ;Lightning Strike
trigger1 = (var(45):= 000)||1 ;Absorb Ball Particle
trigger1 = (var(46):= 000)||1 ;Growing Energy Ball
trigger1 = (var(47):= 012)||1 ;Electric Sparks
[State 80408, PalAddOverTime.FVarSet(30-39)]
type = NULL
trigger1 = (fvar(30):= 0.0)||1 ;Core Hitspark
trigger1 = (fvar(31):= 0.0)||1 ;Ring
trigger1 = (fvar(32):= 0.0)||1 ;Shockwave
trigger1 = (fvar(33):= 0.0)||1 ;Spirals
trigger1 = (fvar(34):= 0.0)||1 ;Lightning Strike
trigger1 = (fvar(35):= 0.0)||1 ;Absorb Ball Particle

[State 80408, ChangeState]
type = ChangeState
trigger1 = !time
value = 80409

;------------------------------------------------------------------------------------------------------------------------------------------------------
;Custom Super FX: Capcom vs SNK inspired(Special Beam Cannon/SBC) - Emitter
;Hit Spark - Math and Explod Calls
[StateDef 80409]
type = S
movetype = I
physics = N
anim = 69999
sprpriority = 3

[State 80409, VarSet: BindToParent]
type = BindToParent
trigger1 = !var(51)
pos = -parent,facing*floor((parent,Pos X+CameraPos X)-(Pos X+CameraPos X)),-floor(parent, pos y - pos y)
time = 65535

[State 80409, VarSet: Randomize.Angle]
type = NULL
triggerall = fvar(2)<0
trigger1 = fvar(2):=random%360
supermovetime = 65535
pausemovetime = 65535

[State 80409, ChangeState: TimeLoop]
type = ChangeState
triggerall = time
trigger1 = var(51):=var(51)+1
trigger1 = var(52):=0 ||1
value = stateno
supermovetime = 65535
pausemovetime = 65535

[State 80409, Explod: CoreSpark]
type = Explod
triggerall = var(10)
trigger1 = !var(51)&&!var(52)
anim = var(0)
id = var(0)
postype = p1
pos = 0, 0
sprpriority = 3
bindtime = -1
ownpal = 1
remappal = 60000, cond(var(30)>=180,var(30),(var(30)+random%(var(40)+1)+floor(var(51)*fvar(30)))%180)
scale = fvar(0),fvar(1)
angle = fvar(2)
supermovetime = 65535
pausemovetime = 65535
[State 80409, ModifyExplod: CoreSpark]
type = ModifyExplod
triggerall = var(10)
trigger1 = var(51)
id = var(0)
angle = fvar(2)-var(51)*9
supermovetime = 65535
pausemovetime = 65535

[State 80409, Explod: Rings]
type = Explod
triggerall = var(52)<var(11)
trigger1 = var(51)=0&&var(21)>=1
trigger2 = var(51)=4&&var(21)>=2
trigger3 = var(51)=8&&var(21)>=3
trigger4 = var(51)=12&&var(21)>=4
trigger5 = var(51)=16&&var(21)>=5
anim = var(1)
id = var(1)
postype = p1
pos = 0,0
sprpriority = 3
bindtime = -1
ownpal = 1
remappal = 60000, cond(var(31)>=180,var(31),(var(31)+random%(var(41)+1)+floor(var(51)*fvar(31)))%180)
scale = fvar(0)*0.6,fvar(1)*0.6
angle = 0;fvar(2)
supermovetime = 65535
pausemovetime = 65535

[State 80409, Explod: Shockwave]
type = Explod
triggerall = var(52)<var(12)
trigger1 = var(51)=0&&var(22)>=1
trigger2 = var(51)=8&&var(22)>=2
trigger3 = var(51)=16&&var(22)>=3
trigger4 = var(51)=24&&var(22)>=4
trigger5 = var(51)=32&&var(22)>=5
anim = var(2)
id = var(2)
postype = p1
pos = 0, 0
sprpriority = 3
bindtime = -1
ownpal = 1
remappal = 60000, cond(var(32)>=180,var(32),(var(32)+random%(var(42)+1)+floor(var(51)*fvar(32)))%180)
scale = fvar(0),fvar(1)
angle = 0;fvar(2)
supermovetime = 65535
pausemovetime = 65535

[State 80409, Explod: Spiral]
type = Explod
triggerall = var(13)
trigger1 = !var(51)&&!var(52)
anim = var(3)
id = var(3)
postype = p1
pos = 0, 0
sprpriority = 3
bindtime = -1
ownpal = 1
remappal = 60000, cond(var(33)>=180,var(33),(var(33)+random%(var(43)+1)+floor(var(51)*fvar(33)))%180)
scale = fvar(0)*0.5,fvar(1)*0.5
angle = fvar(2)
supermovetime = 65535
pausemovetime = 65535
[State 80409, ModifyExplod: Spiral]
type = ModifyExplod
triggerall = var(13)
trigger1 = var(51)
id = var(3)
angle = fvar(2)-var(51)*9
supermovetime = 65535
pausemovetime = 65535

[State 80409, Explod: LightningStrikes]
type = Explod
triggerall = !var(51) && var(14)
trigger1 = var(52)<var(24)
anim = var(4)
id = var(4)
postype = p1
pos = 0, 0
sprpriority = 3
bindtime = -1
ownpal = 1
remappal = 60000, cond(var(34)>=180,var(34),(var(34)+random%(var(44)+1)+floor(var(51)*fvar(34)))%180)
scale = fvar(0)*0.5,fvar(1)*0.5
angle = (fvar(2)+180)+(360.0/var(24))*var(52)
supermovetime = 65535
pausemovetime = 65535

[State 80409, Explod: Absorb Particle]
type = Explod
triggerall = var(52)<var(15)                        ;Number of Emitters
trigger1 = var(51)<var(25)                          ;Number to Spawn per Emitter
trigger1 = fvar(20):= ((random%360)*pi)/180||1      ;Angle_in_Radians
trigger1 = fvar(21):= (var(51)*fvar(19)+fvar(16))||1;Explosion Radius+Resize
anim = var(5)+random%(var(49))
id = var(5)
postype = p1
pos = floor(fvar(21) * cos(fvar(20)))*fvar(17),-floor(fvar(21) * sin(fvar(20)))*fvar(18)
sprpriority = 2
bindtime = 0
ownpal = 1
remappal = 60000, cond(var(35)>=180,var(35),(var(35)+random%(var(45)+1)+floor(var(51)*fvar(35)))%180)
scale = fvar(0)*fvar(6),fvar(1)*fvar(6)
angle = cond(fvar(12)>=0.000,fvar(12),fvar(20)*(180/pi))
vel = -cos(fvar(20))*fvar(8),sin(fvar(20))*fvar(9)
accel = -cos(fvar(20))*fvar(10),sin(fvar(20))*fvar(11)
supermovetime = 65535
pausemovetime = 65535

[State 80409, Explod: Energy Ball]
type = null;Explod
triggerall = var(16)
trigger1 = !var(51)&&!var(52)
anim = var(6)
id = var(6)
postype = p1
pos = 0, 0
sprpriority = 3
bindtime = -1
ownpal = 1
remappal = 60000, cond(var(36)>=180,var(36),(var(36)+random%(var(46)+1)+floor(var(51)*fvar(36)))%180)
scale = fvar(0)*(0.01*var(51)),fvar(1)*(0.01*var(51))
angle = 0
supermovetime = 65535
pausemovetime = 65535
[State 80409, ModifyExplod: Energy Ball]
type = null;ModifyExplod
triggerall = var(16)
trigger1 = var(50)=25
id = var(6)
anim = var(6)+10
scale = fvar(0)*(0.01*var(51)),fvar(1)*(0.01*var(51))
supermovetime = 65535
pausemovetime = 65535
[State 80409, ModifyExplod: Energy Ball]
type = null;ModifyExplod
triggerall = var(16)
trigger1 = var(50)=30
id = var(6)
anim = var(6)+20
scale = fvar(0)*(0.01*var(51)),fvar(1)*(0.01*var(51))
supermovetime = 65535
pausemovetime = 65535

[State 80409, Explod: Test_SBCElectricFX]
type = Explod
triggerall = var(52)<var(17)                        ;Number of Emitters
trigger1 = var(51)<var(50)-4 && var(27) && var(50)%3=0           ;Number to Spawn per Emitter
trigger1 = fvar(20):= ((random%360)*pi)/180||1      ;Angle_in_Radians
trigger1 = fvar(21):= (var(51)*fvar(19)+fvar(16)/6.0)||1;Explosion Radius+Resize
anim = var(7)+random%6
id = var(7)
postype = p1
pos = floor(fvar(21) * cos(fvar(20)))*fvar(17),-floor(fvar(21) * sin(fvar(20)))*fvar(18)
;pos = (Pos X + CameraPos X)-4+random%30, (Pos Y)-51-random%30
facing = facing
bindtime = 0
sprpriority = 3
removeongethit = 1
scale = 0.55, 0.55
angle = cond(fvar(12)>=0.000,fvar(12),fvar(20)*(180/pi))
ownpal = 1
remappal = 60000, cond(var(37)>=180,var(37),(var(37)+random%(var(47)+1)+floor(var(51)*fvar(37)))%180)
supermovetime = 65535
pausemovetime = 65535

[State 80409, ChangeState: EmitterLoop]
type = ChangeState
trigger1 = var(52)<var(20) || var(52)<var(21) || var(52)<var(22) || var(52)<var(23) || var(52)<var(24)
trigger1 = var(52):=var(52)+1 ||1
value = stateno
supermovetime = 65535
pausemovetime = 65535

[State 80409, DestroySelf]
type = DestroySelf
trigger1 = var(51)>var(50)                        ;Time > Lifetime
trigger2 = root, movetype = H                     ;Character was hit.
trigger3 = root, stateno != [var(53),var(53)+10]  ;Current Character Stateno is not within range of starting stateno+10.
recursive = 1
removeexplods = 1
supermovetime = 65535
pausemovetime = 65535
;---------------------------------------------------------------------------
;Camera Controller - Spawn and Move Closer (Teleport Attack)
[StateDef 99990]
type = A
physics = N
movetype = I
anim = 9999
ctrl = 0
sprpriority = 0

[State 99990, VarSet]
type = VarSet
trigger1 = !time
v = 1
value = parent,stateno

[State 99990, VarSet.p1X]
type = VarSet
trigger1 = var(1)!=0
v = 2
value = floor(parent, screenpos x)
[State 99990, VarSet.ScreenPosGTorLT]
type = VarSet
trigger1 = var(1)!=0
v = 3
value = floor(ifelse(facing>0,(var(2))-screenpos x,screenpos x-var(2)))

[State 99990, PosAdd3]
type = PosAdd
trigger1 = var(1)!=0
x = ceil(var(3)*0.025)

[State 99990, DestroySelf]
type = DestroySelf
trigger1 = abs(parent, screenpos x - screenpos x) <= 10
trigger2 = time = 30
;trigger1 = parent, stateno != var(1)

[State 99990, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 1,1
value	= 1
persistant = 1
;---------------------------------------------------------------------------
;Camera Controller Default
[StateDef 99999]
type = A
physics = N
movetype = I
anim = 9999
ctrl = 0
sprpriority = 0

[State 99999, VarSet]
type = VarSet
trigger1 = !time
v = 1
value = parent,stateno

[State 99999, DestroySelf]
type = DestroySelf
trigger1 = parent, stateno != var(1)

[State 99999, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 1,1
value	= 1
persistant = 1