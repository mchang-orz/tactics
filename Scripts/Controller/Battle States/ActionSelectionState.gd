extends BaseAbilityMenuState

@export var commandSelectionState: State
@export var categorySelectionState: State
@export var abilityTargetState: State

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
	var catalog:AbilityCatalog = turn.actor.find_child("Ability Catalog")
	var container:Node = catalog.get_child(category) #TODO string to node fix
	print(container)
	var menuTitle:String = container.name #TODO
	
	var count:int = catalog.AbilityCount(container)
	print(count)
	if menuOptions == null:
		menuOptions.resize(count)
	else:
		menuOptions.clear()
		
	var locks:Array[bool] = []
	locks.resize(count)
	var i:int = 0
	while i < count: #TODO use for loop instead
		var ability:Ability = catalog.GetAbility(category, i) #TODO 
		print(ability)
		var cost:AbilityMagicCost = ability.get_node("Ability Magic Cost")
		if (cost):
			menuOptions.append("{0}: {1}".format(ability.name, str(cost.amount)))
		else:
			menuOptions.append(ability.name)
		locks[i] = !ability.CanPerform()
		i += 1
	abilityMenuPanelController.Show(menuTitle, menuOptions)
	while i < count: #TODO use for loop instead
		i += 1
		abilityMenuPanelController.SetLocked(i, locks[i])
		
func Confirm():
	#turn.ability = catalog.GetAbility(category,abilityMenuPanelController.selection)
	turn.hasUnitActed = true
	if(turn.hasUnitMoved):
		turn.lockMove = true
	_owner.stateMachine.ChangeState(abilityTargetState)

func Cancel():
	_owner.stateMachine.ChangeState(categorySelectionState)

func SetOptions(options:Array[String]):
	menuOptions.clear()
	for entry in options:
		menuOptions.append(entry)
