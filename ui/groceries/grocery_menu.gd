class_name GroceryMenu
extends CanvasLayer

## Saturday's list when the jar came up short (GDD decision 95): Mom buys her
## own things, and the teen picks what the money they put in buys for the
## week. Time stops while it's open. Esc or the button hands the list over
## as it stands. Emits `chosen` with grocery id -> packs, then frees itself.

signal chosen(packs: Dictionary)

@onready var _intro: Label = %Intro
@onready var _rows: VBoxContainer = %Rows
@onready var _total: Label = %Total
@onready var _done: Button = %Done

var _budget := 0
var _items: Array[GroceryData] = []
var _packs := {}                       ## grocery id -> packs picked
var _counts := {}                      ## grocery id -> its count Label
var _is_open := false


func open(budget: int, items: Array[GroceryData]) -> void:
	_is_open = true
	_budget = budget
	_items = items
	GameClock.request_pause()
	_intro.text = "The jar came up short. Mom's buying her own things. What you put in, $%d, is what you get to eat this week." % budget
	for g in _items:
		_packs[g.id] = 0
		_rows.add_child(_make_row(g))
	_done.pressed.connect(_finish)
	_refresh()
	_done.grab_focus.call_deferred()


func spent() -> int:
	var total := 0
	for g in _items:
		total += g.price * int(_packs[g.id])
	return total


## For tests and scripted scenes: add one pack if it fits the budget.
func add_pack(grocery_id: StringName) -> bool:
	for g in _items:
		if g.id == grocery_id and spent() + g.price <= _budget:
			_packs[g.id] += 1
			_refresh()
			return true
	return false


func _make_row(g: GroceryData) -> HBoxContainer:
	var row := HBoxContainer.new()
	var name_label := Label.new()
	name_label.text = "%s, %s: $%d" % [g.display_name, g.pack_name, g.price]
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(name_label)
	var minus := Button.new()
	minus.text = "-"
	minus.pressed.connect(func() -> void:
		if _packs[g.id] > 0:
			_packs[g.id] -= 1
			_refresh())
	row.add_child(minus)
	var count := Label.new()
	count.custom_minimum_size = Vector2(16, 0)
	count.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_counts[g.id] = count
	row.add_child(count)
	var plus := Button.new()
	plus.text = "+"
	plus.pressed.connect(func() -> void: add_pack(g.id))
	row.add_child(plus)
	return row


func _refresh() -> void:
	for g in _items:
		(_counts[g.id] as Label).text = str(_packs[g.id])
	_total.text = "$%d of $%d" % [spent(), _budget]


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_finish()


func _finish() -> void:
	if not _is_open:
		return
	_is_open = false
	GameClock.release_pause()
	chosen.emit(_packs.duplicate())
	queue_free()
