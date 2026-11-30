// btnNew -- registers a new attendance record for the child picked in the
// drop-down and the date entered at the top of the list.
If (FORM Event.code=On Clicked)
	var $child : cs.ChildrenEntity
	var $record : cs.AttendanceRecordsEntity
	var $form : Object
	var $window : Integer
	var $status : Object
	var $isNew : Boolean

	If (Form.childSel.index<0)
		ALERT(Localized string("Alert_SelectChild"))
		return
	End if
	$child:=ds.Children.get(Form.childKeys[Form.childSel.index])

	$record:=ds.AttendanceRecords.new()
	$record.child:=$child
	If (Form.date#Null)
		$record.attendanceDate:=Form.date
	Else
		$record.attendanceDate:=Current date
	End if
	$record.flagPresent:=True

	$isNew:=True
	$form:={}
	$form.entity:=$record
	$form.isNew:=$isNew

	$window:=Open form window("AttendanceDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
	DIALOG("AttendanceDetail"; $form)
	CLOSE WINDOW($window)

	If ($form.accepted)
		StampAudit($form.entity; $isNew)
		$status:=$form.entity.save()
		If ($status.success)
			LoadAttendance
		Else
			ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
		End if
	End if
End if
