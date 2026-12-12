extends HBoxContainer

## The always-visible row along the bottom of the screen: the first
## Data.HOTBAR_SIZE backpack slots. Mouse wheel or a click picks the held slot.
## Each slot draws its own frame from the theme (InventorySlot), so there is
## no art to line up with.

const SLOT_SCENE := preload("res://ui/inventory/inventory_slot.tscn")
const SLOT_SIZE := Vector2(22, 22)

var _slots: Array[InventorySlot] = []


func _ready() -> void:
	for i in Data.HOTBAR_SIZE:
		var slot: InventorySlot = SLOT_SCENE.instantiate()
		slot.index = i
		slot.custom_minimum_size = SLOT_SIZE
		slot.clicked.connect(Inventory.select)
		add_child(slot)
		_slots.append(slot)
	EventBus.inventory_changed.connect(_refresh)
	EventBus.hotbar_selected.connect(func(_i): _refresh())
	_refresh()


func _refresh() -> void:
	for slot in _slots:
		slot.refresh()
		slot.set_selected(slot.index == Inventory.selected)


func _unhandled_input(event: InputEvent) -> void:
	if not visible or GameClock.is_paused():
		return
	if event.is_action_pressed("hotbar_next"):
		Inventory.select(Inventory.selected + 1)
	elif event.is_action_pressed("hotbar_prev"):
		Inventory.select(Inventory.selected - 1)
