extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and body.has_method("pick_up_smash"):
		body.pick_up_smash()
		queue_free()
		
