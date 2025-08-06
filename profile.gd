extends Control

var browse_button: Button
var image_file_dialog: FileDialog
var profile_image: TextureRect

func _ready():
	# Get references to the nodes
	browse_button = $"pfp/choose pic"
	image_file_dialog = $FileDialog
	profile_image = $pfp/pfp

	# Connect the button to the method that opens the FileDialog
	browse_button.connect("pressed", _on_browse_button_pressed)
	
	# Connect the FileDialog to the method that handles file selection
	image_file_dialog.connect("file_selected", _on_file_selected)

# Method to open the FileDialog when the button is pressed
func _on_browse_button_pressed():
	image_file_dialog.popup_centered()  # Show the FileDialog

# Method to handle the selected file and update the TextureRect
func _on_file_selected(path: String):
	var new_texture = load(path)
	if new_texture != null:
		profile_image.texture = new_texture
	else:
		print("Failed to load image from: ", path)
