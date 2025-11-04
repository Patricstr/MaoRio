extends Control


func _on_next_pressed() -> void:
	pass # Replace with function body.


func _on_again_pressed() -> void:
	pass # Replace with function body.


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_packed(preload("res://Level/Level_menu.tscn"))
