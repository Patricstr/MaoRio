@tool
extends Area2D

@export var next_level:PackedScene
@onready var ani_player = $AnimationPlayer
@onready var Audio = $AudioStreamPlayer2D

func _get_configuration_warnings() -> PackedStringArray:
	var hintString = ''
	if not next_level:
		hintString=['没有设置下一关的场景']
	else:
		hintString = []
	return hintString

func _on_body_entered(body: Node2D) -> void:
	if body.is_alive == true:
		print("success!")
		body.is_win = true
		ani_player.play("success_ani")
		Audio.play()
		await ani_player.animation_finished
		print("finished")
		get_parent().get_node("success_menu").next_level = next_level
		get_parent().get_node("success_menu").visible = true
	# call_deferred("change_scene")

func change_scene():
	get_tree().change_scene_to_packed(next_level)
