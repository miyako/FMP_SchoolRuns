// ddChild -- loads the pickup defaults of the child picked in the drop-down.
If (FORM Event.code=On Clicked)
	If (Form.childSel.index>=0)
		Form.entity:=ds.Children.get(Form.childKeys[Form.childSel.index])
		InitPickupControls
	End if
End if
