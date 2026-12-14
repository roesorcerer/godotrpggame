extends Node

## Dev-only smoke test for the jar (GDD 5.10.2).
##   godot --headless --path . res://dev/jar_smoke.tscn

var _failures: Array[String] = []
var _finished := false


func _ready() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	_run()
	if not _finished:
		_failures.append("_run() did not finish - see the script error above")
	if _failures.is_empty():
		print("JAR SMOKE: PASS")
		get_tree().quit(0)
	else:
		for f in _failures:
			printerr("JAR SMOKE FAIL: ", f)
		get_tree().quit(1)


func _check(condition: bool, label: String) -> void:
	if not condition:
		_failures.append(label)


func _food() -> int:
	var total := 0
	for id in GameState.fridge:
		total += int(GameState.fridge[id])
	return total


func _run() -> void:
	GameState.jar = {}
	GameState.fridge = {}
	GameState.money = 25
	GameState.spirit = 50
	GameState.doris["mood"] = 50

	# --- shares rise each week ---
	GameClock.day = 1
	_check(Jar.share() == 10, "week 1 share is $10")
	GameClock.day = 22
	_check(Jar.share() == 40, "week 4 share is $40")

	# --- paying in: capped at what you owe and what you have ---
	GameClock.day = 6                          # Saturday, Jun 16
	_check(GameClock.weekday() == Jar.GROCERY_WEEKDAY, "day 6 is a Saturday")
	_check(Jar.pay(4) == 4 and Jar.owed() == 6, "a partial payment leaves $6 owed")
	_check(Mom.mood() == 50, "no approval until the share is in")
	_check(Jar.pay(100) == 6 and Jar.owed() == 0, "can't pay more than you owe")
	_check(GameState.money == 15, "paying took $10 from you, left %d" % GameState.money)
	_check(Mom.mood() == 50 + Jar.PAID_MOOD, "paying up lifts Mom's mood by 3")

	# --- a paid Saturday: full groceries, no freeloader ---
	Jar.settle()
	var full := _food()
	_check(full > 0 and not GameState.has_flag(Jar.SHORT_FLAG), "paid: groceries come, no short flag")
	_check(Jar.paid() == 0 and Jar.balance() == 0, "the week resets after shopping")
	Jar.settle()
	_check(_food() == full, "Saturday only shops once")

	# --- the normal week is about $60, so short always buys less (decision 98) ---
	var week_cost := 0
	for g in Jar.groceries():
		week_cost += g.price * g.weekly_packs
	_check(week_cost >= 55 and week_cost <= 65, "a normal week costs about $60, got $%d" % week_cost)
	_check(Jar.SHARES.max() < week_cost, "the biggest share is still less than a normal week")

	# --- week 1's money: sack the empties (day 3), the dump on Thursday (day 4) ---
	GameState.flags = {}
	GameState.cans = 0
	GameState.money = 0
	GameState.day_off = false
	GameClock.day = 2
	var sack := ChoreSystem.get_chore(Cans.CHORE_ID)
	_check(sack != null and not ChoreSystem.is_scheduled_today(sack), "no empties to sack before day 3")
	GameClock.day = 3
	EventBus.day_started.emit(3)
	_check(ChoreSystem.is_scheduled_today(sack), "day 3: sacking the empties is a need")
	ChoreSystem.credit(sack)
	_check(Cans.sacks() == 1, "one sack waiting")
	GameClock.day = 4
	EventBus.day_started.emit(4)
	_check(Cans.sacks() == 0 and GameState.money == Cans.PAY_PER_SACK, "Thursday: the dump pays $%d, got $%d" % [Cans.PAY_PER_SACK, GameState.money])
	GameState.money = 0
	GameState.chores_done = []

	# --- a short Saturday: Spirit and mood, freeloader on, and a list to write ---
	GameState.fridge = {}
	GameClock.day = 13
	GameState.spirit = 50
	GameState.doris["mood"] = 50
	GameState.jar = {"paid": 7, "balance": 7}
	Jar.settle()
	_check(_food() == 0, "short: nothing comes home until you write the list")
	_check(Jar.list_budget() == 7, "the list's budget is what you put in, got %d" % Jar.list_budget())
	_check(GameState.spirit == 50 + Jar.SHORT_SPIRIT, "short costs 6 Spirit")
	_check(Mom.mood() == 50 + Jar.SHORT_MOOD, "short costs 5 of Mom's mood")
	_check(GameState.has_flag(Jar.SHORT_FLAG), "short sets jar_short")
	var freeloaders := Needles.all().filter(func(n): return n.daily and Needles.fits(n))
	_check(not freeloaders.is_empty(), "the freeloader needles fit while jar_short is set")
	Jar.buy({&"frozen_pizza": 1, &"bread": 5})       # $5 pizza, then $2 loaves while money lasts
	_check(GameState.fridge.get(&"frozen_pizza", 0) == 1, "bought the pizza")
	_check(GameState.fridge.get(&"bread", 0) == 2, "and one loaf with the $2 left, got %d" % GameState.fridge.get(&"bread", 0))
	_check(Jar.list_budget() == -1, "the list is done")

	# --- paid, but a drinking night raided the can: blamed anyway ---
	GameState.fridge = {}
	GameClock.day = 20
	GameState.spirit = 50
	GameState.jar = {"paid": 40, "balance": 40}
	GameState.set_flag(Jar.SHORT_FLAG, false)
	_check(Jar.vanish(0.5) == 20 and Jar.balance() == 20, "a night takes half the can")
	_check(GameState.has_flag(Jar.RAIDED_FLAG), "the raid sets jar_raided")
	var blame := Needles.all().filter(func(n): return n.id == &"mom_grocery_money" and Needles.fits(n))
	_check(blame.size() == 1, "Mom's 'Where's the grocery money?' needle fits after a raid")
	Jar.settle()
	_check(Jar.list_budget() == 20, "raided: a $20 list")
	_check(GameState.has_flag(Jar.SHORT_FLAG), "raided counts as short: the freeloader comes too")
	_check(GameState.spirit == 50 + Jar.SHORT_SPIRIT, "and it costs Spirit like short")
	_check(not GameState.has_flag(Jar.RAIDED_FLAG), "Saturday clears jar_raided")
	Jar.buy({})

	# --- the power bill shows a week ahead and sets its flag unpaid ---
	GameClock.day = 10
	_check(Jar.calendar_text().contains("Power bill"), "the bill is on the calendar a week ahead: %s" % Jar.calendar_text())
	_check(Jar.bill_due_soon(), "a bill due soon is money stress")
	GameClock.day = 15
	EventBus.day_started.emit(15)
	_check(GameState.has_flag(&"power_shutoff_notice"), "unpaid on the due day sets the shutoff flag")
	_finished = true
