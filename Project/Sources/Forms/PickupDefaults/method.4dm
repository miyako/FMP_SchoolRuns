// PickupDefaults form method
If (FORM Event.code=On Load)
	If (Form.entity=Null)
		// opened from the Home hub: the user picks the child here
		Form.standalone:=True
		Form.childSel:=New object
		Form.childSel.values:=New collection()
		Form.childSel.index:=-1
		Form.childKeys:=New collection()
		LoadChildrenPicklist(Form.childSel; Form.childKeys)
	Else
		// opened from the child detail: the child is fixed, the picker is
		// preselected and disabled
		Form.standalone:=False
		Form.childSel:=New object
		Form.childSel.values:=New collection()
		Form.childSel.index:=-1
		Form.childKeys:=New collection()
		LoadChildrenPicklist(Form.childSel; Form.childKeys)
		Form.childSel.index:=Form.childKeys.indexOf(Form.entity.ID)
		OBJECT SET ENABLED(*; "ddChild"; False)
	End if
	InitPickupControls
End if
