// UpdatePickupPreview -- composes the selected hour and minute into the
// preview time text (e.g. "17:30:00").
#DECLARE

var $hour; $minute : Integer

Form.timePreview:=""
If (Form.hourSel#Null) && (Form.minSel#Null) \
	&& (Form.hourSel.index>=0) && (Form.minSel.index>=0)
	$hour:=Form.hourKeys[Form.hourSel.index]
	$minute:=Form.minKeys[Form.minSel.index]
	Form.timePreview:=Time string(Time(($hour*3600)+($minute*60)))
End if
