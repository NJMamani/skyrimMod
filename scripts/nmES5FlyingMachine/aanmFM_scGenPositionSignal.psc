scriptName aanmFM_scGenPositionSignal extends ObjectReference

GlobalVariable property propGVNSyncMovement auto

Int nPositionState = 1
Float gFPositionX = 0.0
Float gFPositionY = 0.0
Float gFPositionZ = 0.0
Float gFAngleZ = 0.0

Function funcSetPositionState(Int inpState)
	nPositionState = inpState
EndFunction

Int Function funcGetPositionState()
	return nPositionState
EndFunction

Function funcDoPosition(Float inpPosX, Float inpPosY, Float inpPosZ, Float inpAngleZ)
	Self.SetPosition(inpPosX, inpPosY, inpPosZ)
	Self.SetAngle(0, 0, inpAngleZ)
	Self.funcSetPositionState(1)
EndFunction

Function funcRegPositionUpdate(Float inpPosX, Float inpPosY, Float inpPosZ, Float inpAngleZ)
	gFPositionX = inpPosX
	gFPositionY = inpPosY
	gFPositionZ = inpPosZ
	gFAngleZ = inpAngleZ
	Self.funcSetPositionState(0)
	RegisterForSingleUpdate(0.1)
EndFunction

Event OnUpdate()
	If propGVNSyncMovement.GetValueInt() != 0
		Self.funcDoPosition(gFPositionX, gFPositionY, gFPositionZ, gFAngleZ)
	Else
		RegisterForSingleUpdate(0.1)
	EndIf
EndEvent