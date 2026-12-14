class_name BeatData
extends Resource

## One story beat: which dialogue to play, when, and what happens after.
## Authored as a .tres in data/beats/ - adding a beat is a data file, never a
## code change. The Story autoload plays them.

enum Trigger {
	DAY_START,       ## as the day begins (after the morning fade)
	PLACE_VISITED,   ## on arriving in `place` (a scene's file name)
	NIGHT,           ## at 9 PM, or at bedtime if the teen goes to bed first
}

@export var id: StringName = &""
@export var dialogue: DialogueResource
## The `~ title` in the .dialogue file to start from.
@export var title := ""

@export_group("When")
@export var trigger: Trigger = Trigger.PLACE_VISITED
## Scene file name for PLACE_VISITED, e.g. &"ranch_interior".
@export var place: StringName = &""
## Only on this day of the summer. 0 = any day.
@export_range(0, 28) var day := 0
## A window instead of one day: the first chance from `from_day` to
## `until_day` (inclusive). 0 = no limit on that side.
@export_range(0, 28) var from_day := 0
@export_range(0, 28) var until_day := 0
## Only once this beat has played (chains a day's scenes in order).
@export var after: StringName = &""
@export var requires_flag: StringName = &""
## Never once this beat has played (a fallback for a beat that was missed).
@export var unless_played: StringName = &""

@export_group("While it plays")
## Play over a black screen: car rides and other scenes with no map.
@export var black_screen := false
## No chores today: the list is empty and nothing is missed at bedtime.
@export var day_off := false

@export_group("Afterwards")
## Nobody's home for Mom's 6 PM dinner today: she doesn't serve it, and
## missing it costs nothing.
@export var eating_out := false
## Move the clock forward to this hour (24h clock). -1 = leave it.
@export_range(-1, 23) var set_hour := -1
## Then take the player here. Empty = stay put.
@export_file("*.tscn") var travel_scene := ""
@export var travel_spawn: StringName = &""
