extends Control


signal predeploy_char(is_start: bool, card_type: Global.PlantType, card_resource: Resource)
signal deploy(destination: Vector2)
signal pop_stop_menu()


@export var slot_scene: PackedScene
@export var capacity: int = 6

@onready var game = get_parent().get_parent()

@onready var slot_container: HBoxContainer = %SlotContainer
@onready var jump_button: TouchScreenButton = $FullScreanArea/JumpButton
@onready var plant_button: TouchScreenButton = $FullScreanArea/PlantButton
@onready var operation_area: Control = $OpreationArea
@onready var virtual_joystick: VirtualJoystick = $FullScreanArea/VirtualJoystick

var slot_button_group = ButtonGroup.new()
var is_deploying = false

var slots = []


func _ready() -> void:
	slot_button_group.allow_unpress = true
	_limit_operation_area(1920)
	_on_window_resized()
	set_cards_list([
		Global.PlantType.SUNFLOWER,
		Global.PlantType.FLOWER_POT,
		Global.PlantType.PEASHOOTER,
	])
	get_viewport().size_changed.connect(_on_window_resized)
	if not DisplayServer.is_touchscreen_available():
		virtual_joystick.hide()
		virtual_joystick.mouse_filter = Control.MOUSE_FILTER_IGNORE


func set_cards_list(cards: Array[int]):
	for child in slot_container.get_children():
		child.queue_free()
	
	var card_count = min(cards.size(), capacity)
	var effective_cards = cards.slice(0, card_count)
	slots = []
	
	for i in range(card_count):
		var slot = slot_scene.instantiate()
		var card_type = effective_cards[i]
		var card_path = Global.plant_data[card_type]["card_path"]
		slot.card_path = load(card_path)
		slot_container.add_child(slot)
		slots.push_back(slot)
		slot.button.toggled.connect(func(toggled):
			_on_slot_toggled(toggled, card_type, slot.button)
		)
		slot.button.button_group = slot_button_group
		slot.button.disabled = false
	
	for i in range(card_count, capacity):
		var slot = slot_scene.instantiate()
		slot_container.add_child(slot)
		slot.button.button_group = slot_button_group


func cancel_deploying():
	for slot in slots:
		slot.button.button_pressed = false
	predeploy_char.emit(false, 0)


func refresh_cards_status_tip(cards_data):
	var slots = slot_container.get_children()
	for index in range(len(cards_data)):
		var elapsed_cooldown = cards_data[index]["elapsed_cooldown"]
		var cooldown = Global.plant_data[cards_data[index]["card"]]["cooldown"]
		var rate: float = elapsed_cooldown / cooldown
		if rate < 1:
			slots[index].refresh_status_tip(rate, false)
		elif game.deploy.is_predeployable(cards_data[index]["card"]):
			slots[index].refresh_status_tip(rate, true)
		else:
			slots[index].refresh_status_tip(rate, false)

func _on_slot_toggled(
	toggled: bool,
	card_type: Global.PlantType,
	slot_button: Button
) -> void:
	if game.deploy.is_predeployable(card_type):
		is_deploying = toggled
		predeploy_char.emit(toggled, card_type)
	else:
		slot_button.set_pressed_no_signal(false)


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
	deploy.emit(Vector2(1, 0))


func _on_sun_sun_amount_changed(sun_amount: float) -> void:
	%SunAmount.text = str(floori(sun_amount))


func get_sun_tip_global_rect() -> Rect2:
	return $OpreationArea/LeftTop/MainBoard/SunTip.get_global_rect()


func _on_stop_menu_button_pressed() -> void:
	pop_stop_menu.emit()
