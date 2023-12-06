;======================================================================================================================================================
;Custom Hit States: Standing Hits - High (Frozen)
;======================================================================================================================================================
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.S1 [5000,0]
[Statedef 905000]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905000, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.S2 [5000,10]
[Statedef 905001]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905001, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.S3 [5000,20]
[Statedef 905002]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905002, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.M1 [5001,0]
[Statedef 905003]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905003, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.M2 [5001,10]
[Statedef 905004]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905004, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.M3 [5001,20]
[Statedef 905005]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905005, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.H1 [5002,0]
[Statedef 905006]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905006, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.H2 [5002,10]
[Statedef 905007]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905007, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, High.H3 [5002,20]
[Statedef 905008]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905008, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Stand Frozen/Still Hits, [5000-5019,XX]
[Statedef 905009]
type    = U
movetype= U
physics = U

[State 905009, ChangeAnim: Standard]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905009, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(PrevStateNo)
value = prevstateno

[State 905009, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = prevstateno+var(1)
[State 905009, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = prevstateno+var(0)-cond(var(0),10000,0)

;[State DEBUG, DisplayToClipboard]
;type = DisplayToClipboard
;trigger1 = !time
;text = "prevstateno: %d, v0: %d, calc: %d"
;params = prevstateno, var(0), (prevstateno+var(0)-cond(var(0),10000,0))

[State 905009, StateTypeSet: A or S]
type = StateTypeSet
trigger1 = 1
statetype = cond(pos y != 0,A,S)

[State 905009, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
triggerall = prevstateno = [905003,905005]
trigger1 = !gethitvar(isbound)
x = const(size.mid.pos.x)
y = const(size.mid.pos.y)
[State 905009, PosAdd: Adjust Head-to-Stand]
type = PosAdd
triggerall = prevstateno = [905006,905008]
trigger1 = !gethitvar(isbound)
x = const(size.head.pos.x)
y = const(size.head.pos.y)

[State 905009, SelfState: HitS_Slide]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y = 0
value = 5001
[State 905009, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y != 0
value = 5030

[State 905009, HitBy: SCA]
type = HitBy
trigger1 = 1
value = SCA
time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;======================================================================================================================================================
;Custom Hit States: Standing Hits (Frozen)
;======================================================================================================================================================
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.S1 [5010,0]
[Statedef 905010]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905010, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.S2 [5010,10]
[Statedef 905011]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905011, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.S3 [5010,20]
[Statedef 905012]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905012, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.M1 [5011,0]
[Statedef 905013]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905013, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.M2 [5011,10]
[Statedef 905014]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905014, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.M3 [5011,20]
[Statedef 905015]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905015, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.H1 [5012,0]
[Statedef 905016]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905016, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.H2 [5012,10]
[Statedef 905017]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905017, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Stand Hit, Low.H3 [5012,20]
[Statedef 905018]
type    = S
movetype= H
physics = S
ctrl = 0

[State 905018, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905009
;======================================================================================================================================================
;Custom Hit States: Crouching Hits (Frozen)
;======================================================================================================================================================
; Custom HitState: Crouch Hit, C1 [5020,0]
[Statedef 905020]
type    = C
movetype= H
physics = C
ctrl = 0

[State 905020, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905029
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Crouch Hit, C2 [5020,10]
[Statedef 905021]
type    = C
movetype= H
physics = C
ctrl = 0

[State 905021, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905029
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Crouch Hit, C3 [5020,20]
[Statedef 905022]
type    = C
movetype= H
physics = C
ctrl = 0

[State 905022, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905029
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Crouch Frozen/Still Hits, [5020-5029,XX]
[Statedef 905029]
type    = U
movetype= U
physics = U

[State 905029, ChangeAnim: Standard]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905029, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(PrevStateNo)
value = prevstateno

[State 905029, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = prevstateno+var(1)
[State 905029, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = prevstateno+var(0)-cond(var(0),10000,0)

[State 905029, StateTypeSet: A or C]
type = StateTypeSet
trigger1 = 1
statetype = cond(pos y != 0,A,C)

[State 905029, SelfState: HitC_Slide]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y = 0
value = 5020
[State 905029, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y != 0
value = 5030

[State 905029, HitBy: SCA]
type = HitBy
trigger1 = 1
value = SCA
time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;======================================================================================================================================================
;Custom Hit States: Air Hits-Fall.Back (Frozen) [905030-905035, 905036-905041, 905042-905047]
;======================================================================================================================================================
; Custom HitState: Fall, Back.S1 [5030,0]
[Statedef 905030]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905030, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.S2 [5030,10]
[Statedef 905031]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905031, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.S3 [5030,20]
[Statedef 905032]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905032, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.S4 [5030,30]
[Statedef 905033]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905033, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.S5 [5030,40]
[Statedef 905034]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905034, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.S6 [5030,50]
[Statedef 905035]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905035, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.M1 [5031,0]
[Statedef 905036]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905036, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.M2 [5031,10]
[Statedef 905037]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905037, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.M3 [5031,20]
[Statedef 905038]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905038, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.M4 [5031,30]
[Statedef 905039]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905039, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.M5 [5031,40]
[Statedef 905040]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905040, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.M6 [5031,50]
[Statedef 905041]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905041, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.H1 [5032,0]
[Statedef 905042]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905042, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.H2 [5032,10]
[Statedef 905043]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905043, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.H3 [5032,20]
[Statedef 905044]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905044, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.H4 [5032,30]
[Statedef 905045]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905045, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.H5 [5032,40]
[Statedef 905046]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905046, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Back.H6 [5032,50]
[Statedef 905047]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905047, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905049
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Fall Frozen/Still Hits, [5030-5039,XX]
[Statedef 905049]
type    = U
movetype= U
physics = U

[State 905049, ChangeAnim: Standard]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905049, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905049, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = prevstateno+var(1)
[State 905049, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = prevstateno+var(0)-cond(var(0),10000,0)

[State 905049, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
triggerall = prevstateno = [905036,905041]
trigger1 = !gethitvar(isbound)
x = const(size.mid.pos.x)
y = -const(size.mid.pos.y)
[State 905049, PosAdd: Adjust Head-to-Stand]
type = PosAdd
triggerall = prevstateno = [905042,905047]
trigger1 = !gethitvar(isbound)
x = const(size.head.pos.x)
y = -const(size.head.pos.y)

[State 905049, ChangeAnim: Fall]
type = ChangeAnim2
trigger1 = !gethitvar(isbound)
value = 5030
[State 905049, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
value = 5030

[State 905049, HitBy: SCA]
type = HitBy
trigger1 = 1
value = SCA
time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;======================================================================================================================================================
;Custom Hit States: Air Hits-Fall.Up/Down (Frozen) [Up: 905050-905059] [Down: 905060-905069]
;======================================================================================================================================================
; Custom HitState: Fall, Up.S1 [5060,0]
[Statedef 905050]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905050, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905059
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Up.M1 [5061,0]
[Statedef 905051]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905051, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905059
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Up.H1 [5062,0]
[Statedef 905052]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905052, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905059
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Fall Up Frozen/Still Hits, [5060-5069,XX]
[Statedef 905059]
type    = U
movetype= U
physics = U

[State 905059, ChangeAnim: Standard]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905059, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905059, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = prevstateno+var(1)
[State 905059, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = prevstateno+var(0)-cond(var(0),10000,0)

[State 905059, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
triggerall = prevstateno = 905051
trigger1 = !gethitvar(isbound)
x = const(size.mid.pos.x)
y = const(size.mid.pos.y)
[State 905059, PosAdd: Adjust Head-to-Stand]
type = PosAdd
triggerall = prevstateno = 905052
trigger1 = !gethitvar(isbound)
x = const(size.head.pos.x)
y = const(size.head.pos.y)

[State 905059, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
value = 5030

[State 905059, HitBy: SCA]
type = HitBy
trigger1 = 1
value = SCA
time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Down.S1 [5060,10]
[Statedef 905060]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905060, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905069
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Down.M1 [5061,10]
[Statedef 905061]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905061, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905069
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall, Down.H1 [5062,10]
[Statedef 905062]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905062, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905069
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Fall Down Frozen/Still Hits, [5060-5069,XX]
[Statedef 905069]
type    = U
movetype= U
physics = U

[State 905069, ChangeAnim: Standard]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905069, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905069, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = prevstateno+var(1)
[State 905069, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = prevstateno+var(0)-cond(var(0),10000,0)

[State 905069, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
triggerall = prevstateno = 905061
trigger1 = !gethitvar(isbound)
x = 0
y = const(size.mid.pos.y)
[State 905069, PosAdd: Adjust Head-to-Stand]
type = PosAdd
triggerall = prevstateno = 905062
trigger1 = !gethitvar(isbound)
x = 0
y = const(size.head.pos.y)

[State 905069, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
value = 5030

[State 905069, HitBy: SCA]
type = HitBy
trigger1 = 1
value = SCA
time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;======================================================================================================================================================
;Custom Hit States: Air Hits-Fall.Forward (Frozen) [905070-905079]
;======================================================================================================================================================
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.S1 [5070,0]
[Statedef 905070]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905070, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.S2 [5070,10]
[Statedef 905071]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905071, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.S3 [5070,20]
[Statedef 905072]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905072, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.M1 [5071,0]
[Statedef 905073]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905073, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.M2 [5071,10]
[Statedef 905074]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905074, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.M3 [5071,20]
[Statedef 905075]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905075, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.H1 [5072,0]
[Statedef 905076
type    = A
movetype= H
physics = N
ctrl = 0

[State 905076, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.H2 [5072,10]
[Statedef 905077]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905077, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Fall Fwd, Down.H3 [5072,20]
[Statedef 905078]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905078, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905079
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Fall Down Frozen/Still Hits, [5070-5079,XX]
[Statedef 905079]
type    = U
movetype= U
physics = U

[State 905079, ChangeAnim: Standard]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905079, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905079, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = prevstateno+var(1)
[State 905079, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = prevstateno+var(0)-cond(var(0),10000,0)

[State 905079, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
triggerall = prevstateno = [905073,905075]
trigger1 = !gethitvar(isbound)
x = const(size.mid.pos.x)
y = const(size.mid.pos.y)
[State 905079, PosAdd: Adjust Head-to-Stand]
type = PosAdd
triggerall = prevstateno = [905076,905078]
trigger1 = !gethitvar(isbound)
x = const(size.head.pos.x)
y = const(size.head.pos.y)

[State 905079, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
value = 5030

[State 905079, HitBy: SCA]
type = HitBy
trigger1 = 1
value = SCA
time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;======================================================================================================================================================
;Custom Hit States: Air Hits-Bounce (Frozen) [HitGround: 905100-905102][Bounce: 905105-905107]
;======================================================================================================================================================
; Custom HitState: Bounce, HitGround.S1 [5040,0]
[Statedef 905100]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905100, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905109
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Bounce, HitGround.M1 [5041,0]
[Statedef 905101]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905101, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905109
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Bounce, HitGround.H1 [5042,0]
[Statedef 905102]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905102, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905109
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Bounce, BounceUp.S1 [5040,20]
[Statedef 905105]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905105, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905109
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Bounce, BounceUp.M1 [5041,20]
[Statedef 905106]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905106, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905109
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: Bounce, BounceUp.H1 [5042,20]
[Statedef 905107]
type    = A
movetype= H
physics = N
ctrl = 0

[State 905107, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905109
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Bounce, HitGround Frozen/Still Hits, [5040-5049,0+20]
[Statedef 905109]
type    = U
movetype= U
physics = U

[State 905109, ChangeAnim: Standard]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(PrevStateNo-60)
value = prevstateno-60
[State 905109, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(PrevStateNo-60)
value = prevstateno-60

[State 905109, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = prevstateno+var(1)-60
[State 905109, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = prevstateno+var(0)-cond(var(0),10000,0)-60

[State 905109, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
triggerall = prevstateno = 905101 || prevstateno = 905106
trigger1 = !gethitvar(isbound)
x = const(size.mid.pos.y)
[State 905109, PosAdd: Adjust Head-to-Stand]
type = PosAdd
triggerall = prevstateno = 905102 || prevstateno = 905107
trigger1 = !gethitvar(isbound)
x = const(size.head.pos.y)

[State 905109, SelfState: Bounce]
type = SelfState
trigger1 = !gethitvar(isbound)
value = 5101;Fix this when I actually use it.

[State 905109, HitBy: SCA]
type = HitBy
trigger1 = 1
value = SCA
time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;======================================================================================================================================================
;Custom Hit States: LieDown Hits-LieDown (Frozen) [LieDown: 905110-905112]
;======================================================================================================================================================
; Custom HitState: LieDown, S1 [5040,10]
[Statedef 905110]
type    = L
movetype= H
physics = N
ctrl = 0

[State 905110, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905119
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: LieDown, M1 [5041,10]
[Statedef 905111]
type    = L
movetype= H
physics = N
ctrl = 0

[State 905111, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905119
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState: LieDown, H1 [5042,10]
[Statedef 905112]
type    = L
movetype= H
physics = N
ctrl = 0

[State 905112, ChangeState: Execute HitState]
type = ChangeState
trigger1 = !time
value = 905119
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Bounce, HitGround Frozen/Still Hits, [5040-5049,10]
[Statedef 905119]
type    = U
movetype= U
physics = U

[State 905119, ChangeAnim: Standard]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905119, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(PrevStateNo)
value = prevstateno
[State 905119, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = prevstateno+var(1)
[State 905119, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = prevstateno+var(0)-cond(var(0),10000,0)

[State 905119, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
triggerall = prevstateno = 905111
trigger1 = !gethitvar(isbound)
x = const(size.mid.pos.y)
[State 905119, PosAdd: Adjust Head-to-Stand]
type = PosAdd
triggerall = prevstateno = 905112
trigger1 = !gethitvar(isbound)
x = const(size.head.pos.y)

[State 905119, SelfState: LieDown]
type = SelfState
trigger1 = !gethitvar(isbound)
value = 5110;Fix this when I actually use it.

[State 905119, HitBy: SCA]
type = HitBy
trigger1 = 1
value = SCA
time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
;======================================================================================================================================================
;Custom Hit States: Dizzy
;======================================================================================================================================================
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Custom HitState Execute: Tired, [5300,XX]
[Statedef 905300]
type    = U
movetype= U
physics = U

[State 905300, ChangeAnim2: Standard-Self]
type = ChangeAnim
triggerall = !time
trigger1 = SelfAnimExist(5300)
value = 5300
[State 905300, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = !time
trigger1 = !SelfAnimExist(5300)
value = 5300
[State 905300, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 5300+var(1)
[State 905300, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 5300+var(0)-cond(var(0),10000,0)

[State 905300, StateTypeSet: A or S]
type = StateTypeSet
trigger1 = 1
statetype = cond(pos y != 0,A,S)

[State 905300, SelfState: Stance]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y = 0
value = 0
[State 905300, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y != 0
value = 51

[State 905300, HitBy: SCA]
type = null;HitBy
trigger1 = 1
value = SCA
time = 1

;======================================================================================================================================================
;Custom Hit States: Thrown
;======================================================================================================================================================
; Basic Over Shoulder Throw.A1 5030: 0,10,20,30
[Statedef 906030]
type    = A
movetype= H
physics = N
velset = facing*gethitvar(xvel),gethitvar(yvel)
ctrl = 0

[State 906030, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = stateno
[State 906030, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = stateno+var(1)
[State 906030, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = stateno+var(0)-cond(var(0),10000,0)

[State 906030, VelSet]
type = VelSet
trigger1 = pos y >= 0
y = 0
[State 906030, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 906030, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 906030, null;LifeAdd: Reduce]
type = null;LifeAdd
trigger1 = pos y >= 0
value = -50
persistant = 0

[State 906030, SelfState]
type = SelfState
trigger1 = pos y >= 0
value = 5100
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Basic Over Shoulder Throw.A2 5030: 0,10,20,30,40
[Statedef 906031]
type    = A
movetype= H
physics = N
velset = facing*gethitvar(xvel),gethitvar(yvel)
ctrl = 0

[State 906031, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = stateno
[State 906031, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = stateno+var(1)
[State 906031, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = stateno+var(0)-cond(var(0),10000,0)

[State 906031, VelSet]
type = VelSet
trigger1 = pos y >= 0
y = 0
[State 906031, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 906031, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 906031, null;LifeAdd: Reduce]
type = null;LifeAdd
trigger1 = pos y >= 0
value = -50
persistant = 0

[State 906031, SelfState]
type = SelfState
trigger1 = pos y >= 0
value = 5100
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Basic Over Shoulder Throw.A3 5030: 0,10,20,30,40,50
[Statedef 906032]
type    = A
movetype= H
physics = N
velset = facing*gethitvar(xvel),gethitvar(yvel)
ctrl = 0

[State 906032, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = stateno
[State 906032, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = stateno+var(1)
[State 906032, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = stateno+var(0)-cond(var(0),10000,0)

[State 906032, VelSet]
type = VelSet
trigger1 = pos y >= 0
y = 0
[State 906032, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 906032, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 906032, null;LifeAdd: Reduce]
type = null;LifeAdd
trigger1 = pos y >= 0
value = -50
persistant = 0

[State 906032, SelfState]
type = SelfState
trigger1 = pos y >= 0
value = 5100
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Basic Over Shoulder Throw.B1 5030: 10,20,30
[Statedef 906040]
type    = A
movetype= H
physics = N
velset = facing*gethitvar(xvel),gethitvar(yvel)
ctrl = 0

[State 906040, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = stateno
[State 906040, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = stateno+var(1)
[State 906040, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = stateno+var(0)-cond(var(0),10000,0)

[State 906040, VelSet]
type = VelSet
trigger1 = pos y >= 0
y = 0
[State 906040, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 906040, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 906040, null;LifeAdd: Reduce]
type = null;LifeAdd
trigger1 = pos y >= 0
value = -50
persistant = 0

[State 906040, SelfState]
type = SelfState
trigger1 = pos y >= 0
value = 5100
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Basic Over Shoulder Throw.B2 5030: 10,20,30,40
[Statedef 906041]
type    = A
movetype= H
physics = N
velset = facing*gethitvar(xvel),gethitvar(yvel)
ctrl = 0

[State 906041, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = stateno
[State 906041, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife" || authorname = "Chrono_Strife&Jedi&Benhazard" || authorname = "Chrono_Strife and BenHazard" || authorname = "Chrono_Strife and Neocide"
value = stateno+var(1)
[State 906041, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = stateno+var(0)-cond(var(0),10000,0)

[State 906041, VelSet]
type = VelSet
trigger1 = pos y >= 0
y = 0
[State 906041, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 906041, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 906041, null;LifeAdd: Reduce]
type = null;LifeAdd
trigger1 = pos y >= 0
value = -50
persistant = 0

[State 906041, SelfState]
type = SelfState
trigger1 = pos y >= 0
value = 5100
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Basic Over Shoulder Throw.B3 5030: 10,20,30,40,50
[Statedef 906042]
type    = A
movetype= H
physics = N
velset = facing*gethitvar(xvel),gethitvar(yvel)
ctrl = 0

[State 906042, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = stateno
[State 906042, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = stateno+var(1)
[State 906042, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = stateno+var(0)-cond(var(0),10000,0)

[State 906042, VelSet]
type = VelSet
trigger1 = pos y >= 0
y = 0
[State 906042, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 906042, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 906042, null;LifeAdd: Reduce]
type = null;LifeAdd
trigger1 = pos y >= 0
value = -50
persistant = 0

[State 906042, SelfState: HIT_BOUNCE]
type = SelfState
trigger1 = pos y >= 0
value = 5100
;======================================================================================================================================================
;Custom Hit States: Wall Bounce
;======================================================================================================================================================
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Wall Bounce: Part 1 - Hit Wall
[Statedef 907000]
type = A
movetype= H
physics = N

[State 907000, ChangeAnim2]
type = ChangeAnim2
trigger1 = !time
value = 907000
[State 907000, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = 907000+var(1)
[State 907000, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = 907000+var(0)-cond(var(0),10000,0)

[State 907000, PosFreeze: XY]
type = PosFreeze
trigger1 = 1
x = 1
y = 1

[State 907000, Screenbound: Freeze]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0

[State 907000, ChangeState: Next]
type = ChangeState
trigger1 = time >= cond(GetHitVar(fall.envshake.ampl)>0,GetHitVar(fall.envshake.ampl),8) ;fall.envshake.ampl from hitdef used as a time changestate
value = 907001
;------------------------------------------------------------------------------------------------------------------------------------------------------
; Wall Bounce: Part 2 - Bounce Off Wall
[Statedef 907001]
type = A
movetype= H
physics = N
velset = 3.2,-5.0

[State 907001, ChangeAnim2]
type = ChangeAnim2
trigger1 = !time
value = 907001

[State 907001, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 907001, ChangeAnim2: Fall.A1]
type = ChangeAnim2
trigger1 = !time
value = 906030
[State 907001, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = 906030+var(1)
[State 907001, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = 906030+var(0)-cond(var(0),10000,0)

[State 907001, HitGround]
type = SelfState
trigger1 = (Vel y > 0) && (Pos y >= 0)
value = 5100
;======================================================================================================================================================
;Uncommon Custom Hit States
;======================================================================================================================================================
; TRUNKZ: Buster Slam - Thrown
[Statedef 909910]
type    = A
movetype= H
physics = N
velset =cond(gethitvar(xvel),facing*gethitvar(xvel),-12),cond(gethitvar(yvel),gethitvar(yvel),-4.4)

[State 909910, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
trigger1 = !time
x = -const(size.mid.pos.x)
y = -const(size.mid.pos.y)

[State 909910, ScreenBound: NoFollow]
type = ScreenBound
trigger1 = time>6
movecamera = 0,0
value	= 1

[State 909910, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = stateno
[State 909910, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = stateno+var(1)
[State 909910, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = stateno+var(0)-cond(var(0),10000,0)

[State 909910, VelSet]
type = VelSet
trigger1 = pos y >= 0 && time
trigger2 = pos y >= 0 && prevstateno = stateno
y = 0
[State 909910, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 909910, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 909910, SelfState: HIT_BOUNCE]
type = SelfState
trigger1 = pos y >= 0 && time
trigger2 = pos y >= 0 && prevstateno = stateno
value = 5100

[State 909910, ChangeState: HitWall]
type = ChangeState
trigger1 = BackEdgeBodyDist <= 0;abs(const(size.mid.pos.x))
trigger2 = FrontEdgeBodyDist <= 0;abs(const(size.mid.pos.x))
value = 907000
;------------------------------------------------------------------------------------------------------------------------------------------------------
; TRUNKZ: Burning Attack/Big Bang Attack - Elbow Rush Hit State
[Statedef 909920]
type    = U
movetype= U
physics = N

[State 909920, Screenbound: Freeze]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0

[State 909920, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = 905012
[State 909920, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 905012+var(1)
[State 909920, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 905012+var(0)-cond(var(0),10000,0)

[State 909920, StateTypeSet: A or S]
type = StateTypeSet
trigger1 = !gethitvar(isbound)
statetype = cond(pos y != 0,A,S)

[State 909920, ChangeState: Next: HitWall]
type = ChangeState
trigger1 = backedgebodydist <= 0
value = 909921

[State 909920, SelfState: HitS_Slide]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y = 0
value = 5001
[State 905020, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y != 0
value = 5030

;[State 909920, HitBy: SCA]
;type = HitBy
;trigger1 = 1
;value = SCA
;time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
; TRUNKZ: Burning Attack/Big Bang Attack - Elbow Rush Hit State 2 Hit Wall
[Statedef 909921]
type    = U
movetype= U
physics = N

[State 909921, Screenbound: Freeze]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0

[State 909921, ChangeAnim2: LowHit3]
type = ChangeAnim2
trigger1 = !time
value =  905012
[State 909921, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 905012+var(1)
[State 909921, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 905010+var(0)-cond(var(0),10000,0)

[State 909921, ChangeAnim2: LowHit2]
type = ChangeAnim2
trigger1 = time=6
value =  905011
[State 909921, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = time=6
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 905011+var(1)
[State 909921, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = time=6
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 905011+var(0)-cond(var(0),10000,0)

[State 909921, ChangeAnim2: LowHit1]
type = ChangeAnim2
trigger1 = time=10
value =  905010
[State 909921, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = time=10
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 905010+var(1)
[State 909921, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = time=10
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 905010+var(0)-cond(var(0),10000,0)

[State 909921, StateTypeSet: A or S]
type = StateTypeSet
trigger1 = !gethitvar(isbound)
statetype = cond(pos y != 0,A,S)

[State 909921, SelfState: HitS_Slide]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y = 0
value = 5001
[State 905021, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y != 0
value = 5030

;[State 909921, HitBy: SCA]
;type = HitBy
;trigger1 = 1
;value = SCA
;time = 1
;------------------------------------------------------------------------------------------------------------------------------------------------------
; TRUNKZ: Burning Attack/Big Bang Attack - Dizzy
[Statedef 909923]
type    = U
movetype= U
physics = U
velset =facing*gethitvar(xvel),0

[State 909923, VelSet]
type = VelSet
trigger1 = 1
x = floor(vel x*0.23)

[State 909923, ChangeAnim2: LowHit3]
type = ChangeAnim2
trigger1 = !time
value =  905012
[State 909923, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 905012+var(1)
[State 909923, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 905012+var(0)-cond(var(0),10000,0)

[State 909923, ChangeAnim2: LowHit2]
type = ChangeAnim2
trigger1 = time=6
value =  905011
[State 909923, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = time=6
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 905011+var(1)
[State 909923, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = time=6
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 905011+var(0)-cond(var(0),10000,0)

[State 909923, ChangeAnim2: LowHit1]
type = ChangeAnim2
trigger1 = time=10
value =  905010
[State 909923, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = time=10
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 905010+var(1)
[State 909923, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = time=10
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 905010+var(0)-cond(var(0),10000,0)

[State 909923, ChangeAnim2: Standard-Self]
type = ChangeAnim
triggerall = time=14
trigger1 = SelfAnimExist(5300)
value = 5300
[State 909923, ChangeAnim2: Standard]
type = ChangeAnim2
triggerall = time=14
trigger1 = !SelfAnimExist(5300)
value = 5300
[State 909923, ChangeAnim2: AltCostume-Trunks]
type = ChangeAnim2
triggerall = time=14
trigger1 = name = "Trunks" && authorname = "Chrono_Strife&Jedi&Benhazard"
value = 5300+var(1)
[State 909923, ChangeAnim2: AltCostume-Krillin]
type = ChangeAnim2
triggerall = time=14
trigger1 = name = "Krillin" && authorname = "Chrono_Strife"
value = 905300+var(0)-cond(var(0),10000,0)

[State 909923, StateTypeSet: A or S]
type = StateTypeSet
trigger1 = 1
statetype = cond(pos y != 0,A,S)

[State 909923, SelfState: Stance]
type = SelfState
trigger1 = time >= 320
trigger1 = pos y = 0
value = 0
[State 909923, SelfState: Fall]
type = SelfState
trigger1 = time >= 320
trigger1 = pos y != 0
value = 51
;------------------------------------------------------------------------------------------------------------------------------------------------------
; TRUNKZ: Heat Dome Push
[Statedef 909930]
type    = A
movetype= H
physics = N
velset =cond(gethitvar(xvel),facing*gethitvar(xvel),-12),cond(gethitvar(yvel),gethitvar(yvel),-4.4)

[State 909930, PosAdd: Adjust Mid-to-Stand]
type = PosAdd
trigger1 = !time
x = -const(size.mid.pos.x)
y = 0;-const(size.mid.pos.y)

[State 909930, ScreenBound: NoFollow]
type = ScreenBound
trigger1 = 1
movecamera = 0,1
value	= 0

[State 909930, ChangeAnim2: Standard]
type = null;ChangeAnim2
trigger1 = !time
value = stateno
[State 909930, ChangeAnim2: AltCostume: Trunks]
type = null;ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = stateno+var(1)
[State 909930, ChangeAnim2: AltCostume: Krillin]
type = null;ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = stateno+var(0)-cond(var(0),10000,0)

[State 909930, VelSet]
type = VelSet
trigger1 = pos y >= 0 && time
trigger2 = pos y >= 0 && prevstateno = stateno
y = 0
[State 909930, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 909930, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 909930, SelfState: HIT_BOUNCE]
type = SelfState
trigger1 = pos y >= 0 && time
trigger2 = pos y >= 0 && prevstateno = stateno
value = 5100

[State 909930, ChangeState: HitWall]
type = ChangeState
trigger1 = BackEdgeBodyDist <= 0;abs(const(size.mid.pos.x))
trigger2 = FrontEdgeBodyDist <= 0;abs(const(size.mid.pos.x))
value = 907000
;------------------------------------------------------------------------------------------------------------------------------------------------------
; TRUNKZ: Heat Dome Throw (Anim:906031)
[Statedef 909931]
type    = A
movetype= H
physics = N
velset = facing*gethitvar(xvel),gethitvar(yvel)
ctrl = 0

[State 909931, ScreenBound]
type = ScreenBound
trigger1 = 1
movecamera = 0,0;cond(vel y>5.0,0,1)
value	= 0
ignorehitpause = 1
supermovetime = 65535
pausemovetime = 65535

[State 909931, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = 906031
[State 909931, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = 906031+var(1)
[State 909931, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = 906031+var(0)-cond(var(0),10000,0)

[State 909931, VelSet]
type = VelSet
trigger1 = pos y >= 0
y = 0
[State 909931, PosSet]
type = PosSet
trigger1 = pos y >= 0
y = 0
[State 909931, Gravity]
type = VelAdd
trigger1 = pos y < 0
y = GetHitVar(yaccel)

[State 909931, SelfState]
type = SelfState
trigger1 = pos y >= 0
value = 5100
;----------------------------------------------------------------------------
; Get Smashed/Thrown In To Ground State, Create Hole (Used by Perfect Cell and 16 v2.0)
[Statedef 997600]
type    = A
movetype= H
physics = N
velset = facing*gethitvar(xvel),gethitvar(yvel);0,10
ctrl = 0

[State 997600, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = 905032
[State 997600, ChangeAnim2: AltCostume: Trunks]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Trunks"
trigger1 = authorname = "Chrono_Strife&Jedi&Benhazard"
value = 905032+var(1)
[State 997600, ChangeAnim2: AltCostume: Krillin]
type = ChangeAnim2
triggerall = !time
trigger1 = name = "Krillin"
trigger1 = authorname = "Chrono_Strife"
value = 905032+var(0)-cond(var(0),10000,0)

[State 997600, PosSet]
type = PosSet
trigger1 = pos y > 12
y = 12
[State 997600, State]
type = ChangeState
trigger1 = pos y = 12
value = 997601
;----------------------------------------------------------------------------
; Get Smashed/Thrown In To Ground State, Underground/Vanished (Used by Perfect Cell and 16 v2.0)
[Statedef 997601]
type    = A
movetype= H
physics = N
velset = 0,0

[State 997601, LifeAdd: Damage-HitGround]
type = LifeAdd
trigger1=time=0
value = -30
[State 997601, LifeAdd: DamageOverTime]
type = LifeAdd
trigger1=time%5=0
value = -1

[State 997601, ChangeAnim2: Invisible-NoAnim]
type = ChangeAnim2
trigger1 = !time
value = 69999

[State 997601, ChangeState: Next]
type = ChangeState
trigger1 = time = 320
value = 997602

[State 997601, PosSet]
type = PosSet
trigger1 = 1
y = 12
;----------------------------------------------------------------------------
; Get Smashed/Thrown In To Ground State, Just Before Being Blasted Out of Ground (Used by Perfect Cell and 16 v2.0)
[Statedef 997602]
type    = A
movetype= H
physics = N
velset = 0,0

[State 997602, ChangeState: Next]
type = ChangeState
trigger1 = time = 9
value = 997603

[State 997602, PosSet]
type = PosSet
trigger1 = 1
y = 12
;----------------------------------------------------------------------------
; Get Smashed/Thrown In To Ground State, Blasted Out of Ground (replace this state with 905050)
[Statedef 997603]
type    = A
movetype= H
physics = N
velset = 0,-15

[State 997603, ChangeAnim2: FallUp]
type = ChangeAnim2
trigger1 = !time
value = 905050

[State 997603, LifeAdd: Damage-BlastedFromGround]
type = LifeAdd
trigger1 = !time
value = -66

[State 997603, PosSet]
type = PosSet
trigger1 = !time
y = 0

[State 997603, P2Anim]
type = ChangeAnim2
trigger1 = Vel Y >= ifelse(anim = 5050, 1, -2)
value = 5061
persistent = 0

[State 997603, Gravity]
type = Gravity
trigger1 = 1

[State 997603, PosSet]
type = PosSet
triggerall = time > 0
trigger1 = pos y >= 0
y = 0

[State 997603, Hit ground]
type = SelfState
triggerall = time > 0
trigger1 = pos y = 0
value = 5100
;------------------------------------------------------------------------------------------------------------------------------------------------------
; TEST: Pancake (testing something for Neocide)
[Statedef 909999]
type    = U
movetype= U
physics = N

[State 909999, Screenbound: Freeze]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0

[State 909999, ChangeAnim2: Standard]
type = ChangeAnim2
trigger1 = !time
value = 0

[State 909999, StateTypeSet: A or S]
type = StateTypeSet
trigger1 = !gethitvar(isbound)
statetype = cond(pos y != 0,A,S)

[State 909999, SelfState: HitS_Slide]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y = 0
value = 5001
[State 90999, SelfState: Fall]
type = SelfState
trigger1 = !gethitvar(isbound)
trigger1 = pos y != 0
value = 5030

[State 909999, Explod: Pancake Effect]
type = Explod
trigger1 = 1
anim = anim ;anim can be set to a "required state anim" liek the lie down/dead frame
id = 909999
Postype = p1;p1 is actually p2, remember this is a custom state
Pos = 80,0;i offset it by 80 for  the screenshot
sprpriority = -4
Bindtime = 0
removetime = 1;not sure how to handle remove times for the explods, so i set it to spawn and replace it every tick
removeongethit=1
ownpal = 0
scale = 1.3,1.0
angle = -10
xangle = 80;this is the mugen 1.1 xangle, that rotates the explod aroudn the x axis, 0 will be standing up, 90 will be very flat. no idea what the limits are, 3D has always hurts my brain
