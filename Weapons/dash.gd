extends CharacterBody2D

const DASH_SPEED = 1300.0
var dashing = false
var can_dash = false

var player_scene = preload("res://player.tscn")
var player = player_scene.instantiate()

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Discard") and can_dash:
		dashing = true
		can_dash = false
		$dash_timer.start()
	
	var direction := Input.get_axis("Left", "Right")
	if direction:
		if dashing:
			player.speed = 1300
			player.velocity.x = direction * player.speed
		
		


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		can_dash = true
		dashing = false


func _on_dash_timer_timeout() -> void:
	dashing = false
