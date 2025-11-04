extends Node2D

@onready var ani = $AnimationPlayer
var is_moved = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if !is_moved:
			is_moved = true
			ani.play("split")
		
		
		
