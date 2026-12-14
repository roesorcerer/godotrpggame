extends Node

## Arriving at Alder Hollow on foot before it opens (decision 97).
##   - The trail is open from day 1. On days 2-5 the resort is still closed
##     up: only Benny is there, at the gate. "Board goes up Saturday, kid."
##   - Those walks are the teen wandering on their own, so they count as teen
##     time, once a day. From day 6 the walk is just travel.
## Day 1's visit is the opening beat (data/beats/d01_4_hollow.tres), so this
## stays out of it.

const PLACE := &"alder_grove"
const OPEN_DAY := 6                    ## the job board goes up Saturday (day 6)
const WALK_MINUTES := 45               ## the trail from the ranch (workbench 2.4)
const SCENES_PATH := "res://dialogue/w1_benny_gate.dialogue"


func _ready() -> void:
	EventBus.place_visited.connect(_on_place_visited)


func _on_place_visited(place: StringName) -> void:
	if place != PLACE or not is_wandering_day(GameClock.day):
		return
	_count_walk()
	while SceneRouter.is_travelling() or Story.is_playing():
		await get_tree().process_frame
	DialogueManager.show_dialogue_balloon(load(SCENES_PATH), "gate")


## Days 2-5: the resort is closed, and a walk up is the teen's own time.
static func is_wandering_day(day: int) -> bool:
	return day >= 2 and day < OPEN_DAY


## Wandering up before the board opens - once a day, however many trips.
func _count_walk() -> void:
	var walked := GameState.day_log.any(func(e: Dictionary) -> bool: return e.get("kind") == "trail_walk")
	if walked:
		return
	GameState.teen_time += WALK_MINUTES
	GameState.day_log.append({"kind": "trail_walk", "minutes": WALK_MINUTES})
