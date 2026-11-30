// AttendanceList form method
If (FORM Event.code=On Load)
	Form.date:=Current date
	Form.classFilter:=New object
	Form.classFilter.values:=New collection()
	Form.classFilter.index:=-1
	Form.classKeys:=New collection()
	LoadClasses(Form.classFilter; Form.classKeys)
	LoadChildPicklist
	LoadAttendance
End if
