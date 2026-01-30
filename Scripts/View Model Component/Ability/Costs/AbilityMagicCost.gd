extends Node
class_name AbilityMagicCost

@export var amount:int
var _owner:Ability
var abilityController:AbilityMenuPanelController

func _ready() -> void:
	_owner = get_parent()
	
func _enter_tree() -> void:
	_owner.abilityController.CanPerformCheck.connect(OnCanPerformCheck)
	_owner.abilityController.DidPerformNotification.connect(OnDidPerformNotification)

func _exit_tree() -> void:
	_owner.abilityController.CanPerformCheck.disconnect(OnCanPerformCheck)
	_owner.abilityController.DidPerformNotification.disconnect(OnDidPerformNotification)

func OnCanPerformCheck(sender:Unit, args:BaseException):
	var s:Stats = get_node("Stats")
	if (s.GetStat(StatTypes.Stat.MP) < amount):
		var exc:BaseException = args
		exc.FlipToggle()

func OnDidPerformNotification(sender:Unit, args:bool):
	var s:Stats = get_node("Stats")
	s.SetStat(StatTypes.Stat.MP, s.GetStat(StatTypes.Stat.MP) - amount)
