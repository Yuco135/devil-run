extends Node2D

var speed = 300

func _process(delta: float) -> void:
	position.x += speed * delta

func _on_body_entered(body: Node2D) -> void:
	get_tree().reload_current_scene()
	TimerGlobal.time = 0
