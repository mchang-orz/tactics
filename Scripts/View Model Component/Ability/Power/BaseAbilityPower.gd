extends Node
class_name BaseAbilityPower

var battle:BattleController
var abilityController:AbilityMenuPanelController

func _ready() -> void:
	battle = get_tree().root.get_node("Battle/Battle Controller")
	abilityController = battle.abilityMenuPanelController
	abilityController.GetAttackNotification.connect(OnGetBaseAttack)
	abilityController.GetDefenceNotification.connect(OnGetBaseDefence)
	abilityController.GetPowerNotification.connect(OnGetPower)

func _exit_tree() -> void:
	abilityController.GetAttackNotification.disconnect(OnGetBaseAttack)
	abilityController.GetDefenceNotification.disconnect(OnGetBaseDefence)
	abilityController.GetPowerNotification.disconnect(OnGetPower)

func OnGetBaseAttack(info:Info):
	if info.attacker != battle.GetParentUnit(self):
		return
	var mod:AddValueModifier = AddValueModifier.new(0, GetBaseAttack())
	info.data.append(mod)

func OnGetBaseDefence(info:Info):
	if info.attacker != battle.GetParentUnit(self):
		return
	var mod:AddValueModifier = AddValueModifier.new(0, GetBaseDefence(info.target))
	info.data.append(mod)

func OnGetPower(info:Info):
	if info.attacker != battle.GetParentUnit(self):
		return
	var mod:AddValueModifier  = AddValueModifier.new(0, GetPower())
	info.data.append(mod)

func GetBaseAttack():
	pass

func GetBaseDefence(target:Unit):
	pass

func GetPower():
	pass
