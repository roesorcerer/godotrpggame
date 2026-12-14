extends Node

## Arriving at Alder Hollow on foot (decision 97).
##   - The trail is open from day 1. Before day 6 the resort is still closed
##     up: only Benny is there, at the gate. "Board goes up Saturday, kid."
##   - The walk through the woods counts as teen time, once a day.
## Day 1's visit is the opening beat (data/beats/d01_4_hollow.tres), so this
## stays out of it.

const PLACE := &"alder_grove"
const OPEN_DAY := 6                    ## the job board goes up Saturday (day 6)
const WALK_MINUTES := 45               ## the trail from the ranch (workbench 2.4)
const SCENES_PATH := "res://dialogue/w1_benny_gate.dialogue"


func _ready() -> void:
	EventBus.place_visited.connect(_on_place_visited)


func _on_place_visited(place: StringName) -> void:
	if place != PLACE or GameClock.day <= 1:
		return
	_count_walk()
	if GameClock.day >= OPEN_DAY:
		return
	while SceneRouter.is_travelling() or Story.is_playing():
		await get_tree().process_frame
	DialogueManager.show_dialogue_balloon(load(SCENES_PATH), "gate")


## The walk up is the teen's own time - once a day, however many trips.
func _count_walk() -> void:
	var walked := GameState.day_log.any(func(e: Dictionary) -> bool: return e.get("kind") == "trail_walk")
	if walked:
		return
	GameState.teen_time += WALK_MINUTES
	GameState.day_log.append({"kind": "trail_walk", "minutes": WALK_MINUTES})
