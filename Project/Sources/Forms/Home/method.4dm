// Home form method
If (FORM Event.code=On Load)
	var $setting : cs.SettingsEntity

	$setting:=ds.Settings.all().first()
	If ($setting#Null)
		Form.nurseryName:=$setting.nurseryName
	Else
		Form.nurseryName:=""
	End if
	Form.todayText:=String(Current date; System date long)
	Form.statusText:=Replace string(Replace string(Replace string(Localized string("Home_Status"); "{1}"; String(ds.Children.all().length)); "{2}"; String(ds.Classes.all().length)); "{3}"; String(ds.AttendanceRecords.all().length))
End if
