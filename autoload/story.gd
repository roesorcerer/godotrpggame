extends Node

## Plays story beats (data/beats/*.tres) when their moment comes: the start
## of a day, arriving somewhere, or the night (9 PM, or bedtime if that's
## first). A beat is pinned to one day or given a window (from_day /
## until_day) and plays at its first chance in it. Each beat plays once; that's remembered
## as the GameState flag "beat_<id>", so it saves with everything else.
##
## Also the one place that tells the game a dialogue is open: it holds the
## clock (so the player can't walk off mid-line) and relays Dialogue
## Manager's start/end onto EventBus.dialogue_started/finished.

const BEAT_DIR := "res://data/beats"
## Smoke tests run scenes from here and need a quiet game with no story.
const DEV_DIR := "res://dev/"

var _beats: Array[BeatData] = []
var _playing := false
var _open_dialogues := 0


func _ready() -> void:
	_load_catalog()
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	EventBus.dialogue_response_chosen.connect(_on_response_chosen)
	# Deferred: let everyone else hear the event first (the HUD starts its
	# morning fade, SceneRouter places the player).
	EventBus.day_started.connect(func(_d): _check.call_deferred(BeatData.Trigger.DAY_START, &""))
	EventBus.place_visited.connect(func(p): _check.call_deferred(BeatData.Trigger.PLACE_VISITED, p))
	EventBus.anchor_reached.connect(_on_anchor_reached)


func _load_catalog() -> void:
	var dir := DirAccess.open(BEAT_DIR)
	if dir == null:
		push_warning("Story: no %s directory." % BEAT_DIR)
		return
	for file in dir.get_files():
		var p_name := file.trim_suffix(".remap")
		if not p_name.ends_with(".tres"):
			continue
		var beat := load("%s/%s" % [BEAT_DIR, p_name]) as BeatData
		if beat == null or beat.id == &"" or beat.dialogue == null:
			push_warning("Story: %s needs an id and a dialogue." % p_name)
			continue
		_beats.append(beat)


## True from a beat's first line until its travel starts. Other systems
## (needles) stay quiet while a scene is running.
func is_playing() -> bool:
	return _playing


## A story beat is set for this day; punishments move off it (GDD 5.10.2).
## A window that hasn't played yet counts for every day in it.
func has_beat_on(day: int) -> bool:
	return _beats.any(func(b: BeatData) -> bool:
		if b.day == day:
			return true
		return b.until_day > 0 and in_window(b, day) and not has_played(b.id) \
			and (b.after == &"" or has_played(b.after)) \
			and (b.requires_flag == &"" or GameState.has_flag(b.requires_flag)) \
			and (b.unless_played == &"" or not has_played(b.unless_played)))


## Bedtime: a NIGHT beat that hasn't had its 9 PM yet plays before the teen
## sleeps. The bed awaits this before ending the day.
func before_sleep() -> void:
	if _playing or _open_dialogues > 0 or not _enabled():
		return
	for beat in _beats:
		if _is_due(beat, BeatData.Trigger.NIGHT, &""):
			await _play(beat)
			return


func _on_anchor_reached(anchor: StringName) -> void:
	if anchor == &"night":
		_check.call_deferred(BeatData.Trigger.NIGHT, &"")


func has_played(beat_id: StringName) -> bool:
	return GameState.has_flag(_flag(beat_id))


func _flag(beat_id: StringName) -> StringName:
	return StringName("beat_%s" % beat_id)


func _enabled() -> bool:
	var scene := get_tree().current_scene
	return scene != null and not scene.scene_file_path.begins_with(DEV_DIR)


func _check(trigger: BeatData.Trigger, place: StringName) -> void:
	# Never over another scene (a needle, a drinking night): a window beat
	# gets its next chance, and a NIGHT beat still has bedtime.
	if _playing or _open_dialogues > 0 or not _enabled():
		return
	for beat in _beats:
		if _is_due(beat, trigger, place):
			_play(beat)
			return


func _is_due(beat: BeatData, trigger: BeatData.Trigger, place: StringName) -> bool:
	return beat.trigger == trigger \
		and (trigger != BeatData.Trigger.PLACE_VISITED or beat.place == place) \
		and in_window(beat, GameClock.day) \
		and not has_played(beat.id) \
		and (beat.unless_played == &"" or not has_played(beat.unless_played)) \
		and (beat.after == &"" or has_played(beat.after)) \
		and (beat.requires_flag == &"" or GameState.has_flag(beat.requires_flag))


## Day `day` is inside the beat's day, or its from_day..until_day window.
func in_window(beat: BeatData, day: int) -> bool:
	if beat.day != 0 and beat.day != day:
		return false
	if beat.from_day > 0 and day < beat.from_day:
		return false
	return beat.until_day == 0 or day <= beat.until_day


func _play(beat: BeatData) -> void:
	_playing = true
	# Marked first, so a second trigger mid-scene can't start it again.
	GameState.set_flag(_flag(beat.id))
	if beat.day_off:
		GameState.day_off = true
		EventBus.chores_changed.emit()
	if beat.black_screen:
		await HUD.fade_to_black(0.0)

	DialogueManager.show_dialogue_balloon(beat.dialogue, beat.title)
	await DialogueManager.dialogue_ended

	if beat.eating_out:
		GameState.eating_out = true
	if beat.set_hour >= 0:
		var target := (beat.set_hour - GameClock.START_HOUR) * 60
		if target > GameClock.minutes:
			GameClock.advance(target - GameClock.minutes)
	_playing = false

	if beat.travel_scene != "":
		SceneRouter.travel(beat.travel_scene, beat.travel_spawn)
	elif beat.black_screen:
		await HUD.fade_from_black()


func _on_dialogue_started(_resource: DialogueResource) -> void:
	_open_dialogues += 1
	if _open_dialogues == 1:
		GameClock.request_pause()
		EventBus.dialogue_started.emit()


func _on_dialogue_ended(_resource: DialogueResource) -> void:
	if _open_dialogues == 0:
		return
	_open_dialogues -= 1
	if _open_dialogues == 0:
		GameClock.release_pause()
		EventBus.dialogue_finished.emit()


## Answer tags written in .dialogue files: [#voice=heart] gives that voice a
## point (GDD 5.3.1), [#teen_time=60] counts toward Be a teen (GDD 5.0).
func _on_response_chosen(tags: PackedStringArray) -> void:
	for tag in tags:
		var parts := tag.split("=", false, 1)
		if parts.size() != 2:
			continue
		match parts[0]:
			"voice":
				Voices.add_point(StringName(parts[1]))
			"teen_time":
				GameState.teen_time += int(parts[1])
