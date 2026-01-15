extends BaseAbilityPower
class_name SpellAbilityPower

@export var level:int

func GetBaseAttack():
	var stats:Stats = battle.GetParentUnit(self).get_node("Stats")
	return stats.GetStat(StatTypes.Stat.MAT)
	
func GetBaseDefence(target:Unit):
	var stats:Stats = target.get_node("Stats")
	return stats.GetStat(StatTypes.Stat.MDF)

#either integrate elemental types here, or somewhere else

func GetPower():
	return level
