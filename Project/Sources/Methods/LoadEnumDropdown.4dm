// LoadEnumDropdown -- fills an enumeration drop-down from a key collection.
//
//	LoadEnumDropdown($dropdown; $keys; $prefix)
//
// The stored value is the key; the shown value is Localized string(prefix+key).
#DECLARE($dropdown : Object; $keys : Collection; $prefix : Text)

var $key : Text

$dropdown:=New object
$dropdown.values:=New collection()
$dropdown.index:=-1
For each ($key; $keys)
	$dropdown.values.push(Localized string($prefix+$key))
End for each
