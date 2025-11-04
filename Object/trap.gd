extends Node2D

@onready var animation = $AnimationPlayer
var is_moved = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if !is_moved:
		is_moved = true
		animation.play("move_ani")
