extends Node

## Dev-only smoke test for drinking nights and searches (GDD 5.15, 5.10.2).
##   godot --headless --path . res://dev/drinking_smoke.tscn

var _failures: Array[String] = []
var _finished := false


func _ready() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	_run()
	if not _finished:
		_failures.append("_run() did not finish - see the script error above")
	if _failures.is_empty():
		print("DRINKING SMOKE: PASS")
		get_tree().quit(0)
	else:
		for f in _failures:
			printerr("DRINKING SMOKE FAIL: ", f)
		get_tree().quit(1)


func _check(condition: bool, label: String) -> void:
	if not condition:
		_failures.append(label)


func _run() -> void:
	GameState.drinking = {}
	GameState.flags = {}
	GameState.day_off = false

	# --- week 1 is scripted: no random nights ---
	GameClock.day = 5
	_check(Drinking.chance(1000) == 0.0, "no random nights in week 1")

	# --- week 2: base 4% plus pressure / 400 ---
	GameClock.day = 9
	_check(is_equal_approx(Drinking.chance(0), 0.04), "week 2 base is 4%%, got %f" % Drinking.chance(0))
	_check(is_equal_approx(Drinking.chance(40), 0.14), "40 pressure adds 10%%")

	# --- a night: kind, mood, pressure, jar, hangover ---
	GameState.drinking = {"pressure": 50}
	GameState.jar = {"balance": 20}
	GameState.doris["mood"] = 60
	Drinking.start_night(Drinking.Kind.MEAN)
	_check(Drinking.tonight() == &"mean", "tonight is a Mean night")
	_check(Mom.mood() == 54, "a night costs Mom 6 mood, got %d" % Mom.mood())
	_check(Drinking.pressure() == 20, "a night lets 30 pressure out, got %d" % Drinking.pressure())
	_check(Jar.balance() == 0, "a Mean night empties the can")
	GameClock.day = 10
	_check(Drinking.drank_last_night(), "the next day knows about last night")
	_check(is_equal_approx(Drinking.chance(0), 0.04 * Drinking.BINGE), "binges: x1.5 after a night")

	# --- guardrails: the weekly cap ---
	GameState.drinking = {"by_week": {"1": 2}}
	_check(Drinking.chance(400) == 0.0, "week 2 stops at its target plus one (2 nights)")

	# --- no random promise before the scripted week-3 one ---
	GameState.drinking = {}
	GameClock.day = 15
	Drinking.start_night(Drinking.Kind.FRIGHTENING)
	GameClock.day = 17
	_check(not Drinking.in_promise(), "no random promise before the scripted first one")

	# --- after it, a Frightening night brings a promise ---
	GameState.set_flag(Drinking.FIRST_PROMISE_FLAG)
	GameState.drinking = {}
	GameClock.day = 15
	Drinking.start_night(Drinking.Kind.FRIGHTENING)
	GameClock.day = 17
	_check(Drinking.in_promise(), "a Frightening night brings a promise")
	_check(is_equal_approx(Drinking.chance(0), 0.18 * Drinking.PROMISE_FACTOR), "promises cut the odds to 30%%")

	# --- story days are left alone ---
	GameState.day_off = true
	_check(Drinking.chance(400) == 0.0, "never on a story day")
	GameState.day_off = false

	# --- hiding money, and the punishment ladder ---
	GameState.money = 12
	GameState.stash = 0
	GameState.times_caught = 0
	_check(Searches.hide_money(100) == 12 and GameState.money == 0 and Searches.stash() == 12, "hide it all")
	_check(Searches.take_money(5) == 5 and Searches.stash() == 7, "take some back")
	GameClock.day = 9
	Searches.caught()
	_check(Searches.stash() == 0 and GameState.times_caught == 1, "caught: the stash is gone")
	_check(GameState.has_flag(Searches.SESSION_CANCELLED_FLAG), "first time: session cancelled")
	GameClock.day = int(GameState.punishment["day"])
	_check(Searches.is_grounded(), "and a day in your room")
	Searches.caught()
	_check(GameState.has_flag(Searches.HANDHELD_TAKEN_FLAG), "second time: the handheld goes")
	Searches.caught()
	GameClock.day = int(GameState.punishment["day"])
	_check(Searches.punishment_today() == "no_dinner", "third time: no dinner")
	Searches.caught()
	_check(String(GameState.punishment["kind"]) == "stripped", "fourth time: the stripped room")
	_check(not Story.has_beat_on(int(GameState.punishment["day"])), "punishments skip story days")
	_finished = true
