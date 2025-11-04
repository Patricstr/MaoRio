extends CharacterBody2D

@onready var Audio = $AudioStreamPlayer2D
@export var speed = 200.0
@export var start_right = true

var enemy_killed = false

# Get the gravity from the project settings so you can sync with rigid body nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# Add the gravity.
	if !is_on_floor():
		velocity.y += gravity * delta
	if is_on_wall():
		speed *= -1.0
		velocity.x = speed
	
	move_and_slide()

func _ready() -> void:
	if start_right:
		velocity.x = speed
	else:
		velocity.x = -speed

func _on_hurt_area_body_entered(body: Node2D) -> void:
	if body.name == "Player" and body.velocity.y >= 0 and visible == true:
		enemy_killed = true
		body.velocity.y = -500
		body.sky_jump = false
		visible = false
		Audio.play()
		await Audio.finished
		queue_free.call_deferred()
