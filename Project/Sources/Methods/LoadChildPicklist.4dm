// LoadChildPicklist -- fills the new-record child drop-down of the current
// form with every child (respecting the class filter when one is set).
#DECLARE

var $selection : cs.ChildrenSelection
var $child : cs.ChildrenEntity

$selection:=ds.Children.all()
If (Form.classFilter#Null) && (Form.classFilter.index>=0) && (Form.classKeys.length>Form.classFilter.index)
	$selection:=$selection.query("classID = :1"; Form.classKeys[Form.classFilter.index])
End if

Form.childSel:=New object
Form.childSel.values:=New collection()
Form.childSel.index:=-1
Form.childKeys:=New collection()
For each ($child; $selection.orderBy("childCode asc"))
	Form.childSel.values.push($child.childCode+" "+$child.childName)
	Form.childKeys.push($child.ID)
End for each
