extends Node
class_name Health

var HP:int:
	get:
		return stats.GetStat(StatTypes.Stat.HP)
	set(value):
		stats.SetStat(StatTypes.Stat.HP, value)
var MHP:int:
	get:
		return stats.GetStat(StatTypes.Stat.MHP)
	set(value):
		stats.SetStat(StatTypes.Stat.MHP, value)
		
var stats:Stats

func _ready() -> void:
	stats = get_node("../Stats")
	stats.WillChangeNotification(StatTypes.Stat.HP).connect(OnHPWillChange)
	stats.DidChangeNotification(StatTypes.Stat.MHP).connect(OnMHPDidChange)

func _exit_tree() -> void:
	stats.WillChangeNotification(StatTypes.Stat.HP).disconnect(OnHPWillChange)
	stats.DidChangeNotification(StatTypes.Stat.MHP).disconnect(OnMHPDidChange)

func OnHPWillChange(sender:Stats, vce:ValueChangeException):
	vce.AddModifier(ClampValueModifier.new(9999999, 0, stats.GetStat(StatTypes.Stat.MHP)))

func OnMHPDidChange(sender:Stats, oldVal:int):
	var oldHP:int = oldVal
	if MHP > oldHP:
		HP += MHP - oldHP
	else:
		HP = clamp(HP, 0, MHP)
