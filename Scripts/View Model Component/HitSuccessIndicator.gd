extends Node
class_name HitSuccessIndicator



@export var anchorList:Array[PanelAnchor] = []
@export var panel:LayoutAnchor
@export var arrow:TextureProgressBar
@export var label:Label


#signals
signal MissedNotification
signal HitNotification
signal AutomaticHitCheckNotification
signal AutomaticMissCheckNotification
signal StatusCheckNotification

func _ready() -> void:
	SetPosition("Hide", false)

func SetStats(chance:int, amount:int):
	arrow.value = chance
	label.text = "{0}% {1}pt(s)".format([chance,amount])

func Show():
	SetPosition("Show", true)

func Hide():
	SetPosition("Hide", false)

func SetPosition(anchorName:String, animated:bool):
	var anchor = GetAnchor(anchorName)
	await panel.ToAnchorPosition(anchor, animated)

func GetAnchor(anchorName:String):
	for anchor in self.anchorList:
		if anchor.anchorName == anchorName:
			return anchor
	return null
