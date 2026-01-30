extends BaseAbilityEffect
class_name ReviveAbilityEffect

var percent:float

func Predict(target:Tile):
	var s:Stats = target.content.get_node("Stats")
	return floori(s.GetStat(StatTypes.Stat.MHP) * percent)

func OnApply(target:Tile):
	var s:Stats = target.content.get_node("Stats")
	var value:int = s.SetStat(StatTypes.Stat.HP, Predict(target))
	return value
	
