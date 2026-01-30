extends BaseAbilityMenuState

@export var commandSelectionState: State
@export var categorySelectionState: State

static var category:int
#var skillGemOptions:Array[String] = ["Heavy Strike", "Infernal Blow"] #job based, setup csv
#var flaskOptions:Array[String] = ["Life Flask", "Mana Flask", "Quicksilver Flask"] #item based? or static

func Enter():
	super()
	statPanelController.ShowPrimary(turn.actor)
	
func Exit():
	super()
	await statPanelController.HidePrimary()

func LoadMenu():
	#if(category == 0):
		#menuTitle = "Skill Gems"
		#SetOptions(skillGemOptions)
	#else:
		#menuTitle = "Flasks"
		#SetOptions(flaskOptions)
	var catalog:AbilityCatalog = turn.actor.get_node("Ability Catalog")
	var container:Node = catalog.GetCategory(category)
	var menuTitle = container.name #nodes should be properly labeled
	var count:int = catalog.AbilityCount(container)
	
	
		
	abilityMenuPanelController.Show(menuTitle, menuOptions)

func Confirm():
	turn.hasUnitActed = true
	if(turn.hasUnitMoved):
		turn.lockMove = true
	_owner.stateMachine.ChangeState(commandSelectionState)

func Cancel():
	_owner.stateMachine.ChangeState(categorySelectionState)

func SetOptions(options:Array[String]):
	menuOptions.clear()
	for entry in options:
		menuOptions.append(entry)
