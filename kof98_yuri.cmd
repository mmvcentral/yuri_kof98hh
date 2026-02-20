;=====================================================================
;  CMD File For "Yuri"	                                Made By H"
;                                       Ver. 1.10           
;=====================================================================

;=====================================================================
; Definition of the Commands
;=====================================================================

;-| Super Motions |---------------------------------------------------
[Command]
name = "Hien Hou Ou Kyaku_MAX"
command = ~D, DF, F, DF, D, DB, B, a+b
time = 28

[Command]
name = "Hien Hou Ou Kyaku_a"
command = ~D, DF, F, DF, D, DB, B, a
time = 28

[Command]
name = "Hien Hou Ou Kyaku_b"
command = ~D, DF, F, DF, D, DB, B, b
time = 28

[Command]
name = "Haou Shoko Ken_MAX"
command = ~F, B, DB, D, DF, F, x+y
time = 25

[Command]
name = "Haou Shoko Ken_x"
command = ~F, B, DB, D, DF, F, x
time = 25

[Command]
name = "Haou Shoko Ken_y"
command = ~F, B, DB, D, DF, F, y
time = 25

[Command]
name = "Hien Rekkou_MAX"
command = ~D, DF, F, D, DF, F, x+y
time = 25

[Command]
name = "Hien Rekkou_x"
command = ~D, DF, F, D, DF, F, x
time = 25

[Command]
name = "Hien Rekkou_y"
command = ~D, DF, F, D, DF, F, y
time = 25

;-| Special Motions |-------------------------------------------------
[Command]
name = "Hyakuretsu Binta_a"
command = ~F, DF, D, DB, B, a
time = 28

[Command]
name = "Hyakuretsu Binta_b"
command = ~F, DF, D, DB, B, b
time = 28

[Command]
name = "Kuuga_x"
command = ~F, D, DF, x

[Command]
name = "Kuuga_y"
command = ~F, D, DF, y

[Command]
name = "Ko Ou Ken_x"
command = ~D, DF, F, x

[Command]
name = "Ko Ou Ken_y"
command = ~D, DF, F, y

[Command]
name = "Raioh-Ken_a"
command = ~D, DF, F, a

[Command]
name = "Raioh-Ken_b"
command = ~D, DF, F, b

[Command]
name = "Saiha_x"
command = ~D, DB, B, x

[Command]
name = "Saiha_y"
command = ~D, DB, B, y

[Command]
name = "Hien Senpuu Kyaku_a"
command = ~D, DB, B, a

[Command]
name = "Hien Senpuu Kyaku_b"
command = ~D, DB, B, b

;-| Double Tap |------------------------------------------------------
[Command]
name = "FF";Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB";Required (do not remove)
command = B, B
time = 10

;-| 2/3 Button Combination |------------------------------------------
[Command]
name = "recovery";Required (do not remove)
command = a+x
time = 1

[Command]
name = "Escape"
command = a+x
time = 1

[Command]
name = "MAX"
command = a+y
time = 1

[Command]
name = "by"
command = b+y
time = 1

;-| Dir + Button |----------------------------------------------------
[Command]
name = "fwd_b"
command = /F,b
time = 1

[Command]
name = "fwd_y"
command = /F,y
time = 1

[Command]
name = "back_b"
command = /B,b
time = 1

[Command]
name = "back_y"
command = /B,y
time = 1

[Command]
name = "Tsubame Yoku"
command = /F,a
time = 1

[Command]
name = "q_back"
command = /B, a+x
time = 1

;-| Single Button |---------------------------------------------------
[Command]
name = "x"
command = x
time = 1

[Command]
name = "a"
command = a
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "s"
command = s
time = 1

[Command]
name = "random"
command = x
time = 1

[Command]
name = "random"
command = a
time = 1

[Command]
name = "random"
command = y
time = 1

[Command]
name = "random"
command = b
time = 1

[Command]
name = "random"
command = c
time = 1

[Command]
name = "random"
command = z
time = 1

[Command]
name = "random"
command = s
time = 1

;-| Hold Button |-----------------------------------------------------
[Command]
name = "hold_x"
command = /x
time = 1

[Command]
name = "hold_a"
command = /a
time = 1

[Command]
name = "hold_y"
command = /y
time = 1

[Command]
name = "hold_b"
command = /b
time = 1

[Command]
name = "hold_c"
command = /c
time = 1

[Command]
name = "hold_z"
command = /z
time = 1

[Command]
name = "hold_s"
command = /s
time = 1

;-| Hold Dir |--------------------------------------------------------
[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup";Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

[Command]
name = "holdupfwd"
command = /UF
time = 1

;=====================================================================
; State Entry for Commands
;=====================================================================

[Statedef -1]

;=====================================================================
; キャンセル設定
;=====================================================================
;------------------------ キャンセル設定リセット
[State -1]
type = varset
trigger1 = var(40)
var(40) = 0
;------------------------ スーパーキャンセル
[State -1]
type = varset
triggerall = RoundState = 2
triggerall = !var(40)
triggerall = MoveContact && movetype = A
trigger1  = 0
var(40) = -1
ignorehitpause = 1
;------------------------ ダッシュキャンセル
[State -1]
type = varset
triggerall = RoundState = 2
trigger1 = !var(40)
trigger1 = StateNo = 100
var(40) = 1
;------------------------ 特殊技キャンセル
[State -1]
type = varset
triggerall = RoundState = 2
triggerall = !var(40)
trigger1  = MoveContact && (StateNo = 200 || StateNo = 215 && AnimElem =4,<0 || StateNo = 205 || StateNo = 235 || StateNo = 245)
trigger2  = MoveContact && (StateNo = 400 || StateNo = 410 && AnimElem =3,<0 || StateNo = 440 || StateNo = 500 || StateNo = 730)
var(40) = 2
ignorehitpause = 1

;=====================================================================
; CPU Function
;=====================================================================
;
;=====================================================================
; Super Arts
;=====================================================================

;---------------------------------------------------------------------
; 覇王翔吼拳【MAX版】
[State -1]
type = ChangeState
value = 3220
trigger1 = Command = "Haou Shoko Ken_MAX" || var(10) = 7
trigger1 = var(30)=0 && Power >= 2000 &&var(47)=0
trigger2 = Command = "Haou Shoko Ken_MAX" || Command = "Haou Shoko Ken_x" || Command = "Haou Shoko Ken_y" || var(10) = [7,9]
trigger2 = var(30)=1 && Power >= 1000 && var(47) = 1 || var(30)=2 && Life <= 333 && var(47) = 1
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))

;---------------------------------------------------------------------
; 覇王翔吼拳・強【ノーマル版】
;------------------------
[State -1]
type = ChangeState
value = 3210
triggerall = Command = "Haou Shoko Ken_y" || var(10) = 9
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))
trigger1 = var(30)=0 && Power >= 1000 && var(47)=0
trigger2 = var(30)=1 && (Power >= 1000 && var(47)=0 || Power < 1000 && var(47) = 1)
trigger3 = var(30)=2 && (Life <= 333 && var(47)=0 || Life > 333 && var(47) = 1)

;---------------------------------------------------------------------
; 覇王翔吼拳・弱【ノーマル版】
;------------------------
[State -1]
type = ChangeState
value = 3200
triggerall = Command = "Haou Shoko Ken_MAX" || Command = "Haou Shoko Ken_x"  || (var(10) = [7,8])
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))
trigger1 = var(30)=0 && Power >= 1000 && var(47)=0
trigger2 = var(30)=1 && (Power >= 1000 && var(47)=0 || Power < 1000 && var(47) = 1)
trigger3 = var(30)=2 && (Life <= 333 && var(47)=0 || Life > 333 && var(47) = 1)

;---------------------------------------------------------------------
; 飛燕鳳凰脚・強【MAX】
[State -1]
type = ChangeState
value = 3060
trigger1 = Command = "Hien Hou Ou Kyaku_b" || var(10) = 3
trigger1 = var(30)=1 && Power >= 1000 && var(47) = 1 || var(30)=2 && Life <= 333 && var(47) = 1
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))

;---------------------------------------------------------------------
; 飛燕鳳凰脚・弱【MAX】
[State -1]
type = ChangeState
value = 3050
trigger1 = Command = "Hien Hou Ou Kyaku_MAX" || var(10) = 1
trigger1 = var(30)=0 && Power >= 2000 &&var(47)=0
trigger2 = Command = "Hien Hou Ou Kyaku_MAX" || Command = "Hien Hou Ou Kyaku_a" || var(10) = [1,2]
trigger2 = var(30)=1 && Power >= 1000 && var(47) = 1 || var(30)=2 && Life <= 333 && var(47) = 1
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))

;---------------------------------------------------------------------
; 飛燕鳳凰脚・強【ノーマル版】
;------------------------
[State -1]
type = ChangeState
value = 3010
triggerall = Command = "Hien Hou Ou Kyaku_b" || var(10) = 3
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))
trigger1 = var(30)=0 && Power >= 1000 && var(47)=0
trigger2 = var(30)=1 && (Power >= 1000 && var(47)=0 || Power < 1000 && var(47) = 1)
trigger3 = var(30)=2 && (Life <= 333 && var(47)=0 || Life > 333 && var(47) = 1)

;---------------------------------------------------------------------
; 飛燕鳳凰脚・弱【ノーマル版】
;------------------------
[State -1]
type = ChangeState
value = 3000
triggerall = Command = "Hien Hou Ou Kyaku_MAX" || Command = "Hien Hou Ou Kyaku_a"  || (var(10) = [1,2])
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))
trigger1 = var(30)=0 && Power >= 1000 && var(47)=0
trigger2 = var(30)=1 && (Power >= 1000 && var(47)=0 || Power < 1000 && var(47) = 1)
trigger3 = var(30)=2 && (Life <= 333 && var(47)=0 || Life > 333 && var(47) = 1)

;---------------------------------------------------------------------
; 飛燕烈孔／滅鬼斬空牙（芯！ちょうアッパー）【MAX版】
[State -1]
type = ChangeState
value = IfElse(var(19) = 1,3150,3350)
trigger1 = Command = "Hien Rekkou_MAX" || var(10) = 4
trigger1 = var(30)=0 && Power >= 2000 &&var(47)=0
trigger2 = Command = "Hien Rekkou_MAX" || Command = "Hien Rekkou_x" || Command = "Hien Rekkou_y" || var(10) = [4,6]
trigger2 = var(30)=1 && Power >= 1000 && var(47) = 1 || var(30)=2 && Life <= 333 && var(47) = 1
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))

;---------------------------------------------------------------------
; 飛燕烈孔／滅鬼斬空牙（芯！ちょうアッパー）【ノーマル版】
[State -1]
type = ChangeState
value = IfElse(var(19) = 1,3100,3300)
triggerall = Command = "Hien Rekkou_MAX" || Command = "Hien Rekkou_x" || Command = "Hien Rekkou_y"  || (var(10) = [4,6])
triggerall = StateType != A && (Ctrl || (var(40)=[1,3]))
trigger1 = var(30)=0 && Power >= 1000 && var(47)=0
trigger2 = var(30)=1 && (Power >= 1000 && var(47)=0 || Power < 1000 && var(47) = 1)
trigger3 = var(30)=2 && (Life <= 333 && var(47)=0 || Life > 333 && var(47) = 1)

;=====================================================================
; Special Arts 
;=====================================================================

;---------------------------------------------------------------------
; 百烈びんた・弱
[State -1]
type = ChangeState 
value = 1400
triggerall= Command = "Hyakuretsu Binta_a" || var(10) = 10
triggerall= StateType != A && var(19) = 1
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 百烈びんた・強
[State -1]
type = ChangeState 
value = 1450
triggerall= Command = "Hyakuretsu Binta_b" || var(10) = 11
triggerall= StateType != A && var(19) = 1
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 空牙（ユリちょうアッパー）・弱
[State -1]
type = ChangeState 
value = 1100
triggerall= Command = "Kuuga_x" || var(10) = 12
triggerall= StateType != A && var(19) = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 空牙（ユリちょうアッパー）・強
[State -1]
type = ChangeState 
value = 1110
triggerall= Command = "Kuuga_y" || var(10) = 13
triggerall= StateType != A && var(19) = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 裏空牙（ダブルユリちょうアッパー）
;---------------------------
[State -1]
type = ChangeState
value = 1150
triggerall= var(10)=12 || var(10)=13
trigger1  = StateNo = 1115 && Time = 1

;---------------------------------------------------------------------
; 虎煌拳・弱
[State -1]
type = ChangeState 
value = IfElse(var(19) = 1,1800,1000)
triggerall= Command = "Ko Ou Ken_x" || var(10) = 14
triggerall= StateType != A && NumProj = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 虎煌拳・強
[State -1]
type = ChangeState 
value = IfElse(var(19) = 1,1810,1010)
triggerall= Command = "Ko Ou Ken_y" || var(10) = 15
triggerall= StateType != A && NumProj = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])


;---------------------------------------------------------------------
; 雷煌拳・弱
[State -1]
type = ChangeState 
value = IfElse(var(19) = 1,1700,1200)
triggerall= Command = "Raioh-Ken_a" || var(10) = 16
triggerall= StateType != A && NumProj = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 雷煌拳・強
[State -1]
type = ChangeState 
value = IfElse(var(19) = 1,1710,1210)
triggerall= Command = "Raioh-Ken_b" || var(10) = 17
triggerall= StateType != A && NumProj = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 砕破・弱
[State -1]
type = ChangeState 
value = 1300
triggerall= Command = "Saiha_x" || var(10) = 18
triggerall= StateType != A && var(19) = 1 && NumProj = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 砕破・強
[State -1]
type = ChangeState 
value = 1310
triggerall= Command = "Saiha_y" || var(10) = 19
triggerall= StateType != A && var(19) = 1 && NumProj = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 飛燕疾風拳（ユリちょうナックル）・弱
[State -1]
type = ChangeState 
value = 1500
triggerall= Command = "Saiha_x" || var(10) = 18
triggerall= StateType != A && var(19) = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 飛燕疾風拳（ユリちょうナックル）・強
[State -1]
type = ChangeState 
value = 1510
triggerall= Command = "Saiha_y" || var(10) = 19
triggerall= StateType != A && var(19) = 0
trigger1 = Ctrl || (var(40)=[1,3])
ignorehitpause = (var(40) = [1,3])

;---------------------------------------------------------------------
; 飛燕旋風脚（ユリちょう回し蹴り）・弱
[State -1]
type = ChangeState 
value = 1600
triggerall= Command = "Hien Senpuu Kyaku_a" && var(19) = 0
trigger1 = StateType != A && (Ctrl = 1 || StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))
trigger2  = MoveContact && (StateNo = 200 || StateNo = 205 || StateNo = 215 || StateNo = 235 || StateNo = 245)
trigger3  = MoveContact && (StateNo = 400 || StateNo = 410 || StateNo = 440)
trigger4  = MoveContact && (StateNo = 500 || StateNo = 710 || StateNo = 720)

;---------------------------------------------------------------------
; 飛燕旋風脚（ユリちょう回し蹴り）・強
[State -1]
type = ChangeState 
value = 1610
triggerall= Command = "Hien Senpuu Kyaku_b" && var(19) = 0
trigger1 = StateType != A && (Ctrl = 1 || StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))
trigger2  = MoveContact && (StateNo = 200 || StateNo = 205 || StateNo = 215 || StateNo = 235 || StateNo = 245)
trigger3  = MoveContact && (StateNo = 400 || StateNo = 410 || StateNo = 440)
trigger4  = MoveContact && (StateNo = 500 || StateNo = 710 || StateNo = 720)

;=====================================================================
; Basic Animation
;=====================================================================

;---------------------------------------------------------------------
;RunFwd
[State -1]
type = ChangeState
value = IfElse(var(30) = 2,110,100)
trigger1 = Command = "FF" && StateType = S && Ctrl = 1

;---------------------------------------------------------------------
;RunBack
[State -1]
type = ChangeState
value = 105
trigger1 = Command = "BB" && StateType = S && Ctrl = 1

;=====================================================================
; 2/3 Buttons
;=====================================================================
;---------------------------------------------------------------------
; パワーため
[State -1]
type = ChangeState
value = 4300
triggerall= var(59)=0
triggerall = Command="hold_x" && Command="hold_y" && Command="hold_a"
triggerall = command != "holddown"
triggerall = fvar(1) < 80 && var(47) = 0
trigger1 = statetype != A && ctrl && var(30) = 2 && var(36)=0

;---------------------------------------------------------------------------
; パワーMAXモード発動
[State -1]
type = ChangeState
value = 4200
triggerall= var(59)=0
triggerall = command = "MAX" 
triggerall = power >= 1000 && var(47) = 0 && var(30) = 1
trigger1 = ctrl && statetype != A
trigger2 = var(40)=1

;=====================================================================
; Basic Throws
;=====================================================================

;---------------------------------------------------------------------
; 鬼はりて（Ｐ通常投げ）
[State -1]
type = ChangeState
value = 800
triggerall = StateType = S && Ctrl = 1
triggerall = P2MoveType != H && !P2StateType = A
trigger1 = Command = "fwd_y" && P2BodyDist X < 8
trigger2 = Command = "back_y" && P2BodyDist X < 8

;---------------------------------------------------------------------
; さいれんと投げ（Ｋ通常投げ）
[State -1]
type = ChangeState
value = 850
triggerall = StateType = S && Ctrl = 1
triggerall = P2MoveType != H && !P2StateType = A
trigger1 = Command = "fwd_b" && P2BodyDist X < 8
trigger2 = Command = "back_b" && P2BodyDist X < 8

;---------------------------------------------------------------------
; 燕落し（空中投げ）
[State -1]
type = ChangeState
value = 900
triggerall = StateType = A && Ctrl = 1
triggerall = P2MoveType != H && P2StateType = A
trigger1 = (Command = "holdfwd" || Command = "holdup" || Command = "holdback") && (Command = "b" || Command = "y" )
trigger1 = P2BodyDist X < 20

;---------------------------------------------------------------------
; Special Attacks , Moves and so on.
;---------------------------------------------------------------------
; 地上ふっとばし攻撃
[State -1]
type = ChangeState
value = 500
triggerall = Command = "by"
trigger1 = StateType != A && (Ctrl || var(40)=1)

;---------------------------------------------------------------------
; 空中ふっとばし攻撃
[State -1]
type = ChangeState
value = 510
triggerall = Command = "by"
trigger1 = StateType = A && Ctrl

;---------------------------------------------------------------------
; ガードキャンセル緊急回避動作（前・後）
[State -1]
type = ChangeState
value = 4050
triggerall = Command = "recovery"
triggerall = (Power >= 1000 || (var(30) = 2 && fvar(0) > 0)) && StateType != A
trigger1 = (StateNo = 150 || StateNo = 152)

;---------------------------------------------------------------------
; ガードキャンセル吹っ飛ばし攻撃
[State -1]
type = ChangeState
value = 4500
triggerall = Command = "by"
triggerall = (Power >= 1000 || (var(30) = 2 && fvar(0) > 0)) && StateType != A
trigger1 = (StateNo = 150 || StateNo = 152)

;---------------------------------------------------------------------
; 緊急回避動作（前）
[State -1]
type = ChangeState
value = 4000
triggerall = Command = "recovery" && Command != "holdback" && var(30) != 2
trigger1 = StateType = S && (Ctrl || var(40)=1)

;---------------------------------------------------------------------
; 緊急回避動作（後）
[State -1]
type = ChangeState
value = 4010
triggerall = Command = "recovery" && Command = "holdback" && Command != "holdfwd" && var(30) != 2
trigger1 = StateType = S && (Ctrl || var(40)=1)

;---------------------------------------------------------------------
; 攻撃避け
[State -1]
type = ChangeState
value = 720
triggerall = Command = "recovery" && var(30) = 2
trigger1 = StateType = S && (Ctrl || var(40)=1)

;=====================================================================
; Dir + Button
;=====================================================================

;---------------------------------------------------------------------
; 燕翼（→＋A）
[State -1]
type = ChangeState
value = IfElse(MoveContact=1,705,700)
triggerall= Command = "Tsubame Yoku"
trigger1 = StateType != A && (Ctrl = 1 || StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))
trigger2  = MoveContact && (StateNo = 200 || StateNo = 205 || StateNo = 215 || StateNo = 235 || StateNo = 245)
trigger3  = MoveContact && (StateNo = 400 || StateNo = 410 || StateNo = 440)

;=====================================================================
; Taunts
;=====================================================================

;---------------------------------------------------------------------
; 挑発
[State -1]
type = ChangeState
value = 195
triggerall = command = "s"
trigger1 = StateType != A && Ctrl = 1

;=====================================================================
; Basic Arts
;=====================================================================

;---------------------------------------------------------------------
; 弱パンチ
[State -1]
type = ChangeState
value = 200
triggerall = Command = "x" && !Command = "holddown"
trigger1 = StateType = S && (Ctrl = 1 || StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))
trigger2  = StateNo = 200 && AnimElem = 2,> 1
trigger3  = StateNo = 400 && AnimElem = 2,> 2
trigger4  = StateNo = 430 && AnimElem = 2,> 1

;---------------------------------------------------------------------
; 弱キック
[State -1]
type = ChangeState
value = IfElse(P2BodyDist X <= 10,235,230)
triggerall = Command = "a" && !Command = "holddown"
trigger1 = StateType = S && (Ctrl = 1 || StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))
trigger2  = StateNo = 200 && AnimElem = 2,> 1
trigger3  = StateNo = 400 && AnimElem = 2,> 2
trigger4  = StateNo = 430 && AnimElem = 2,> 1

;---------------------------------------------------------------------
; 強パンチ
[State -1]
type = ChangeState
value = IfElse(P2BodyDist X <= 25,215,210)
triggerall = Command = "y" && !Command = "holddown"
trigger1 = StateType = S && (Ctrl = 1 || StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))

;---------------------------------------------------------------------
; 強キック
[State -1]
type = ChangeState
value = IfElse(P2BodyDist X <= 25,245,240)
triggerall = Command = "b" && !Command = "holddown"
trigger1 = StateType = S && (Ctrl = 1 || StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))

;---------------------------------------------------------------------
; しゃがみ弱パンチ
[State -1]
type = ChangeState
value = 400
triggerall = Command = "x" && Command = "holddown"
trigger1 =  (StateType = C && Ctrl = 1) || (StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))
trigger2  = StateNo = 200 && AnimElem = 2,> 1
trigger3  = StateNo = 400 && AnimElem = 2,> 2
trigger4  = StateNo = 430 && AnimElem = 2,> 1

;---------------------------------------------------------------------
; しゃがみ強パンチ
[State -1]
type = ChangeState
value = 410
triggerall = Command = "y" && Command = "holddown"
trigger1 = (StateType = C && Ctrl = 1) || (StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))

;---------------------------------------------------------------------
; しゃがみ弱キック
[State -1]
type = ChangeState
value = 430
triggerall = Command = "a" && Command = "holddown"
trigger1 = (StateType = C && Ctrl = 1) || (StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))
trigger2  = StateNo = 200 && AnimElem = 2,> 1
trigger3  = StateNo = 400 && AnimElem = 2,> 2
trigger4  = StateNo = 430 && AnimElem = 2,> 1

;---------------------------------------------------------------------
; しゃがみ強キック
[State -1]
type = ChangeState
value = 440
triggerall = Command = "b" && Command = "holddown"
trigger1 = (StateType = C && Ctrl = 1) || (StateNo = 100 || StateNo = 110 || (StateNo = 4100 && AnimElem = 3,> 0))

;---------------------------------------------------------------------
; ジャンプ弱パンチ
[State -1]
type = ChangeState
value = IfElse(Var(29) = 0 && Vel X = 0,600,605)
triggerall = Command = "x" && StateType = A && Ctrl = 1
trigger1 = StateNo != 105

;---------------------------------------------------------------------
; ジャンプ強パンチ
[State -1]
type = ChangeState
value = IfElse(Var(29) = 0 && Vel X = 0,610,615)
triggerall = Command = "y" && StateType = A && Ctrl = 1
trigger1 = StateNo != 105

;---------------------------------------------------------------------
; ジャンプ弱キック
[State -1]
type = ChangeState
value = IfElse(Var(29) = 0 && Vel X = 0,630,635)
triggerall = Command = "a" && StateType = A && Ctrl = 1
trigger1 = StateNo != 105

;---------------------------------------------------------------------
; ジャンプ強キック
[State -1]
type = ChangeState
value = IfElse(Var(29) = 0 && Vel X = 0,640,645)
triggerall = Command = "b" && StateType = A && Ctrl = 1
trigger1 = StateNo != 105

