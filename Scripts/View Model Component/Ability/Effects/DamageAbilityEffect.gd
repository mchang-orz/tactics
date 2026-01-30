extends BaseAbilityEffect
class_name DamageAbilityEffect

func Predict(target:Tile):
	var attacker:Unit = battle.GetParentUnit(self)
	var defender:Unit = target.content
	
	#get attacker information
	var attack:int = GetStat(attacker, defender, abilityCont.GetAttackNotification, 0)
	
	#get target defence
	var defence:int = GetStat(attacker, defender, abilityCont.GetDefenceNotification, 0)
	
	#calculate damage
	var damage:int = attack - (defence / 2)
	damage = max(damage, 1)
	
	#get ability power
	var power:int = GetStat(attacker, defender, abilityCont.GetPowerNotification, 0)
	
	#apply power to damage
	damage = damage * power / 100
	damage = max(damage, 1)
	
	#adjust damage based on other effects e.g. elemental, critical
	damage =  GetStat(attacker, defender, abilityCont.TweakDamageNotification, damage)
	
	#clamp damage to range
	damage = clamp(damage, minDamage, maxDamage)
	return -damage

func OnApply(target:Tile):
	var defender:Unit = target.content
	
	var value:int = Predict(target)
	value = floori(value * randf_range(0.9, 1.1))
	
	#apply dmg
	var s:Stats = defender.get_node("Stats")
	var currentHP = s.GetStat(StatTypes.Stat.HP)
	s.SetStat(StatTypes.Stat.HP, currentHP + value)
	return value
