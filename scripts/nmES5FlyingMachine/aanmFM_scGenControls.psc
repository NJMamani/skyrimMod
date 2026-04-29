
scriptName aanmFM_scGenControls extends ObjectReference

;-- Properties --------------------------------------
Message Property propMsgMyMessage Auto
Message Property propMsgMyResult Auto
GlobalVariable property propGVNIsOn auto
GlobalVariable[] property propGVNMyGlobalVariables auto
;GlobalVariable property propGVFMagnitudeMovement auto
;GlobalVariable property propGVNLateralMovment auto
;GlobalVariable property propGVNForwardMovment auto
;GlobalVariable property propGVNVerticalMovment auto
;GlobalVariable property propGVNRotationalMovment auto
;GlobalVariable property propGVNVerticalFollow auto
;GlobalVariable property propGVNRotationalFollow auto

;-- Variables ---------------------------------------

;-- Functions ---------------------------------------

Int Function funcToggleValue(Int inpValue, Int inpComparison)

	Int retValue = 0
	If inpValue == inpComparison
		retValue = 0
	Else
		retValue = inpComparison
	EndIf

	return retValue
EndFunction

Int Function funcCycleValue(Int inpValue, Int[] inpComparisonList)
	
	Int retValue = 0
	Int nCount = 0
	While ( nCount < inpComparisonList.Length )
		If inpValue == inpComparisonList[nCount]
			nCount = nCount + 1
			If nCount >= inpComparisonList.Length
				nCount = 0
			EndIf
			retValue = inpComparisonList[nCount]
			nCount = inpComparisonList.Length
		EndIf
		nCount = nCount + 1
	EndWhile

	return retValue
EndFunction

Function funcSetGlobalValues(GlobalVariable[] inpGlobalVariables, Int inpValue)

	Int nCount = 0
	While ( nCount < inpGlobalVariables.Length )
		inpGlobalVariables[nCount].SetValueInt(inpValue)
		nCount = nCount + 1
	EndWhile

EndFunction

function funcControls()

	INT nMessageStage = 1
	INT nEffectStage = 0
	bool bDone = false
	INT iButton
	Int[] nGlobalValues = new Int[3]
	nGlobalValues[0] = 0
	nGlobalValues[1] = 1
	nGlobalValues[2] = -1
	
	while bDone == false
	
		if nMessageStage > 0
			iButton = propMsgMyMessage.Show()
			nEffectStage = nMessageStage
			nMessageStage = 0
		endIf
		
		If nEffectStage == 1
			Int nTempEndButton = 7
			If iButton == 0
				propGVNMyGlobalVariables[0].SetValueInt(self.funcCycleValue(propGVNMyGlobalVariables[0].GetValueInt(), nGlobalValues))
				propMsgMyResult.Show(propGVNMyGlobalVariables[0].GetValueInt() as float)
			ElseIf iButton == 1
				propGVNMyGlobalVariables[1].SetValueInt(self.funcCycleValue(propGVNMyGlobalVariables[1].GetValueInt(), nGlobalValues))
				propMsgMyResult.Show(propGVNMyGlobalVariables[1].GetValueInt() as float)
			ElseIf iButton == 2
				propGVNMyGlobalVariables[2].SetValueInt(self.funcCycleValue(propGVNMyGlobalVariables[2].GetValueInt(), nGlobalValues))
				propMsgMyResult.Show(propGVNMyGlobalVariables[2].GetValueInt() as float)
			ElseIf iButton == 3
				propGVNMyGlobalVariables[3].SetValueInt(self.funcToggleValue(propGVNMyGlobalVariables[3].GetValueInt(), 1))
				propMsgMyResult.Show(propGVNMyGlobalVariables[3].GetValueInt() as float)
			ElseIf iButton == 4
				propGVNMyGlobalVariables[4].SetValueInt(self.funcToggleValue(propGVNMyGlobalVariables[4].GetValueInt(), 1))
				propMsgMyResult.Show(propGVNMyGlobalVariables[4].GetValueInt() as float)
			ElseIf iButton == 5
				propGVNMyGlobalVariables[5].SetValueInt(self.funcToggleValue(propGVNMyGlobalVariables[5].GetValueInt(), 1))
				propMsgMyResult.Show(propGVNMyGlobalVariables[5].GetValueInt() as float)
			ElseIf iButton == 6
				self.funcSetGlobalValues(propGVNMyGlobalVariables, 0)
			ElseIf iButton == nTempEndButton
				propGVNIsOn.SetValueInt(0)
				propMsgMyResult.Show(propGVNIsOn.GetValueInt() as float)
			EndIf
			
			If iButton >= 0
				nMessageStage = nEffectStage
				If iButton >= nTempEndButton
					bDone = true
					nMessageStage = 0
				EndIf
				nEffectStage = 0
			endIf
		EndIf
		
	endWhile

endFunction

Event OnActivate(ObjectReference akActionRef)
	if akActionRef != None
		self.funcControls()
	endIf
EndEvent
