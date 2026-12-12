extends Node

## Needles (GDD 5.6.2): at home, any action can draw a short, sharp line from
## Mom or Bruce, and the teen answers with one of four voices. How often they
## come depends on the critic's state and the mess, never on how well you
## did: doing everything right never makes them stop.
##
## Needle lines are data (data/needles/*.tres). Each one plays in the story
## balloon as a tiny dialogue built at runtime, so it looks and handles like
## every other scene. Registered as the `Needles` autoload.

const NEEDLE_DIR := "res://data/needles"

## Odds and limits: GDD 5.17 unless marked Proposed.
const FIRST_DAY := 2                   ## GDD 9.3: Mom's first needle is on day 2 or 3
const ACTION_CHANCE := 0.35            ## each action at home
const LOW_MOOD := 40
const LOW_MOOD_BONUS := 0.10           ## Mom's mood under 40
const AFTER_DRINKING_BONUS := 0.15     ## the day after a drinking night
const MESS_BONUS := 0.05               ## Proposed: each need left undone in the house
const DINNER_CHANCE := 0.70
const MAX_PER_DAY := 6
## Week 1 (days 2-7) is the honeymoon and the tutorial: needles stay rare.
const MAX_PER_DAY_WEEK1 := 2
const WEEK1_LAST_DAY := 7
## Clock jumps longer than this are scene cuts (sleep, story), not actions.
const MAX_ACTION_MINUTES := 240

const CHECK_DIFFICULTY := 7            ## both needle checks are quick, easy (GDD 5.3.2)
const SPIRIT_TAKE := -5
const SPIRIT_TUNE_OUT := -3
const SPIRIT_TALK_BACK := -4
const SPIRIT_ESCALATED := -8
const SPIRIT_SEEN := -1
const SPIRIT_NOT_SEEN := -5
const ESCALATION_MOOD := -10           ## GDD 5.17: lashing out at her

## The last check's result. The needle's dialogue reads it.
var passed := false

var _catalog: Array[NeedleData] = []
var _current: NeedleData
var _busy := false


func _ready() -> void:
	_load_catalog()
	EventBus.time_advanced.connect(_on_time_advanced)
	EventBus.anchor_reached.connect(_on_anchor_reached)


func _load_catalog() -> void:
	var dir := DirAccess.open(NEEDLE_DIR)
	if dir == null:
		push_warning("Needles: no %s directory." % NEEDLE_DIR)
		return
	for file in dir.get_files():
		var p_name := file.trim_suffix(".remap")
		if not p_name.ends_with(".tres"):
			continue
		var needle := load("%s/%s" % [NEEDLE_DIR, p_name]) as NeedleData
		if needle == null or needle.id == &"" or needle.line == "":
			push_warning("Needles: %s needs an id and a line." % p_name)
			continue
		_catalog.append(needle)


func all() -> Array[NeedleData]:
	return _catalog


## --- when one comes --------------------------------------------------------

func action_chance() -> float:
	var chance := ACTION_CHANCE
	if Mom.mood() < LOW_MOOD:
		chance += LOW_MOOD_BONUS
	if Drinking.drank_last_night():
		chance += AFTER_DRINKING_BONUS
	chance += MESS_BONUS * ChoreSystem.remaining().size()
	return chance


func _on_time_advanced(minutes: int) -> void:
	if minutes > 0 and minutes <= MAX_ACTION_MINUTES:
		_try(NeedleData.When.ANY, action_chance())


func _on_anchor_reached(anchor: StringName) -> void:
	if anchor == &"dinner" and Mom.can_care() and not GameState.eating_out:
		_try(NeedleData.When.DINNER, DINNER_CHANCE)


func _allowed() -> bool:
	return not _busy \
		and GameClock.day >= FIRST_DAY \
		and not GameState.day_off \
		and GameState.needles_today < max_today() \
		and not GameClock.is_paused() \
		and not Story.is_playing() \
		and Mom.player_in_house()


func max_today() -> int:
	return MAX_PER_DAY_WEEK1 if GameClock.day <= WEEK1_LAST_DAY else MAX_PER_DAY


func _try(when: NeedleData.When, chance: float) -> void:
	if not _allowed():
		return
	var critics := critics_here()
	for n in _catalog:
		if n.daily and n.when == when and critics.has(n.speaker) and fits(n) and not _played_today(n.id):
			deliver(n, critics[n.speaker])
			return
	if randf() >= chance:
		return
	var options := _catalog.filter(func(n: NeedleData) -> bool:
		return not n.daily and n.when == when and critics.has(n.speaker) and fits(n))
	if options.is_empty():
		return
	var needle := _pick(options)
	deliver(needle, critics[needle.speaker])


## Who's here to say something: npc_id -> their NpcTalk, for everyone in this
## scene who's present and awake.
func critics_here() -> Dictionary:
	var found := {}
	var scene := get_tree().current_scene
	if scene == null:
		return found
	for node in scene.find_children("*", "", true, false):
		if node is NpcTalk:
			var npc := node.get_parent() as Npc
			if npc != null and npc.is_present() and not npc.is_asleep():
				found[(node as NpcTalk).npc_id] = node
	return found


func fits(needle: NeedleData) -> bool:
	if needle.requires_flag != &"" and not GameState.has_flag(needle.requires_flag):
		return false
	match needle.day_kind:
		NeedleData.DayKind.GOOD:
			if not Mom.can_care():
				return false
		NeedleData.DayKind.BAD:
			if Mom.can_care():
				return false
	if needle.speaker == &"mom" and (Mom.mood() < needle.min_mood or Mom.mood() > needle.max_mood):
		return false
	return true


func _played_today(needle_id: StringName) -> bool:
	return GameState.day_log.any(func(e: Dictionary) -> bool:
		return e.get("kind") == "needle" and e.get("id") == needle_id)


func _pick(options: Array) -> NeedleData:
	var total := 0
	for n: NeedleData in options:
		total += n.weight
	var roll := randi_range(1, total)
	for n: NeedleData in options:
		roll -= n.weight
		if roll <= 0:
			return n
	return options[0]


## --- playing one -----------------------------------------------------------

func deliver(needle: NeedleData, talk: NpcTalk) -> void:
	_busy = true
	_current = needle
	GameState.needles_today += 1
	GameState.day_log.append({"kind": "needle", "id": needle.id, "answer": ""})
	var resource := DialogueManager.create_resource_from_text(script_for(needle, talk.display_name()))
	DialogueManager.show_dialogue_balloon(resource, "needle")
	await DialogueManager.dialogue_ended
	_busy = false


## The needle as a tiny .dialogue script. No voice tags on the answers: a
## needle is a reflex, not a scripted choice, so it earns no voice points.
func script_for(needle: NeedleData, who: String) -> String:
	var sight := Voices.chance(Voices.SIGHT, CHECK_DIFFICULTY)
	var nerve := Voices.chance(Voices.NERVE, CHECK_DIFFICULTY)
	var escalation := _clean(needle.escalation) if needle.escalation != "" else "Don't you start."
	var reason := _clean(needle.reason) if needle.reason != "" else "There's something under it. You can't tell what."
	return "\n".join([
		"~ needle",
		"%s: %s" % [who, _clean(needle.line)],
		"- Take it. \"Sorry. I'll fix it.\"",
		"\tdo Needles.answer(\"take\")",
		"\tYou say sorry. You're not sure what for.",
		"- Talk back. (Nerve, %d in 100)" % nerve,
		"\tdo Needles.answer(\"talk_back\")",
		"\tif Needles.passed",
		"\t\t%s lets it go. This time." % who,
		"\telse",
		"\t\t%s: %s" % [who, escalation],
		"- Tune it out.",
		"\tdo Needles.answer(\"tune_out\")",
		"\tYou keep your eyes on what you're doing until it's over.",
		"- See what's under it. (Sight, %d in 100)" % sight,
		"\tdo Needles.answer(\"see_under\")",
		"\tif Needles.passed",
		"\t\t%s" % reason,
		"\telse",
		"\t\tYou try to see past it. It just gets under your skin.",
		"=> END",
	])


## Called from the needle's dialogue with the answer the player picked.
func answer(kind: String) -> void:
	passed = false
	match kind:
		"take":
			GameState.change_spirit(SPIRIT_TAKE)
		"tune_out":
			GameState.change_spirit(SPIRIT_TUNE_OUT)
		"talk_back":
			passed = Voices.roll(Voices.NERVE, CHECK_DIFFICULTY)["passed"]
			GameState.change_spirit(SPIRIT_TALK_BACK if passed else SPIRIT_ESCALATED)
			if not passed and _current != null and _current.speaker == &"mom":
				Mom.change(ESCALATION_MOOD)
		"see_under":
			passed = Voices.roll(Voices.SIGHT, CHECK_DIFFICULTY)["passed"]
			GameState.change_spirit(SPIRIT_SEEN if passed else SPIRIT_NOT_SEEN)
		_:
			push_warning("Needles: unknown answer '%s'." % kind)
			return
	GameState.day_log.append({"kind": "needle",
		"id": _current.id if _current != null else &"", "answer": kind, "passed": passed})
	# No voice points per needle; the Friday review counts the habit instead.
	Review.record_needle_answer(kind)


## Text going into a dialogue script: one line, nothing the parser reads as
## markup or a speaker name.
static func _clean(text: String) -> String:
	return text.replace("\n", " ").replace("{{", "(").replace("}}", ")").replace("[", "(").replace("]", ")").strip_edges()
