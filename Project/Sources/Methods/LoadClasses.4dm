// LoadClasses -- fills a class drop-down with the class master values.
//
//	LoadClasses($dropdown; $keys)
//
// $dropdown receives {values; index} (object-based drop-down data source);
// $keys receives the matching Classes IDs so the selected index can be
// resolved back to a class.
#DECLARE($dropdown : Object; $keys : Collection)

var $selection : cs.ClassesSelection
var $class : cs.ClassesEntity

$selection:=ds.Classes.all().orderBy("classCode asc")
$dropdown.values:=New collection()
$keys.clear()
For each ($class; $selection)
	$dropdown.values.push($class.className)
	$keys.push($class.ID)
End for each
