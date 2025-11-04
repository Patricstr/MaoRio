extends Control

@onready var test2 = $l1

func _on_l_1_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_1.tscn"))


func _on_l_2_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_2.tscn"))


func _on_l_3_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_3.tscn"))


func _on_l_4_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_4.tscn"))
	

func _on_l_5_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_5.tscn"))


func _on_l_6_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_6.tscn"))


func _on_l_7_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_7.tscn"))


func _on_start_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(load("res://Level/Level_start.tscn"))


func _on_l_8_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_8.tscn"))

func _on_l_9_pressed() -> void:
	var temp = get_parent().get_parent().get_node("on_choose")
	temp.play()
	await temp.finished
	get_tree().change_scene_to_packed(preload("res://Level/Level_9.tscn"))
