// btnDelete -- deletes the selected child after confirmation.
// The catalog rejects the delete while attendance records exist.
If (FORM Event.code=On Clicked)
	var $child : cs.ChildrenEntity
	var $status : Object

	If (Form.currentChild=Null)
		ALERT(Localized string("Alert_SelectChild"))
		return
	End if
	$child:=Form.currentChild
	CONFIRM(Replace string(Localized string("Alert_DeleteChild"); "{1}"; $child.childName))
	If (OK#1)
		return
	End if
	$status:=$child.drop()
	If ($status.success)
		LoadChildren(Form.searchText)
	Else
		ALERT(Localized string("Alert_DeleteFailed")+$status.errors[0].message)
	End if
End if
