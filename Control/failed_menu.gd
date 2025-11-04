extends CanvasLayer

func _on_again_pressed() -> void:
	get_tree().reload_current_scene.call_deferred()


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_packed(load("res://Level/Level_menu.tscn"))
