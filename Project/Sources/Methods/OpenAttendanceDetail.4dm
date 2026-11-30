// OpenAttendanceDetail -- shows an attendance record in the detail dialog
// and saves it on confirmation. btnNew clears Form.currentRecord first,
// which creates a new record seeded with the picked child and date.
#DECLARE

var $form : Object
var $window : Integer
var $status : Object
var $isNew : Boolean

$isNew:=(Form.currentRecord=Null)

$form:={}
If ($isNew)
	$form.entity:=ds.AttendanceRecords.new()
	$form.entity.child:=ds.Children.get(Form.childKeys[Form.childSel.index])
	If (Form.date#Null)
		$form.entity.attendanceDate:=Form.date
	Else
		$form.entity.attendanceDate:=Current date
	End if
	$form.entity.flagPresent:=True
Else
	$form.entity:=Form.currentRecord
End if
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
