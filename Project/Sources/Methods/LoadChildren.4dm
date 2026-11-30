// LoadChildren -- (re)loads the children list into the current form.
//
//	LoadChildren($searchText)
//
// Pass "" to show every child. Applies the form's class filter drop-down
// (Form.classFilter + Form.classKeys) on top of the text search.
#DECLARE($searchText : Text)

var $selection : cs.ChildrenSelection
var $classId : Integer

If (Length($searchText)>0)
	$selection:=ds.Children.query("childName = :1 || childCode = :2"; "@"+$searchText+"@"; "@"+$searchText+"@")
Else
	$selection:=ds.Children.all()
End if

If (Form.classFilter#Null) && (Form.classFilter.index>=0) && (Form.classKeys.length>Form.classFilter.index)
	$classId:=Form.classKeys[Form.classFilter.index]
	$selection:=$selection.query("classID = :1"; $classId)
End if

Form.children:=$selection.orderBy("childCode")
Form.currentChild:=Null
Form.statusText:=Replace string(Localized string("Status_Count"); "{1}"; String($selection.length))
