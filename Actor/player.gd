extends CharacterBody2D

@onready var Audio = $AudioStreamPlayer2D
@onready var anim = $AnimationPlayer
@onready var sprite = $Sprite2D
@onready var camera = $Camera2D

@export var speed = 300.0
@export var jump_speed = -400.0
var sky_jump = false
@export var fly_speed = -500.0
var is_alive = true
var is_win = false

# 金币收集参数
var coin_count = 0
@export var max_coin_count = 10

# 重设相机所需参数
var reset_camera = false
var set_camera = false
var set_first = false
var default_limits = [-10000000,10000000,-10000000,10000000]
var game_limits = [-10000000,720,-80,1360]
@export var shift_rate:float = 0.1

# Get the gravity from the project settings so you can sync with rigid body nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	var up = Input.is_action_just_pressed("ui_up")
	var left = Input.is_action_pressed("ui_left")
	var right = Input.is_action_pressed("ui_right")
	var fly = Input.is_action_pressed("ui_fly")
	# Add the gravity.
	if !is_on_floor():
		velocity.y += gravity * delta

	# 实现跳跃，飞行，移动等逻辑
	if fly:
		velocity.y = fly_speed
	elif up and is_on_floor():
		velocity.y = jump_speed
	elif up and !sky_jump and !is_on_floor():
		sky_jump = true
		velocity.y = jump_speed
	elif !up and is_on_floor():
		sky_jump = false
	
	if right:
		sprite.scale.x = 1
	elif left:
		sprite.scale.x = -1
	
	# Get the input direction.
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed
	# 存活时对运动行为进行处理
	if is_alive:
		move_and_slide()
		
	if reset_camera:
		Reset_Camera()
	if set_camera:
		Set_Camera()


func Reset_Camera():
	# 重新设置镜头限制，方便进入隐藏关卡之后的视角变换
	# 进行微分操作以实现镜头的丝滑切换
	var cam_limits = [camera.limit_top,camera.limit_bottom,camera.limit_left,camera.limit_right]
	var cur_positions = [sprite.get_global_position().x,sprite.get_global_position().y]
	var target_limits = [default_limits[0],cur_positions[1]-94+360,cur_positions[0]-640,cur_positions[0]+640]
	for i in 4:
		var gap = target_limits[i] - cam_limits[i]
		if abs(gap) > 10 and cam_limits[i] != default_limits[i]:
			#差距过大，修改limit值实现镜头迁移
			cam_limits[i] = cam_limits[i] + gap*shift_rate + 10*gap/abs(gap)
		elif cam_limits[i] != default_limits[i]:
			# 差距较小，直接设置为默认值
			cam_limits[i] = default_limits[i]
	if cam_limits[0] == default_limits[0] and cam_limits[1] == default_limits[1] and  cam_limits[2] == default_limits[2] and cam_limits[3] == default_limits[3]:
		print("reset done")
		reset_camera = false
	camera.limit_top = cam_limits[0]
	camera.limit_bottom = cam_limits[1]
	camera.limit_left = cam_limits[2]
	camera.limit_right = cam_limits[3]


func Set_Camera():
	if !set_first:
		var cur_positions = [sprite.get_global_position().x,sprite.get_global_position().y]
		var cam_limits = [game_limits[0],cur_positions[1]-94+360,cur_positions[0]-640,cur_positions[0]+640]
		camera.limit_top = cam_limits[0]
		camera.limit_bottom = cam_limits[1]
		camera.limit_left = cam_limits[2]
		camera.limit_right = cam_limits[3]
		set_first=true
	# 重新设置镜头限制，方便进入隐藏关卡之后的视角变换
	# 进行微分操作以实现镜头的丝滑切换
	var target_limits = [game_limits[0],game_limits[1],game_limits[2],game_limits[3]]
	var cam_limits = [camera.limit_top,camera.limit_bottom,camera.limit_left,camera.limit_right]
	for i in 4:
		var gap = target_limits[i] - cam_limits[i]
		if abs(gap) > 10 and cam_limits[i] != game_limits[i]:
			#差距过大，修改limit值实现镜头迁移
			cam_limits[i] = cam_limits[i] + gap*shift_rate + 10*gap/abs(gap)
		elif cam_limits[i] != game_limits[i]:
			# 差距较小，直接设置为默认值
			cam_limits[i] = game_limits[i]
	if cam_limits[0] == game_limits[0] and cam_limits[1] == game_limits[1] and  cam_limits[2] == game_limits[2] and cam_limits[3] == game_limits[3]:
		print("set done")
		set_camera = false
	camera.limit_top = cam_limits[0]
	camera.limit_bottom = cam_limits[1]
	camera.limit_left = cam_limits[2]
	camera.limit_right = cam_limits[3]


func _on_collsion_area_area_entered(area: Area2D) -> void:
	if is_alive and !is_win and !area.get_parent().enemy_killed:
		is_alive = false
		print("player die!")
		Audio.play()
		anim.play("die_ani")
		await Audio.finished
		print("die end")
		get_parent().get_node("failed_menu").visible = true

func _ready():
	if get_parent().get_node("show") != null:
		if get_parent().get_node("show").get_node("Data") != null:
			var ready = " 0 / " + str(max_coin_count)
			get_parent().get_node("show").get_node("Data").get_node("TextEdit").text = ready
