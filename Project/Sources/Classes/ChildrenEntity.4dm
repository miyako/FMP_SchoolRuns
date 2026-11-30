// ChildrenEntity -- computed display attributes for the 園児マスタ port.
Class extends Entity

// Age in completed years, as text; empty when no birthday is known.
Function get ageText -> $ageText : Text

var $years : Integer

$ageText:=""
If (This.childBirthday#Null)
	$years:=Year of(Current date)-Year of(This.childBirthday)
	If ((Month of(Current date)<Month of(This.childBirthday)) | ((Month of(Current date)=Month of(This.childBirthday)) & (Day of(Current date)<Day of(This.childBirthday))))
		$years:=$years-1
	End if
	$ageText:=String($years)
End if

// Class name through the N→1 relation; empty when the child has no class.
Function get classLabel -> $classLabel : Text

$classLabel:=""
If (This.class#Null)
	$classLabel:=This.class.className
End if

// Pickup person and time as one label, e.g. "お父さん 16:30".
Function get pickupLabel -> $pickupLabel : Text

$pickupLabel:=""
If (This.pickupPerson#Null)
	$pickupLabel:=This.pickupPerson
End if
If (This.pickupTime#Null)
	If (Length($pickupLabel)>0)
		$pickupLabel:=$pickupLabel+" "
	End if
	$pickupLabel:=$pickupLabel+Time string(Time(This.pickupTime))
End if
