// AttendanceRecordsEntity -- computed display attributes for the 登退園履歴
// management port. ORDA returns catalog time fields (登園時間, 退園時間,
// お迎え_時間_予定) as seconds since midnight, so every time label goes
// through Time string(Time(...)).
Class extends Entity

// 出欠 flags as one label, e.g. "出" or "遅・早"; empty when no flag is set.
// Flag comparisons use =True because an unset flag reads back as Null.
Function get statusLabel -> $statusLabel : Text

var $parts : Collection

$parts:=New collection()
If (This.flagPresent=True)
	$parts.push(Localized string("Status_Present"))
End if
If (This.flagAbsent=True)
	$parts.push(Localized string("Status_Absent"))
End if
If (This.flagLate=True)
	$parts.push(Localized string("Status_Late"))
End if
If (This.flagEarlyLeave=True)
	$parts.push(Localized string("Status_EarlyLeave"))
End if
$statusLabel:=$parts.join("・")

// 体調 label: the stored key is shown through its XLIFF label.
Function get conditionLabel -> $conditionLabel : Text

$conditionLabel:=Enum label("Condition_"; This.condition)

// 朝食 label.
Function get breakfastLabel -> $breakfastLabel : Text

$breakfastLabel:=Enum label("YesNo_"; This.breakfast)

// 排便 label.
Function get bowelLabel -> $bowelLabel : Text

$bowelLabel:=Enum label("YesNo_"; This.bowelMovement)

// 登園時間 label.
Function get arrivalLabel -> $arrivalLabel : Text

$arrivalLabel:=Time label(This.arrivalTime)

// 退園時間 label.
Function get departureLabel -> $departureLabel : Text

$departureLabel:=Time label(This.departureTime)

// お迎え予定 label (person and planned time).
Function get pickupPlannedLabel -> $pickupPlannedLabel : Text

$pickupPlannedLabel:=""
If (This.pickupPersonPlanned#Null)
	$pickupPlannedLabel:=This.pickupPersonPlanned
End if
If (This.pickupTimePlanned#Null)
	If (Length($pickupPlannedLabel)>0)
		$pickupPlannedLabel:=$pickupPlannedLabel+" "
	End if
	$pickupPlannedLabel:=$pickupPlannedLabel+Time string(Time(This.pickupTimePlanned))
End if
