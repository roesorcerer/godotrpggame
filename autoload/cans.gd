extends Node

## Cans and bottles (GDD 5.10.1): a minimal stand-in until the Clearlake dump
## and Mom's rides are built (decision 98).
##   - From day 3, "Sack the empties" is a need in the kitchen. Each time
##     it's done, one sack waits by the back door.
##   - Every Thursday (day 4 is the first), Mom has to go to Clearlake anyway
##     and drops you at the dump's recycling window: the sacks become cash.
## When the dump map and the ride check exist, redeem() moves there and the
## Thursday drop-off goes.
##
## Registered as the `Cans` autoload. Sacks waiting live in GameState.cans.

const FIRST_DAY := 3
const KNOWS_FLAG := &"knows_cans"      ## puts the chore on the list
const CHORE_ID := &"sack_empties"
const PAY_PER_SACK := 4                ## Proposed, inside GDD 5.10.1's $3-6 a sack
const DUMP_WEEKDAY := 3                ## Thursday (GameClock.weekday(): 0 = Mon)


func _ready() -> void:
	EventBus.day_started.connect(_on_day_started)
	EventBus.chore_completed.connect(_on_chore_completed)


func sacks() -> int:
	return GameState.cans


func _on_chore_completed(chore_id: StringName) -> void:
	if chore_id == CHORE_ID:
		GameState.cans += 1
		EventBus.notice.emit("A full sack by the back door. It clinks when you set it down. That's money.")


func _on_day_started(day: int) -> void:
	if day == FIRST_DAY and not GameState.has_flag(KNOWS_FLAG):
		GameState.set_flag(KNOWS_FLAG)
		EventBus.notice.emit("The recycling's overflowing. Bruce's cans, mostly. Clearlake pays for those by the sack.")
	if GameClock.weekday() == DUMP_WEEKDAY and sacks() > 0 and not GameState.day_off:
		redeem()


## The recycling window: every sack waiting becomes cash. Returns the dollars.
func redeem() -> int:
	var dollars := sacks() * PAY_PER_SACK
	if dollars <= 0:
		return 0
	GameState.cans = 0
	GameState.add_money(dollars)
	EventBus.notice.emit("Mom drops you at the Clearlake dump on her way to the store. The recycling window counts your sacks: $%d." % dollars)
	return dollars
