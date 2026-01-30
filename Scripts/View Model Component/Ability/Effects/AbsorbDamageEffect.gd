extends BaseAbilityEffect
class_name AbsorbAbilityEffect

@export var trackedSiblingIndex:int
var effect:BaseAbilityEffect
var amount:int

func _ready() -> void:
	effect = GetTrackedEffect()

func _enter_tree() -> void:
	effect.hitController.HitNotification.connect(OnEffectHit)
	effect.hitController.MissedNotification.connect(OnEffectMiss)
	
func _exit_tree() -> void:
	effect.hitController.HitNotification.disconnect(OnEffectHit)
	effect.hitController.MissedNotification.disconnect(OnEffectMiss)
	
func Predict(target:Tile):
	return 0

func OnApply(target:Tile):
	var s:Stats = target.content.get_node("Stats")
	var currentHP:int = s.GetStat(StatTypes.Stat.HP)
	s.SetStat(StatTypes.Stat.HP, currentHP + amount)
	return amount
	
func OnEffectHit(sender:Unit, arg:int):
	amount = arg
	
func OnEffectMiss(sender:Unit, arg:int):
	amount = 0

func GetTrackedEffect():
	var owner:Node = get_parent()
	if trackedSiblingIndex  >= 0 && trackedSiblingIndex < owner.get_child_count():
		var sibling:Node = owner.get_child(trackedSiblingIndex)
		return sibling.get_node("Damage")
	return null
