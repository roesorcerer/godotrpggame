extends Node

## Dev-only smoke test for the voices, checks and needles (GDD 5.3, 5.6.2).
##   godot --headless --path . res://dev/voices_smoke.tscn

var _failures: Array[String] = []
var _finished := false


func _ready() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	_run()
	if not _finished:
		_failures.append("_run() did not finish - see the script error above")
	if _failures.is_empty():
		print("VOICES SMOKE: PASS")
		get_tree().quit(0)
	else:
		for f in _failures:
			printerr("VOICES SMOKE FAIL: ", f)
		get_tree().quit(1)


func _check(condition: bool, label: String) -> void:
	if not condition:
		_failures.append(label)


func _run() -> void:
	GameState.voices = {}
	GameState.spirit = 50                      # no Spirit modifier

	# --- levels come from settled points only ---
	_check(Voices.level(Voices.SIGHT) == 1, "every voice starts at level 1")
	Voices.add_point(Voices.SIGHT, 3)
	_check(Voices.level(Voices.SIGHT) == 1, "raw points don't count until they settle")
	Voices.settle()
	_check(Voices.level(Voices.SIGHT) == 2, "3 settled points is level 2, got %d" % Voices.level(Voices.SIGHT))
	Voices.add_point(Voices.SIGHT, 39)
	Voices.settle()
	_check(Voices.level(Voices.SIGHT) == 6, "42 settled points is level 6")

	# --- the odds match the GDD 5.3.2 table at level 1 ---
	for row in [[7, 72], [9, 42], [11, 17], [13, 3]]:
		var got := Voices.chance(Voices.NERVE, row[0])
		_check(got == row[1], "Nerve 1 vs %d should be %d in 100, got %d" % [row[0], row[1], got])
	GameState.spirit = 80
	_check(Voices.chance(Voices.NERVE, 9) == 58, "Spirit 70+ adds 1 (level 1 vs 9 plays like level 2)")
	GameState.spirit = 50

	# --- double sixes pass, double ones fail ---
	_check(Voices._passes(6, 6, -20, 13), "double sixes always pass")
	_check(not Voices._passes(1, 1, 20, 7), "double ones always fail")
	_check(Voices._passes(3, 3, 1, 7), "a tie passes")

	# --- answer tags from dialogue reach the voices and teen time ---
	var heart_before := Voices.raw_points(Voices.HEART)
	var teen_before := GameState.teen_time
	EventBus.dialogue_response_chosen.emit(PackedStringArray(["voice=heart", "teen_time=60"]))
	_check(Voices.raw_points(Voices.HEART) == heart_before + 1, "[#voice=heart] gives Heart a point")
	_check(GameState.teen_time == teen_before + 60, "[#teen_time=60] counts an hour")

	# --- needles: data loads, each one compiles, answers cost what GDD 5.17 says ---
	_check(not Needles.all().is_empty(), "needles load from data/needles/")
	for needle in Needles.all():
		var res := DialogueManager.create_resource_from_text(Needles.script_for(needle, "Mom"))
		_check(res != null, "needle %s compiles" % needle.id)
	GameState.spirit = 50
	Needles.answer("take")
	_check(GameState.spirit == 45, "taking it costs 5 Spirit, got %d" % GameState.spirit)
	Needles.answer("tune_out")
	_check(GameState.spirit == 42, "tuning out costs 3, got %d" % GameState.spirit)
	Needles.answer("see_under")
	_check(GameState.spirit == (41 if Needles.passed else 37), "seeing under it costs 1 or 5")

	# --- the Friday review counts needle answers (no points per needle) ---
	GameState.needle_answers = {}
	GameClock.day = 9
	var sight_raw := Voices.raw_points(Voices.SIGHT)
	for a in ["tune_out", "tune_out", "take", "tune_out", "see_under"]:
		Needles.answer(a)
	_check(Voices.raw_points(Voices.SIGHT) == sight_raw, "needle answers earn no voice points")
	var cards := Review.cards()
	_check(cards.size() == 1 and cards[0]["text"] == "Mostly you tuned it out (Grit): 3 of 5 times.",
		"one review card for the habit, got %s" % [cards])
	_check(Review.cards(0).is_empty(), "a week with no needles has no card")

	# --- week 1 caps needles at 2 a day, then 6 ---
	GameClock.day = 4
	_check(Needles.max_today() == 2, "week 1: 2 needles a day")
	GameClock.day = 8
	_check(Needles.max_today() == 6, "from day 8: 6 a day")

	# --- needles never come on day 1 ---
	GameClock.day = 1
	_check(not Needles._allowed(), "no needles on day 1")
	_finished = true
