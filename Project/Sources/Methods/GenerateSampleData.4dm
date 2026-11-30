// GenerateSampleData -- seeds the demo data set.
//
// Called by On Startup when the database is empty. Also runnable by hand
// (tool4d --startup-method) to rebuild the data after deleting it.
//
// The data is the original FileMaker sample (幼稚園登降園管理システム,
// Claris jpapps 0136), extracted from the .fmp12 file with fmptools
// (fmp2json): 5 classes, 3 children and 1 setting record. The 登退園履歴
// (attendance history) table is empty in the original sample, so it is
// seeded empty as well. Names keep the original full-width spaces; the
// original dates keep their irregular formats as dates (2023/11/1,
// 2020/5/1); the pickup time "17:00" is seeded as 17:00:00.
#DECLARE

var $classes : Collection
var $c : Object
var $class : cs.ClassesEntity
var $classIds : Collection
var $children : Collection
var $child : cs.ChildrenEntity
var $status : Object

If (ds.Classes.all().length>0)
	return
End if

// --- classes (クラスマスタ) -------------------------------------------------
$classIds:=New collection()
$classes:=New collection()
$classes.push(New object("code"; "1"; "name"; "ばら"))
$classes.push(New object("code"; "2"; "name"; "きく"))
$classes.push(New object("code"; "3"; "name"; "さくら"))
$classes.push(New object("code"; "4"; "name"; "チューリップ"))
$classes.push(New object("code"; "5"; "name"; "すずらん"))

For each ($c; $classes)
	$class:=ds.Classes.new()
	$class.classCode:=$c.code
	$class.className:=$c.name
	$status:=$class.save()
	If (Not($status.success))
		ALERT(Localized string("Alert_SeedFailed")+$status.errors[0].message)
		return
	End if
	$classIds.push($class)
End for each

// --- children (園児マスタ) ---------------------------------------------------
// Field mapping: 氏名_園児→childName, 氏名_保護者1→guardian1Name,
// 氏名_園児母→guardian2Name (the FileMaker field names are inconsistent in
// the original; the second guardian is kept as guardian2).
$children:=New collection()
$children.push(New object("code"; "001"; "class"; 1; "name"; "佐藤　太郎"; "birthday"; !2022-11-27!; "g1Name"; "佐藤　一郎"; "g1Birthday"; !1994-04-30!; "g1Phone"; "000-0000-0001"; "g2Name"; "佐藤　花子"; "g2Birthday"; !2023-11-01!; "g2Phone"; "000-0000-0000"; "pickupPerson"; "お父さん"; "pickupTime"; Time("16:30:00"); "enrolled"; !2020-05-01!; "gender"; "男"))
$children.push(New object("code"; "002"; "class"; 1; "name"; "鈴木　春子"; "birthday"; !2022-05-10!; "g1Name"; "鈴木　一郎"; "g1Birthday"; !1992-06-01!; "g1Phone"; "000-0000-0000"; "g2Name"; "鈴木　花子"; "g2Birthday"; !1997-06-24!; "g2Phone"; "000-0000-0000"; "pickupPerson"; "おばあちゃん"; "pickupTime"; Time("17:00:00"); "enrolled"; !2022-04-01!; "gender"; "女"))
$children.push(New object("code"; "003"; "class"; 2; "name"; "高橋　太郎"; "birthday"; !2021-07-19!; "g1Name"; "高橋　花子"; "g1Birthday"; !2000-05-10!; "g1Phone"; "000-0000-0000"; "g2Name"; "高橋　一郎"; "g2Birthday"; !1999-11-17!; "g2Phone"; "000-0000-0000"; "pickupPerson"; ""; "pickupTime"; Null; "enrolled"; !2020-04-01!; "gender"; "男"))

For each ($c; $children)
	$child:=ds.Children.new()
	$child.childCode:=$c.code
	$child.class:=$classIds[$c.class-1]
	$child.childName:=$c.name
	$child.childBirthday:=$c.birthday
	$child.guardian1Name:=$c.g1Name
	$child.guardian1Birthday:=$c.g1Birthday
	$child.guardian1Phone:=$c.g1Phone
	$child.guardian2Name:=$c.g2Name
	$child.guardian2Birthday:=$c.g2Birthday
	$child.guardian2Phone:=$c.g2Phone
	$child.pickupPerson:=$c.pickupPerson
	$child.pickupTime:=$c.pickupTime
	$child.enrollmentDate:=$c.enrolled
	$child.gender:=$c.gender
	$status:=$child.save()
	If (Not($status.success))
		ALERT(Localized string("Alert_SeedFailed")+$status.errors[0].message)
		return
	End if
End for each

// --- setting (Setting) -------------------------------------------------------
var $setting : cs.SettingsEntity
$setting:=ds.Settings.new()
$setting.nurseryName:="みんななかよし保育園"
$status:=$setting.save()
If (Not($status.success))
	ALERT(Localized string("Alert_SeedFailed")+$status.errors[0].message)
	return
End if

// --- attendance records (登退園履歴管理) --------------------------------------
// The original sample ships this table empty; a small demo set for the
// current day is added so the 登降園履歴 list shows something on first run.
var $records : Collection
var $r : Object
var $record : cs.AttendanceRecordsEntity

$records:=New collection()
$records.push(New object("code"; "001"; "present"; True; "absent"; False; "late"; False; "early"; False; "arrival"; Time("09:05:00"); "departure"; Time("16:30:00"); "condition"; "good"; "temperature"; 36.5; "breakfast"; "yes"; "bowel"; "yes"; "pickupPerson"; ""; "pickupTime"; Null; "notes"; ""))
$records.push(New object("code"; "002"; "present"; True; "absent"; False; "late"; True; "early"; True; "arrival"; Time("09:40:00"); "departure"; Time("15:00:00"); "condition"; "normal"; "temperature"; 36.8; "breakfast"; "yes"; "bowel"; "no"; "pickupPerson"; "お母さん"; "pickupTime"; Time("17:30:00"); "notes"; ""))
$records.push(New object("code"; "003"; "present"; False; "absent"; True; "late"; False; "early"; False; "arrival"; Null; "departure"; Null; "condition"; "poor"; "temperature"; Null; "breakfast"; ""; "bowel"; ""; "pickupPerson"; ""; "pickupTime"; Null; "notes"; "体調不良のため欠席"))

For each ($r; $records)
	$record:=ds.AttendanceRecords.new()
	$record.child:=ds.Children.query("childCode = :1"; $r.code).first()
	$record.attendanceDate:=Current date
	$record.flagPresent:=($r.present=True)
	$record.flagAbsent:=($r.absent=True)
	$record.flagLate:=($r.late=True)
	$record.flagEarlyLeave:=($r.early=True)
	$record.arrivalTime:=$r.arrival
	$record.departureTime:=$r.departure
	$record.condition:=$r.condition
	$record.temperature:=$r.temperature
	$record.breakfast:=$r.breakfast
	$record.bowelMovement:=$r.bowel
	$record.pickupPersonPlanned:=$r.pickupPerson
	$record.pickupTimePlanned:=$r.pickupTime
	$record.notes:=$r.notes
	$status:=$record.save()
	If (Not($status.success))
		ALERT(Localized string("Alert_SeedFailed")+$status.errors[0].message)
		return
	End if
End for each
