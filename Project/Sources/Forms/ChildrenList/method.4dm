// ChildrenList form method
If (FORM Event.code=On Load)
	Form.searchText:=""
	Form.classFilter:=New object
	Form.classFilter.values:=New collection()
	Form.classFilter.index:=-1
	Form.classKeys:=New collection()
	LoadClasses(Form.classFilter; Form.classKeys)
	LoadChildren("")
End if
