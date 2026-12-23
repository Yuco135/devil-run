extends Node2D

var speed = 300

func _process(delta: float) -> void:
	position.x += speed * delta

func _on_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://time_example.tscn")
	TimerGlobal.time = 0
