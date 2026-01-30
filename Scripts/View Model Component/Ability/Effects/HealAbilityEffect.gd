extends BaseAbilityEffect
class_name HealAbilityEffect

func Predict(target:Tile):
	var attacker:Unit = battle.GetParentUnit(self)
	var defender:Unit = target.content

	#get attacker power to determine heal amount
	var power:int = GetStat(attacker, defender, abilityCont.GetPowerNotification, 0)
	
func OnApply(target:Tile):
	var defender:Unit = target.content
	
	var value:int = Predict(target)
	
	value = floori(value * randf_range(0.9, 1.1))
	
	value = clamp(value, minDamage, maxDamage)
	
	var s:Stats = defender.get_node("Stats")
	var currentHP = s.GetStat(StatTypes.Stat.HP)
	s.SetStat(StatTypes.Stat.HP, currentHP + value)
	return value
