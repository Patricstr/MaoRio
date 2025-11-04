extends Node2D

@onready var Audio = $AudioStreamPlayer2D
const block = preload("res://Object/coinblock/coinblock_disabled.tscn")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == 'Player' and body.velocity.y < 0:
		# 金币增加的逻辑
		var text = body.get_parent().get_node("show").get_node("Data").get_node("TextEdit")
		body.coin_count += 1
		var change = " " + str(body.coin_count) + " / " + str(body.max_coin_count)
		print("coin is ",body.coin_count)
		text.text = change
		# 出现砖块的逻辑
		var blo = block.instantiate()
		get_parent().add_child.call_deferred(blo)
		blo.position = position
		Audio.play()
		await Audio.finished
		queue_free.call_deferred()
