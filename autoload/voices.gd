extends Node

## The four inner voices (GDD 5.3): Sight, Grit, Heart and Nerve. They are
## the teen's attributes: they grow from choices and pass or fail checks.
## State lives in GameState.voices; this node is the rules.
##
## Points come in "raw" and only count toward a level once they settle. The
## Friday review (GDD 5.9) will settle them with reframes; until it's built,
## they settle on their own at the end of every Friday.

const SIGHT := &"sight"
const GRIT := &"grit"
const HEART := &"heart"
const NERVE := &"nerve"
const ALL: Array[StringName] = [SIGHT, GRIT, HEART, NERVE]

## Settled points needed for levels 2 to 6 (GDD decision 84). Level 1 is free.
const LEVEL_AT := [3, 7, 14, 26, 42]
const MAX_LEVEL := 6
const SETTLE_WEEKDAY := 4              ## Friday (GameClock.weekday(): 0 = Mon)

## Check modifiers (GDD 5.3.2).
const HIGH_SPIRIT := 70                ## at or above: +1
const LOW_SPIRIT := 30                 ## at or below: -1


func _ready() -> void:
	EventBus.day_ended.connect(_on_day_ended)


## --- points and levels -----------------------------------------------------

static func is_voice(voice: StringName) -> bool:
	return voice in ALL


## A scripted choice voiced by `voice` (GDD 5.3.1: +1 each).
func add_point(voice: StringName, amount := 1) -> void:
	if not is_voice(voice):
		push_warning("Voices: '%s' is not a voice." % voice)
		return
	_entry(voice)["raw"] += amount
	EventBus.stats_changed.emit()


func raw_points(voice: StringName) -> int:
	return int(_entry(voice)["raw"])


func settled_points(voice: StringName) -> int:
	return int(_entry(voice)["settled"])


func level(voice: StringName) -> int:
	var points := settled_points(voice)
	var lvl := 1
	for need in LEVEL_AT:
		if points >= need:
			lvl += 1
	return mini(lvl, MAX_LEVEL)


## Raw points become settled ones. The Friday review will call this with
## reframes; for now it runs at the end of every Friday.
func settle() -> void:
	for voice in ALL:
		var entry := _entry(voice)
		entry["settled"] += entry["raw"]
		entry["raw"] = 0
	EventBus.stats_changed.emit()


func _entry(voice: StringName) -> Dictionary:
	var key := String(voice)
	if not GameState.voices.has(key):
		GameState.voices[key] = {"raw": 0, "settled": 0}
	return GameState.voices[key]


func _on_day_ended(_day: int, _summary: Dictionary) -> void:
	if GameClock.weekday() == SETTLE_WEEKDAY:
		settle()


## --- checks ----------------------------------------------------------------
## Roll 2d6 + the voice's level + modifiers; meeting the difficulty passes.
## Double sixes always pass, double ones always fail (GDD 5.3.2).

func modifier(voice: StringName) -> int:
	var mod := 0
	if GameState.spirit >= HIGH_SPIRIT:
		mod += 1
	elif GameState.spirit <= LOW_SPIRIT:
		mod -= 1
	if voice == GRIT and GameState.is_body_low():
		mod -= 1
	return mod


## Percent chance to pass, for showing the odds before the player commits.
func chance(voice: StringName, difficulty: int, extra := 0) -> int:
	var bonus := level(voice) + modifier(voice) + extra
	var passes := 0
	for a in range(1, 7):
		for b in range(1, 7):
			if _passes(a, b, bonus, difficulty):
				passes += 1
	return roundi(passes * 100.0 / 36.0)


## Returns {"passed": bool, "dice": [a, b], "total": int, "difficulty": int}.
func roll(voice: StringName, difficulty: int, extra := 0) -> Dictionary:
	var a := randi_range(1, 6)
	var b := randi_range(1, 6)
	var bonus := level(voice) + modifier(voice) + extra
	return {
		"passed": _passes(a, b, bonus, difficulty),
		"dice": [a, b],
		"total": a + b + bonus,
		"difficulty": difficulty,
	}


## A quick check from a .dialogue file (GDD 5.3.2): rolls, logs it, and
## answers pass or fail, so a scene can branch on it directly:
##     if Voices.check("sight", 7)
## Show the odds on the option first with {{Voices.chance("sight", 7)}}.
func check(voice: StringName, difficulty: int, extra := 0) -> bool:
	var result := roll(voice, difficulty, extra)
	GameState.day_log.append({"kind": "check", "voice": voice,
		"difficulty": difficulty, "passed": result["passed"]})
	return result["passed"]


static func _passes(a: int, b: int, bonus: int, difficulty: int) -> bool:
	if a == 6 and b == 6:
		return true
	if a == 1 and b == 1:
		return false
	return a + b + bonus >= difficulty
