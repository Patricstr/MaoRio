extends CharacterBody2D

@export var speed = 300.0
@export var is_moving = false
@export var start_right = true

@export var out_rota = 0


func _physics_process(delta):
	if is_on_wall():
		speed *= -1.0
		velocity.x = speed
	if is_moving:
		move_and_slide()
	if velocity.x > 0:
		rotation = 0.0
	elif velocity.x < 0:
		rotation = 3.14159

func _ready() -> void:
	if start_right:
		velocity.x = speed
	else:
		velocity.x = -speed
