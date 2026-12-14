extends Node

## Dev-only smoke test for Elsie, beat 1 (Approach): every path through
## w2_d08_approach.dialogue runs to the end, gives at most 2 voice points,
## never counts teen time, and sets the flags it promises.
##   godot --headless --path . res://dev/elsie_smoke.tscn

const DIALOGUE := "res://dialogue/w2_d08_approach.dialogue"

var _failures: Array[String] = []
var _finished := false


func _ready() -> void:
	await get_tree().process_frame
	await _run()
	if not _finished:
		_failures.append("_run() did not finish - see the script error above")
	if _failures.is_empty():
		print("ELSIE SMOKE: PASS")
		get_tree().quit(0)
	else:
		for f in _failures:
			printerr("ELSIE SMOKE FAIL: ", f)
		get_tree().quit(1)


func _check(condition: bool, label: String) -> void:
	if not condition:
		_failures.append(label)


## Plays the beat picking `picks` in order at each choice. Returns
## {"tags": all response tags, "lines": line count, "texts": every line}.
func _play(picks: Array) -> Dictionary:
	var res: DialogueResource = load(DIALOGUE)
	var tags: Array[String] = []
	var texts: Array[String] = []
	var line: DialogueLine = await DialogueManager.get_next_dialogue_line(res, "approach")
	var guard := 0
	while line != null and guard < 200:
		guard += 1
		if not line.responses.is_empty():
			var pick: int = picks.pop_front() if not picks.is_empty() else 0
			var response: DialogueResponse = line.responses[pick]
			for t in response.tags:
				tags.append(t)
			texts.append(response.text)
			line = await DialogueManager.get_next_dialogue_line(res, response.next_id)
		else:
			texts.append(line.text)
			line = await DialogueManager.get_next_dialogue_line(res, line.next_id)
	return {"tags": tags, "texts": texts}


func _run() -> void:
	var res: DialogueResource = load(DIALOGUE)
	_check(res != null and res.cues.has("approach"), "the beat compiles with an approach cue")
	# The beat is data: day 8, at Alder Hollow.
	var beat: BeatData = load("res://data/beats/d08_approach.tres")
	_check(beat.place == &"alder_grove" and beat.from_day == 8 and beat.until_day == 10,
		"the beat plays on the first Alder Hollow visit, days 8-10")
	_run_windows()

	for approach in 3:
		for jacks in 4:
			GameState.flags = {}
			GameState.voices = {}
			var played: Dictionary = await _play([approach, jacks])
			var voice_tags: Array = played["tags"].filter(func(t): return t.begins_with("voice="))
			var label := "approach %d, jacks %d" % [approach, jacks]
			_check(voice_tags.size() <= 2, "%s: at most 2 voice points, got %s" % [label, voice_tags])
			_check(not played["tags"].any(func(t): return t.begins_with("teen_time")), "%s: no teen time" % label)
			_check(GameState.has_flag(&"elsie_approached"), "%s: elsie_approached is set" % label)
			if jacks == 1:
				_check(GameState.has_flag(&"elsie_clue_initials") != GameState.has_flag(&"elsie_jacks_on_sill"),
					"%s: the check either finds the initials or loses the jacks" % label)
				_check(played["texts"].any(func(t): return " in 100)" in t and not "{{" in t),
					"%s: the option shows the odds" % label)
			if jacks == 3:
				_check(GameState.has_flag(&"elsie_jacks_on_sill"), "%s: leaving them puts them on the sill" % label)
			# Elsie's tell is first heard only when you call her out.
			var tell: bool = played["texts"].any(func(t): return "Cross my heart" in t)
			_check(tell == (jacks == 2), "%s: 'Cross my heart' only on the Nerve answer" % label)
	_finished = true


## Beat windows, the windowsill fallback, and the walk's teen time.
func _run_windows() -> void:
	var approach: BeatData = load("res://data/beats/d08_approach.tres")
	var sill: BeatData = load("res://data/beats/d08_jacks_sill.tres")
	var missed: BeatData = load("res://data/beats/d10_jacks_missed.tres")
	var visit := BeatData.Trigger.PLACE_VISITED
	var night := BeatData.Trigger.NIGHT
	GameState.flags = {}
	for day in [7, 8, 9, 10, 11]:
		GameClock.day = day
		var due := Story._is_due(approach, visit, &"alder_grove")
		_check(due == (day >= 8 and day <= 10), "approach due on day %d: %s" % [day, due])
	GameClock.day = 9
	_check(not Story._is_due(approach, visit, &"ranch"), "the approach only plays at Alder Hollow")
	_check(Story.has_beat_on(9), "an unplayed window keeps punishments off its days")

	# No visit by the night of day 10: the jacks come to you.
	GameClock.day = 9
	_check(not Story._is_due(missed, night, &""), "the fallback waits for day 10")
	GameClock.day = 10
	_check(Story._is_due(missed, night, &""), "day 10, no visit: the jacks on the windowsill")
	_check(not Story._is_due(sill, night, &""), "and not the after-the-approach version")
	_check(not Story._is_due(missed, BeatData.Trigger.DAY_START, &""), "the fallback is a night scene")

	# Visited and lost the jacks: they're on the sill that night; no fallback.
	GameState.set_flag(Story._flag(approach.id))
	GameClock.day = 8
	_check(not Story._is_due(approach, visit, &"alder_grove"), "the approach plays once")
	_check(not Story._is_due(sill, night, &""), "kept the jacks: nothing on the sill")
	_check(not Story.has_beat_on(9), "a played window frees its days")
	GameState.set_flag(&"elsie_jacks_on_sill")
	_check(Story._is_due(sill, night, &""), "lost or left them: on the sill that night")
	GameClock.day = 10
	_check(not Story._is_due(missed, night, &""), "the fallback never plays after the approach")

	var res: DialogueResource = load("res://dialogue/w2_jacks_sill.dialogue")
	_check(res.cues.has("after_approach") and res.cues.has("missed"), "the windowsill scenes compile")

	# Teen time for the walk up: only days 2-5, before the board opens.
	var arrival := load("res://world/alder_grove/hollow_arrival.gd")
	for day in [1, 2, 5, 6, 8]:
		_check(arrival.is_wandering_day(day) == (day >= 2 and day <= 5),
			"the walk up is teen time on day %d: %s" % [day, arrival.is_wandering_day(day)])
