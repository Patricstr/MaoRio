extends Node2D

const block = preload("res://Object/block/block.tscn")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == 'Player' and body.velocity.x <= 0:
		var blo = block.instantiate()
		get_parent().add_child.call_deferred(blo)
		blo.position = position
		queue_free.call_deferred()
