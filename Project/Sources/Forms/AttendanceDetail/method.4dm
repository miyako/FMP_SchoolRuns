// AttendanceDetail form method
If (FORM Event.code=On Load)
	// stored enumerations: the key lives in the data, the label in the UI
	Form.condKeys:=New collection("good"; "normal"; "poor")
	LoadEnumDropdown(Form.condSel; Form.condKeys; "Condition_")
	Form.breakKeys:=New collection("yes"; "no")
	LoadEnumDropdown(Form.breakSel; Form.breakKeys; "YesNo_")
	Form.bowelKeys:=New collection("yes"; "no")
	LoadEnumDropdown(Form.bowelSel; Form.bowelKeys; "YesNo_")

	If (Length(Form.entity.condition)>0)
		Form.condSel.index:=Form.condKeys.indexOf(Form.entity.condition)
	End if
	If (Length(Form.entity.breakfast)>0)
		Form.breakSel.index:=Form.breakKeys.indexOf(Form.entity.breakfast)
	End if
	If (Length(Form.entity.bowelMovement)>0)
		Form.bowelSel.index:=Form.bowelKeys.indexOf(Form.entity.bowelMovement)
	End if

	Form.auditText:=BuildAuditText(Form.entity)
End if
