extends Control

func _ready() -> void:
	Input.action_release("ui_left")
	Input.action_release("ui_right")
	Input.action_release("ui_up")

func _on_left_pressed() -> void:
	Input.action_press("ui_left")

func _on_right_pressed() -> void:
	Input.action_press("ui_right")

func _on_jump_pressed() -> void:
	Input.action_press("ui_up")

func _on_restart_pressed() -> void:
	get_tree().reload_current_scene.call_deferred()

func _on_left_released() -> void:
	Input.action_release("ui_left")

func _on_right_released() -> void:
	Input.action_release("ui_right")

func _on_jump_released() -> void:
	Input.action_release("ui_up")


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_packed(load("res://Level/Level_menu.tscn"))


func _on_start_pressed() -> void:
	get_tree().change_scene_to_packed(load("res://Level/Level_start.tscn"))
