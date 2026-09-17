extends Control


signal predeploy_char(is_start: bool, card_resource: Resource)
signal deploy(destination: Vector2)


@export var slot_scene: PackedScene
@export var capacity: int = 6

@onready var slot_container: HBoxContainer = %SlotContainer
@onready var jump_button: TouchScreenButton = $FullScreanArea/JumpButton
@onready var plant_button: TouchScreenButton = $FullScreanArea/PlantButton
@onready var operation_area: Control = $OpreationArea
@onready var virtual_joystick: VirtualJoystick = $FullScreanArea/VirtualJoystick

var slot_button_group = ButtonGroup.new()
var is_deploying = false


func _ready() -> void:
	slot_button_group.allow_unpress = true
	_limit_operation_area(1920)
	_on_window_resized()
	set_cards_list([
		preload("res://character/pea_shooter/pea_shooter_card.tscn"),
		preload("res://character/flower_pot/flower_pot_card.tscn"),
		preload("res://character/sunflower/sunflower_card.tscn")
	])
	get_viewport().size_changed.connect(_on_window_resized)
	if not DisplayServer.is_touchscreen_available():
		virtual_joystick.hide()
		virtual_joystick.mouse_filter = Control.MOUSE_FILTER_IGNORE


func set_cards_list(cards: Array[Resource]):
	for child in slot_container.get_children():
		child.queue_free()
	
	var card_count = min(cards.size(), capacity)
	var effective_cards = cards.slice(0, card_count)

	for i in range(card_count):
		var slot = slot_scene.instantiate()
		slot.card_path = effective_cards[i]
		slot_container.add_child(slot)
		slot.button.toggled.connect(_on_slot_toggled.bind(effective_cards[i]))
		slot.button.button_group = slot_button_group
		slot.button.disabled = false
	
	for i in range(card_count, capacity):
		var slot = slot_scene.instantiate()
		slot_container.add_child(slot)
		slot.button.button_group = slot_button_group


func _on_slot_toggled(toggled: bool, card_resource: Resource) -> void:
	is_deploying = toggled
	predeploy_char.emit(toggled, card_resource)


func _on_window_resized() -> void:
	var viewport_size = get_viewport_rect().size
	size = viewport_size
	var x_pos = viewport_size.x - 370
	jump_button.position.x = x_pos
	plant_button.position.x = x_pos


func _limit_operation_area(max_width: float) -> void:
	operation_area.custom_maximum_size.x = max_width


func _on_deploy_button_gui_input(event: InputEvent) -> void:
	if is_deploying:
		if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed:
			deploy.emit(Vector2(-1, 0))
		elif event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_RIGHT and event.pressed:
			deploy.emit(Vector2(1, 0))


func _on_plant_button_pressed() -> void:
	deploy.emit(Vector2(-1, 0))


func _on_sun_sun_amount_changed(sun_amount: float) -> void:
	%SunAmount.text = str(floori(sun_amount))


func get_sun_tip_global_rect() -> Rect2:
	return $OpreationArea/LeftTop/MainBoard/SunTip.get_global_rect()
