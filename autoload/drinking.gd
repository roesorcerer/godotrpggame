extends Node

## Drinking nights (GDD 5.15): random, but not fair. They cluster, they lull
## you, and the signs are there if you can read them. The teen can't cause,
## control or cure them; everything they do moves the odds only a little.
##
## Each evening at 9 PM (or at bedtime, if you were asleep by then):
##   pressure += 3 per sober day, + money stress, + Friday/Saturday,
##               - a calm day
##   chance    = week's base + pressure / 400, x1.5 after a drinking night
##               (a binge), x0.3 while Mom's keeping a promise
## The director's guardrails: nothing in week 1 (the calendar scripts it),
## never on a story day, at most 3 nights in a row, and no more random nights
## once a week reaches its target plus one.
##
## A drinking night costs Spirit by its kind (more if you're there for it),
## drops Mom's mood, can raid the jar, can bring a search (Searches), and
## leaves Mom hungover the next day (Mom.can_care() is false).
##
## State lives in GameState.drinking; this node is the rules. Numbers are
## GDD 5.15, 5.17 and decision 69 unless marked Proposed.

enum Kind { FUN, SAD, MEAN, FRIGHTENING }
const KIND_IDS: Array[StringName] = [&"fun", &"sad", &"mean", &"frightening"]
const SPIRIT_BY_KIND := [-3, -8, -13, -18]
const MOOD_PER_NIGHT := -6
## Proposed: how much of the jar a night of each kind takes.
const JAR_TAKEN_BY_KIND := [0.0, 0.5, 1.0, 1.0]
## Proposed: asleep before it started, you only hear it through the wall.
const ASLEEP_SPIRIT_FACTOR := 0.5

const PHASE_BASE := [0.0, 0.04, 0.18, 0.34]     ## weeks 1-4
const WEEKLY_TARGET := [0, 1, 2, 3]
const FIRST_RANDOM_DAY := 8                     ## week 1 is scripted
const PRESSURE_PER_SOBER_DAY := 3
const PRESSURE_JAR_SHORT := 5
const PRESSURE_BILL_DUE := 5
const PRESSURE_WEEKEND := 5
const PRESSURE_CALM_DAY := -5
const PRESSURE_AFTER_NIGHT := -30
const PRESSURE_DIVISOR := 400.0
const BINGE := 1.5
const PROMISE_FACTOR := 0.3
const PROMISE_DAYS_MIN := 3
const PROMISE_DAYS_MAX := 5
const MAX_IN_A_ROW := 3
## Set when the scripted week-3 promise beat plays (Story names played beats
## "beat_<id>"; the beat's id is w3_promise, workbench beat 13). Random
## promises only happen after it.
const FIRST_PROMISE_FLAG := &"beat_w3_promise"

## Proposed: Sight's warning signs show at dinner when tonight's odds reach this.
const SIGN_CHANCE := 0.15
const SCENES_PATH := "res://dialogue/drinking_nights.dialogue"


func _ready() -> void:
	EventBus.anchor_reached.connect(_on_anchor_reached)
	EventBus.day_ended.connect(_on_day_ended)
	EventBus.day_started.connect(_on_day_started)
	EventBus.place_visited.connect(func(_p): _play_pending.call_deferred())


func _state() -> Dictionary:
	return GameState.drinking


func pressure() -> int:
	return int(_state().get("pressure", 0))


## The kind of tonight's drinking night, or &"" if there isn't one (yet).
func tonight() -> StringName:
	return StringName(_state().get("tonight", ""))


func drank_last_night() -> bool:
	var last := int(_state().get("last_night_day", 0))
	return last > 0 and last == GameClock.day - 1


func in_promise() -> bool:
	return GameClock.day <= int(_state().get("promise_until", 0))


func nights_this_week() -> int:
	return int(_state().get("by_week", {}).get(str(_week()), 0))


func _week() -> int:
	return clampi(floori((GameClock.day - 1) / 7.0), 0, PHASE_BASE.size() - 1)


## --- the odds --------------------------------------------------------------

## Tonight's pressure change, before the roll.
func pressure_change() -> int:
	var change := 0
	if not drank_last_night():
		change += PRESSURE_PER_SOBER_DAY
	if GameState.has_flag(Jar.SHORT_FLAG):
		change += PRESSURE_JAR_SHORT
	if Jar.bill_due_soon():
		change += PRESSURE_BILL_DUE
	if GameClock.weekday() == 4 or GameClock.weekday() == 5:
		change += PRESSURE_WEEKEND
	if ChoreSystem.remaining().is_empty() and not GameState.has_flag(Jar.SHORT_FLAG):
		change += PRESSURE_CALM_DAY
	return change


## The chance of a drinking night tonight, guardrails included.
func chance(with_pressure := -1) -> float:
	if not _random_allowed():
		return 0.0
	var p := pressure() if with_pressure < 0 else with_pressure
	var c: float = PHASE_BASE[_week()] + p / PRESSURE_DIVISOR
	if drank_last_night():
		c *= BINGE
	if in_promise():
		c *= PROMISE_FACTOR
	return clampf(c, 0.0, 1.0)


func _random_allowed() -> bool:
	if GameClock.day < FIRST_RANDOM_DAY or GameState.day_off:
		return false
	if int(_state().get("in_a_row", 0)) >= MAX_IN_A_ROW and drank_last_night():
		return false
	return nights_this_week() < WEEKLY_TARGET[_week()] + 1


## --- the evening -----------------------------------------------------------

## Runs once a day. Returns the kind, or &"" for a sober night.
func roll_evening() -> StringName:
	var state := _state()
	if int(state.get("rolled_day", 0)) == GameClock.day:
		return tonight()
	state["rolled_day"] = GameClock.day
	state["tonight"] = ""
	if GameClock.day >= FIRST_RANDOM_DAY:
		state["pressure"] = maxi(0, pressure() + pressure_change())
	if randf() >= chance():
		state["in_a_row"] = 0
		return &""
	start_night(_roll_kind())
	return tonight()


## A drinking night of this kind starts now. The calendar's scripted nights
## can call this too.
func start_night(kind: Kind) -> void:
	var state := _state()
	state["in_a_row"] = int(state.get("in_a_row", 0)) + 1 if drank_last_night() else 1
	state["last_night_day"] = GameClock.day
	state["tonight"] = String(KIND_IDS[kind])
	state["pressure"] = maxi(0, pressure() + PRESSURE_AFTER_NIGHT)
	var by_week: Dictionary = state.get("by_week", {})
	by_week[str(_week())] = int(by_week.get(str(_week()), 0)) + 1
	state["by_week"] = by_week
	state["seen"] = false
	if kind == Kind.FRIGHTENING and GameState.has_flag(FIRST_PROMISE_FLAG):
		# After a very bad night she swears she's done (GDD 5.15). The first
		# promise is the scripted week-3 beat; random ones only come after it.
		state["promise_until"] = GameClock.day + randi_range(PROMISE_DAYS_MIN, PROMISE_DAYS_MAX)
	Mom.change(MOOD_PER_NIGHT)
	var taken := Jar.vanish(JAR_TAKEN_BY_KIND[kind])
	GameState.day_log.append({"kind": "drinking", "night": KIND_IDS[kind], "jar_taken": taken})
	_play_pending()


## Proposed weights: Mom's mood and money push it darker (GDD 5.15).
func _roll_kind() -> Kind:
	var weights := [30, 30, 25, 15]
	if Mom.mood() < 45:
		weights[Kind.FUN] -= 15
		weights[Kind.MEAN] += 15
	if GameState.has_flag(Jar.SHORT_FLAG):
		weights[Kind.FRIGHTENING] += 10
	var roll := randi_range(1, int(weights.reduce(func(a, b): return a + b)))
	for kind in Kind.values():
		roll -= weights[kind]
		if roll <= 0:
			return kind
	return Kind.SAD


## The night plays when you're home for it: at 9 PM, or when you walk in.
func _play_pending() -> void:
	var kind := tonight()
	if kind == &"" or bool(_state().get("seen", true)):
		return
	if not Mom.player_in_house() or GameClock.is_paused() or Story.is_playing() or SceneRouter.is_travelling():
		return
	_state()["seen"] = true
	var index := KIND_IDS.find(kind)
	GameState.change_spirit(SPIRIT_BY_KIND[index])
	DialogueManager.show_dialogue_balloon(load(SCENES_PATH), String(kind))
	await DialogueManager.dialogue_ended
	Searches.after_night(kind)


func _on_anchor_reached(anchor: StringName) -> void:
	if anchor == &"dinner":
		_show_signs()
	elif anchor == &"night":
		roll_evening()


func _on_day_ended(_day: int, _summary: Dictionary) -> void:
	# Asleep before 9: the night still happens; you hear it through the wall.
	var kind := roll_evening()
	if kind != &"" and not bool(_state().get("seen", true)):
		_state()["seen"] = true
		var index := KIND_IDS.find(kind)
		GameState.change_spirit(roundi(SPIRIT_BY_KIND[index] * ASLEEP_SPIRIT_FACTOR))
		_state()["heard_through_wall"] = true
		Searches.after_night(kind)


func _on_day_started(_day: int) -> void:
	_state()["tonight"] = ""
	# A night out leaves her hungover; a sober night gives her a good day.
	Mom.set_can_care(not drank_last_night())
	if bool(_state().get("heard_through_wall", false)):
		_state()["heard_through_wall"] = false
		EventBus.notice.emit("You woke up twice in the night to them through the wall.")


## Sight's read at dinner (GDD 5.15): on high-odds days the house shows it.
func _show_signs() -> void:
	var preview := chance(maxi(0, pressure() + pressure_change()))
	if preview < SIGN_CHANCE:
		return
	var signs := [
		"There are new bottles in the recycling. You didn't hear them come in.",
		"Mom's humming too brightly. She's put on her good earrings for nobody.",
		"There's a paper bag on the seat of Bruce's truck. The top is twisted shut.",
	]
	var line: String = signs[randi() % signs.size()]
	if Voices.level(Voices.SIGHT) >= 2:
		line += " Tonight's going to be a night."
	if Searches.stash() > 0:
		line += " You think about what's under the floorboard."
	EventBus.notice.emit(line)
