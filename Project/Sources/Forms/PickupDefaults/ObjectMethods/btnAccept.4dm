// btnAccept -- writes the selected pickup person and time back to the child
// entity, saves it when the form runs standalone (Home hub), then closes the
// dialog. When opened from the child detail, the parent form saves the
// entity on its own accept.
If (FORM Event.code=On Clicked)
	var $personKey : Text
	var $hour; $minute : Integer
	var $status : Object

	If (Form.entity=Null)
		ALERT(Localized string("Alert_SelectChild"))
		return
	End if

	$personKey:=""
	Case of
		: (Form.person0=True)
			$personKey:=Form.personKeys[0]
		: (Form.person1=True)
			$personKey:=Form.personKeys[1]
		: (Form.person2=True)
			$personKey:=Form.personKeys[2]
		: (Form.person3=True)
			$personKey:=Form.personKeys[3]
		: (Form.person4=True)
			$personKey:=Form.personKeys[4]
	End case
	Form.entity.pickupPerson:=$personKey

	If (Form.hourSel.index>=0) && (Form.minSel.index>=0)
		$hour:=Form.hourKeys[Form.hourSel.index]
		$minute:=Form.minKeys[Form.minSel.index]
		Form.entity.pickupTime:=Time(($hour*3600)+($minute*60))
	Else
		Form.entity.pickupTime:=Null
	End if

	If (Form.standalone)
		StampAudit(Form.entity; False)
		$status:=Form.entity.save()
		If (Not($status.success))
			ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
			return
		End if
	End if

	ACCEPT
End if
