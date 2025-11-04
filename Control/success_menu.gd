extends CanvasLayer

@onready var stars = $stars
var next_level:PackedScene

func _on_next_pressed() -> void:
	get_tree().change_scene_to_packed(next_level)


func _on_again_pressed() -> void:
	get_tree().reload_current_scene.call_deferred()


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_packed(load("res://Level/Level_menu.tscn"))

func _process(delta: float) -> void:
	var coin_count = get_parent().get_node("Player").coin_count
	var coin_max = get_parent().get_node("Player").max_coin_count
	if coin_count <= coin_max/3:
		stars.get_node("star1").texture = load("res://Control/menu_pic/star.png")
		stars.get_node("star2").texture = load("res://Control/menu_pic/star_outline.png")
		stars.get_node("star3").texture = load("res://Control/menu_pic/star_outline.png")
	elif coin_count <= 2*coin_max/3:
		stars.get_node("star1").texture = load("res://Control/menu_pic/star.png")
		stars.get_node("star2").texture = load("res://Control/menu_pic/star_outline.png")
		stars.get_node("star3").texture = load("res://Control/menu_pic/star.png")
	elif coin_count >= coin_max:
		stars.get_node("star1").texture = load("res://Control/menu_pic/star.png")
		stars.get_node("star2").texture = load("res://Control/menu_pic/star.png")
		stars.get_node("star3").texture = load("res://Control/menu_pic/star.png")
	pass
