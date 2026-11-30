// Time label -- formats a time attribute for display.
//
//	$label:=Time label($seconds)
//
// ORDA returns catalog time fields as seconds since midnight; passing that
// number here yields "HH:MM:SS". An empty (Null) value yields "". The
// parameter is a Variant because a Null attribute value must not hit a
// typed Real parameter (-10718).
#DECLARE($seconds : Variant) -> $label : Text

$label:=""
If ($seconds#Null)
	$label:=Time string(Time($seconds))
End if
