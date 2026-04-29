scriptName aanmFM_scGenTranslateSignal extends ObjectReference

Bool Property propBForceCollisionUpdate Auto
Bool Property propBSkipTranslate Auto
GlobalVariable property propGVNSyncMovement auto

Int nTranslationState = 1
Float gFPositionX = 0.0
Float gFPositionY = 0.0
Float gFPositionZ = 0.0
Float gFAngleZ = 0.0
Float gFMoveSpeed = 0.0


Event OnTranslationComplete()
	If propBForceCollisionUpdate == True
		Self.SetPosition(gFPositionX, gFPositionY, gFPositionZ)
		Self.SetAngle(0.0, 0.0, gFAngleZ)
	EndIf
	Self.funcSetTranslationState(1)
EndEvent

Event OnTranslationFailed()
	Self.SetPosition(gFPositionX, gFPositionY, gFPositionZ)
	Self.SetAngle(0.0, 0.0, gFAngleZ)
	Self.funcSetTranslationState(-1)
EndEvent

Function funcSetTranslationState(Int inpState)
	nTranslationState = inpState
EndFunction

Int Function funcGetTranslationState()
	return nTranslationState
EndFunction

Function funcDoTranslation(Float inpPosX, Float inpPosY, Float inpPosZ, Float inpAngleZ, Float inpMoveSpeed)
	If propBSkipTranslate == False
		Self.TranslateTo(inpPosX, inpPosY, inpPosZ, 0, 0, inpAngleZ, inpMoveSpeed)
	Else
		Self.SetPosition(inpPosX, inpPosY, inpPosZ)
		Self.SetAngle(0.0, 0.0, inpAngleZ)
		Self.funcSetTranslationState(1)
	EndIf
EndFunction

Function funcRegTranslationUpdate(Float inpPosX, Float inpPosY, Float inpPosZ, Float inpAngleZ, Float inpMoveSpeed)
	gFPositionX = inpPosX
	gFPositionY = inpPosY
	gFPositionZ = inpPosZ
	gFAngleZ = inpAngleZ
	gFMoveSpeed = inpMoveSpeed
	Self.funcSetTranslationState(0)
	RegisterForSingleUpdate(0.1)
EndFunction

Event OnUpdate()
	If propGVNSyncMovement.GetValueInt() != 0
		Self.funcDoTranslation(gFPositionX, gFPositionY, gFPositionZ, gFAngleZ, gFMoveSpeed)
	Else
		RegisterForSingleUpdate(0.1)
	EndIf
EndEvent