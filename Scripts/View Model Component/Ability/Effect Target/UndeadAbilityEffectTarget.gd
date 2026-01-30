extends AbilityEffectTarget
class_name UndeadAbilityEffectTarget

var toggle:bool

func IsTarget(tile:Tile):
	if tile == null || tile.content == null:
		return false
	
	var hasComponent:bool = tile.content.get_node("Undead") != null
	if hasComponent != toggle:
		return false
	
	var s:Stats = tile.content.get_node("Stats")
	return s != null && s.GetStat(StatTypes.Stat.HP) > 0
