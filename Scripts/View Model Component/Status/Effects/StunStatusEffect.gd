extends StatusEffect
class_name StunStatusEffect

var myStats:Stats
var hitIndicator:HitSuccessIndicator

#interrupts unit turn, but has a chance to not apply, (stop is 100% to hit)
func _enter_tree() -> void:
	hitIndicator = get_node("/root/Battle/Battle Controller/Hit Success Indicator")
	if hitIndicator:
		hitIndicator.HitNotification.connect(OnHitCheck)
	
	myStats = self.get_parent().get_parent().get_node("Stats")
	if myStats:
		myStats.WillChangeNotification(StatTypes.Stat.CTR).connect(OnCounterWillChange)
		
func _exit_tree() -> void:
	myStats.WillChangeNotification(StatTypes.Stat.CTR).disconnect(OnCounterWillChange)

func OnCounterWillChange(sender:Stats, exc:ValueChangeException):
	exc.FlipToggle()

func OnHitCheck(exc:MatchException):
	var _owner:Unit = GetParentUnit(self)
	if _owner == exc.target:
		exc.FlipToggle()
		
func GetParentUnit(node:Node):
	var parent = node.get_parent()
	if parent == null:
		return null
	if parent is Unit:
		return parent
	return GetParentUnit(parent)
