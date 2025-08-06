extends Control

func _on_attack_pressed()-> void:
	get_tree().change_scene_to_file("res://scenes/war interface.tscn")

func _on_home_pressed()-> void:
	get_tree().change_scene_to_file("res://scenes/home interface.tscn")

func _on_profile_pressed()-> void:
	get_tree().change_scene_to_file("res://scenes/profile.tscn")

func _on_diplomacy_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/diplomacy.tscn")
