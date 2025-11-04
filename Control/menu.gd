extends Control

func _on_start_new_pressed() -> void:
	get_tree().change_scene_to_packed(preload("res://Level/Level_1.tscn"))


func _on_choose_pressed() -> void:
	get_tree().change_scene_to_packed(preload("res://Level/Level_menu.tscn"))
