class_name NeedleData
extends Resource

## One needle (GDD 5.6.2): a short, sharp line from Mom or Bruce, answered by
## one of the teen's voices. Authored as a .tres in data/needles/ - adding a
## needle is a data file, never a code change. NeedleSystem picks and plays them.

enum When {
	ANY,       ## any action at home
	DINNER,    ## only at the 6 PM family dinner
}

enum DayKind {
	ANY,
	GOOD,      ## Mom can care today (Mom.can_care)
	BAD,       ## hungover or passed out
}

@export var id: StringName = &""
## &"mom" or &"bruce": an NpcTalk.npc_id. They have to be in the room and awake.
@export var speaker: StringName = &"mom"
@export_multiline var line := ""

@export_group("Answers")
## What Sight sees under it on a passed check: the real reason.
@export_multiline var reason := ""
## What they say back when talking back fails and it escalates.
@export_multiline var escalation := ""

@export_group("When")
@export var when: When = When.ANY
@export var day_kind: DayKind = DayKind.ANY
## Mom's mood range this can come up in (0-100). Bruce's needles ignore it.
@export_range(0, 100) var min_mood := 0
@export_range(0, 100) var max_mood := 100
@export var requires_flag: StringName = &""
## Comes once a day without a roll while it fits, the first time a critic
## is around (GDD 5.10.2: the freeloader needle after a short jar).
@export var daily := false
## Relative odds against the other needles that fit the moment.
@export_range(1, 10) var weight := 1
