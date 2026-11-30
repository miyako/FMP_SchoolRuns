// Enum label -- maps a stored enumeration key to its XLIFF label.
//
//	$label:=Enum label($prefix; $key)
//
// The stored value is the key (e.g. "good"); the shown value is the label
// (Localized string("Condition_good") -> "良い"). An empty or unknown key
// yields "". The parameter is a Variant because a Null attribute value must
// not hit a typed Text parameter (-10718).
#DECLARE($prefix : Text; $key : Variant) -> $label : Text

$label:=""
If ($key#Null)
	If (Length($key)>0)
		$label:=Localized string($prefix+$key)
	End if
End if
