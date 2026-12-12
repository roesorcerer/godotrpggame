extends Node

## Dev-only smoke test for the M0 foundation. Not part of the game.
## Run headless:
##   godot --headless --path . res://dev/m0_smoke.tscn
## Exits with code 0 if the clock, the day boundary, and Spirit and Body behave.

var _failures: Array[String] = []
var _finished := false            ## set by the last line of _run(); a script error skips it
var _seen_day_started := 0
var _seen_day_ended := 0
var _seen_hours := 0
var _advanced: Array[int] = []    ## time_advanced payloads
var _anchors: Array[StringName] = []   ## anchor_reached payloads


func _ready() -> void:
	EventBus.day_started.connect(func(_d): _seen_day_started += 1)
	EventBus.day_ended.connect(func(_d, _s): _seen_day_ended += 1)
	EventBus.hour_ticked.connect(func(_h): _seen_hours += 1)
	EventBus.time_advanced.connect(func(m): _advanced.append(m))
	EventBus.anchor_reached.connect(func(a): _anchors.append(a))

	await get_tree().process_frame
	await get_tree().process_frame

	await _run()
	if not _finished:
		_failures.append("_run() did not finish - see the script error above")

	if _failures.is_empty():
		print("M0 SMOKE: PASS")
		get_tree().quit(0)
	else:
		for f in _failures:
			printerr("M0 SMOKE FAIL: ", f)
		get_tree().quit(1)


## Missed chores cost Mom's mood at bedtime. These tests are about sleep, so
## tick off every chore first to keep the house out of it.
func _settle_house() -> void:
	GameState.chores_done = ChoreSystem.all().map(func(c): return String(c.id))


func _check(condition: bool, label: String) -> void:
	if not condition:
		_failures.append(label)


func _run() -> void:
	# --- clock reads correctly at the start of a day ---
	_check(GameClock.day == 1, "day starts at 1")
	_check(GameClock.clock_hour() == 7, "starts at 7 AM, got %d" % GameClock.clock_hour())
	_check(GameClock.time_string() == "7:00 AM", "time_string, got %s" % GameClock.time_string())
	_check(GameClock.weekday_name() == "Mon", "day 1 is Monday")
	_check(GameClock.date_string() == "Mon, Jun 11", "day 1 is Mon, Jun 11, got %s" % GameClock.date_string())
	_check(GameClock.date_string(24) == "Wed, Jul 4", "day 24 is the Fourth, got %s" % GameClock.date_string(24))
	_check(GameClock.date_string(28) == "Sun, Jul 8", "day 28 is the buyout, got %s" % GameClock.date_string(28))
	_check(_seen_day_started == 1, "day_started fired once at boot, got %d" % _seen_day_started)

	# --- the clock never ticks on its own ---
	for i in 30:
		await get_tree().process_frame
	_check(GameClock.minutes == 0, "standing still keeps the clock at 7 AM, got %s" % GameClock.time_string())

	# --- advancing time ---
	GameClock.advance(60 * 9)                      # 7 AM -> 4 PM
	_check(GameClock.time_string() == "4:00 PM", "after +9h, got %s" % GameClock.time_string())
	_check(_seen_hours == 9, "9 hour ticks, got %d" % _seen_hours)

	GameClock.advance(40)
	_check(GameClock.time_string() == "4:40 PM", "after +40m, got %s" % GameClock.time_string())
	_check(_advanced == [540, 40], "time_advanced sends the minutes spent, got %s" % [_advanced])

	# --- the quiet hours window (7-9 AM) ---
	_check(not GameClock.is_quiet_hours(), "4:40 PM is not quiet hours")

	# --- Spirit and Body: clamped, and an empty meter is announced ---
	var emptied: Array[StringName] = []
	EventBus.meter_emptied.connect(func(m): emptied.append(m))
	GameState.body = 50
	GameState.change_body(-20)
	_check(GameState.body == 30, "Body is 30 after spending 20, got %d" % GameState.body)
	GameState.change_body(-999)
	_check(GameState.body == 0, "Body stops at 0, got %d" % GameState.body)
	_check(emptied.size() == 1 and emptied[0] == &"body", "an empty Body is announced, got %s" % [emptied])
	GameState.change_body(999)
	_check(GameState.body == GameState.body_max, "food can't fill past the cap")
	GameState.spirit = 10
	GameState.change_spirit(5)
	_check(GameState.spirit == 15 and GameState.is_spirit_low(), "15 Spirit is low, got %d" % GameState.spirit)

	# --- low Body slows physical work ---
	GameState.body = GameState.LOW_METER - 1
	_check(GameState.physical_minutes(60) == 90, "low Body: an hour's work takes 90 min")
	GameState.body = GameState.body_max
	_check(GameState.physical_minutes(60) == 60, "normal Body: an hour is an hour")

	# --- early to bed: full rest, and the house still takes its toll ---
	_settle_house()
	GameState.spirit = 50
	var day_before := GameClock.day
	GameClock.end_day(false)                        # slept at 3:40 PM, before 11 PM
	_check(GameClock.day == day_before + 1, "day advanced")
	_check(GameClock.minutes == 0, "clock reset to 6 AM")
	_check(_seen_day_ended == 1, "day_ended fired once")
	_check(GameClock.weekday_name() == "Tue", "day 2 is Tuesday")
	_check(GameState.body_max == GameState.METER_MAX,
		"a full night keeps the 100 cap, got %d" % GameState.body_max)
	_check(GameState.body == GameState.body_max, "you wake up full")
	var expected_spirit: int = 50 + GameState.SPIRIT_OVERNIGHT - GameState.DAILY_STRAIN[0]
	_check(GameState.spirit == expected_spirit,
		"sleep minus the house's strain: expected %d, got %d" % [expected_spirit, GameState.spirit])

	# --- skipping dinner no longer touches sleep (it costs Mom's mood instead) ---
	_settle_house()
	GameState.skipped_family_dinner = true
	GameClock.end_day(false)
	_check(GameState.body_max == GameState.METER_MAX, "skipping dinner leaves the cap alone")
	_check(not GameState.skipped_family_dinner, "dinner flag resets each morning")

	# --- in bed at 11 PM: 8 hours, one short ---
	_settle_house()
	GameClock.minutes = (23 - GameClock.START_HOUR) * 60
	GameClock.end_day(false)
	_check(GameState.body_max == GameState.METER_MAX - GameState.BODY_CAP_PER_HOUR_SHORT,
		"an hour short lowers the cap to 92, got %d" % GameState.body_max)

	# --- staying up till the clock runs out at midnight: 7 hours, two short ---
	_settle_house()
	GameClock.minutes = (19 - GameClock.START_HOUR) * 60
	GameClock.advance(GameClock.MINUTES_PER_DAY)    # runs the clock out -> passed out
	_check(GameState.body_max == GameState.METER_MAX - 2 * GameState.BODY_CAP_PER_HOUR_SHORT,
		"midnight lowers the cap to 84, got %d" % GameState.body_max)

	# --- pause stacking (the HUD holds one while its fade runs) ---
	while GameClock.is_paused():
		GameClock.release_pause()
	GameClock.request_pause()
	GameClock.request_pause()
	GameClock.release_pause()
	_check(GameClock.is_paused(), "two pauses, one release = still paused")
	GameClock.release_pause()
	_check(not GameClock.is_paused(), "balanced releases unpause")
	GameClock.release_pause()
	_check(not GameClock.is_paused(), "extra release cannot go negative")

	# --- save round-trip (M3 leans on this) ---
	GameState.money = 137
	GameState.set_flag(&"met_hal")
	var blob := GameState.to_dict()
	GameState.money = 0
	GameState.from_dict(blob)
	_check(GameState.money == 137, "money survives a save round-trip")
	_check(GameState.has_flag(&"met_hal"), "flags survive a save round-trip")

	_check_anchors()
	_finished = true


## Day anchors (A-06): crossing 18:00 is dinner, 21:00 is night, each once a day.
func _check_anchors() -> void:
	GameClock.end_day(false)                       # a fresh 7 AM
	_anchors.clear()
	GameState.skipped_family_dinner = false

	GameClock.advance((17 - GameClock.START_HOUR) * 60 + 30)     # 7 AM -> 5:30 PM
	_check(_anchors.is_empty(), "no anchor before 6 PM, got %s" % [_anchors])
	GameClock.advance(60)                                        # -> 6:30 PM
	_check(_anchors == [&"dinner"], "crossing 6 PM fires dinner, got %s" % [_anchors])
	# This smoke scene isn't the house, so dinner was missed.
	_check(GameState.skipped_family_dinner, "missing dinner outside the house sets skipped_family_dinner")
	GameClock.advance(30)                                        # -> 7:00 PM
	_check(_anchors == [&"dinner"], "dinner fires exactly once, got %s" % [_anchors])
	GameClock.advance(150)                                       # -> 9:30 PM
	_check(_anchors == [&"dinner", &"night"], "crossing 9 PM fires night, got %s" % [_anchors])

	# One long action that jumps past both still fires each, in order.
	GameClock.end_day(false)
	_anchors.clear()
	GameClock.advance((22 - GameClock.START_HOUR) * 60)          # 7 AM -> 10 PM
	_check(_anchors == [&"dinner", &"night"], "a jump past both fires both in order, got %s" % [_anchors])
