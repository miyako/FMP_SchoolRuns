// LoadChildrenPicklist -- fills a child drop-down for the pickup defaults.
//
//	LoadChildrenPicklist($dropdown; $keys)
//
// $dropdown receives {values; index} with "code name" labels; $keys receives
// the matching Children IDs.
#DECLARE($dropdown : Object; $keys : Collection)

var $selection : cs.ChildrenSelection
var $child : cs.ChildrenEntity

$selection:=ds.Children.all().orderBy("childCode asc")
$dropdown.values:=New collection()
$keys.clear()
For each ($child; $selection)
	$dropdown.values.push($child.childCode+" "+$child.childName)
	$keys.push($child.ID)
End for each
