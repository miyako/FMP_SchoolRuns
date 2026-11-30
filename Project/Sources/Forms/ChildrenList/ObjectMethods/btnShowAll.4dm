// btnShowAll -- clears the search text and shows every child.
If (FORM Event.code=On Clicked)
	Form.searchText:=""
	Form.classFilter.index:=-1
	LoadChildren("")
End if
