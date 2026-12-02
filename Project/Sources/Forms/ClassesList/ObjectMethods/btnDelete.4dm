// btnDelete -- deletes the selected class after confirmation.
// The catalog rejects the delete while children still belong to the class.
If (FORM Event.code=On Clicked)
	var $class : cs.ClassesEntity
	var $status : Object

	If (Form.currentClass=Null)
		ALERT(Localized string("Alert_SelectClass"))
		return
	End if
	$class:=Form.currentClass
	CONFIRM(Replace string(Localized string("Alert_DeleteClass"); "{1}"; $class.className))
	If (OK#1)
		return
	End if
	$status:=$class.drop()
	If ($status.success)
		LoadClassList
	Else
		ALERT(Localized string("Alert_DeleteFailed")+$status.errors[0].message)
	End if
End if
