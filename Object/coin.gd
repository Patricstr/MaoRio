extends Area2D

@onready var coin = $"."
@onready var Audio = $AudioStreamPlayer2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == 'Player' and coin.visible == true:
		var text = body.get_parent().get_node("show").get_node("Data").get_node("TextEdit")
		body.coin_count += 1
		var change = " " + str(body.coin_count) + " / " + str(body.max_coin_count)
		text.text = change
		coin.visible = false
		Audio.play()
		await Audio.finished
		queue_free.call_deferred()
		
