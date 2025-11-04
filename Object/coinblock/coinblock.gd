extends StaticBody2D

@onready var Audio = $AudioStreamPlayer2D

const coinblock_disable = preload("res://Object/coinblock/coinblock_disabled.tscn")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == 'Player':
		var text = body.get_parent().get_node("show").get_node("Data").get_node("TextEdit")
		body.coin_count += 1
		var change = " " + str(body.coin_count) + " / " + str(body.max_coin_count)
		text.text = change
		var coinblockdis = coinblock_disable.instantiate()
		get_parent().add_child.call_deferred(coinblockdis)
		coinblockdis.position = position
		Audio.play()
		await Audio.finished
		call_deferred("queue_free")
