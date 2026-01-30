extends Node
class_name Mana

var MP:int:
	get:
		return stats.GetStat(StatTypes.Stat.MP)
	set(value):
		stats.SetStat(StatTypes.Stat.MP, value)
var MMP:int:
	get:
		return stats.GetStat(StatTypes.Stat.MMP)
	set(value):
		stats.SetStat(StatTypes.Stat.MMP, value)

var stats:Stats
var unit:Unit
var turnOrder:TurnOrderController # FIX THIS

func _ready() -> void:
	stats = get_node("../Stats")
	unit = get_parent()
	turnOrder = get_tree().root.get_node("Battle/Battle Controller/Turn Order Controller")
	stats.WillChangeNotification(StatTypes.Stat.MP).connect(OnMPWillChange)
	stats.DidChangeNotification(StatTypes.Stat.MMP).connect(OnMMPDidChange)
	turnOrder.TurnBeganNotification(unit).connect(OnTurnBegan)
	
func _exit_tree() -> void:
	turnOrder = get_tree().root.get_node("Battle/Battle Controller/Turn Order Controller")
	stats.WillChangeNotification(StatTypes.Stat.MP).disconnect(OnMPWillChange)
	stats.DidChangeNotification(StatTypes.Stat.MMP).disconnect(OnMMPDidChange)
	turnOrder.TurnBeganNotification(unit).disconnect(OnTurnBegan)
	
func OnMPWillChange(sender:Stats, vce:ValueChangeException):
	vce.AddModifier(ClampValueModifier.new(99999,0,stats.GetStat(StatTypes.Stat.MMP)))

func OnMMPDidChange(sender:Stats, oldVal:int):
	var oldMP:int = oldVal
	if (MMP > oldMP):
		MP += MMP - oldMP
	else:
		MP = clamp(MP, 0, MMP)

func OnTurnBegan(sender:TurnOrderController, value:int):
	if( MP < MMP ):
		MP += max(floori(MMP * 0.1), 1)
