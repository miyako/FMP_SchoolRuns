// LoadClassList -- (re)loads the class list into the current form.
#DECLARE

Form.classes:=ds.Classes.all().orderBy("classCode asc")
Form.currentClass:=Null
Form.statusText:=Replace string(Localized string("Status_Count"); "{1}"; String(Form.classes.length))
