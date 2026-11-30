// btnAccept -- writes the selected enumeration keys back to the entity,
// then closes the dialog. The opener (OpenAttendanceDetail) stamps and saves.
If (FORM Event.code=On Clicked)
	If (Form.condSel.index>=0)
		Form.entity.condition:=Form.condKeys[Form.condSel.index]
	Else
		Form.entity.condition:=""
	End if
	If (Form.breakSel.index>=0)
		Form.entity.breakfast:=Form.breakKeys[Form.breakSel.index]
	Else
		Form.entity.breakfast:=""
	End if
	If (Form.bowelSel.index>=0)
		Form.entity.bowelMovement:=Form.bowelKeys[Form.bowelSel.index]
	Else
		Form.entity.bowelMovement:=""
	End if
	ACCEPT
End if
