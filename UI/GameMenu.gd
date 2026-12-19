extends CanvasLayer

var active: bool = false
var cursor: int = 0
var menu_items: Array = []

onready var overlay = $Overlay
onready var menu_container = $Overlay/CenterContainer/VBoxContainer

func _ready():
	layer = 10
	overlay.visible = false

func _process(_delta):
	if not active:
		return
	if Input.is_action_just_pressed("ui_up"):
		update_cursor(-1)
	if Input.is_action_just_pressed("ui_down"):
		update_cursor(1)
	if Input.is_action_just_pressed("quick_action_4"):
		select_option()
	if Input.is_action_just_pressed("game_menu"):
		close_menu()

func open_menu():
	active = true
	cursor = 0
	overlay.visible = true
	menu_items = menu_container.get_children()
	highlight_cursor()

func close_menu():
	active = false
	overlay.visible = false

func update_cursor(direction: int):
	cursor = clamp(cursor + direction, 0, menu_items.size() - 1)
	highlight_cursor()

func highlight_cursor():
	var style = StyleBoxFlat.new()
	style.set_bg_color(Color(0.518, 0.493, 0.528, 1.0))
	for i in menu_items.size():
		if i == cursor:
			menu_items[i].set("custom_styles/normal", style)
		else:
			menu_items[i].set("custom_styles/normal", null)

func select_option():
	match cursor:
		0:
			close_menu()
		1:
			save_and_quit()

func save_and_quit():
	active = false
	overlay.visible = false
	SignalBus.emit_signal("return_to_main_menu")
