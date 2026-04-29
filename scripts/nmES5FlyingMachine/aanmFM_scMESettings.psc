
scriptName aanmFM_scMESettings extends ActiveMagicEffect

;-- Properties --------------------------------------
Message[] Property propMsgMyMessages Auto
Message Property propMsgMyResult Auto
GlobalVariable property propGVNIsOn auto
GlobalVariable[] property propGVFMagnitudeSettings auto
aanmFM_scGenTranslateSignal[] property propSCTranslationSignals auto
Float[] Property propFMyShipPartsAngleDisplacement Auto
Float[] Property propFMyShipPartsMagnitudeDisplacement Auto
Float[] Property propFMyShipPartsHeightDisplacement Auto
Float[] Property propFMyShipPartsAngleZ Auto
Float Property propFMagnitudeFromTarget Auto
Float Property propFHeightFromTarget Auto

Float Property propFMyActorAngleDisplacement Auto
Float Property propFMyActorMagnitudeDisplacement Auto
Float Property propFMyActorHeightDisplacement Auto

aanmFM_scGenPositionSignal property propSCPositionSignal auto

;-- Variables ---------------------------------------
Actor gActTarget = None

;-- Functions ---------------------------------------

Function funcMovePartsToTarget(actor inpTarget)
	Float[] fTempCartPoints = new Float[3]
	aanmFM_scGenMoveCore.funcCalcCylindricalToCartesian(propFMagnitudeFromTarget, inpTarget.GetAngleZ(), propFHeightFromTarget, fTempCartPoints)
	propSCPositionSignal.MoveTo(inpTarget, fTempCartPoints[0], fTempCartPoints[1], fTempCartPoints[2])
	propSCPositionSignal.SetAngle(0, 0, propFMyShipPartsAngleZ[0] + inpTarget.GetAngleZ())
	aanmFM_scGenMoveCore.funcMovePartLocations(propSCTranslationSignals, propFMyShipPartsAngleDisplacement, propFMyShipPartsMagnitudeDisplacement, propFMyShipPartsHeightDisplacement, propFMyShipPartsAngleZ, propSCPositionSignal)
EndFunction

function funcSettings(actor inpTarget)

	INT nMessageStage = 1
	INT nEffectStage = 0
	bool bDone = false
	INT iButton
	
	while bDone == false
	
		if nMessageStage > 0
			iButton = propMsgMyMessages[nMessageStage - 1].Show()
			nEffectStage = nMessageStage
			nMessageStage = 0
		endIf
		
		if nEffectStage == 1
			Int nTempLastCase = 5
			if iButton == 0
				gActTarget = inpTarget
				propGVNIsOn.SetValueInt(0)
				Bool bEnableMove = aanmFM_scGenMoveCore.funcEvaluateTranslation(propSCTranslationSignals, propSCPositionSignal)
				If bEnableMove == True
					self.funcMovePartsToTarget(inpTarget)
				EndIf
			elseIf iButton == 1
				propGVNIsOn.SetValueInt(0)
			elseIf iButton == 2
				Float[] fTempCartPoints = new Float[3]
				aanmFM_scGenMoveCore.funcCalcCylindricalToCartesian(propFMyActorMagnitudeDisplacement, propSCPositionSignal.GetAngleZ() + propFMyActorAngleDisplacement, propFMyActorHeightDisplacement, fTempCartPoints)
				inpTarget.MoveTo(propSCPositionSignal, fTempCartPoints[0], fTempCartPoints[1], fTempCartPoints[2])
			elseIf iButton == 3
				nMessageStage = nEffectStage + 1
			elseIf iButton == 4
				nMessageStage = nEffectStage + 2
			elseIf iButton == nTempLastCase
				nMessageStage = nEffectStage + 3
			endIf
			
			If iButton >= 0
				If iButton > nTempLastCase || iButton < 3
					bDone = true
				EndIf
				nEffectStage = 0
			endIf
		endIf
		
		if nEffectStage == 2
			Int nTempLastCase = 5
			if iButton == 0
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 100)
			elseIf iButton == 1
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 20)
			elseIf iButton == 2
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 5)
			elseIf iButton == 3
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 5)
			elseIf iButton == 4
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 20)
			elseIf iButton == nTempLastCase
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 100)
			endIf
			
			If iButton >= 0
				If iButton <= nTempLastCase
					nMessageStage = nEffectStage
					propMsgMyResult.Show(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() as float)
				ElseIf iButton > nTempLastCase
					If iButton == nTempLastCase + 1
						nMessageStage = 1
					Else
						nMessageStage = 0
						bDone = true
					EndIf
				EndIf
				nEffectStage = 0
			endIf
		endIf
		
		if nEffectStage == 3
			Int nTempLastCase = 5
			if iButton == 0
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 10)
			elseIf iButton == 1
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 1)
			elseIf iButton == 2
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 0.1)
			elseIf iButton == 3
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 0.1)
			elseIf iButton == 4
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 1)
			elseIf iButton == nTempLastCase
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 10)
			endIf
			
			If iButton >= 0
				If iButton <= nTempLastCase
					If propGVFMagnitudeSettings[nEffectStage - 2].GetValue() < 0
						propGVFMagnitudeSettings[nEffectStage - 2].SetValue(0)
					EndIf
					nMessageStage = nEffectStage
					propMsgMyResult.Show(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() as float)
				ElseIf iButton > nTempLastCase
					If iButton == nTempLastCase + 1
						nMessageStage = 1
					Else
						nMessageStage = 0
						bDone = true
					EndIf
				EndIf
				nEffectStage = 0
			endIf
		endIf
		
		if nEffectStage == 4
			Int nTempLastCase = 5
			if iButton == 0
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 5)
			elseIf iButton == 1
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 0.5)
			elseIf iButton == 2
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() + 0.05)
			elseIf iButton == 3
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 0.05)
			elseIf iButton == 4
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 0.5)
			elseIf iButton == nTempLastCase
				propGVFMagnitudeSettings[nEffectStage - 2].SetValue(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() - 5)
			endIf
			
			If iButton >= 0
				If iButton <= nTempLastCase
					If propGVFMagnitudeSettings[nEffectStage - 2].GetValue() < 0
						propGVFMagnitudeSettings[nEffectStage - 2].SetValue(0)
					EndIf
					nMessageStage = nEffectStage
					propMsgMyResult.Show(propGVFMagnitudeSettings[nEffectStage - 2].GetValue() as float)
				ElseIf iButton > nTempLastCase
					If iButton == nTempLastCase + 1
						nMessageStage = 1
					Else
						nMessageStage = 0
						bDone = true
					EndIf
				EndIf
				nEffectStage = 0
			endIf
		endIf
		
	endWhile

endFunction

function onEffectStart(ACTOR akTarget, ACTOR akCaster)
	if akTarget != None
		self.funcSettings(akTarget)
	endIf
endFunction




