// OpenChildDetail -- shows an existing child in the detail dialog and saves
// it on confirmation. Shared by 編集 and the list box double click; the
// 新規 button clears Form.currentChild first, which creates a new child.
#DECLARE

var $form : Object
var $window : Integer
var $status : Object
var $isNew : Boolean

$isNew:=(Form.currentChild=Null)

$form:={}
If ($isNew)
	$form.entity:=ds.Children.new()
Else
	$form.entity:=Form.currentChild
End if
$form.isNew:=$isNew

$window:=Open form window("ChildDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("ChildDetail"; $form)
CLOSE WINDOW($window)

If ($form.accepted)
	StampAudit($form.entity; $isNew)
	$status:=$form.entity.save()
	If ($status.success)
		LoadChildren(Form.searchText)
	Else
		ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
	End if
End if
