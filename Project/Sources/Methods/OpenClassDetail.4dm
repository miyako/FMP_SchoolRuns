// OpenClassDetail -- shows a class in the detail dialog and saves it on
// confirmation. Clearing Form.currentClass first creates a new class.
#DECLARE

var $form : Object
var $window : Integer
var $status : Object
var $isNew : Boolean

$isNew:=(Form.currentClass=Null)

$form:={}
If ($isNew)
	$form.entity:=ds.Classes.new()
Else
	$form.entity:=Form.currentClass
End if
$form.isNew:=$isNew

$window:=Open form window("ClassDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("ClassDetail"; $form)
CLOSE WINDOW($window)

If ($form.accepted)
	StampAudit($form.entity; $isNew)
	$status:=$form.entity.save()
	If ($status.success)
		LoadClassList
	Else
		ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
	End if
End if
