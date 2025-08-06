extends VBoxContainer

const Firebase = preload("res://addons/godot-firebase/firebase/firebase.gd")
var auth= FirebaseAuth
var user_data:={}

func _ready():
	auth = FirebaseAuth.new()

# Email login
func login_email(email:String, pswd:String) -> bool:
	var task = await auth.login_with_email_and_password(email, pswd)
	return task.success if task else false

	# Google login (requires HTML5 export)
func login_google() -> bool:
	var task = await auth.login_with_google()
	return task.success if task else false
	
func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/home interface.tscn")

# Save data (call when changes occur)
func save_game():
	var save_file = FileAccess.open("user://save_%s.json" % auth.local_id, FileAccess.WRITE)
	save_file.store_string(JSON.stringify(user_data))

# Load data (call after login)
func load_game():
	if FileAccess.file_exists("user://save_%s.json" % auth.local_id):
		var file = FileAccess.open("user://save_%s.json" % auth.local_id, FileAccess.READ)
		user_data = JSON.parse_string(file.get_as_text())

func _on_exit_pressed() -> void:
	get_tree().quit()
