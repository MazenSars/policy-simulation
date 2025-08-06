extends Control

const json_path:String = "res://files/country_flag_mapping.json"
var item: Dictionary = {}
var i: int = 0
var pm: PopupMenu
var texture_position: Vector2

func _ready() -> void:
	pm= $PopupMenu
	pm.add_item("sign trade contract", 1)
	pm.add_item("attack", 2)
	pm.add_item("spy", 3)
	pm.add_item("sign military contract", 4)
	pm.add_item("change diplomacy", 5)
	item = load_data(json_path)
	build_list()

func load_data(path: String)-> Dictionary:
	var json_string: FileAccess= FileAccess.open(path, FileAccess.READ)
	var json_data: Dictionary= JSON.parse_string(json_string.get_as_text())
	return json_data

func build_list()-> void:
	for value in item.values():
		var flag: CompressedTexture2D= load(value)
		var hbox_container: HBoxContainer= HBoxContainer.new()
		var texture_rect: TextureButton= TextureButton.new()
		texture_rect.texture_normal= flag
		texture_rect.connect("pressed", on_pressed)
		var label: Label= Label.new()
		if (i<=item.keys().size()):
			label.text=item.keys()[i]
			i+=1
		hbox_container.add_child(texture_rect)
		hbox_container.add_child(label)
		hbox_container.add_theme_constant_override("separation", 300)
		$ScrollContainer/CenterContainer/countries_list.add_child(hbox_container)

func on_pressed() -> void:
	pm.popup(Rect2(get_global_mouse_position().x, get_global_mouse_position().y, 100, 100))


func _on_popup_menu_id_pressed(id: int) -> void:
	match  id:
		1:
			pass
		2:
			pass
		3:
			pass
		4:
			pass
		5:
			pass
