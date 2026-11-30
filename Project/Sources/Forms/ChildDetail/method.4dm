// ChildDetail form method
If (FORM Event.code=On Load)
	Form.classSel:=New object
	Form.classSel.values:=New collection()
	Form.classSel.index:=-1
	Form.classKeys:=New collection()
	LoadClasses(Form.classSel; Form.classKeys)
	// preselect the child's class
	If (Form.entity.class#Null)
		Form.classSel.index:=Form.classKeys.indexOf(Form.entity.class.ID)
	End if
	Form.auditText:=BuildAuditText(Form.entity)
	Form.pickupText:=Form.entity.pickupLabel
	If (Length(Form.pickupText)=0)
		Form.pickupText:=Localized string("Pickup_Unset")
	End if
End if
