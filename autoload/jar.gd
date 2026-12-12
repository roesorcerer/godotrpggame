extends Node

## The jar (GDD 5.10.2): a coffee can on the fridge that the household runs
## on. Every Saturday Mom shops, and the teen owes a rising share: $10, $20,
## $30, then $40.
##  - Share paid, and still in the can: the normal groceries come home.
##  - Short: Mom buys her own things, and the teen picks what food the money
##    in the can buys (decision 95). Paying short also costs Spirit and Mom's
##    mood, and the "freeloader" needle comes daily until the next Saturday
##    (NeedleData.daily, gated on jar_short). Week 1 is meant to come up
##    short (decision 94).
##  - A drinking night can take money out of the can (vanish()). From then
##    until Saturday Mom asks "Where's the grocery money?" every day (a daily
##    needle on jar_raided); Sight sees she took it. On Saturday a raided can
##    counts as short like any other: she blames the teen anyway.
##
## The fridge calendar also shows the bills (BILLS). Nobody pays them yet;
## paying one in town comes with the Cobble Creek map. An unpaid bill sets its
## flag on the due day, for the story to pick up (the week-3 shutoff notice).
##
## State lives in GameState.jar; this node is the rules.

const SHARES := [10, 20, 30, 40]       ## your share, weeks 1-4 (GDD 5.10.2, decision 70)
const GROCERY_WEEKDAY := 5             ## Saturday (GameClock.weekday(): 0 = Mon)
const PAID_MOOD := 3                   ## GDD 5.17: paying the jar
const SHORT_MOOD := -5                 ## GDD 5.17: paying short
const SHORT_SPIRIT := -6               ## GDD 5.17: paying the jar short
const SHORT_FLAG := &"jar_short"       ## set from a short Saturday to the next one
const RAIDED_FLAG := &"jar_raided"     ## set when a drinking night takes from the can, until Saturday
const GROCERY_DIR := "res://data/groceries"
const LIST_SCENE := preload("res://ui/groceries/grocery_menu.tscn")

## Bills on the fridge calendar (Proposed amounts and dates). `flag` is set
## on the due day if it's still unpaid; `paid_flag` marks it paid.
const BILLS := [
	{"id": &"power", "label": "Power bill", "day": 15, "amount": 45,
		"flag": &"power_shutoff_notice", "paid_flag": &"bill_power_paid"},
]
const BILL_WARNING_DAYS := 7           ## how far ahead the calendar shows a bill

var _groceries: Array[GroceryData] = []
var _list_open := false


func _ready() -> void:
	_load_groceries()
	EventBus.anchor_reached.connect(_on_anchor_reached)
	EventBus.day_ended.connect(_on_day_ended)
	EventBus.day_started.connect(_on_day_started)
	# A list left waiting (you weren't home) opens at the next quiet moment.
	EventBus.place_visited.connect(func(_p): _offer_list.call_deferred())
	EventBus.dialogue_finished.connect(func(): _offer_list.call_deferred())


func _load_groceries() -> void:
	var dir := DirAccess.open(GROCERY_DIR)
	if dir == null:
		push_warning("Jar: no %s directory." % GROCERY_DIR)
		return
	for file in dir.get_files():
		var p_name := file.trim_suffix(".remap")
		if p_name.ends_with(".tres"):
			var g := load("%s/%s" % [GROCERY_DIR, p_name]) as GroceryData
			if g != null and g.id != &"":
				_groceries.append(g)
	_groceries.sort_custom(func(a: GroceryData, b: GroceryData) -> bool: return a.price < b.price)


func _grocery(grocery_id: StringName) -> GroceryData:
	for g in _groceries:
		if g.id == grocery_id:
			return g
	return null


func groceries() -> Array[GroceryData]:
	return _groceries


## --- the share -------------------------------------------------------------

func week() -> int:
	return clampi(floori((GameClock.day - 1) / 7.0), 0, SHARES.size() - 1)


func share() -> int:
	return SHARES[week()]


func paid() -> int:
	return int(GameState.jar.get("paid", 0))


## What's left of your share this week.
func owed() -> int:
	return maxi(0, share() - paid())


## Dollars in the can right now.
func balance() -> int:
	return int(GameState.jar.get("balance", 0))


## Put money in, up to what you still owe. Returns the amount paid.
func pay(amount: int) -> int:
	amount = mini(amount, mini(GameState.money, owed()))
	if amount <= 0:
		return 0
	GameState.add_money(-amount)
	GameState.jar["paid"] = paid() + amount
	GameState.jar["balance"] = balance() + amount
	GameState.day_log.append({"kind": "jar", "paid": amount})
	if owed() == 0:
		# A moment of approval. It doesn't stop the needles (GDD 5.10.2).
		Mom.change(PAID_MOOD)
		EventBus.notice.emit("You fold the bills into the can. Your share's in.")
	EventBus.jar_changed.emit()
	return amount


## A drinking night helps itself to the can. Returns what was taken.
func vanish(fraction: float) -> int:
	var taken := floori(balance() * clampf(fraction, 0.0, 1.0))
	if taken > 0:
		GameState.jar["balance"] = balance() - taken
		GameState.set_flag(RAIDED_FLAG)
		EventBus.jar_changed.emit()
	return taken


## --- the calendar ----------------------------------------------------------

func calendar_text() -> String:
	var lines: Array[String] = []
	lines.append("Groceries: today." if GameClock.weekday() == GROCERY_WEEKDAY else "Groceries: Saturday.")
	for bill in BILLS:
		if GameState.has_flag(bill["paid_flag"]):
			continue
		var days_left: int = bill["day"] - GameClock.day
		if days_left < 0:
			lines.append("%s: overdue." % bill["label"])
		elif days_left <= BILL_WARNING_DAYS:
			lines.append("%s, $%d: due %s." % [bill["label"], bill["amount"], GameClock.date_string(bill["day"])])
	return " ".join(lines)


## A bill due in the next week and not paid: money stress for the drinking
## model (GDD 5.15).
func bill_due_soon() -> bool:
	for bill in BILLS:
		var days_left: int = bill["day"] - GameClock.day
		if not GameState.has_flag(bill["paid_flag"]) and days_left >= 0 and days_left <= BILL_WARNING_DAYS:
			return true
	return false


func _on_day_started(day: int) -> void:
	for bill in BILLS:
		if day == bill["day"] and not GameState.has_flag(bill["paid_flag"]):
			GameState.set_flag(bill["flag"])
	_offer_list.call_deferred()


## --- Saturday --------------------------------------------------------------

## Saturday's shopping. Runs once a week: at dinner, or at bedtime if you
## slept through it.
func settle() -> void:
	if int(GameState.jar.get("settled_day", 0)) == GameClock.day:
		return
	GameState.jar["settled_day"] = GameClock.day
	var in_can := balance()
	GameState.set_flag(RAIDED_FLAG, false)
	if in_can >= share():
		for g in _groceries:
			Cooking.stock(g.item, g.weekly_packs * g.pack_size)
		GameState.set_flag(SHORT_FLAG, false)
		EventBus.notice.emit("Groceries. Mom bangs the bags onto the counter. \"See? Someone in this house helps.\"")
	else:
		# Short is short, whoever emptied the can.
		GameState.change_spirit(SHORT_SPIRIT)
		Mom.change(SHORT_MOOD)
		GameState.set_flag(SHORT_FLAG, true)
		if owed() > 0:
			EventBus.notice.emit("The jar's short. Mom's doing her own shopping. She'll get whatever you can pay for.")
		else:
			EventBus.notice.emit("The can is lighter than you left it. Mom looks at you like you know where it went.")
		GameState.jar["list_budget"] = in_can
	GameState.jar["paid"] = 0
	GameState.jar["balance"] = 0
	EventBus.jar_changed.emit()
	_offer_list()


## The short-week list, waiting to be written. -1 = none.
func list_budget() -> int:
	return int(GameState.jar.get("list_budget", -1))


## Buy from the list: grocery id -> packs, in the order written. Whatever
## doesn't fit the budget is left on the shelf.
func buy(packs: Dictionary) -> void:
	var left := maxi(list_budget(), 0)
	for id in packs:
		var g := _grocery(StringName(id))
		if g == null:
			continue
		var n := int(packs[id])
		while n > 0 and left >= g.price:
			Cooking.stock(g.item, g.pack_size)
			left -= g.price
			n -= 1
	GameState.jar["list_budget"] = -1
	EventBus.jar_changed.emit()


func _offer_list() -> void:
	var budget := list_budget()
	if budget < 0 or _list_open:
		return
	if budget == 0:
		GameState.jar["list_budget"] = -1
		EventBus.notice.emit("There's nothing in the can, so there's nothing on the list for you this week.")
		return
	if not Mom.player_in_house() or GameClock.is_paused() or Story.is_playing() or SceneRouter.is_travelling():
		return
	_list_open = true
	var menu: GroceryMenu = LIST_SCENE.instantiate()
	get_tree().root.add_child(menu)
	menu.open(budget, _groceries)
	var packs: Dictionary = await menu.chosen
	_list_open = false
	buy(packs)


func _on_anchor_reached(anchor: StringName) -> void:
	if anchor == &"dinner" and GameClock.weekday() == GROCERY_WEEKDAY:
		settle()


func _on_day_ended(_day: int, _summary: Dictionary) -> void:
	# end_day() still has today's number when this fires.
	if GameClock.weekday() == GROCERY_WEEKDAY:
		settle()
