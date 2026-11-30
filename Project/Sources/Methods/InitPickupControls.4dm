// InitPickupControls -- fills the pickup time drop-downs and the person
// radio buttons from Form.entity (the pickup defaults of the current child).
//
//	InitPickupControls
//
// ORDA returns the pickup time as seconds since midnight; the hour and the
// minute are recovered with integer arithmetic (parenthesised -- 4D
// evaluates left to right with no operator precedence).
#DECLARE

var $seconds; $hour; $minute : Real
var $personIndex : Integer

Form.hourSel:=New object
Form.hourSel.values:=New collection()
Form.hourSel.index:=-1
Form.hourKeys:=New collection()
var $h : Integer
For ($h; 16; 19)
	Form.hourSel.values.push(String($h)+Localized string("Pickup_HourSuffix"))
	Form.hourKeys.push($h)
End for

Form.minSel:=New object
Form.minSel.values:=New collection()
Form.minSel.index:=-1
Form.minKeys:=New collection()
var $m : Integer
For ($m; 0; 45; 15)
	Form.minSel.values.push(String($m)+Localized string("Pickup_MinuteSuffix"))
	Form.minKeys.push($m)
End for

Form.personKeys:=New collection("お母さん"; "お父さん"; "おじいちゃん"; "おばあちゃん"; "その他")
Form.person0:=False
Form.person1:=False
Form.person2:=False
Form.person3:=False
Form.person4:=False

If (Form.entity#Null)
	If (Form.entity.pickupTime#Null)
		$seconds:=Form.entity.pickupTime
		$hour:=($seconds\3600)
		$minute:=(($seconds%3600)\60)
		Form.hourSel.index:=Form.hourKeys.indexOf($hour)
		Form.minSel.index:=Form.minKeys.indexOf($minute)
	End if
	$personIndex:=Form.personKeys.indexOf(Form.entity.pickupPerson)
	Case of
		: ($personIndex=0)
			Form.person0:=True
		: ($personIndex=1)
			Form.person1:=True
		: ($personIndex=2)
			Form.person2:=True
		: ($personIndex=3)
			Form.person3:=True
		: ($personIndex=4)
			Form.person4:=True
	End case
End if

UpdatePickupPreview
