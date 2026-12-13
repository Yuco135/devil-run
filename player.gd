extends CharacterBody2D


var SPEED = 300.0
const JUMP_VELOCITY = -400.0

const DASH_SPEED = 1300.0
var dashing = false
var has_dash = false

func pick_up_dash():
	has_dash = true
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		if dashing:
			velocity.x = direction * DASH_SPEED
		else:
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	#Card Abilities:
	if Input.is_action_just_pressed("Discard") and has_dash:
		$"Dash Timer".start()
		dashing = true
		has_dash = false
		

	
	move_and_slide()


func _on_dash_timer_timeout() -> void:
	dashing = false
	has_dash = false
