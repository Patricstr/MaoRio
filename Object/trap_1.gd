extends CharacterBody2D

var gravity: = 3000
var is_fall = false


func _on_trigger_area_body_entered(body: Node2D) -> void:
	print("body enter!")
	is_fall = true

func _physics_process(delta: float) -> void:
	if is_fall:
		velocity.y += gravity*delta
	move_and_slide()
