extends Node

## The Friday review (GDD 5.9), as a stub. Every Friday night it builds the
## week's cards and shows them in the day summary; the real review screen
## (reframes, moving points) will read the same cards. Voice points still
## settle on their own (Voices) until that screen exists.
##
## Cards so far:
##  - How you answered the needles: which response you used most this week.
##    Needles earn no voice points (GDD 5.3.1); this is how they count.

const REVIEW_WEEKDAY := 4              ## Friday (GameClock.weekday(): 0 = Mon)

## Needle answers: id -> how the card says it, and its voice.
const ANSWERS := {
	"take": {"said": "took it", "voice": "Heart"},
	"talk_back": {"said": "talked back", "voice": "Nerve"},
	"tune_out": {"said": "tuned it out", "voice": "Grit"},
	"see_under": {"said": "looked under it", "voice": "Sight"},
}


func _ready() -> void:
	EventBus.day_ended.connect(_on_day_ended)


func week() -> int:
	return floori((GameClock.day - 1) / 7.0)


## One needle answered. Called by NeedleSystem.answer().
func record_needle_answer(answer: String) -> void:
	var key := str(week())
	var counts: Dictionary = GameState.needle_answers.get(key, {})
	counts[answer] = int(counts.get(answer, 0)) + 1
	GameState.needle_answers[key] = counts


## This week's cards: [{title, text}].
func cards(for_week := -1) -> Array[Dictionary]:
	var w := week() if for_week < 0 else for_week
	var out: Array[Dictionary] = []
	var needle_card := _needle_card(w)
	if not needle_card.is_empty():
		out.append(needle_card)
	return out


func _needle_card(w: int) -> Dictionary:
	var counts: Dictionary = GameState.needle_answers.get(str(w), {})
	var total := 0
	var best := 0
	for answer in counts:
		total += int(counts[answer])
		best = maxi(best, int(counts[answer]))
	if total == 0:
		return {}
	var most: Array[String] = []
	for answer in ANSWERS:                 # fixed order, so ties read the same way
		if int(counts.get(answer, 0)) == best:
			most.append("%s (%s)" % [ANSWERS[answer]["said"], ANSWERS[answer]["voice"]])
	return {
		"title": "When they came at you",
		"text": "Mostly you %s: %d of %d times." % [" or ".join(most), best, total],
	}


func _on_day_ended(_day: int, summary: Dictionary) -> void:
	if GameClock.weekday() == REVIEW_WEEKDAY:
		summary["review"] = cards()
