// btnDelete -- deletes the selected attendance record after confirmation.
If (FORM Event.code=On Clicked)
	var $record : cs.AttendanceRecordsEntity
	var $status : Object

	If (Form.currentRecord=Null)
		ALERT(Localized string("Alert_SelectRecord"))
		return
	End if
	$record:=Form.currentRecord
	CONFIRM(Replace string(Localized string("Alert_DeleteRecord"); "{1}"; $record.child.childName))
	If (OK#1)
		return
	End if
	$status:=$record.drop()
	If ($status.success)
		LoadAttendance
	Else
		ALERT(Localized string("Alert_DeleteFailed")+$status.errors[0].message)
	End if
End if
