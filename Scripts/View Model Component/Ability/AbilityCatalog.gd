extends Node
class_name AbilityCatalog

func CategoryCount():
	return get_child_count()

func GetCategory(index:int):
	if index < 0 || index >= get_child_count():
		return null
	return get_child(index).name
	
func AbilityCount(category:Node):
	return category.get_child_count() if category else 0

func GetAbility(categoryIndex:int, abilityIndex:int):
	var category:Node = get_child(categoryIndex) #TODO
	if (category == null || abilityIndex < 0 || abilityIndex >= category.get_child_count()):
		return null
	return category.get_child(abilityIndex) #TODO fix reference
