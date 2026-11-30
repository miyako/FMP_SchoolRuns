// btnAccept -- writes the selected class back to the child entity, then
// closes the dialog. The opener (OpenChildDetail) stamps and saves.
If (FORM Event.code=On Clicked)
	If (Form.classSel.index>=0)
		Form.entity.classID:=Form.classKeys[Form.classSel.index]
	Else
		Form.entity.classID:=Null
	End if
	ACCEPT
End if
