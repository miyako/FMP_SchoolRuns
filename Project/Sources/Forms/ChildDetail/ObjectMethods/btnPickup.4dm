// btnPickup -- opens the pickup defaults dialog for this child and applies
// the result to the entity immediately (the child detail still has to be
// accepted for the change to reach the database).
If (FORM Event.code=On Clicked)
	var $form : Object
	var $window : Integer

	$form:={}
	$form.entity:=Form.entity

	$window:=Open form window("PickupDefaults"; Movable form dialog box; Horizontally centered; Vertically centered)
	DIALOG("PickupDefaults"; $form)
	CLOSE WINDOW($window)

	If ($form.accepted)
		Form.pickupText:=Form.entity.pickupLabel
		If (Length(Form.pickupText)=0)
			Form.pickupText:=Localized string("Pickup_Unset")
		End if
	End if
End if
