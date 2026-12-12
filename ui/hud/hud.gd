extends CanvasLayer

## Heads-up display, kept quiet: the date, time and money top left, Spirit
## and Body top right, the 4-slot hotbar along the bottom. Plus the speech
## box, notices, the interaction prompt, the day-end summary and the fade
## between days. Every panel takes its look from ui/theme/ui_theme.tres;
## nothing here is scaled, the whole 640x360 window is.

const FADE_IN_TIME := 0.9
const FADE_OUT_TIME := 0.45
const METER_FILL_SECONDS := 0.5
const SPEECH_SECONDS := 5.0
const NOTICE_SECONDS := 4.0

@onready var _fade: ColorRect = $Fade
@onready var _date_label: Label = $Clock/Rows/DateLabel
@onready var _time_label: Label = $Clock/Rows/TimeLabel
@onready var _money_label: Label = $Clock/Rows/MoneyLabel
@onready var _spirit_bar: ProgressBar = $MeterBox/Rows/SpiritBar
@onready var _body_bar: ProgressBar = $MeterBox/Rows/BodyBar
@onready var _speech: PanelContainer = $Speech
@onready var _speech_label: Label = $Speech/Row/Text
@onready var _speech_name: Label = $Speech/Row/Who/Name
@onready var _speech_portrait: TextureRect = $Speech/Row/Who/Portrait
@onready var _prompt: Label = $Prompt
@onready var _notice: PanelContainer = $Notice
@onready var _notice_label: Label = $Notice/Text
@onready var _summary: PanelContainer = $Summary
@onready var _summary_title: Label = $Summary/Margin/Rows/Title
@onready var _summary_body: Label = $Summary/Margin/Rows/Body

var _fade_tween: Tween
var _meter_tweens := {}                  ## bar -> its running Tween
var _speech_id := 0                  ## so an old timer can't hide a newer line
var _notice_id := 0
var _holding_pause := false
var _summary_open := false
var _backpack_open := false
var _dialogue_open := false          ## a Dialogue Manager scene is running
var _prompt_text := ""               ## what the prompt would say if it were shown


func _ready() -> void:
	EventBus.day_started.connect(_on_day_started)
	EventBus.day_ended.connect(_on_day_ended)
	EventBus.minute_ticked.connect(_on_minute_ticked)
	EventBus.spirit_changed.connect(func(c, m): _show_meter(_spirit_bar, "Spirit", c, m))
	EventBus.body_changed.connect(func(c, m): _show_meter(_body_bar, "Body", c, m))
	$Backpack.toggled.connect(func(open: bool):
		_backpack_open = open
		_refresh_hotbar())
	EventBus.money_changed.connect(_on_money_changed)
	EventBus.interaction_prompt.connect(_on_interaction_prompt)
	EventBus.npc_said.connect(_on_npc_said)
	EventBus.notice.connect(_on_notice)
	EventBus.dialogue_started.connect(func():
		_dialogue_open = true
		_refresh_prompt())
	EventBus.dialogue_finished.connect(func():
		_dialogue_open = false
		_refresh_prompt())

	# The scene keeps Fade hidden so it doesn't cover the editor view; the game
	# needs it on, or no fade (travel, night, story over black) ever shows.
	_fade.visible = true
	_fade.color.a = 1.0
	_summary.visible = false
	_prompt.text = ""
	_prompt.visible = false
	_speech.visible = false
	_notice.visible = false
	_show_meter(_spirit_bar, "Spirit", GameState.spirit, GameState.METER_MAX)
	_show_meter(_body_bar, "Body", GameState.body, GameState.body_max)
	_on_money_changed(GameState.money)
	_refresh_clock()


func _unhandled_input(event: InputEvent) -> void:
	if _summary_open:
		if event.is_action_pressed("interact") or event.is_action_pressed("sleep"):
			get_viewport().set_input_as_handled()
			_close_summary()
		return

	# Dev shortcut: skip to the next morning without walking to the bed.
	if event.is_action_pressed("sleep") and not GameClock.is_paused():
		GameClock.end_day(false)


## --- fading ----------------------------------------------------------------
## The tween drives the visual; the await runs off a timer so a killed tween
## can never strand a caller (or leak the clock pause it is holding).

func fade_to_black(duration := FADE_OUT_TIME) -> void:
	_start_fade(1.0, duration)
	await get_tree().create_timer(duration).timeout


func fade_from_black(duration := FADE_IN_TIME) -> void:
	_start_fade(0.0, duration)
	await get_tree().create_timer(duration).timeout


func _start_fade(target_alpha: float, duration: float) -> void:
	if _fade_tween != null and _fade_tween.is_valid():
		_fade_tween.kill()
	_fade_tween = create_tween()
	_fade_tween.tween_property(_fade, "color:a", target_alpha, duration)


## --- day boundary ----------------------------------------------------------

func _on_day_ended(day: int, summary: Dictionary) -> void:
	_fade.color.a = 1.0
	_on_interaction_prompt("")
	_show_summary(day, summary)


func _on_day_started(_day: int) -> void:
	_refresh_clock()

	# Hold the clock until the player can see the world again. Guarded so a
	# second day starting mid-fade can't leak a pause request.
	if not _holding_pause:
		_holding_pause = true
		GameClock.request_pause()

	# Wait out the summary before the morning fade, so the player isn't reading
	# last night's report over today's kitchen.
	while _summary_open:
		await get_tree().process_frame

	await fade_from_black()
	if _holding_pause:
		_holding_pause = false
		GameClock.release_pause()


## --- the day-end summary ---------------------------------------------------

func _show_summary(day: int, summary: Dictionary) -> void:
	_summary_title.text = GameClock.date_string(day)
	_summary_body.text = _compose_summary(summary)
	_summary.visible = true
	_summary_open = true


func _close_summary() -> void:
	_summary_open = false
	_summary.visible = false


func _compose_summary(summary: Dictionary) -> String:
	var lines: Array[String] = []

	if summary.get("passed_out", false):
		lines.append("You were still up at midnight.")

	var done := int(summary.get("chores_done", 0))
	var missed: Array = summary.get("chores_missed", [])
	if done > 0:
		lines.append("You kept the house going: %d %s." % [done, "thing" if done == 1 else "things"])
	if not missed.is_empty():
		lines.append("Still waiting: %s" % ", ".join(missed).to_lower())

	var quests: Array = summary.get("quests_done", [])
	if not quests.is_empty():
		lines.append("Finished: %s" % ", ".join(quests))

	lines.append("$%d" % GameState.money)
	# Friday: the review's cards (a stub until the review screen exists).
	for card in summary.get("review", []):
		lines.append("")
		lines.append("Friday review. %s" % card["title"])
		lines.append(card["text"])
	return "\n".join(lines)


## --- readouts --------------------------------------------------------------

func _on_minute_ticked(_day_minutes: int) -> void:
	_refresh_clock()


func _refresh_clock() -> void:
	_date_label.text = GameClock.date_string()
	_time_label.text = GameClock.time_string()
	# The quiet hours (7-9 AM) read softer.
	if GameClock.is_quiet_hours():
		_time_label.theme_type_variation = &"MutedLabel"
	else:
		_time_label.theme_type_variation = &""


func _show_meter(bar: ProgressBar, meter_name: String, current: int, max_value: int) -> void:
	bar.max_value = maxi(max_value, 1)
	var old: Tween = _meter_tweens.get(bar)
	if old:
		old.kill()
	var tween := create_tween()
	tween.tween_property(bar, "value", float(current), METER_FILL_SECONDS)
	_meter_tweens[bar] = tween
	bar.tooltip_text = "%s %d / %d" % [meter_name, current, max_value]


func _on_money_changed(amount: int) -> void:
	_money_label.text = "$%d" % amount


## Dialogue in the speech box along the bottom: portrait and name on the
## left, the line on the right.
func _on_npc_said(speaker: String, text: String, portrait: Texture2D) -> void:
	_speech_label.text = text
	_speech_name.text = speaker
	_speech_portrait.texture = portrait
	_speech.visible = true
	_refresh_hotbar()
	_refresh_prompt()
	_speech_id += 1
	var id := _speech_id
	await get_tree().create_timer(SPEECH_SECONDS).timeout
	if id == _speech_id:
		_speech.visible = false
		_refresh_hotbar()
		_refresh_prompt()


## Everything that isn't an NPC talking - your own thoughts, what just
## happened - in a small panel above the prompt.
func _on_notice(text: String) -> void:
	_notice_label.text = text
	_notice.visible = true
	_notice_id += 1
	var id := _notice_id
	await get_tree().create_timer(NOTICE_SECONDS).timeout
	if id == _notice_id:
		_notice.visible = false


## Like Stardew, the hotbar steps aside while the full backpack is open, and
## while someone is talking so it doesn't crowd the speech box.
func _refresh_hotbar() -> void:
	$Hotbar.visible = not _backpack_open and not _speech.visible


## The "E: do this" line above the hotbar. It stays hidden while anyone is
## talking, so it never sits on top of dialogue.
func _on_interaction_prompt(text: String) -> void:
	_prompt_text = text
	_refresh_prompt()


func _refresh_prompt() -> void:
	_prompt.text = "E: %s" % _prompt_text if _prompt_text != "" else ""
	_prompt.visible = _prompt_text != "" and not _dialogue_open and not _speech.visible
