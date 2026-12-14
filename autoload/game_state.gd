extends Node

## Everything that survives sleep lives here and nowhere else.
## Scenes READ from this on _ready; they never store gameplay state themselves.
## One dictionary in, one dictionary out - that is the whole save format (M3).

## Spirit (the inner life) and Body (sleep, food, growth): GDD 5.2.
## Every number here is a starting value from GDD 5.17 - tune it there first.
const METER_MAX := 100
const SPIRIT_START := 70
const LOW_METER := 25                  ## under this a meter is low (GDD 5.2)
const LOW_BODY_SLOWDOWN := 1.5         ## physical work takes 50% longer on low Body
const SLEEP_HOURS_NEEDED := 9          ## a teen needs about 9 hours
const BODY_CAP_PER_HOUR_SHORT := 8     ## tomorrow's Body cap drops this much per hour short
const SPIRIT_OVERNIGHT := 3            ## a night's sleep gives a little back
const DAILY_STRAIN := [3, 4, 5, 6]     ## what the house takes from Spirit each day, weeks 1-4

var money := 0
var spirit := SPIRIT_START
var body := METER_MAX
var body_max := METER_MAX              ## today's Body cap, set by last night's sleep

var flags := {}          ## StringName -> bool
## Per-object world state that isn't a yes/no flag, e.g. a fireplace's
## OFF/WOOD/LIT. Key is the object's state_key; value is any plain Variant.
var props := {}
var npcs := {}           ## npc_id    -> {level:int, met:bool}  (quest progress is in `quests`)
## Backpack slots: each is {} (empty) or {"id": String, "count": int}. See Inventory.
var inventory: Array = []
var backpack_size := 18                ## Data.BACKPACK_START_SIZE; upgrades raise it
## The kitchen fridge: item id -> count. Only Cooking changes it.
var fridge: Dictionary = Data.STARTING_FRIDGE.duplicate()

## Mom. `mood` is 0-100 (see the Mom autoload); `mood_at_dawn` is where it
## stood this morning, for the day-end summary.
var doris := {
	"mood": 60,
	"mood_at_dawn": 60,
	"can_care": true,     ## a good day; false = hungover/passed out (Mom.can_care)
}

var campaign := {
	"fund": 0,
	"commitments": [],
	"events_run": [],
}


## Ids of the chores done today. Cleared each morning.
var chores_done: Array = []

## Ids of the once-a-day seat activities (meals) done today. Cleared each morning.
var meals_today: Array = []

## Quest progress: quest id -> "active" / "done". Kept across days (see QuestSystem).
var quests := {}

## What happened today. Cleared each morning, read by the day-end summary.
var day_log: Array = []

## True once you missed Mom's 6 PM dinner call (Mom._serve_dinner). It stays
## true for the rest of the day even if you cook for yourself: missing the
## family meal is what counts (Mom's mood, needles). Reset
## every morning.
var skipped_family_dinner := false

## The four voices' points: "sight"/"grit"/"heart"/"nerve" -> {raw, settled}.
## The Voices autoload owns the rules.
var voices := {}

## Minutes spent just being a teen this summer (GDD 5.0: hobbies, Lilith,
## bingo, the trampoline, sneaking out). Hidden; feeds the Self ending slide.
var teen_time := 0

## The jar on the fridge (the Jar autoload owns the rules): this week's
## {paid, balance, settled_day}.
var jar := {}

## Drinking nights (the Drinking autoload owns the rules): pressure, tonight's
## kind, streaks, promises, nights per week.
var drinking := {}

## Money hidden under the floorboard, and what getting caught has cost
## (the Searches autoload owns the rules). punishment = {day, kind}.
var stash := 0
## Sacks of empties waiting for the dump (Cans).
var cans := 0
var times_caught := 0
var punishment := {}

## Needle answers per week, for the Friday review (Review):
## week -> {answer -> count}.
var needle_answers := {}

## Needles drawn today (NeedleSystem caps them). Reset every morning.
var needles_today := 0

## Set by a story beat (BeatData.eating_out): the family eats somewhere else
## tonight, so Mom doesn't serve dinner at home. Reset every morning.
var eating_out := false

## Set by a story beat (BeatData.day_off): no chores today. Reset every morning.
var day_off := false


## --- resources -------------------------------------------------------------

## Positive restores, negative drains; clamped to 0..cap. Reaching 0 is
## announced on EventBus.meter_emptied for whoever runs the walk home (M6).
func change_spirit(delta: int) -> void:
	if delta == 0:
		return
	var before := spirit
	spirit = clampi(spirit + delta, 0, METER_MAX)
	EventBus.spirit_changed.emit(spirit, METER_MAX)
	if spirit == 0 and before > 0:
		EventBus.meter_emptied.emit(&"spirit")

func change_body(delta: int) -> void:
	if delta == 0:
		return
	var before := body
	body = clampi(body + delta, 0, body_max)
	EventBus.body_changed.emit(body, body_max)
	if body == 0 and before > 0:
		EventBus.meter_emptied.emit(&"body")

func is_spirit_low() -> bool:
	return spirit < LOW_METER

func is_body_low() -> bool:
	return body < LOW_METER

## How long a physical action really takes: 50% longer on low Body (GDD 5.2).
func physical_minutes(minutes: int) -> int:
	return ceili(minutes * LOW_BODY_SLOWDOWN) if is_body_low() else minutes

func add_money(amount: int) -> void:
	money += amount
	EventBus.money_changed.emit(money)

func set_flag(flag: StringName, value := true) -> void:
	flags[flag] = value
	EventBus.flag_set.emit(flag)

func has_flag(flag: StringName) -> bool:
	return flags.get(flag, false)


## --- the overnight roll ----------------------------------------------------

## Called by GameClock.end_day(), after the day number has moved on.
## Sleep resets Body to a cap set by how long you slept (100, minus 8 for each
## hour under 9), and the house takes its daily toll on Spirit (GDD 5.17).
func begin_new_day(slept_at_minutes: int, _passed_out: bool) -> void:
	var hours_slept := 24.0 - slept_at_minutes / 60.0      # bedtime -> 7 AM wake-up
	var hours_short := maxi(0, ceili(SLEEP_HOURS_NEEDED - hours_slept))
	body_max = METER_MAX - BODY_CAP_PER_HOUR_SHORT * hours_short
	body = body_max

	var week := clampi(floori((GameClock.day - 2) / 7.0), 0, DAILY_STRAIN.size() - 1)   # the day that just ended
	change_spirit(SPIRIT_OVERNIGHT - DAILY_STRAIN[week])

	skipped_family_dinner = false
	eating_out = false
	day_off = false
	needles_today = 0
	day_log = []
	chores_done = []
	meals_today = []
	doris["mood_at_dawn"] = Mom.mood()
	EventBus.spirit_changed.emit(spirit, METER_MAX)
	EventBus.body_changed.emit(body, body_max)
	EventBus.money_changed.emit(money)


## --- save blob (M3 consumes these) -----------------------------------------

func to_dict() -> Dictionary:
	return {
		"version": 10,
		"day": GameClock.day,
		"minutes": GameClock.minutes,
		"money": money,
		"spirit": spirit,
		"body": body,
		"body_max": body_max,
		"flags": flags,
		"props": props,
		"npcs": npcs,
		"inventory": inventory,
		"backpack_size": backpack_size,
		"fridge": fridge,
		"doris": doris,
		"campaign": campaign,
		"chores_done": chores_done,
		"meals_today": meals_today,
		"quests": quests,
		"day_log": day_log,
		"skipped_family_dinner": skipped_family_dinner,
		"eating_out": eating_out,
		"voices": voices,
		"jar": jar,
		"needle_answers": needle_answers,
		"drinking": drinking,
		"stash": stash,
		"cans": cans,
		"times_caught": times_caught,
		"punishment": punishment,
		"teen_time": teen_time,
		"needles_today": needles_today,
		"day_off": day_off,
	}

func from_dict(data: Dictionary) -> void:
	GameClock.day = int(data.get("day", 1))
	GameClock.minutes = int(data.get("minutes", 0))
	money = int(data.get("money", 0))
	spirit = int(data.get("spirit", SPIRIT_START))
	# Saves before version 7 had Gas: it becomes Body.
	body_max = mini(int(data.get("body_max", data.get("gas_max", METER_MAX))), METER_MAX)
	body = mini(int(data.get("body", data.get("gas", METER_MAX))), body_max)
	flags = data.get("flags", {})
	props = data.get("props", {})
	npcs = data.get("npcs", {})
	inventory = data.get("inventory", [])
	backpack_size = int(data.get("backpack_size", backpack_size))
	fridge = data.get("fridge", Data.STARTING_FRIDGE.duplicate())
	doris = data.get("doris", doris)
	campaign = data.get("campaign", campaign)
	chores_done = data.get("chores_done", [])
	meals_today = data.get("meals_today", [])
	quests = data.get("quests", {})
	day_log = data.get("day_log", [])
	skipped_family_dinner = bool(data.get("skipped_family_dinner", data.get("skipped_dinner", false)))   # old saves: "skipped_dinner"
	eating_out = bool(data.get("eating_out", false))
	voices = data.get("voices", {})
	jar = data.get("jar", {})
	needle_answers = data.get("needle_answers", {})
	drinking = data.get("drinking", {})
	stash = int(data.get("stash", 0))
	cans = int(data.get("cans", 0))
	times_caught = int(data.get("times_caught", 0))
	punishment = data.get("punishment", {})
	teen_time = int(data.get("teen_time", 0))
	needles_today = int(data.get("needles_today", 0))
	day_off = bool(data.get("day_off", false))

	EventBus.minute_ticked.emit(GameClock.minutes)
	EventBus.spirit_changed.emit(spirit, METER_MAX)
	EventBus.body_changed.emit(body, body_max)
	EventBus.money_changed.emit(money)
	EventBus.mom_mood_changed.emit(int(doris.get("mood", 60)))
	EventBus.chores_changed.emit()
	EventBus.quests_changed.emit()
	EventBus.inventory_changed.emit()
	EventBus.fridge_changed.emit()
	EventBus.stats_changed.emit()
