// LoadAttendance -- (re)loads the attendance records of Form.date into the
// current form, applying the class filter through the child relation.
#DECLARE

var $selection : cs.AttendanceRecordsSelection

If (Form.date=Null)
	$selection:=ds.AttendanceRecords.all()
Else
	$selection:=ds.AttendanceRecords.query("attendanceDate = :1"; Form.date)
End if

If (Form.classFilter#Null) && (Form.classFilter.index>=0) && (Form.classKeys.length>Form.classFilter.index)
	$selection:=$selection.query("child.classID = :1"; Form.classKeys[Form.classFilter.index])
End if

Form.records:=$selection.orderBy("childID asc")
Form.currentRecord:=Null
Form.statusText:=Replace string(Localized string("Status_Count"); "{1}"; String($selection.length))
