scriptName aanmFM_scGenTranslateRider extends ObjectReference
;GlobalVariable property propGVNMyGlobal auto

GlobalVariable property propGVNSyncMovement auto

Actor gActRider = None
Int nTranslationState = 1
Float gFPositionX = 0.0
Float gFPositionY = 0.0
Float gFPositionZ = 0.0
Float gFAngleX = 0.0
Float gFAngleZ = 0.0
Float gFMoveSpeed = 0.0

Function funcSetTranslationState(Int inpState)
	nTranslationState = inpState
EndFunction

Int Function funcGetTranslationState()
	return nTranslationState
EndFunction

Function funcSetRider(Actor inpRider)
	gActRider = inpRider
EndFunction

Function funcRegTranslationUpdate(Float inpPosX, Float inpPosY, Float inpPosZ, Float inpMoveSpeed)
	gFPositionX = inpPosX
	gFPositionY = inpPosY
	gFPositionZ = inpPosZ
	gFMoveSpeed = inpMoveSpeed
	Self.funcSetTranslationState(0)
	RegisterForSingleUpdate(0.1)
EndFunction

Event OnUpdate()
	If propGVNSyncMovement.GetValueInt() != 0
		Utility.Wait(0.2)
		gActRider.TranslateTo(gFPositionX, gFPositionY, gFPositionZ, gActRider.GetAngleX(), 0, gActRider.GetAngleZ(), gFMoveSpeed)
		gFAngleX = gActRider.GetAngleX()
		gFAngleZ = gActRider.GetAngleZ()
		Self.funcSetTranslationState(1)
		gActRider.SetPosition(gFPositionX, gFPositionY, gFPositionZ)
		;gActRider.SetAngle(gFAngleX, 0, gFAngleZ)
	Else
		RegisterForSingleUpdate(0.1)
	EndIf
EndEvent