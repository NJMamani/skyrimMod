
scriptName aanmFM_scGenMoveCore

;-- Properties --------------------------------------

;-- Variables ---------------------------------------

;-- Functions ---------------------------------------

Float Function funcCalcHypotenuse(Float inpA, Float inpB) global
	Float retC
	retC = Math.Sqrt( ( inpA * inpA ) + ( inpB * inpB ) )
	Return retC
EndFunction

Float Function funcCalcHypotenuse3D(Float inpA, Float inpB, Float inpC) global
	Float retValue
	retValue = aanmFM_scGenMoveCore.funcCalcHypotenuse(inpA, inpB)
	retValue = aanmFM_scGenMoveCore.funcCalcHypotenuse(retValue, inpC)
	Return retValue
EndFunction

Float Function funcCalcDistance2D(Float inpX1, Float inpY1, Float inpX2, Float inpY2) global
	Float retValue
	retValue = aanmFM_scGenMoveCore.funcCalcHypotenuse(inpX2-inpX1, inpY2-inpY1)
	Return retValue
EndFunction

Float Function funcCalcDistance3D(Float inpX1, Float inpY1, Float inpZ1, Float inpX2, Float inpY2, Float inpZ2) global
	Float retValue
	retValue = aanmFM_scGenMoveCore.funcCalcHypotenuse3D(inpX2-inpX1, inpY2-inpY1, inpZ2-inpZ1)
	Return retValue
EndFunction

;assumes user knows what he is doing
Function funcSumArraysAToBFast(Float[] inpArrayA, Float[] inpArrayB, Int inpLength, Float[] retArray) global
	Int count = 0
	While count < inpLength
		retArray[count] = inpArrayA[count] + inpArrayB[count]
		count += 1
	EndWhile
EndFunction

;assumes user knows what he is doing
Function funcSubArraysAFromBFast(Float[] inpArrayA, Float[] inpArrayB, Int inpLength, Float[] retArray) global
	Int count = 0
	While count < inpLength
		retArray[count] = inpArrayB[count] - inpArrayA[count]
		count += 1
	EndWhile
EndFunction

;order: R,Theta; X,Y
;Angle based on +Y Axis
Function funcCalcPolarToCartesian(Float inpRadius, Float inpHorzAngle, Float[] retArray) global
	retArray[0] = inpRadius * Math.Sin(inpHorzAngle)
	retArray[1] = inpRadius * Math.Cos(inpHorzAngle)
EndFunction

;order: R,Theta,Z; X,Y,Z
;Angle based on +Y Axis
Function funcCalcCylindricalToCartesian(Float inpRadius, Float inpHorzAngle, Float inpHeight, Float[] retArray) global
	aanmFM_scGenMoveCore.funcCalcPolarToCartesian(inpRadius, inpHorzAngle, retArray)
	retArray[2] = inpHeight
EndFunction

;order: R,Theta,Phi; X,Y,Z
;Theta based on Z Axis
;Phi based on X Axis
Function funcCalcSphericalToCartesian(Float inpRadius, Float inpHorzAngle, Float inpVertAngle, Float[] retArray) global
	retArray[0] = inpRadius * Math.Cos(inpVertAngle) * Math.Sin(inpHorzAngle)
	retArray[1] = inpRadius * Math.Cos(inpVertAngle) * Math.Cos(inpHorzAngle)
	retArray[2] = inpRadius * Math.Sin(inpVertAngle)
EndFunction

Float Function funcAdjustPartRotation(Int inpIndex, Int inpBound, Float inpStartingRotation, Float inpRotationMod) global
	Float retValue
	If inpIndex >= inpBound
		retValue = inpRotationMod
	Else
		retValue = inpStartingRotation + ( inpRotationMod )
	EndIf
	Return retValue
EndFunction

Function funcAdjustPartCylindricalCoord(Int inpIndex, Int[] inpBounds, Float inpStartingAngle, Float inpStartingMagnitude, Float inpStartingHeight, Float inpAngleMod, Float[] retArray) global
	If inpIndex >= inpBounds[1]
		retArray[1] = inpAngleMod
	Else
		retArray[1] = inpStartingAngle + inpAngleMod
	EndIf
	If inpIndex >= inpBounds[0]
		retArray[0] = 0
	Else
		retArray[0] = inpStartingMagnitude
	EndIf
	If inpIndex >= inpBounds[2]
		retArray[2] = 0
	Else
		retArray[2] = inpStartingHeight
	EndIf
EndFunction

Float Function funcCalcSpeedMultiplier(Float inpBaseDistance, Float inpAdjustedDistance) global
	Float retValue
	If inpBaseDistance == 0
		retValue = 1.0
	Else
		retValue = inpAdjustedDistance / inpBaseDistance
	EndIf
	Return retValue
EndFunction

Bool Function funcEvaluateTranslation(aanmFM_scGenTranslateSignal[] inpSignals, aanmFM_scGenPositionSignal inpPositionSignal) global
	Int nCount = 0
	Bool bFinished = True
	While nCount < inpSignals.Length && bFinished == True
		If inpSignals[nCount].funcGetTranslationState() == 0
			bFinished = False
		EndIf
		nCount += 1
	EndWhile
	
	If inpPositionSignal.funcGetPositionState() == 0
		bFinished = False
	EndIf

	Return bFinished
EndFunction

Function funcAdjustPartLocations(aanmFM_scGenTranslateSignal[] inpSignals, Float[] inpAngleDisplacement, Float[] inpMagnitudeDisplacement, Float[] inpHeightDisplacement, Float[] inpAngleZ, Float inpMoveSpeed, Float[] inpReferenceCartCoords, Float inpAngleDestZ, Float inpDistance) global
	Float fDistSelf = 0
	Float fAngleNewZ = 0
	
	Int[] iPartBounds = new Int[3]
	iPartBounds[0] = inpMagnitudeDisplacement.Length
	iPartBounds[1] = inpAngleDisplacement.Length
	iPartBounds[2] = inpHeightDisplacement.Length
	
	Float[] fRelativeCartPoints = new Float[3]
	Float[] fAbsoluteCartPoints = new Float[3]
	Float[] fTempCylindPoints = new Float[3]

	Int nCount = 0

	nCount = 0
	while nCount < inpSignals.Length
		
		fAngleNewZ = aanmFM_scGenMoveCore.funcAdjustPartRotation(nCount, inpAngleZ.Length, inpAngleZ[nCount], inpAngleDestZ)
		
		aanmFM_scGenMoveCore.funcAdjustPartCylindricalCoord(nCount, iPartBounds, inpAngleDisplacement[nCount], inpMagnitudeDisplacement[nCount], inpHeightDisplacement[nCount], inpAngleDestZ, fTempCylindPoints)
		
		aanmFM_scGenMoveCore.funcCalcCylindricalToCartesian(fTempCylindPoints[0], fTempCylindPoints[1], fTempCylindPoints[2], fRelativeCartPoints)
		
		aanmFM_scGenMoveCore.funcSumArraysAToBFast(inpReferenceCartCoords, fRelativeCartPoints, fRelativeCartPoints.Length, fAbsoluteCartPoints)
		
		fDistSelf = aanmFM_scGenMoveCore.funcCalcDistance3D(inpSignals[nCount].GetPositionX(), inpSignals[nCount].GetPositionY(), inpSignals[nCount].GetPositionZ(), fAbsoluteCartPoints[0], fAbsoluteCartPoints[1], fAbsoluteCartPoints[2])
		
		fDistSelf = aanmFM_scGenMoveCore.funcCalcSpeedMultiplier(inpDistance, fDistSelf)
		
		inpSignals[nCount].funcRegTranslationUpdate(fAbsoluteCartPoints[0], fAbsoluteCartPoints[1], fAbsoluteCartPoints[2], fAngleNewZ, inpMoveSpeed * fDistSelf)
		
		nCount = nCount + 1
	endWhile

EndFunction

Function funcMovePartLocations(aanmFM_scGenTranslateSignal[] inpParts, Float[] inpAngleDisplacement, Float[] inpMagnitudeDisplacement, Float[] inpHeightDisplacement, Float[] inpAngleZ, aanmFM_scGenPositionSignal inpReferenceObject) global
	
	Float fTempAngleZ = 0

	Int[] iPartBounds = new Int[3]
	iPartBounds[0] = inpMagnitudeDisplacement.Length
	iPartBounds[1] = inpAngleDisplacement.Length
	iPartBounds[2] = inpHeightDisplacement.Length
	Float[] fTempCylindPoints = new Float[3]
	Float[] fRelativeCartPoints = new Float[3]

	Int nCount = 0

	nCount = 0
	while nCount < inpParts.Length
		
		fTempAngleZ = aanmFM_scGenMoveCore.funcAdjustPartRotation(nCount, inpAngleZ.Length, inpAngleZ[nCount], inpReferenceObject.GetAngleZ())
		
		aanmFM_scGenMoveCore.funcAdjustPartCylindricalCoord(nCount, iPartBounds, inpAngleDisplacement[nCount], inpMagnitudeDisplacement[nCount], inpHeightDisplacement[nCount], inpReferenceObject.GetAngleZ(), fTempCylindPoints)
		
		aanmFM_scGenMoveCore.funcCalcCylindricalToCartesian(fTempCylindPoints[0], fTempCylindPoints[1], fTempCylindPoints[2], fRelativeCartPoints)
		
		inpParts[nCount].MoveTo(inpReferenceObject, fRelativeCartPoints[0], fRelativeCartPoints[1], fRelativeCartPoints[2])
		inpParts[nCount].SetAngle(0, 0, fTempAngleZ)
		
		nCount = nCount + 1
	endWhile

EndFunction