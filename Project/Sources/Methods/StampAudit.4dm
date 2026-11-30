// StampAudit -- stamps the audit fields of an entity.
//
//	StampAudit($entity; $isNew)
//
// Sets createdAt/createdBy on a new entity, updatedAt/updatedBy otherwise.
#DECLARE($entity : 4D.Entity; $isNew : Boolean)

If ($isNew)
	$entity.createdAt:=Current date
	$entity.createdBy:="admin"
End if
$entity.updatedAt:=Current date
$entity.updatedBy:="admin"
