extends Node

## Hiding money, and getting caught (GDD 5.10.2). One hiding place, under
## the loose floorboard in your room (props/ranchinside/floorboard). After a
## Sad, Mean or Frightening drinking night there's a 30% chance of a search
## if anything's hidden. Sight warns you that evening (Drinking._show_signs).
##
## Getting caught: the money's gone, you're called a thief, and the
## punishment grows each time:
##   1st - Eli is called and your next session is cancelled; a day in your room
##   2nd - the same, and something you own is taken for the summer
##   3rd - a day in your room with no dinner
##   4th+ - your room is stripped; the next day skips
## A punishment never lands on a story day: it moves to the next free one.
##
## State lives in GameState (stash, times_caught, punishment); this node is
## the rules.

const SEARCH_CHANCE := 0.30
const SEARCH_KINDS: Array[StringName] = [&"sad", &"mean", &"frightening"]
## Flags the therapy and hobby systems will read once they exist.
const SESSION_CANCELLED_FLAG := &"session_cancelled"
const HANDHELD_TAKEN_FLAG := &"handheld_taken"


func _ready() -> void:
	EventBus.day_started.connect(_on_day_started)


func stash() -> int:
	return GameState.stash


## Carried money goes under the board. Returns what was moved.
func hide_money(amount: int) -> int:
	amount = mini(amount, GameState.money)
	if amount <= 0:
		return 0
	GameState.add_money(-amount)
	GameState.stash += amount
	return amount


## Money comes back out from under the board. Returns what was moved.
func take_money(amount: int) -> int:
	amount = mini(amount, GameState.stash)
	if amount <= 0:
		return 0
	GameState.stash -= amount
	GameState.add_money(amount)
	return amount


## Called once a drinking night is over.
func after_night(kind: StringName) -> void:
	if stash() > 0 and kind in SEARCH_KINDS and randf() < SEARCH_CHANCE:
		caught()


## They found it. Bruce finding it over the hoard counts too (GDD 5.8.3).
func caught() -> void:
	var lost := GameState.stash
	GameState.stash = 0
	GameState.times_caught += 1
	GameState.day_log.append({"kind": "caught", "lost": lost, "times": GameState.times_caught})
	var day := _next_free_day(GameClock.day + 1)
	match GameState.times_caught:
		1:
			GameState.set_flag(SESSION_CANCELLED_FLAG)
			GameState.punishment = {"day": day, "kind": "grounded"}
			EventBus.notice.emit("They found the money under the floorboard. Mom holds it up. \"Thief. In my own house.\" She calls your counselor and cancels.")
		2:
			GameState.set_flag(SESSION_CANCELLED_FLAG)
			GameState.set_flag(HANDHELD_TAKEN_FLAG)
			GameState.punishment = {"day": day, "kind": "grounded"}
			EventBus.notice.emit("They found it again. Your session's cancelled again, and your Game Boy is gone for the summer.")
		3:
			GameState.punishment = {"day": day, "kind": "no_dinner"}
			EventBus.notice.emit("They found it. Nobody calls anyone this time. \"You can eat when you stop stealing from us.\"")
		_:
			GameState.punishment = {"day": day, "kind": "stripped"}
			EventBus.notice.emit("They found it. When you come up, your room is a mattress on the floor.")


func punishment_today() -> String:
	var p: Dictionary = GameState.punishment
	return String(p.get("kind", "")) if int(p.get("day", 0)) == GameClock.day else ""


## A day in your room: you can't go downstairs.
func is_grounded() -> bool:
	return punishment_today() in ["grounded", "no_dinner", "stripped"]


func _next_free_day(day: int) -> int:
	while Story.has_beat_on(day):
		day += 1
	return day


func _on_day_started(_day: int) -> void:
	match punishment_today():
		"grounded":
			EventBus.notice.emit("You're not allowed out of your room today.")
		"no_dinner":
			GameState.skipped_family_dinner = true
			EventBus.notice.emit("You're not allowed out of your room today, and there's no plate for you tonight.")
		"stripped":
			_skip_day.call_deferred()


func _skip_day() -> void:
	# Let the morning fade finish first, so the skip reads as a cut.
	await get_tree().create_timer(1.2).timeout
	if punishment_today() != "stripped":
		return
	EventBus.notice.emit("A mattress on the floor. Nothing to do. The day goes by without you.")
	await get_tree().create_timer(2.0).timeout
	GameClock.end_day(false)
