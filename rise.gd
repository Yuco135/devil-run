extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.pick_up_rise()
		queue_free()
