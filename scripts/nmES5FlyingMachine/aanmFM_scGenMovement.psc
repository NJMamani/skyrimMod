
scriptName aanmFM_scGenMovement extends ObjectReference

;-- Properties --------------------------------------
GlobalVariable property propGVNIsOn auto
GlobalVariable property propGVFMagnitudeMovement auto
GlobalVariable property propGVFMagnitudeStepLength auto
GlobalVariable property propGVFMagnitudeStepDelay auto
GlobalVariable property propGVNLateralMovment auto
GlobalVariable property propGVNForwardMovment auto
GlobalVariable property propGVNVerticalMovment auto

GlobalVariable property propGVNVerticalFollow auto
GlobalVariable property propGVNRotationalFollow auto

Float[] Property propFMyShipPartsAngleDisplacement Auto
Float[] Property propFMyShipPartsMagnitudeDisplacement Auto
Float[] Property propFMyShipPartsHeightDisplacement Auto

Float[] Property propFMyShipPartsAngleZ Auto


aanmFM_scGenTranslateSignal[] property propSCTranslationSignals auto
GlobalVariable property propGVNLinkRider auto
Float Property propFMyActorAngleDisplacement Auto
Float Property propFMyActorMagnitudeDisplacement Auto
Float Property propFMyActorHeightDisplacement Auto

aanmFM_scGenPositionSignal property propSCPositionSignal auto


GlobalVariable property propGVNSyncMovement auto


;-- Variables ---------------------------------------
Actor gActActivator = None
Float gFAzimuth = 0.0
Float gFAngleZLateral = 0.0
Float gFAngleZForward = 0.0
Float gFAngleXMove = 0.0
Float gFTimeStep = 0.0
Float gFTimePrevious = 0.0
Float gFTimeCurrent = 0.0

Float[] gFSphericalCoords

Float[] gFRelativeCartPoints

Float[] gFReferenceCartPoints

Float[] gFAbsoluteCartPoints

Bool gBIsMovement = False

;-- Functions ---------------------------------------
;Function funcMoveLoop()
Event OnUpdate()

	Bool bEnableMove = aanmFM_scGenMoveCore.funcEvaluateTranslation(propSCTranslationSignals, propSCPositionSignal)
	If bEnableMove == True
		propGVNSyncMovement.SetValueInt(0)
		Self.funcMoveLogic()

		If propGVNLinkRider.GetValueInt() > 0
			Self.funcMoveRider()
		Else
			Utility.Wait(gFTimeStep * 3 / 4)
		EndIf
	EndIf

	If propGVNIsOn.GetValueInt() > 0
		RegisterForSingleUpdate(propGVFMagnitudeStepDelay.GetValue() as Float)
	EndIf
EndEvent

Function funcMoveRider()

	Float fActorAngleX = gActActivator.GetAngleX()
	Float fActorAngleZ = gActActivator.GetAngleZ()

	Float[] fActorRelativeCartCoords = new Float[3]
	aanmFM_scGenMoveCore.funcCalcCylindricalToCartesian(propFMyActorMagnitudeDisplacement, propFMyActorAngleDisplacement + gFAzimuth, propFMyActorHeightDisplacement, fActorRelativeCartCoords)
	
	Float[] fActorAbsoluteCartCoords = new Float[3]
	aanmFM_scGenMoveCore.funcSumArraysAToBFast(gFAbsoluteCartPoints, fActorRelativeCartCoords, fActorRelativeCartCoords.Length, fActorAbsoluteCartCoords)
	
	Float fDistance = 0
	
	fDistance = aanmFM_scGenMoveCore.funcCalcDistance3D(gActActivator.GetPositionX(), gActActivator.GetPositionY(), gActActivator.GetPositionZ(), fActorAbsoluteCartCoords[0], fActorAbsoluteCartCoords[1], fActorAbsoluteCartCoords[2])
	fDistance = aanmFM_scGenMoveCore.funcCalcSpeedMultiplier(gFSphericalCoords[0], fDistance)
	
	Utility.Wait(0.1)
	gActActivator.TranslateTo(fActorAbsoluteCartCoords[0], fActorAbsoluteCartCoords[1], fActorAbsoluteCartCoords[2], fActorAngleX, 0, fActorAngleZ, propGVFMagnitudeMovement.GetValue() * fDistance)
	
EndFunction

Function funcMoveLogic()
		
	if Utility.IsInMenuMode()
		Utility.Wait(0.01)
		gFTimePrevious = Utility.GetCurrentRealTime()
	endIf
	gFTimeCurrent = Utility.GetCurrentRealTime()
	gFTimeStep = gFTimeCurrent - gFTimePrevious
	If gFTimeStep > propGVFMagnitudeStepLength.GetValue() as Float
		gFTimeStep = propGVFMagnitudeStepLength.GetValue() as Float
	EndIf
	gFTimePrevious = gFTimeCurrent
	
	gBIsMovement = false
	if propGVNForwardMovment.GetValueInt() <= -1
		gFAngleZForward = 180
		gBIsMovement = true
	elseIf propGVNForwardMovment.GetValueInt() >= 1
		if propGVNLateralMovment.GetValueInt() <= -1
			gFAngleZForward = 360
		else
			gFAngleZForward = 0
		endIf
		gBIsMovement = true
	else
		gFAngleZForward = gFAngleZLateral
	endIf
	
	if propGVNLateralMovment.GetValueInt() <= -1
		gFAngleZLateral = 270
		gBIsMovement = true
	elseIf propGVNLateralMovment.GetValueInt() >= 1
		gFAngleZLateral = 90
		gBIsMovement = true
	else
		gFAngleZLateral = gFAngleZForward
	endIf
	
	if propGVNVerticalMovment.GetValueInt() <= -1
		gFAngleXMove = -90
		if gBIsMovement
			gFAngleXMove = gFAngleXMove / 2
		endIf
		gBIsMovement = true
	elseIf propGVNVerticalMovment.GetValueInt() >= 1
		gFAngleXMove = 90
		if gBIsMovement
			gFAngleXMove = gFAngleXMove / 2
		endIf
		gBIsMovement = true
	else
		gFAngleXMove = 0
	endIf
	
	gFSphericalCoords[1] = ( (gFAngleZForward + gFAngleZLateral) / 2 )
	
	if propGVNVerticalFollow.GetValueInt() >= 1
		gFSphericalCoords[2] = gActActivator.GetAngleX() * -1
	else
		gFSphericalCoords[2] = gFAngleXMove
	endIf
	
	if propGVNRotationalFollow.GetValueInt() >= 1
		gFAzimuth = gActActivator.GetAngleZ()
	else
		gFAzimuth = propSCPositionSignal.GetAngleZ()
	endIf
	
	if gBIsMovement
		gFSphericalCoords[0] = propGVFMagnitudeMovement.GetValue() * gFTimeStep
	else
		gFSphericalCoords[0] = 0
	endIf
	
	gFSphericalCoords[1] = gFSphericalCoords[1] + gFAzimuth
	
	aanmFM_scGenMoveCore.funcCalcSphericalToCartesian(gFSphericalCoords[0], gFSphericalCoords[1], gFSphericalCoords[2], gFRelativeCartPoints)
	
	
	gFReferenceCartPoints[0] = propSCPositionSignal.GetPositionX()
	gFReferenceCartPoints[1] = propSCPositionSignal.GetPositionY()
	gFReferenceCartPoints[2] = propSCPositionSignal.GetPositionZ()

	aanmFM_scGenMoveCore.funcSumArraysAToBFast(gFReferenceCartPoints, gFRelativeCartPoints, gFRelativeCartPoints.Length, gFAbsoluteCartPoints)
	
	propSCPositionSignal.funcRegPositionUpdate(gFAbsoluteCartPoints[0], gFAbsoluteCartPoints[1], gFAbsoluteCartPoints[2], gFAzimuth)
	aanmFM_scGenMoveCore.funcAdjustPartLocations(propSCTranslationSignals, propFMyShipPartsAngleDisplacement, propFMyShipPartsMagnitudeDisplacement, propFMyShipPartsHeightDisplacement, propFMyShipPartsAngleZ, propGVFMagnitudeMovement.GetValue(), gFAbsoluteCartPoints, gFAzimuth, gFSphericalCoords[0])

	propGVNSyncMovement.SetValueInt(1)

EndFunction

Event OnActivate(ObjectReference akActionRef)

	If propGVNIsOn.GetValueInt() < 1

		gActActivator = (akActionRef as Actor)
		gFAzimuth = 0
		gFAngleZLateral = 0
		gFAngleZForward = 0
		gFAngleXMove = 0
		gFTimeStep = 0
		gFTimePrevious = Utility.GetCurrentRealTime()
		gFTimeCurrent = 0
		
		gFSphericalCoords = new Float[3]
		
		gFRelativeCartPoints = new Float[3]

		gFReferenceCartPoints = new Float[3]
		
		gFAbsoluteCartPoints = new Float[3]
		
		gBIsMovement = false
		
		propGVNIsOn.SetValueInt(1)
		;use controls to turn off loop
		RegisterForSingleUpdate(propGVFMagnitudeStepDelay.GetValue() as Float)
		
	endIf
	
EndEvent
