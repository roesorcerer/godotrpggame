class_name Floorboard
extends Interactable

## The loose board in your room: the one place to hide money (GDD 5.10.2).
## Hidden money is safe until a search finds it (Searches).

const MENU_SCENE := preload("res://ui/choice_menu/choice_menu.tscn")


func _ready() -> void:
	super()
	prompt = "Loose floorboard"


func get_prompt(_by: Node2D) -> String:
	return "Loose floorboard ($%d under it)" % Searches.stash() if Searches.stash() > 0 else "Loose floorboard"


func _on_interact(_by: Node2D) -> void:
	var options: Array = []
	options.append({
		"text": "Hide $%d" % GameState.money,
		"hint": "Safe until somebody looks.",
		"disabled": GameState.money <= 0,
		"action": func() -> void: Searches.hide_money(GameState.money),
	})
	options.append({
		"text": "Take out $%d" % Searches.stash(),
		"hint": "Money in your pocket can't be found under the floor.",
		"disabled": Searches.stash() <= 0,
		"action": func() -> void: Searches.take_money(Searches.stash()),
	})
	var menu: ChoiceMenu = MENU_SCENE.instantiate()
	get_tree().root.add_child(menu)
	menu.open("Under the floorboard", options, "Put the board back")
